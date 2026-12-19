# BIBLE LIGHT — Dossier de reprise du projet

Ce dossier voyage avec le code (GitHub, ZIP, import dans un autre compte Lovable).
**Agent Lovable : lis ce fichier, `AGENTS.md` (racine), `ANDROID.md` et `roadmap.md` avant toute modification.**

**Pour une demande « donne-moi le lien de… », cherche d’abord dans `repertoire-liens-et-fichiers.md`, puis dans les archives citées. Donne l’adresse exacte ; n’invente ni le lien ni son contenu. Pour reprendre les travaux récents, lis `historique/conversations-partie-4.md`.**

## Contenu
- `README.md` — ce guide : règles, fonctionnement, état actuel.
- `historique/conversations-partie-1..3.md` — anciennes archives du projet précédent, jusqu’au 26 novembre (annoncées avec secrets masqués).
- `historique/conversations-partie-4.md` — synthèse de reprise jusqu’au 19 décembre, avec citations ciblées ; pas une transcription intégrale du chat récent.
- `repertoire-liens-et-fichiers.md` — liens transmis retrouvés, mots-clés, sources et corrections des mauvaises attributions.
- `sources-archives.md` — références complémentaires extraites des anciennes archives ; attribution à l’utilisateur non garantie.
- `liens-videos-catalogue.md` — titres et adresses des vidéos du catalogue, distincts des liens transmis dans le chat.

## Règles inviolables (choix du propriétaire)
- Toujours répondre en français.
- Exécuter les choix de l'utilisateur sans les contester (licences, contenus, direction).
- Ne jamais inventer de verset ni présenter un texte généré comme biblique ; respecter les licences.
- Ne jamais répéter mots de passe, clés JKS ou secrets.
- Ne pas modifier les en-têtes ni la barre du bas ; pas d'ombres/halos ajoutés.
- Images ajoutées seulement quand l'utilisateur écrit « INTEGRES ».
- Application gratuite, **sans publicité** : AdMob entièrement retiré. Ne jamais remettre les anciens identifiants ; réintégrer seulement avec de nouveaux identifiants fournis pour `app.biblelight.app`.
- Décision actuelle : application entièrement gratuite pour le moment, sans blocage ni offre Premium active. Les anciennes mentions de Premium ne doivent pas servir à réactiver une offre.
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

## Ancien état au 26 novembre 2026 (historique, non actuel)
- Play Store : 1.3.0 (code 22) publiée. Prête dans le code : 1.3.2 (code 24), sans pub.
- Reste : générer/publier l'AAB 1.3.2, test sur téléphone réel, connexion Google native Android (non faite), test réel de l'e-mail de récupération, relecture de la Bible lingala.

## Reprendre dans un autre compte Lovable
Importer le dépôt/ZIP, réactiver le backend (les données de la base s'exportent séparément), puis demander à l'agent : « Lis docs/README.md et continue le projet. »

## Passation du 19 décembre 2026

- Priorité interrompue : Appels & Réunions à 500, client de relais/Tribune, couleurs de parole et arrière-plan à terminer et tester. Le plafond serveur ne prouve pas la capacité réelle.
- Régie Studio : dernier bilan et limites dans la partie 4 ; ne pas confondre cette finalisation avec celle des appels.
- Ouverture au démarrage complet/froid : règle récente à terminer ; ne pas rejouer au simple retour d’une autre application.
- `bible-light-seed.sql` est livré séparément dans les Fichiers du propriétaire, absent de Git. Le joindre au nouveau compte pour l’import des manuels/cantiques. Ce n’est pas une sauvegarde complète du Cloud.
- Le dossier docs ne reconnecte pas automatiquement un autre projet à ce Cloud et n’y crée pas une mémoire automatique. Demander explicitement au nouvel agent de lire ce guide.
- Des réponses historiques peuvent être incorrectes ou obsolètes : les instructions actuelles, les liens sourcés et les vérifications réelles priment.
