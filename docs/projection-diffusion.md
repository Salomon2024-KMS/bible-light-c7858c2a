# Projection Bible Light — incrustation vidéo

## Réglages

- Dans **Style**, choisir **Bandeau bas** ou **Plein écran**. Le bandeau ajuste automatiquement le texte pour conserver le verset et sa référence dans la partie inférieure.
- Dans **Fonds**, choisir **Transparent**, **Fond vert** ou un fond habituel.
- Préparer le passage et les réglages, puis cliquer **Envoyer en direct**. Les commandes restent dans la régie ; la fenêtre ouverte par **Ouvrir la projection** contient uniquement la sortie.
- **Fond seul** retire le texte ; **Écran noir** produit volontairement un écran opaque, même en mode transparent.

## vMix / OBS / NDI

La synchronisation actuelle est locale entre fenêtres du **même navigateur et du même profil**, avec la même origine et le même identifiant de session. Coller l’adresse dans le navigateur intégré de vMix ou OBS ne suffit donc pas : il ne partage pas ce canal. La synchronisation n’est pas un transport vidéo ni un émetteur NDI.

Pour diffuser maintenant : capturer **uniquement la fenêtre publique** du navigateur dans le logiciel de diffusion. Choisir **Fond vert** dans Bible Light, puis appliquer une incrustation chromatique sur la source capturée dans vMix/OBS. Ne jamais capturer la régie ou tout le bureau si les commandes doivent rester privées.

Le fond **Transparent** retire réellement le fond de la page, mais une capture ordinaire de fenêtre ne conserve généralement pas son alpha. Il faut un pipeline qui conserve explicitement la transparence ; à défaut, utiliser le fond vert. Aucun support alpha de capture NDI n’est garanti ici.

Pour transmettre en NDI, utiliser un outil de capture NDI externe approprié à la source, ou transmettre la sortie de vMix/OBS via son intégration NDI. Vérifier la source proposée, le cadrage, l’incrustation, le pare-feu et les ordinateurs récepteurs sur le réseau local. La latence dépend du réseau et des encodeurs ; elle n’est pas nulle. Les variantes NDI utilisent des codecs, et toutes les chaînes ne préservent pas l’alpha.

## Livraison et limites

Ces réglages ont été vérifiés dans les deux fenêtres du navigateur, sans commandes dans la sortie. Les essais vMix/NDI sur Windows et vidéoprojecteur nécessitent le matériel et les logiciels correspondants. Publier le site pour la version Windows connectée ; reconstruire et signer Android avant distribution des changements embarqués. Aucun émetteur NDI natif n’est ajouté.