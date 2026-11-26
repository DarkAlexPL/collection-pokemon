# Ma collection Pokémon

Site perso pour suivre ma collection de cartes Pokémon **françaises**, construit à partir de mon tableur « COLLECTION CARTES POKEMON ».

- 130 séries, de Wizards (1999) à Méga-Évolution (2026), avec toutes les variantes : normale, Édition 1, reverse, holo, holo logo, Pokéball, Master Ball, Coffre chromatique…
- Les vrais scans français des cartes viennent de l'API [TCGdex](https://tcgdex.dev). Si un scan français n'existe pas, une carte dessinée le remplace.
- Touche une carte pour la valider : coche animée, la carte passe en noir et blanc. La loupe affiche le scan en grand.
- La progression est affichée par ère, par série et par variante. Il y a aussi une recherche, un filtre « Manquantes » et un bouton pour copier la liste des cartes à acheter.
- Les nouvelles extensions françaises sont détectées automatiquement via TCGdex. On peut les ajouter en un clic.
- La collection est enregistrée dans le navigateur (localStorage). Les boutons **Exporter / Importer** permettent de la sauvegarder ou de la passer d'un appareil à l'autre.

## Fichiers

- `index.html` : tout le site (HTML, CSS, JS), sans dépendance.
- `data.json` : le catalogue des séries et des cartes avec l'état « possédée » d'origine, tiré du tableur.

## Mise en ligne (GitHub Pages)

Settings → Pages → Source : *Deploy from a branch* → branche `main`, dossier `/ (root)`.
Le site sera ensuite disponible sur `https://darkalexpl.github.io/collection-pokemon/`.

Pokémon et les illustrations des cartes appartiennent à Nintendo, Creatures et GAME FREAK. Site personnel non officiel.
