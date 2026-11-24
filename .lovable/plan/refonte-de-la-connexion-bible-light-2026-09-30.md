# Refonte de la connexion BIBLE LIGHT

## Résultat attendu
- Reproduire la composition des références avec l’identité BIBLE LIGHT : fond ivoire, panneau bleu nuit à coupe diagonale, accents dorés et logo officiel.
- Conserver l’accès libre à l’application : la connexion reste volontaire et « Continuer sans compte » renvoie vers l’accueil.
- Garder Google et e-mail/mot de passe pour la connexion.
- À la création du compte uniquement, envoyer un code de confirmation à six chiffres par e-mail, puis afficher l’écran de saisie inspiré de la seconde référence.
- Conserver les profils, rôles et préférences existants.
- Maintenir Light AI comme bouton rond flottant, déplaçable et mémorisé, avec le logo officiel, au-dessus des écrans de connexion et de confirmation.

## Écrans et comportements
1. **Connexion / inscription**
   - Grand panneau de bienvenue BIBLE LIGHT à gauche sur ordinateur.
   - Formulaire clair à droite avec Google, séparation « ou », e-mail/mot de passe, affichage du mot de passe et accès sans compte.
   - Sur téléphone, composition verticale compacte sans perdre les actions.
2. **Confirmation du compte**
   - Logo officiel, icône e-mail, adresse masquée, six cases de code, bouton Continuer, compte à rebours de renvoi et retour vers un autre compte.
   - Vérification du code côté service d’authentification avant ouverture de l’application.
   - Messages d’erreur lisibles et possibilité de renvoyer un nouveau code après le délai.
3. **Light AI flottant**
   - Bouton circulaire façon bulle « live », logo officiel, halo discret, déplacement tactile/souris et position conservée.

## Détails techniques
- Utiliser le flux d’inscription et de vérification OTP natif de Lovable Cloud, sans stocker de code dans le navigateur ni créer de système parallèle.
- Activer l’authentification e-mail et configurer l’e-mail de confirmation pour afficher le code à six chiffres.
- Réutiliser les composants et couleurs sémantiques de BIBLE LIGHT ; ajouter les textes aux dictionnaires de langues avec repli français.
- Vérifier la connexion existante, la création de compte jusqu’à l’écran du code, le renvoi, la navigation sans compte, Light AI, ainsi que les vues ordinateur et téléphone.
