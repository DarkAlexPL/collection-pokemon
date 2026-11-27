// Service worker : appli installable + hors connexion
const CORE = 'collection-core-v11', SCANS = 'collection-scans-v1';
const FILES = ['./', './index.html', './data.json', './manifest.webmanifest', './config.js', './icon-192.png', './icon-512.png'];
self.addEventListener('install', e => { e.waitUntil(caches.open(CORE).then(c => c.addAll(FILES)).then(() => self.skipWaiting())); });
self.addEventListener('activate', e => { e.waitUntil(caches.keys().then(ks => Promise.all(ks.filter(k => ![CORE, SCANS].includes(k)).map(k => caches.delete(k)))).then(() => self.clients.claim())); });
self.addEventListener('fetch', e => {
  const url = new URL(e.request.url);
  if (e.request.method !== 'GET') return;
  // Scans des cartes : cache d'abord (ils ne changent pas)
  if (url.hostname === 'assets.tcgdex.net') {
    e.respondWith(caches.open(SCANS).then(async c => (await c.match(e.request)) || fetch(e.request).then(r => { if (r.ok || r.type === 'opaque') c.put(e.request, r.clone()); return r; })));
    return;
  }
  // Fichiers du site et API : réseau d'abord, cache si hors connexion
  if (url.origin === location.origin || url.hostname === 'api.tcgdex.net') {
    e.respondWith(fetch(e.request, url.origin === location.origin ? {cache: 'no-cache'} : {}).then(r => { if (r.ok) { const cp = r.clone(); caches.open(CORE).then(c => c.put(e.request, cp)); } return r; })
      .catch(() => caches.match(e.request, {ignoreSearch: true}).then(r => r || caches.match('./index.html'))));
  }
});
