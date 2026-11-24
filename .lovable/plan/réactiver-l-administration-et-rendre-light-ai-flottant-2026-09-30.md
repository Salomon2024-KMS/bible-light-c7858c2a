# Réactiver l’administration et rendre Light AI flottant

## Objectif
- Faire fonctionner chaque commande visible dans l’espace administration, avec retour clair en cas de succès, d’erreur ou de permission insuffisante.
- Ajouter Light AI comme bouton flottant présent dans l’application, déplaçable au doigt ou à la souris, sans masquer la navigation.

## Mise en œuvre
1. Tester l’espace administration avec le compte administrateur et relever les boutons qui ne déclenchent aucune action.
2. Corriger les actions, les états désactivés, les confirmations et les rafraîchissements concernés, sans modifier les permissions existantes.
3. Créer un lanceur Light AI global : déplacement contraint à l’écran, position mémorisée sur l’appareil, toucher/clic ouvrant Light AI, adaptation mobile et bureau.
4. Masquer ou adapter le lanceur lorsqu’il gênerait l’écran Light AI lui-même, le démarrage ou les fenêtres au premier plan.
5. Vérifier les principaux parcours administratifs sans effectuer d’action destructive, puis contrôler l’affichage et le déplacement de Light AI sur mobile et bureau.

## Détails techniques
- Conserver les actions sensibles côté serveur et le journal d’administration existant.
- Distinguer un déplacement d’un clic pour éviter d’ouvrir Light AI pendant le glissement.
- Respecter les couleurs, les traductions et les composants déjà utilisés par BIBLE LIGHT.
