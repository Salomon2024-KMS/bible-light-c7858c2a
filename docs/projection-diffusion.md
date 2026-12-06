# Projection Bible Light — incrustation vidéo

## Réglages

- Dans **Style**, choisir **Bandeau bas** ou **Plein écran**. Le bandeau ajuste automatiquement le texte pour conserver le verset et sa référence dans la partie inférieure.
- Dans **Fonds**, choisir **Transparent**, **Fond vert** ou un fond habituel.
- Préparer le passage et les réglages, puis cliquer **Envoyer en direct**. Les commandes restent dans la régie ; la fenêtre ouverte par **Ouvrir la projection** contient uniquement la sortie.
- **Fond seul** retire le texte ; **Écran noir** produit volontairement un écran opaque, même en mode transparent.

## vMix / OBS / NDI

**Ouvrir la projection** utilise toujours une synchronisation locale entre fenêtres du même navigateur et du même profil, même sans Internet. Son lien local ne fonctionne pas dans un autre navigateur.

**Partager le direct** crée maintenant un lien distant, utilisable dans un autre navigateur, y compris une source navigateur compatible dans OBS/vMix. Il transmet le texte et les réglages de sortie, pas une vidéo ni un flux NDI. Vérifier le rendu et l’alpha dans le logiciel de diffusion réel.

Pour diffuser maintenant : capturer **uniquement la fenêtre publique** du navigateur dans le logiciel de diffusion. Choisir **Fond vert** dans Bible Light, puis appliquer une incrustation chromatique sur la source capturée dans vMix/OBS. Ne jamais capturer la régie ou tout le bureau si les commandes doivent rester privées.

Le fond **Transparent** retire réellement le fond de la page, mais une capture ordinaire de fenêtre ne conserve généralement pas son alpha. Il faut un pipeline qui conserve explicitement la transparence ; à défaut, utiliser le fond vert. Aucun support alpha de capture NDI n’est garanti ici.

Pour transmettre en NDI, utiliser un outil de capture NDI externe approprié à la source, ou transmettre la sortie de vMix/OBS via son intégration NDI. Vérifier la source proposée, le cadrage, l’incrustation, le pare-feu et les ordinateurs récepteurs sur le réseau local. La latence dépend du réseau et des encodeurs ; elle n’est pas nulle. Les variantes NDI utilisent des codecs, et toutes les chaînes ne préservent pas l’alpha.

## Livraison et limites

Ces réglages ont été vérifiés dans les deux fenêtres du navigateur, sans commandes dans la sortie. Les essais vMix/NDI sur Windows et vidéoprojecteur nécessitent le matériel et les logiciels correspondants. Publier le site pour la version Windows connectée ; reconstruire et signer Android avant distribution des changements embarqués. Aucun émetteur NDI natif n’est ajouté.

## Direct distant par lien ou code

1. Depuis la régie, se connecter puis ouvrir **Partager le direct → Démarrer le direct**.
2. Copier le lien public, partager son QR code ou transmettre le code court `LGT-…` (six caractères après le tiret pour réduire les collisions et les devinettes).
3. Le spectateur ouvre le lien sans compte, ou **Projection Bible Light → Rejoindre un direct** et saisit le code.
4. **Suivre automatiquement les versets** est activé par défaut : les changements sont envoyés au direct et à la sortie locale. Le désactiver pour préparer un passage avant **Envoyer en direct**.
5. **Arrêter le partage** invalide immédiatement la session côté serveur ; les écrans distants cessent d’afficher le verset à leur prochaine actualisation. La sortie locale reste indépendante.

Le spectateur récupère immédiatement le dernier écran conservé, puis vérifie les changements environ chaque seconde (actualisation séquentielle, sans WebSocket dans cette première version). Aucun délai inférieur à 100 ms n’est garanti : la latence dépend du réseau et un onglet en arrière-plan peut être ralenti. Après une coupure, la lecture reprend au dernier écran, sans rejouer les versets manqués. Une régie sans nouvelles depuis 45 secondes est signalée comme déconnectée ; le dernier verset reste visible.

Le compte créateur est seul autorisé à publier et arrêter. Le lien et le code donnent un accès en lecture seule à toute personne qui les possède : ne pas les partager pour une réunion confidentielle. Ils expirent après douze heures ; démarrer un autre direct termine le précédent du même compte. Aucun microphone, musique, vidéo, nom de compte ou commande de régie n’est envoyé.

Internet est nécessaire des deux côtés pour ce partage. La projection locale et la lecture Windows autonome restent disponibles sans Internet. Le site doit être republié ; les applications Android/Windows déjà installées doivent être reconstruites pour recevoir ces nouveaux contrôles.

## Réception dans l’application

Dans **Projection Bible Light → Rejoindre un direct**, saisir le code court ou coller le lien HTTPS partagé. Le direct s’affiche dans Bible Light sur `/projection/watch`, sans ouvrir le navigateur externe. **Quitter le direct** revient à la projection sans arrêter la diffusion. La sortie `/projection/live` reste sans boutons pour les captures vidéo.

Deux versions affichées côte à côte sont séparées par une ligne verticale discrète, également dans le bandeau bas.

Le partage expose aussi un lien `app.biblelight.app://projection/live?remote=…` pour Android. Le manifeste et la réception native prennent en charge ce lien ainsi que le lien HTTPS officiel. **L’association HTTPS est préparée avec le certificat de signature Google Play fourni par le propriétaire** dans `public/.well-known/assetlinks.json`, pour le package officiel `app.biblelight.app`. L’ancienne association à `com.biblelight.app` a été remplacée ; son certificat ne doit pas être réutilisé pour le package actuel. Publier le site puis vérifier que `https://bible-light.lovable.app/.well-known/assetlinks.json` répond directement en JSON (HTTP 200). Reconstruire l’interface embarquée, signer le nouvel AAB et l’installer depuis une piste de test Google Play : une installation signée uniquement avec la clé d’import ne valide pas forcément cette association. Tester les liens depuis WhatsApp à froid et avec l’application déjà ouverte, ainsi que le retour depuis Google sur téléphone réel. L’ouverture dépend également de la vérification Android et du réglage « Ouvrir les liens compatibles » ; elle n’a pas été vérifiée sur téléphone ici.