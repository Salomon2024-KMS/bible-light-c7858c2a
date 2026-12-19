# Mise à jour Android — Google Play

## Version préparée

- Application officielle : `app.biblelight.app`.
- Version : **1.5.1**, code **28**. Vérifier que ce code est supérieur au plus grand code déjà envoyé à Play Console, y compris dans les pistes de test ; sinon l'augmenter avant compilation.
- Nouvelles Bibles embarquées : Parole Vivante (Nouveau Testament), Segond 21, Semeur, Français courant, Parole de Vie et Jérusalem.
- Interface à reconstruire : douze raccourcis Accueil, trois boutons par ligne sur Accueil et Étude, projection biblique.
- Application gratuite, sans publicité et sans offre Premium active.

**État : les données et la version sont préparées ; l'interface embarquée doit encore être reconstruite. Aucun AAB signé n'a été généré ni envoyé à Google Play.**

## Préparation sur votre ordinateur

1. Récupérer le code actuel avec les dossiers `capacitor-shell/` et `android/plugins/`. Installer Node.js 22, Bun, Python 3 et Android Studio avec Java 21 et Android SDK 36.
2. À la racine du projet : `bun install`, puis `python3 scripts/build-mobile.py`. Attendre le message `mobile build ready` et vérifier l'absence de messages `skip` pour les images nécessaires. Cette étape reconstruit l'interface et copie les contenus dans Android ; ne pas publier les anciens fichiers embarqués sans cette reconstruction.
3. Ouvrir le dossier `android/` dans Android Studio. Les plugins sont déjà embarqués : **ne pas lancer `cap sync`**, qui remplacerait leurs références relatives.
4. Choisir **Build → Generate Signed Bundle / APK → Android App Bundle**.
5. Utiliser **la clé de publication existante** `biblelight-release-key.jks`, alias `key0`, avec vos mots de passe habituels. Ne pas créer une nouvelle clé pour cette mise à jour et ne jamais l'ajouter au dépôt.
6. Choisir **release** et conserver l'AAB indiqué par Android Studio (généralement `android/app/release/app-release.aab`).

## Liens directs et communautés

Les liens HTTPS `/live`, `/live/CODE`, `/communaute` et `/communaute/rejoindre/CODE` sont déclarés dans les App Links Android. Le récepteur traite les démarrages et reprises sans détourner les retours Google ni les liens de projection.

Après reconstruction, tester l’AAB installé **depuis Google Play (piste interne)**, application fermée puis déjà ouverte, en cliquant des liens WhatsApp/SMS. Vérifier que le domaine utilise toujours le certificat **de signature Play** déclaré dans `public/.well-known/assetlinks.json`. Sans application, le même lien doit ouvrir le site. Les préférences Android « Ouvrir les liens compatibles » et les navigateurs internes de certaines applications peuvent empêcher une ouverture automatique ; aucune garantie absolue sans essai réel.

## Vérifications avant publication

- Installer une version de test sur téléphone réel et lancer l'application en mode avion, dès le premier démarrage.
- Vérifier les douze boutons et leurs destinations, puis lire les six nouvelles Bibles sans connexion ; pour Parole Vivante, seuls les 27 livres du Nouveau Testament doivent apparaître.
- Vérifier la projection et ses fonds, les brochures, les commentaires locaux et les arrière-plans de partage.
- Tester avec Internet la connexion Google, la synchronisation personnelle et la méditation (pause, reprise, notification et boucle).
- Vérifier `https://bible-light.lovable.app/confidentialite` sans connexion à un compte.
- Envoyer l'AAB d'abord sur la piste de test interne de Play Console ; après validation sur téléphone, préparer la mise à jour de production et l'envoyer pour examen.

## Notes de version proposées

Nouvelles Bibles françaises disponibles hors ligne, dont Parole Vivante (Nouveau Testament). Accueil et outils d'étude réorganisés avec trois boutons par ligne. Projection biblique pour les cultes et nouveaux fonds. Application gratuite et sans publicité.
