# Bible Light pour Windows

Version Windows 10/11, 64 bits, **1.1.0 autonome**. L'interface et le corpus hors ligne sont empaquetés dans le logiciel : démarrage, lecture et projection fonctionnent sans Internet. Electron conserve son moteur Chromium ; ce n'est pas une réécriture C#/C++ native, mais le logiciel ne charge plus le site pour démarrer. Aucun secret ni code serveur privilégié n'est embarqué.

Les musiques, les comptes, la synchronisation, les statistiques et Light AI nécessitent toujours Internet. Les mises à jour de l'interface nécessitent un nouveau paquet ; les musiques administrées en ligne restent accessibles via les serveurs.

## Version portable

Extraire entièrement `Bible-Light-Windows-x64.zip`, puis ouvrir `Bible Light.exe`. Conserver tous les fichiers ensemble. Le fichier EXE ne fonctionne pas seul.

## Installeur Windows

Le workflow `.github/workflows/windows-desktop.yml` se lance **manuellement**, jamais automatiquement. Il reconstruit l'interface actuelle et produit `Bible-Light-Setup-1.1.0-x64.exe` avec choix du dossier d'installation, raccourcis Bureau/menu Démarrer et désinstallation. La synchronisation GitHub reste à la demande du propriétaire.

Alternative sur un PC Windows avec Node.js 22, Bun et Python 3 : à la racine, `bun install`, puis `python scripts/build-mobile.py --desktop`. Dans `electron`, exécuter `npm install`, `npm test`, puis `npm run dist:windows -- --publish never`. Le résultat est dans `electron/release`. Ne jamais distribuer une ancienne archive portable en la présentant comme autonome.

Le script réutilise le corpus `capacitor-shell/data`, les brochures et les images, mais reconstruit le JavaScript actuel. Il ne modifie aucun fichier Android. La fenêtre charge uniquement `http://127.0.0.1:28741` ; ce service écoute uniquement sur l'ordinateur. Les données et les pages ne sont jamais relayées au site. Seuls `/api/*`, `/_serverFn/*` et les fichiers musicaux autorisés le sont, avec le jeton de l'utilisateur, sans cookies locaux ni clés secrètes. Un port occupé provoque un message d'erreur, pas une ouverture du site.

La compilation de l'installeur n'a pas été exécutée dans cet environnement Linux. L'application n'est pas signée : Windows peut afficher « Éditeur inconnu ». Une signature de confiance requiert un certificat du propriétaire, jamais stocké dans le dépôt.

## Comptes

La lecture publique reste accessible sans compte. Pour une connexion dans la fenêtre Windows, utiliser l'adresse e-mail et le mot de passe existants. Les liens externes, notamment Google, s'ouvrent dans le navigateur habituel ; leur session ne revient pas automatiquement dans l'application. Ne pas considérer cette ouverture comme une connexion Google native Windows.

Le stockage local appartient désormais à l'adresse locale, pas au site publié : la première ouverture de cette version démarre avec une nouvelle session et un stockage local distinct. Se reconnecter pour retrouver les données du compte ; les données invitées de l'ancienne version ne sont pas transférées automatiquement.

## Vérification avant distribution

## Projection sur deux écrans

Dans Windows, sélectionner **Win + P → Étendre**, et non Dupliquer. Ouvrir Projection Bible Light, puis **Ouvrir la projection**. Déplacer cette nouvelle fenêtre sur le vidéoprojecteur ; appuyer sur **F** ou double-cliquer pour le plein écran. La régie reste sur le PC. Choisir le passage et les réglages, puis **Envoyer en direct** ; les boutons Écran noir et Fond seul agissent immédiatement. Les réglages ne sont jamais présents dans la fenêtre publique.

Les deux fenêtres communiquent localement sur le même ordinateur et fonctionnent sans réseau pour les Bibles embarquées. Cela ne connecte pas un téléphone à un autre ordinateur et ne remplace pas la connexion vidéo ou un émetteur NDI. Reconstruire le paquet Windows après ces changements : les anciennes archives restent des versions connectées.

## Tests sur Windows

Exécuter `npm test`. Sur un PC Windows, couper Internet **avant le premier lancement**, puis tester accueil, Jean 3:16, changement de chapitre/version, Manuel et projection régie → sortie en mode Étendre. Vérifier absence de commandes côté public, écran noir, fond seul et plein écran. Reconnecter Internet pour vérifier la lecture musicale et la connexion e-mail. Tester également installation/désinstallation, téléchargement d'image, fermeture/réouverture et stockage persistant. L'installeur n'a pas encore été généré ni exécuté sur un PC Windows dans cet environnement.