# Projection Bible Light — incrustation vidéo

## Régie compacte

- Une seule barre : **Affichage**, recherche rapide, **Programme**, **Contrôle direct**, **Paramètres**. Sur mobile les commandes compactes conservent leur nom accessible ; chaque volet s’ouvre sous la barre, sans répéter Affichage/Programme.
- **Contrôle direct** regroupe Écran noir, Fond seul, Plein écran et Envoyer en direct. Le bouton signale un écran noir ou un texte masqué ; les raccourcis B/C/F restent actifs hors de l’éditeur.
- **Paramètres**, juste à droite, regroupe Partager le direct, Rejoindre un direct, Ouvrir la projection, Régie/Écran unique et l’état de connexion.
- **Programme → Programmer un verset** ouvre une préparation indépendante : Bible, version comparative, livre, chapitre, verset, fond et style. Préparer ou enregistrer un nouvel élément ne change pas le verset projeté.
- Cliquer une ligne dans Programme ou Affichage ouvre sa modification. L’icône lecture séparée projette l’élément. **Enregistrer au programme** conserve la préparation ; une correction de l’élément déjà actif actualise immédiatement sa sortie. **Enregistrer et afficher** active l’élément et revient à Affichage.
- Dix polices embarquées : Source Serif 4, EB Garamond, Cinzel, Playfair Display, Merriweather, Work Sans, Montserrat, Inter, Oswald et Instrument Serif. Le site et les futurs paquets installés chargent les mêmes polices sans dépendre de Google Fonts pour la projection.

## Réglages

- **Programme → Fonds → Tous (298)** et l’éditeur proposent le même catalogue : 174 fonds BibleShow, 110 photos de la collection et 14 fonds originaux. Les miniatures ne sont pas des images supplémentaires.
- **Partager → Tous (287)** affiche tous les fonds pleins : 11 compositions à grandes plages noires sont écartées uniquement du partage, sans supprimer les ressources de projection ni les photos simplement sombres.
- La sélection de photos de la collection, la sortie locale, la restauration et l’export JPEG sont vérifiés sur le site. Les anciens paquets Android ne contiennent pas encore les 174 fonds BibleShow : reconstruire Android/Windows avec le contenu actuel de `public/bg-bibleshow/` avant livraison. Sur le web, ces fonds nécessitent leur chargement préalable pour être accessibles sans Internet ; aucun premier démarrage web entièrement hors ligne n’est garanti.

- Dans **Programme → Style**, choisir **Bandeau bas** ou **Plein écran**, la police, sa taille, le flou, l’assombrissement et la couleur du texte (juste sous le flou). Le bandeau ajuste automatiquement le texte pour conserver le verset et sa référence dans la partie inférieure.
- Dans **Programme → Fonds**, choisir **Transparent**, **Fond vert**, un fond habituel ou un visuel importé.
- **Enregistrer et afficher** revient à **Affichage**, où les diapositives et les versets se sélectionnent pour la diffusion. Les corrections des réglages de l’élément actif mettent aussi à jour la sortie locale immédiatement. Les commandes restent dans la régie ; la fenêtre ouverte par **Ouvrir la projection** contient uniquement la sortie.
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

1. Depuis la régie, se connecter puis ouvrir **Paramètres → Partager le direct → Démarrer le direct**.
2. Copier le lien public, partager son QR code ou transmettre le code court `LGT-…` (six caractères après le tiret pour réduire les collisions et les devinettes).
3. Le spectateur ouvre le lien sans compte, ou **Projection Bible Light → Paramètres → Rejoindre un direct** et saisit le code.
4. **Suivre automatiquement les versets** est activé par défaut : les changements sont envoyés au direct et à la sortie locale. Le désactiver pour préparer un passage avant **Envoyer en direct** sur le direct distant ; la sortie locale suit toujours les corrections de la régie.
5. **Arrêter le partage** invalide immédiatement la session côté serveur ; les écrans distants cessent d’afficher le verset à leur prochaine actualisation. La sortie locale reste indépendante.

Le spectateur récupère immédiatement le dernier écran conservé, puis vérifie les changements environ chaque seconde (actualisation séquentielle, sans WebSocket dans cette première version). Aucun délai inférieur à 100 ms n’est garanti : la latence dépend du réseau et un onglet en arrière-plan peut être ralenti. Après une coupure, la lecture reprend au dernier écran, sans rejouer les versets manqués. Une régie sans nouvelles depuis 45 secondes est signalée comme déconnectée ; le dernier verset reste visible.

