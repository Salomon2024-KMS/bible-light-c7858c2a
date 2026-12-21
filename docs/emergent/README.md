# BIBLE LIGHT — Dossier de reprise pour Emergent AI

Rédigé le 21 décembre 2026. Ce dossier permet de continuer Bible Light dans un autre outil (Emergent AI), puis de ramener le travail dans Lovable. Il ne contient que ce qui **reste à faire ou est en cours**. Les chantiers terminés ont été retirés ; leur détail reste dans `roadmap.md` (racine) et `docs/README.md`.

**Agent qui reprend le projet : lis ce fichier en entier, puis `AGENTS.md` (racine), `docs/README.md` et `docs/repertoire-liens-et-fichiers.md` avant de modifier quoi que ce soit.**

## 1. Ce qu'est Bible Light

- Application biblique francophone, gratuite, en ligne sur <https://bible-light.lovable.app> et sur Google Play (identifiant `app.biblelight.app`, compte développeur « KMS Prod 7 »).
- Version Play Store actuelle : 1.4.1 (1er décembre 2026). Version prête dans le code : **1.5.1, code 28** (`android/app/build.gradle`).
- Site : TanStack Start (React 19, Vite, Tailwind 4) + Lovable Cloud (base de données, comptes, stockage).
- Android : la même application embarquée localement avec Capacitor, construite par `python3 scripts/build-mobile.py`.
- Windows : application autonome Electron (`python3 scripts/build-mobile.py --desktop`).

## 2. Règles inviolables du propriétaire

1. Toujours répondre en **français**.
2. Exécuter les choix du propriétaire sans les contester.
3. Ne jamais inventer un verset, un lien, un titre de vidéo ou un chiffre. Un lien absent de ce dossier se demande au propriétaire.
4. Application **entièrement gratuite**, sans publicité, sans offre Premium active.
5. Cantiques : **paroles + son uniquement, aucun PDF**.
6. Ne jamais casser une fonctionnalité existante ; ne retirer aucun film, cantique ou Bible déjà présent.
7. Textes de l'interface uniquement par les traductions (`src/i18n`), couleurs uniquement par les jetons de `src/styles.css`.
8. Ne jamais écrire dans le code ou dans un message un mot de passe, une clé de signature ou un secret.
9. Les vidéos se lisent **dans l'application** : aucun bouton « Ouvrir sur YouTube » dans l'Espace Prédications.
10. Les vidéos ne sont jamais téléchargées ni réhébergées : lecteur intégré YouTube / Google Drive.

## 3. Les 6 étapes de travail (ordre de construction)

| Étape | Contenu | Fichier |
|---|---|---|
| 1 | Prédications des 4 orateurs + Manifeste des cinq Pères | `etape-1-predications-et-manifeste/README.md` |
| 2 | Confort de l'application Android et nom « Bible Light » dans Google | `etape-2-confort-et-identite.md` |
| 3 | Cantiques et musiques (chantiers 1, 4, 5, 9, 11) | `etape-3-cantiques-et-musiques.md` |
| 4 | Espace Enfants et ECODIM (chantiers 7, 10) | `etape-4-enfants-ecodim.md` |
| 5 | Bilinguisme et vidéos des Évangiles (chantiers 8, 12) | `etape-5-bilinguisme-et-videos.md` |
| 6 | Livraison Android, Windows et Play Store (chantier 6) | `etape-6-livraison.md` |

On avance **une étape à la fois**, dans cet ordre, et on ne passe à la suivante qu'après validation du propriétaire.

## 4. Les 12 modifications : ce qui est retiré, ce qui reste

**Terminées, retirées de ce dossier :**
- n° 2 — Studio Live de la Projection Bible Light.
- n° 3 — Action « Projeter » universelle et voix de lecture continue.

**En cours ou à faire :**

| n° | Chantier | État | Où lire |
|---|---|---|---|
| 1 | Hymnes et Cantiques (HeC, 271 chants) | Paroles faites ; audios à finaliser | `chantiers/01-04-05-06-en-cours.md` |
| 4 | Musiques du Google Drive | Lot 1 fait (67 audios, 74 textes) ; second lot (~130) à rapprocher | `chantiers/01-04-05-06-en-cours.md` |
| 5 | Cantiques protestants en Lingala | 106 chants actifs ; objectif 150+ | `chantiers/01-04-05-06-en-cours.md` |
| 6 | Applications Android et Windows | Code prêt en 1.5.1 ; fichiers à générer et publier | `chantiers/01-04-05-06-en-cours.md` et `etape-6-livraison.md` |
| 7 | Coloriages bibliques ECODIM en Lingala | À faire | `chantiers/07-coloriages-ecodim.md` |
| 8 | HeC bilingue français / anglais | À faire | `chantiers/08-hec-bilingue-anglais.md` |
| 9 | Recueil Chants Joyeux | À faire | `chantiers/09-chants-joyeux.md` |
| 10 | Cantiques pour Enfants (CPE, 99 chants) | À faire | `chantiers/10-cantiques-enfants-cpe.md` |
| 11 | Enrichissement de Chants de Victoire | À faire | `chantiers/11-chants-de-victoire.md` |
| 12 | Vidéos des 4 Évangiles (LUMO, 89 chapitres) | À faire | `chantiers/12-videos-evangiles-lumo.md` |

## 5. Contenu de ce dossier

```text
docs/emergent/
  README.md                               ce guide
  etape-1-predications-et-manifeste/
    README.md                             instructions complètes de l'étape 1
    manifeste.md                          texte définitif, 7 pages
    sources-videos.md                     toutes les chaînes et playlists fournies
    catalogues/                           une liste de liens par prédicateur (.md lisible + .json)
    photos/                               portraits des prédicateurs
  etape-2-confort-et-identite.md
  etape-3-cantiques-et-musiques.md
  etape-4-enfants-ecodim.md
  etape-5-bilinguisme-et-videos.md
  etape-6-livraison.md
  chantiers/                              chantiers 1, 4, 5, 6 puis 7 à 12
  musiques/                               musique d'ouverture + liste des musiques de méditation
```

## 6. Autres documents utiles du dépôt

- `docs/README.md` — règles générales et procédure Android.
- `docs/repertoire-liens-et-fichiers.md` — tous les liens transmis depuis le début (Drive, cantiquest, Pinterest…).
- `docs/liens-videos-catalogue.md` — liens de « Série et film » (The Chosen, La Marche avec Jésus, Vérités Bibliques, Superbook…).
- `docs/hymn-drive-2026-12-12.json` — inventaire des 194 fichiers du Drive de cantiques.
- `docs/historique/` — archives des conversations.
- `roadmap.md` — journal détaillé de tout ce qui a été fait et vérifié.
- `AGENTS.md` — règles d'architecture du code.

## 7. Limites à connaître avant de commencer dans Emergent AI

- Le dépôt contient le **code**, pas la base de données. Bibles, cantiques, cours et comptes vivent dans Lovable Cloud ; le fichier `bible-light-seed.sql` est remis séparément par le propriétaire.
- Les images et musiques de l'application sont servies par le site publié. Leurs adresses complètes commencent par `https://bible-light.lovable.app` (voir `musiques/README.md` et `photos/README.md`).
- Tout ce qui est construit ailleurs doit revenir dans ce dépôt GitHub pour être repris dans Lovable.

## 8. Phrase à donner à l'agent Emergent AI

> Lis `docs/emergent/README.md` puis le fichier de l'étape 1. Réponds toujours en français. Construis une étape à la fois, dans l'ordre, sans rien supprimer de l'existant, et ne passe à l'étape suivante qu'après ma validation.
