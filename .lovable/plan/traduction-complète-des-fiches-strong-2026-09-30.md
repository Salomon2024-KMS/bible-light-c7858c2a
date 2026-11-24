# Traduction complète des fiches Strong

## Résultat attendu
- Afficher en français toute la fiche Strong hébraïque ou grecque : titres, libellés, messages, racine, définition et rendus King James.
- Conserver sans traduction les données linguistiques qui doivent rester exactes : lemme hébreu/grec, translittération, prononciation et numéro Strong.
- Utiliser la langue choisie dans Profil pour les fiches Strong et la mémoriser sur l’appareil ; à défaut de choix, suivre la langue du téléphone.

## Mise en œuvre
- Compléter les traductions françaises de l’interface Strong et corriger les mentions de source pour décrire toute la fiche traduite.
- Faire utiliser au panneau et à la page Strong la langue mémorisée, y compris pour les intitulés et les références de livres.
- Conserver en cache les contenus Strong traduits par langue afin d’éviter une nouvelle traduction à chaque ouverture.
- Ajouter les noms bibliques français nécessaires aux références affichées dans les fiches.

## Vérification
- Ouvrir une fiche hébraïque et une fiche grecque en français et contrôler chaque zone visible.
- Changer de langue, recharger l’application et confirmer que le choix reste actif.
- Vérifier la compilation et l’absence d’erreurs d’affichage.

## Détail technique
- La préférence reste stockée localement sous la clé existante de langue de BIBLE LIGHT.
- Les traductions de contenu générées restent enregistrées dans la base par numéro Strong et par langue.