Le compte créateur est seul autorisé à publier et arrêter. Le lien et le code donnent un accès en lecture seule à toute personne qui les possède : ne pas les partager pour une réunion confidentielle. Ils expirent après douze heures ; démarrer un autre direct termine le précédent du même compte. Aucun microphone, musique, vidéo, nom de compte ou commande de régie n’est envoyé.

Internet est nécessaire des deux côtés pour ce partage. La projection locale et la lecture Windows autonome restent disponibles sans Internet. Le site doit être republié ; les applications Android/Windows déjà installées doivent être reconstruites pour recevoir ces nouveaux contrôles.

## Réception dans l’application

Dans **Projection Bible Light → Paramètres → Rejoindre un direct**, saisir le code court ou coller le lien HTTPS partagé. Le direct s’affiche dans Bible Light sur `/projection/watch`, sans ouvrir le navigateur externe. **Quitter le direct** revient à la projection sans arrêter la diffusion. La sortie `/projection/live` reste sans boutons pour les captures vidéo.

Deux versions affichées côte à côte sont séparées par une ligne verticale discrète, également dans le bandeau bas.

Le partage expose aussi un lien `app.biblelight.app://projection/live?remote=…` pour Android. Le manifeste et la réception native prennent en charge ce lien ainsi que le lien HTTPS officiel. **L’association HTTPS est préparée avec le certificat de signature Google Play fourni par le propriétaire** dans `public/.well-known/assetlinks.json`, pour le package officiel `app.biblelight.app`. L’ancienne association à `com.biblelight.app` a été remplacée ; son certificat ne doit pas être réutilisé pour le package actuel. Publier le site puis vérifier que `https://bible-light.lovable.app/.well-known/assetlinks.json` répond directement en JSON (HTTP 200). Reconstruire l’interface embarquée, signer le nouvel AAB et l’installer depuis une piste de test Google Play : une installation signée uniquement avec la clé d’import ne valide pas forcément cette association. Tester les liens depuis WhatsApp à froid et avec l’application déjà ouverte, ainsi que le retour depuis Google sur téléphone réel. L’ouverture dépend également de la vérification Android et du réglage « Ouvrir les liens compatibles » ; elle n’a pas été vérifiée sur téléphone ici.

## Programme de culte et visuels personnels

- Les deux volets sont **Affichage** (diapositives, sélection de versets et pilotage) et **Programme** (préparation, fonds et style). Le nom reste enregistré sur cet appareil ; les versets conservent leurs deux versions et réglages, les diapositives leur **Titre + Texte + fond + style**.
- **Programme → Fonds → Mes arrière-plans → Importer des visuels** accepte les images JPG, PNG et WebP. Les images sont optimisées à 1 920 pixels sur le plus grand côté et conservées localement ; elles ne sont pas envoyées dans le compte ni sur Internet. La capacité dépend de l’espace de stockage disponible.
- Les flèches montent/descendent les éléments. **Enregistrer et afficher** revient à **Affichage** et active son texte et son fond ensemble. Une correction enregistrée du texte actif ne nécessite plus de recliquer sur la diapositive ; les corrections de fond/style sont répercutées et conservées dans cet élément, sans modifier les autres diapositives.
- Un fond utilisé dans le programme ou la projection actuelle ne peut pas être supprimé. Retirer les éléments qui l’utilisent et choisir un autre fond avant sa suppression.
- La sauvegarde utilise le stockage local du navigateur/de l’application. Effacer les données de l’application ou du navigateur la supprime ; les programmes ne sont pas synchronisés entre appareils. L’ancienne file de versets est conservée et son texte est résolu lorsque la Bible correspondante est disponible.
- **Limite du direct par lien : les visuels importés restent locaux.** Le démarrage distant est désactivé avec un fond personnel ; pendant un partage existant, un élément avec ce fond apparaît sur l’écran local mais n’est pas transmis au public distant, qui conserve le dernier élément compatible. Choisir un fond de la collection ou un fond uni pour diffuser le programme à distance.
- Tests : importation et restauration locale, alternance de textes et fonds, ordre, deux fenêtres et fonctionnement sans réseau vérifiés dans le navigateur ; tests de captures et navigation biblique conservés. Publier le site puis reconstruire Android et Windows avant distribution ; aucun nouvel AAB/EXE n’est livré ici.
