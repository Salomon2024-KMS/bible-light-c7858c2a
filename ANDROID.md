# Générer le fichier .aab (Google Play)

1. Téléchargez le projet (GitHub ou export) sur votre ordinateur, puis : `npm install`
2. `npx cap sync android`
3. `npx cap open android` (ouvre Android Studio)
4. Build > Generate Signed Bundle / APK > Android App Bundle
5. Créez la clé `biblelight-release-key.jks` (gardez fichier + mot de passe en lieu sûr)
6. Choisissez **release** → fichier `android/app/release/app-release.aab` à déposer dans la Play Console.

Tester les annonces sans risque : dans AdMob > Paramètres > Appareils de test, ajoutez votre téléphone avant d'ouvrir l'app. Ne cliquez jamais sur vos propres annonces réelles.

## Abonnement Premium (Google Play Billing)

1. Play Console → Monétiser → Abonnements : créer l'ID produit `premium_monthly`, forfait de base mensuel à 5 $, renouvellement automatique.
2. Google Cloud : créer un compte de service, activer « Google Play Android Developer API », télécharger la clé JSON.
3. Play Console → Utilisateurs et autorisations : inviter l'e-mail du compte de service avec « Afficher les données financières » et « Gérer les commandes et abonnements ».
4. Donner le contenu du JSON au secret `GOOGLE_PLAY_SERVICE_ACCOUNT_JSON`.
5. `npx cap sync android` (le plugin `cordova-plugin-purchase` est inclus), puis générer le `.aab`. Testez avec un « testeur de licence » de la Play Console.
