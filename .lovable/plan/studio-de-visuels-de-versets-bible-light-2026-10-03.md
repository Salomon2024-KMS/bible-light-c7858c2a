# Studio de visuels de versets — Bible Light

## Ce que vous obtiendrez
- Un studio de création qui s'ouvre quand on appuie sur « Partager » ou « Créer un visuel » sur un verset : aperçu → choix du fond → personnalisation → partage.
- Une bibliothèque de fonds en 14 catégories (Lumière & espérance, Mystère & profondeur, Montagnes, Eau, Nature, Feu, Ciel, Croix, Bible & méditation, Désert, Nuit, Gloire, Amour & grâce, Prière).
- Trois sources combinées, toutes autorisées pour une app commerciale :
  - Pexels : des milliers de photos, recherche par catégorie.
  - Unsplash : photos artistiques, avec mention obligatoire du photographe.
  - Fonds exclusifs Bible Light créés par l'IA (environ 28 au départ, 2 par catégorie), qui forment l'identité reconnaissable de l'app et fonctionnent même sans les deux autres sources.
- Plus de 100 fonds dès l'ouverture (Pexels + Unsplash + exclusifs), défilement infini pour en charger davantage, sans répétition.
- Réglages simples : position du texte (haut/centre/bas), police (3 choix élégants), taille, alignement, intensité du voile, luminosité, flou, format 9:16, 1:1, 4:5, 16:9 (avec le nom du réseau indiqué).
- Lisibilité automatique : si le fond est trop clair, un dégradé sombre se place derrière le texte.
- Signature discrète « BIBLE LIGHT » avec le logo en bas du visuel.
- Partage direct de l'image (WhatsApp, Instagram, Facebook, TikTok via le partage du téléphone) ou téléchargement.
- Rendu adapté téléphone, tablette et ordinateur.

## Ce dont j'ai besoin
- Une clé gratuite Pexels (pexels.com/api) et une clé gratuite Unsplash (unsplash.com/developers). Je vous ouvrirai un formulaire sécurisé pour chacune. Sans elles, le studio fonctionnera avec les fonds exclusifs seulement.

## Détails techniques
- Fonctions serveur `backgrounds.functions.ts` : recherche Pexels/Unsplash par mots-clés anglais de chaque catégorie, clés lues côté serveur, résultats mis en cache, déduplication par ID, miniatures petites (`tiny`/`small`) et grand format adapté à l'écran (paramètres `w`, `fm=webp`). Déclenchement du `download_location` Unsplash lors du choix (exigence de leur API) et crédit photographe affiché.
- Fonds exclusifs générés une fois, envoyés sur le CDN Lovable, listés dans `src/lib/backgrounds.ts`.
- Rendu canvas dans `/partager` refondu : image chargée en `crossOrigin="anonymous"`, filtres luminosité/flou, voile, détection de luminance moyenne pour le dégradé auto, police chargée avant dessin.
- `VerseSheet` : le bouton Partager ouvre le studio au lieu de partager le texte brut ; transition courte, respect de prefers-reduced-motion.
- Textes via i18n (fr/en), couleurs via tokens existants ; aucune autre fonctionnalité modifiée.
