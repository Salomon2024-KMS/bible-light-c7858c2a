# Cours « Comprendre la Bible »

Source : dossier Drive `1V46Krjb-bjDl7fQOuymlNx1x4tK0bPwA` (50 PDF). Aucun PDF n'est livré : le texte est extrait en chapitres, les tableaux, schémas, encadrés et diapositives sont recadrés en WebP dans `public/courses/<slug>/`.

1. Télécharger le PDF dans `<work>/pdf/<id Drive>.pdf` (`<work>` = `/tmp/courses` par défaut).
2. `python3 scripts/courses/import-course.py scripts/courses/configs/<slug>.json` → `<work>/out/<slug>.json` + visuels.
3. `python3 scripts/courses/make-sql.py <horodatage> <groupe> <slug>…` → `supabase/migrations/<horodatage>_courses_<groupe>.sql` (à rejouer en production).
4. `python3 scripts/courses/load-db.py <slug>…` charge les mêmes lignes dans la base courante (clé de service lue dans l'environnement).
5. Ajouter l'identifiant (uuid5 du slug, affiché par les scripts) dans `courses: [...]` de `src/lib/disciplines.ts`.

Réglages utiles d'un fichier `configs/<slug>.json` : `chapter` (`tiers`, `re`, `pages`, `at`), `skip`, `columns`, `sidebar` (encadrés en marge → blocs `> `), `mode` (`text`, `ocr`, `slides`, `pageimg`), `merge_below`, `dropch`, `keeprun`, `strip`.

Autres réglages : `chapter.at` (page → titre, tiré du sommaire intégré du PDF), `fakespaces` (espaces parasites de césure), `dehyph`, `ytol` (titres en petites capitales), `colsplit: "auto"` (numérisations au cadre mobile), `imgminh`, `rename`.

## État au 19 décembre 2026

Intégrés : 46 cours dans 30 disciplines (27 du lot 1, 19 du lot 2), voir `configs/`.

Lot 2 : ABC de théologie chrétienne (Ryrie, pages 5-608 ; le reste du PDF n'est que des renvois de versets), Introduction à la théologie (Enns) découpée en cinq cours selon ses cinq parties, Esquisse de théologie biblique (Thiessen, reconnaissance de texte), Wiley, Lectures de la Bible (Mellerin), Symboles bibliques (Cocagnac), Expressions de la Bible, Manuel d'archéologie chrétienne (Leclercq), extraits Vaganay / Barrois / Léon-Dufour / Lemardelé, Bulletin Dei Verbum, Directives Sources chrétiennes, 1 kilo de culture générale.

Limites connues :
- Leclercq (numérisation de 1907) : texte de la couche OCR d'origine, coquilles, figures non reprises, titres de sections approximatifs.
- Wiley, Cocagnac : couche OCR d'origine, quelques coquilles ; Cocagnac découpé par ses titres courants.
- Enns : traduction automatique d'origine ; les tableaux sont des images en anglais ; débuts de chapitres repérés par les bandeaux de titre.
- Bulletin Dei Verbum : mise en page magazine, quelques passages mêlés.

Non intégrés : fiche de cours Louvain (3 p., descriptif administratif), FP-2020press (illisible), doublon Focant.

## Lot 3 (hors dossier Drive, sources libres vérifiées)

- Démonologie : « Les stratégies spirituelles » et Catéchèse : « Les fondements de la foi » (Harvestime, PDF de globalchristians.org/french ; diffusion gratuite autorisée, vente interdite ; traduction française d'origine parfois maladroite, non corrigée).
- Parénèse : « La vie chrétienne pratique » (Shepherds Global Classroom ; reproduction numérique gratuite autorisée sans modification du contenu).
- Chronologie : article « Chronologie biblique » d'E. Mangenot (Dictionnaire de la Bible de Vigouroux, domaine public, texte Wikisource) et Sociologie : E. Stapfer, « La Palestine au temps de Jésus-Christ » (1885, domaine public, transcription mediterranee-antique.fr), produits par `import-web.py` ; tableaux en lignes `| a | b |` rendues par `RichLesson`.
- Les PDF se placent dans `<work>/pdf/<file_id>.pdf` (le `file_id` de ces configs est un nom libre, pas un identifiant Drive).
- Écartés : éditions ThéoTeX (licence interdisant la rediffusion), numérisation Google de Stapfer (reconnaissance de texte trop fautive).

Disciplines encore sans cours : syntaxe et pragmatique. Décision du propriétaire (19 décembre 2026) : attendre un cours clairement libre et rédigé en français ; ne pas reprendre le précis de syntaxe d'É. Lounès (sans autorisation écrite) ni traduire un article anglais.
