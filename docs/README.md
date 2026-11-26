# BIBLE LIGHT — Dossier de reprise du projet

Ce dossier voyage avec le code (GitHub, ZIP, import dans un autre compte Lovable).
**Agent Lovable : lis ce fichier, `AGENTS.md` (racine), `ANDROID.md` et `roadmap.md` avant toute modification.**

## Contenu
- `README.md` — ce guide : règles, fonctionnement, état actuel.
- `historique/conversations-partie-1..3.md` — historique complet des conversations (secrets masqués). Chercher dedans avant de refaire une décision déjà prise.

## Règles inviolables (choix du propriétaire)
- Toujours répondre en français.
- Exécuter les choix de l'utilisateur sans les contester (licences, contenus, direction).
- Ne jamais inventer de verset ni présenter un texte généré comme biblique ; respecter les licences.
- Ne jamais répéter mots de passe, clés JKS ou secrets.
- Ne pas modifier les en-têtes ni la barre du bas ; pas d'ombres/halos ajoutés.
- Images ajoutées seulement quand l'utilisateur écrit « INTEGRES ».
- Application gratuite, **sans publicité** : AdMob entièrement retiré. Ne jamais remettre les anciens identifiants ; réintégrer seulement avec de nouveaux identifiants fournis pour `app.biblelight.app`.
- Premium 5 $/mois via Google Play Billing vérifié côté serveur ; admins exemptés.
- Hors ligne prioritaire : Bibles, Manuel, commentaires, Strong, encyclopédie, chronologie, quiz et visuels embarqués. IA, compte, synchronisation, streaming musical et statistiques nécessitent Internet.
- Accès invité toujours gratuit. Rôles admin vérifiés côté serveur uniquement.
- Méditation : streaming du même morceau en boucle, tampon anti-coupure, cache plafonné à 25 Mo ; artiste affiché = BIBLE LIGHT.

## Fonctionnement
- Site web : TanStack Start + Lovable Cloud (base de données, comptes, IA).
- Android : la même app embarquée localement (Capacitor, sans `server.url`), construite par `scripts/build-mobile.py` ; `offline-api.js` répond hors ligne avec les données JSON embarquées.
- Package Play Store officiel : `app.biblelight.app` (l'ancien `app.biblelight.mobile` est abandonné, problème de clé).
- Signature : `biblelight-release-key.jks`, alias `key0` (mots de passe gardés par le propriétaire). Android Studio avec Java 21.

## Publier une nouvelle version Android
1. `python3 scripts/build-mobile.py` après chaque changement.
2. Augmenter `versionCode`/`versionName` dans `android/app/build.gradle`.
3. Android Studio → Build → Generate Signed App Bundle → release.
4. Play Console → nouvelle release → importer le `.aab` → examen.

## État au 26 novembre 2026
- Play Store : 1.3.0 (code 22) publiée. Prête dans le code : 1.3.2 (code 24), sans pub.
- Reste : générer/publier l'AAB 1.3.2, test sur téléphone réel, connexion Google native Android (non faite), test réel de l'e-mail de récupération, relecture de la Bible lingala.

## Reprendre dans un autre compte Lovable
Importer le dépôt/ZIP, réactiver le backend (les données de la base s'exportent séparément), puis demander à l'agent : « Lis docs/README.md et continue le projet. »
