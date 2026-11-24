# Ajouter « Biblia Libongoli ya Mokili ya Sika » (lingala)

Dès réception du PDF, la version est ajoutée comme les autres Bibles de l'app.

## Ce qui sera fait
1. **Extraction du PDF** : récupérer tous les livres, chapitres et versets du texte lingala, sans rien modifier.
2. **Contrôle** : comparer le nombre de chapitres et de versets de chaque livre avec les 66 livres de l'app, et corriger les versets collés ou coupés par la mise en page du PDF (titres, notes de bas de page, numéros de page retirés).
3. **Ajout dans l'app** sous le nom **Biblia Libongoli ya Mokili ya Sika**, langue lingala. La mention de source affichée sous le texte sera « © Watch Tower Bible and Tract Society of Pennsylvania — jw.org ».
4. **Disponible partout** : lecteur Bible, comparateur, recherche, sources de l'IA, page Étudier un verset.
5. **Par défaut pour le lingala** dans Profil, à la place de Louis Segond.
6. **Vérification** : ouvrir quelques chapitres (Genèse 1, Psaume 23, Jean 3, Apocalypse 22) dans le lecteur et le comparateur.

## Ce que j'attends de vous
- Le PDF (20 Mo maximum par fichier ; s'il est plus gros, envoyez-le en plusieurs parties).

## Détails techniques
- Parsing avec pdfplumber/pdftotext dans /tmp ; mapping des noms de livres lingala vers les numéros 1-66.
- Nouvelle ligne dans `translations` (id `nwt_ln`, language `ln`, has_strongs false), versets insérés dans `verses` par lots.
- Défaut lingala mis à jour dans `src/lib/preferred-translation.ts`.
