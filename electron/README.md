# Bible Light pour Windows

Version Windows 10/11, 64 bits. Elle ouvre le site publié dans une fenêtre dédiée : Internet est nécessaire et les mises à jour du site sont immédiates. Aucun secret ni serveur privé n'est embarqué. Ce paquet ne contient pas les données hors ligne Android.

## Version portable

Extraire entièrement `Bible-Light-Windows-x64.zip`, puis ouvrir `Bible Light.exe`. Conserver tous les fichiers ensemble. Le fichier EXE ne fonctionne pas seul.

## Installeur Windows

Le workflow `.github/workflows/windows-desktop.yml` se lance **manuellement**, jamais automatiquement. Il produit `Bible-Light-Setup-1.0.0-x64.exe` avec choix du dossier d'installation, raccourcis Bureau/menu Démarrer et désinstallation.

Alternative sur un PC Windows avec Node.js : depuis le dossier `electron`, exécuter `npm install`, puis `npm run dist:windows`. Le résultat est dans `electron/release`.

La compilation de l'installeur n'a pas été exécutée dans cet environnement Linux. L'application n'est pas signée : Windows peut afficher « Éditeur inconnu ». Une signature de confiance requiert un certificat du propriétaire, jamais stocké dans le dépôt.

## Comptes

La lecture publique reste accessible sans compte. Pour une connexion dans la fenêtre Windows, utiliser l'adresse e-mail et le mot de passe existants. Les liens externes, notamment Google, s'ouvrent dans le navigateur habituel ; leur session ne revient pas automatiquement dans l'application. Ne pas considérer cette ouverture comme une connexion Google native Windows.

## Vérification avant distribution

## Projection sur deux écrans

Dans Windows, sélectionner **Win + P → Étendre**, et non Dupliquer. Ouvrir Projection Bible Light, puis **Ouvrir la projection**. Déplacer cette nouvelle fenêtre sur le vidéoprojecteur ; appuyer sur **F** ou double-cliquer pour le plein écran. La régie reste sur le PC. Choisir le passage et les réglages, puis **Envoyer en direct** ; les boutons Écran noir et Fond seul agissent immédiatement. Les réglages ne sont jamais présents dans la fenêtre publique.

Les deux fenêtres communiquent localement sur le même ordinateur. Cela ne connecte pas un téléphone à un autre ordinateur et ne remplace pas la connexion vidéo. La version Windows actuelle reste dépendante d'Internet pour charger le site ; la communication locale ne rend pas ce paquet hors ligne. Reconstruire le paquet Windows après ces changements : l'ancienne archive portable ne possède pas encore l'ouverture de la fenêtre séparée.

## Tests sur Windows

Exécuter `node --test policy.test.cjs`. Sur un PC Windows, tester installation/désinstallation, lancement, lecture, projection plein écran, téléchargement d'une image, connexion e-mail, fermeture/réouverture et connexion Internet interrompue. L'exécution native Windows reste à vérifier sur un PC réel.