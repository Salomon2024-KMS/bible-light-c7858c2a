-- Cours « Comprendre la Bible » : catégorie course, visibles uniquement dans les disciplines.

insert into public.manual_books (id, title, author, category, description, published, sort) values ('836db8f5-c2c2-5661-892d-8a39cfe16381', $bl$Présentation géographique et archéologique du Nouveau Testament$bl$, $bl$EBIOR (2010)$bl$, 'course', null, true, 1310)
  on conflict (id) do update set title = excluded.title, author = excluded.author, category = excluded.category, description = excluded.description, published = excluded.published, sort = excluded.sort;
delete from public.manual_chapters where book_id = '836db8f5-c2c2-5661-892d-8a39cfe16381';
insert into public.manual_chapters (id, book_id, number, title, content) values ('836db8f5-c2c2-5661-892d-8a39cfe16381:1', '836db8f5-c2c2-5661-892d-8a39cfe16381', 1, $bl$AVANT-PROPOS GÉOGRAPHIQUE ET ARCHEOLOGIQUE DU NOUVEAU TESTAMENT$bl$, $bl$Jésus-Christ, deux termes si souvent réunis que leur signification propre s’estompe le plus souvent :

1. Jésus, « Dieu sauve », un nom porté par de nombreux juifs en Judée à l’époque romaine (notion historique)

2. Christ, « celui qui a reçu l’onction », soit le Messie, titre donné à l’Envoyé de Dieu qui doit sauver Israël (notion théologique)

Jésus-Christ : ces deux termes réunis expriment la continuité entre le « Jésus de l’histoire » et « le Christ de la foi », continuité affirmée

• par saint Paul qui identifie le Jésus d’avant Pâques au Seigneur ressuscité (1Co 9,14 : « De même aussi le Seigneur a ordonné à ceux qui annoncent l'Évangile de vivre de l'Évangile. « )

• par le concile de Nicée-Constantinople qui, dans la personne du Christ, mêle les affirmations historiques en gras et théologiques en italique

## Nous croyons en un seul Seigneur, Jésus-Christ, le Fils unique de Dieu, né du Père avant tous les siècles, Lumière issue de la Lumière, vrai Dieu issu du vrai Dieu, engendré et non créé, consubstantiel au Père et par qui tout a été fait ; qui pour nous les hommes et pour notre salut, est descendu des cieux et s'est incarné du Saint-Esprit et de la vierge Marie et s'est fait homme. Il a été crucifié pour nous sous Ponce-Pilate, il a souffert et il a été mis au tombeau ; il est ressuscité des morts le troisième jour, conformément aux Écritures; il est monté au Ciel où il siège à la droite du Père. De là, il reviendra dans la gloire pour juger les vivants et les morts, et son règne n'aura pas de fin.

• par la tradition bimillénaire de l’Église (Jean-Paul II, Tertio millenio adveniente, « …les écrits du Nouveau Testament qui, tout en étant des documents de croyants, n’en sont pas moins dignes de foi dans tout ce qu’ils rapportent, même comme témoignages historiques »).

Or, depuis plus d’un siècle, l’exégèse classique tend à dissocier le Jésus de l’histoire, qui n’est rien ou presque rien, du Christ de la foi, considéré comme une pure construction ultérieure de croyants traités comme des rêveurs.

Cependant le commencement de la foi chrétienne réside dans le Jésus historique, dans sa naissance, sa prédication, ses miracles, sa conscience filiale et messianique, sa mort sur la Croix et sa Résurrection. Aussi la connaissance du milieu géographique, historique, chronologique, religieux, économique, social et linguistique où a vécu Jésus doit précéder l’étude littéraire des livres du Nouveau Testament et la recherche de leur signification théologique. Cette étude du milieu doit constituer la base objective qui servira de tremplin aux interprétations postérieures et permettra de vérifier si les indications fournies par les textes sont bien des créations ultérieures ou de simples affabulations comme on l’affirme souvent.

Existe-t-il, dans des domaines vérifiables, de nombreux anachronismes, inventions et erreurs flagrantes, en particulier dans les Evangiles ? Répondre à cette question permettra de mieux situer la potée des textes et la validité des hypothèses exégétiques.

Cependant, force est de constater que la plupart des bibles et des manuels bibliques négligent ou même ignorent ces considérations, jugées trop communes ou même inutiles pour le salut de chacun.

Les considérations géographiques figurent certainement parmi les plus oubliées de toutes :

• pratiquement aucune bible francophone, à l’exception de la Bible de Thompson, ne comporte d’index géographique

• pratiquement aucune bible francophone, à l’exception de la Bible de Crampon, ne comporte de notices géographiques. C’est malheureusement le cas de la Nouvelle Bible de Segond qui contient pourtant un remarquable glossaire de 85 pages. Un recueil de cartes ne se suffit pas à lui-même, il doit être accompagné d'explications et de schémas complémentaires.

De plus, les cartes proposées diffèrent souvent entre elles, en particulier dans la présentation du statut des villes de la côte philistine, souvent incluses à tort dans la province de Judée. C’est le cas en particulier des cartes présentées par OTTAVIANO, par BROWN, par la TOB dans son édition du Nouveau Testament de 1976 (mais non dans l'édition complète de 1996) et par la BIBLE DE JERUSALEM, dans ses éditions de 1974 et même de 1998 . Ces informations sont pourtant parfaitement connues des historiens de l'antiquité mais certains biblistes vivent en vase clos, sans contact avec les spécialistes des autres disciplines.

De plus, les notes géographiques de la TOB dans son édition du Nouveau Testament présentent, elles aussi, de nombreuses imprécisions de détail et même des erreurs La situation est pire encore dans les manuels bibliques de langue française:

* A.GEORGE et P.GRELOT, Introduction à la Bible, Tome III : Le Nouveau Testament, volume 1 : Au seuil de l'ère chrétienne, Desclée, 1976 :

une présentation ridiculement courte du cadre géographique de l'empire romain et aucune présentation de la géographie de la Terre Sainte

* Raymond. E.BROWN, Que sait-on du Nouveau Testament ? , Bayard, 1997 (édition anglaise) et 2000 (édition française)

une présentation géographique de la Terre Sainte en une seule page, une carte incorrecte de la Palestine et de nombreuses notes géographiques en bas de page, souvent hypothétiques, inexactes ou mêmes fausses

* Daniel MARGUERAT, Introduction au Nouveau Testament, Labor et Fides, 2001

Aucune présentation géographique aussi bien de l'empire romain que de la Terre Sainte. Ces informations sont volontairement sacrifiées

En sens opposé, le volume collectif "Le monde où vivait Jésus", paru aux Éditions du Cerf en 1998 présente une des meilleures présentations géographiques de la Terre Sainte qui soit facilement disponible en français.

Signalons également le remarquable Atlas biblique publié par l’Alliance biblique universelle, qui contient une magnifique photo satellite de la Terre Sainte même si la partie réservée au Nouveau testament n’est pas suffisamment développée

C'est pour réparer ces oublis et pour permettre au lecteur de se forger une opinion par lui-même que le site EBIOR propose sur ce thème, sous forme d’un fichier facilement imprimable et téléchargeable :

## 1. un aperçu de la géographie physique de la Terre Sainte 2. un glossaire géographique proprement dit présentant 75 entrées 3. un glossaire topographique de la ville de Jérusalem présentant 20 entrées 4. un relevé de sites archéologiques$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('836db8f5-c2c2-5661-892d-8a39cfe16381:2', '836db8f5-c2c2-5661-892d-8a39cfe16381', 2, $bl$Géographie physique de la Terre Sainte$bl$, $bl$## SSiittuuaattiioonn

L’expression " Terre Sainte " regroupe l’état d’Israël et les territoires palestiniens , couloir coincé entre l’Afrique et l’Asie, au centre du croissant fertile du moyen orient et des routes qui relient

• d’une part la vallée du Nil en Égypte à l’Euphrate et au Tigre en Mésopotamie ,

• d’autre part l’Asie mineure à la péninsule arabique.

C’est une région peu étendue où les distances sont faibles ; c’est ainsi que l’état d’Israël possède une superficie d’environ 22000 km2 avec une longueur maximale de 470 km depuis la frontière libanaise jusqu’à Eilat sur la mer Rouge, une largeur maximale de 115 km et une largeur minimale de 14 km seulement. Á l’époque du Christ, le pays était plus large, englobant la Cisjordanie actuelle et une petite partie de la Jordanie mais nettement plus court, s’arrêtent à Beersheba, soit à 250 km au nord d’Eilat.

C’est ainsi que ni la vallée de la Arava ni le désert du Néguev ni à fortiori celui du Sinaï n’ont fait partie de la province romaine de Judée.

## LLee rreelliieeff

D’ouest en est, la Terre Sainte est formée de quatre bandes plus ou moins parallèles, orientées nord-sud

## La plaine côtière de la mer méditerranée

Celle-ci commence par la baie d’Acco au nord du mont Carmel et s’élargit vers le sud avec une largeur maximale de 40 kilomètres jusqu’au pays des Philistins. Cette côte sablonneuse, plate et rectiligne, présente quelques ports : Acco, Jaffa, Ascalon, Gaza et surtout Césarée, dont les ruines des gigantesques aménagements artificiels construits par le roi Hérode ont été redécouverts par l’archéologie sous-marine.

## Les montagnes du centre

Elles comprennent, du nord vers le sud :

1. Le mont Carmel (528 m)

2. Les montagnes de Samarie : monts Gelboé (500 m), Ebal (938 m) et Garizim (880 m)

3. La montagne d’Éphraïm, au nord de Jérusalem

4. La montagne de Judée (1000 m), au sud de Jérusalem

Les villes historiques sont situées le long de la ligne des crêtes : Sichem-Naplouse, Béthel, Jérusalem (620-820m), Hébron (1000 m) Au nord, la Galilée peut être découpée en deux régions :

1. La Basse-Galilée avec la riche plaine de Yisréel, la zone agricole la plus riche du pays, dominée par le mont isolé du Tabor (588 m) . Elle relie la mer méditerranée à la vallée du Jourdain et au lac de Tibériade (ou de Galilée), le plus grand lac du pays avec une longueur de 21 km sur une largeur de 8 km, et le plus important réservoir d’eau douce.

2. La Haute-Galilée, formée de roches calcaires tendres, limitée à l’est par la vallée du Jourdain et qui culmine au mont Méron (1208 m)

## Le fossé du Jourdain

▪ Cette vallée de 420 kilomètres de longueur n’est qu’une petite partie de la grande faille géologique (ou rift) qui relie la région des grands lacs africains au mont Taurus en Turquie en passant par la mer Rouge, la vallée de la Araba et la Mer Morte.

Les eaux de cette dernière possèdent le degré de salinité et la densité les plus élevées au monde : elles sont exploitées pour leurs sels depuis la plus haute antiquité.

Cet effondrement, de plusieurs centaines de mètres, est toujours actif à l’heure actuelle, avec un déplacement de 1 à 3 cm par an.

Le Jourdain (Yarden en hébreu, " le descendeur "), formé par la réunion de trois torrents provenant du massif de l’Hermon en Syrie, descend bien en dessous du niveau de la mer par le lac de Tibériade (eau douce à - 210 m, superficie de 164 km2 ) jusqu’à la mer Morte (eau très salée à – 410 m, superficie de 265 km2) où il finit sa course. Sur les 100 kilomètres qui séparent les deux étendues aquatiques, la déclivité est si faible que le fleuve sinue sur plus de 300 kilomètres. Gonflé par les pluies d’hiver, il est la plupart du temps assez étroit et peu profond.

Plus au sud, la vallée aride et très chaude de la Arava remonte jusqu’à la mer Rouge, au golfe d’Eilat (Israël) ou d’Aqaba (Jordanie), dont les eaux sont réputées pour leurs coraux et leur vie sous-marine exotique.

## Le plateau jordanien

▪ Vers l’est, au-delà du Jourdain, s’étend une succession de haut-plateaux, s’élevant entre 800 et 1000 mètres d’altitude. Du nord au sud, le Golan, d’origine volcanique et les anciens royaumes d’Ammon, de Moab et d’Édom, situés actuellement en Jordanie et reliés par l’ancienne route des rois qui existe toujours.

A l’époque du Christ, la province juive de Pérée ne s’étendait que sur Ammon, le reste du plateau jordanien faisant partie du royaume arabe des Nabatéens.

## Figure 1 : Tableau des Altitudes

Les altitudes sont indiquées en mètre, par ordre décroissant, au-dessus (+) et endessous (-) du niveau de la mer.

[[img:/courses/geographie-nouveau-testament/p009_1.webp|NOM RÉGION ALTITUDE (M) Mont Hermon Syrie + 2814 Mont Sinaï Égypte + 2285 Mont Meron Galilée + 1208 Mont Baal Haçor Samarie + 1016 Hébron Ju]]

[[img:/courses/geographie-nouveau-testament/p010_1.webp|Lac Hulé Galilée + 68 Lac de Tibériade Galilée - 212 Jéricho Judée - 270 Mer Morte - 415]]

Remarquons deux changements importants depuis l’antiquité :

• La Mer Morte, dont le niveau a fortement baissé ces dernières années (1,6 m d’évaporation annuelle en plus des retenues imposées par l’industrie et le tourisme), se présente actuellement en deux bassins séparés par une langue de terre (" Lisan ") : la partie nord, de 300 m de profondeur, est reliée à la partie sud (10 m de profondeur) par un canal artificiel. Á l’époque du Christ, la Mer Morte se situait nettement plus haut qu’aujourd’hui et ne formait qu’une seule entité. On l’appelait alors le lac Asphaltique à cause des plaques de bitume que les Romains et les Juifs exploitaient déjà.

• Le lac Hulé, au nord de la Galilée, a été complètement asséché à l’exception d’une petite réserve où vivent des hérons, des pélicans et des canards et où poussent des roseaux et des papyrus. C’était un véritable troisième lac dans l’antiquité, bien que plus petit que les deux autres.

## Figure 2 Coupe du relief d’ouest en est

[[img:/courses/geographie-nouveau-testament/p011_1.webp|]]

## Figure 3 Carte physique

Source : Atlas biblique du voyageur en Terre Sainte, Monde de la Bible, 2007 (Le relief a été volontairement accentué)

[[img:/courses/geographie-nouveau-testament/p011_2.webp|]]

## Figure 4 Tableau kilométrique des distances

[[img:/courses/geographie-nouveau-testament/p012_1.webp|Ash Hé Jéri Jéru Naza Si Tibé Beer Beth- Eilat Gaza Sheva lehem kelon bron cho salem reth chem riade Ashkelon * 66 66 308 80 58 110 71 153 1]]

## LLeess ddoonnnnééeess cclliimmaattiiqquueess

Deux saisons principales : une période d’hiver tempérée et pluvieuse, de novembre à avril, avec un vent soufflant du sud un été sec et chaud, de mai à octobre, avec un vent du nord qui apporte de la fraîcheur.

Les écarts de température peuvent être très marqués au cours d’une même journée et les conditions régionales varient considérablement :

des étés humides et des hivers doux sur la côte, des étés secs et tempérés dans les régions montagneuses, des étés secs et chauds et des hivers agréables dans la vallée du Jourdain, des étés torrides et des conditions semi désertiques dans le désert de Judée, entre Jérusalem et Jéricho, ainsi que dans le Néguev et dans la Arava.

## Figure 5 Tableau des températures moyennes

[[img:/courses/geographie-nouveau-testament/p013_1.webp|VILLE OU JANVIER AVRIL JUILLET OCTOBRE RÉGION Côte 9-18 12-22 21-30 16-29 Jérusalem 6-12 12-21 19-29 16-25 Tibériade 9-18 13-27 23-37 18-32 ]]

## Les précipitations et les zones climatiques

Constatons, d’après la carte hygrométrique et la carte bio-géographique, l’extrême différence entre les régions climatiques : il pleut moitié moins à Beersheba (200 mm) qu’à Jérusalem (550 mm) . Certaines régions sont bien plus arrosées que Paris en France alors que d’autres ne reçoivent que 25 mm d’eau par an, comme la Mer Morte.

On peut distinguer :

• La plaine côtière au climat méditerranéen avec un maximum de 800 mm de précipitations annuelles.

• Les montagnes centrales , elles aussi au climat méditerranéen, avec un maximum de 1000 mm de précipitations annuelles, Hébron par exemple en recevant 800 mm et Jérusalem plus de 550 mm. Ce milieu, recouvert à l’origine de forêts de hêtres, a été fortement dégradé par l’homme depuis la préhistoire.

• Un partie de la dépression du Jourdain et de la Mer Morte, au climat torride, avec un maximum de 100 mm de précipitations annuelles à Jéricho. Il s’agit d’une savane subtropicale, où vivent une faune et une flore en partie de type africain : l’acacia, la gazelle d’Arabie, l’hyène brune et le guêpier d’Orient en sont des exemples.

• Entre ces deux dernières régions, s’étend une zone désertique comme le désert de Judée, de type saharo-arabique.

• Enfin, dans le Néguev, se rencontre la steppe, sablonneuse ou rocailleuse à mesure que l’on s’élève jusqu’à plus de 1000 mètres d’altitude. On y trouve des animaux particuliers comme l’outarde ou le loup. Ajoutons les wali, de profondes gorges taillées par d’anciens cours d’eaux qui, en quelques heures et pour quelques jours à peine, peuvent se transformer en rivières redoutables. S’y trouvent le jujubier aux rameaux épineux, un passereau – le roselin du Sinaï et le bouquetin de Nubie, plus connu sous le nom d’ibex.

## Figure 6 Carte hygrométrique

SOURCE : Atlas géopolitique d'Israël, Autrement, 2008, p.9

[[img:/courses/geographie-nouveau-testament/p015_1.webp|]]

[[img:/courses/geographie-nouveau-testament/p015_2.webp|]]

## Figure 7 Carte bio-géographique

SOURCE : Terre Sainte, Guides Gallimard, p.17

## Couleur vert foncé : zone méditerranéenne Couleur rose : zone de steppe Couleur jaune : zone de désert Couleur vert clair : zone subtropicale

## Figure 8 Données météorologiques sur Jérusalem

[[img:/courses/geographie-nouveau-testament/p016_1.webp|Nombre de Nombre de Nombre de Nombre jour jours Précipitation jours Mois de jours (mm) de gel température > ensoleillés de pluie 32 °C Janvi]]

## CCoonnssiiddéérraattiioonnss ssuupppplléémmeennttaaiirreess

En hiver, la neige est rare à Jérusalem mais pas impossible. La température y est déjà tombée à – 2°C en février et en mars et la température moyenne minimale descend à 6°C.

En comparaison, les chutes de neige ne sont pas exceptionnelles en Galilée et à Nazareth, il gèle en février en moyenne un jour sur six. L’après-midi, la température dépasse rarement 10 °C.

Le mois de mars, encore frais, est le plus arrosé de l’année tandis que les premiers coups de chaleur surviennent en mai (trois jours en moyenne sur le mois), causés par le khamsin, vent chaud et sec provenant du désert d‘Arabie. Á Jérusalem, la température, habituellement de 25°C l’après-midi, peut alors atteindre 35°C.

Á Jérusalem, l’été est très sec - aucune pluie pendant quatre mois consécutifs – mais grâce à l’altitude, les nuits restent fraîches avec des températures en-dessous de 20°C. L’après-midi, la température avoisine les 30°C.

A cette époque, la température est torride dans la vallée du Jourdain et il vaut mieux voyager par les montagnes de Samarie.

Les mois de septembre et d’octobre poursuivent l’été alors que le mois de novembre annonce l’hiver avec une brutale chute de la température et le retour de la pluie. C’est ainsi que la température moyenne maximale à Jérusalem descend de 28°C en septembre à 19°C en novembre lors que la température moyenne minimale descend de 18°C à 12°C.

Sur le lac de Galilée souffle en été un vent d’ouest l’après-midi et le soir, qui apporte un peu de fraîcheur alors qu’en hiver et au printemps, c’est un violent et dangereux vent d’est qui peut provoquer des tempêtes. Les sources chaudes de Tabgha attirent le tilapia, espèce tropicale qui craint le froid, permettant ainsi la pêche à cet endroit en hiver et au printemps.

## Figure 9 Température de l'eau

[[img:/courses/geographie-nouveau-testament/p017_1.webp|Printemps Été Automne Hiver Mer Méditerranée 21 26 22 17 Mer Morte 25 27 22 20]]

## Notes

▪ ▪$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('836db8f5-c2c2-5661-892d-8a39cfe16381:3', '836db8f5-c2c2-5661-892d-8a39cfe16381', 3, $bl$GLOSSAIRE GÉOGRAPHIQUE DU NOUVEAU TESTAMENT (1)$bl$, $bl$## (*) : Lieu dont la localisation est certaine ( ?) : Lieu dont la localisation est incertaine ABILÈNE (*)

Petit territoire au nord de la Palestine, sur le versant est de l’Anti-Liban, plus précisément au nord-ouest de Damas, dont la capitale était Abila depuis 34 avant Jésus-Christ. Gouverné au temps de Jésus par le tétrarque Lysanias (Lc 3 1), il fut plus tard attribué au roi Agrippa II ( Ac 25 13) puis incorporé dans la province romaine de Syrie

## ACHAÏE

Nom de la Grèce depuis la réorganisation de l'empereur Auguste en 27 avant Jésus-Christ. C'est une province sénatoriale (Rm 15,26) dirigée par un proconsul, ancien prêteur. Un d'entre eux est GALLION, le frère de l'écrivain Sénèque, cité à la fois en Ac 18,12 et sur une inscription découverte à Delphes, qui permet de dater sa charge de 51 à 52 après Jésus-Christ. Les villes les plus importantes étaient Corinthe, la capitale administrative et commerciale ainsi qu'Athènes qui restait un centre intellectuel important et prestigieux.

## ANTIOCHE

(1) Capitale de la province romaine de Syrie souvent citée dans les Actes des Apôtres ( 6,5 ; 11,19 à 22; 13,1 ; 14,21 ; 15,22 ; 15,30; 18,22) ainsi qu'en 2 Tm 3,11. Siège du légat impérial ancien consul, comme Quirinus, ce grand centre commercial et culturel, situé à 500 kilomètres au nord de Jérusalem, constituait par sa population la troisième ville de l'empire après Rome et Alexandrie. Des populations très diverses, syriennes, juives, grecques et romaines s'y côtoyaient. C'est à Antioche que fut fondée la première communauté mixte, composée de juifs et de païens et c'est dans cette ville que les disciples de Jésus, appelés jusqu'alors nazaréens, furent désignés sous le nom de chrétiens, sans doute par les païens (Ac 11,26). Des émeutes anti-juives très violentes s'y produisirent en 39-40 et 67 après Jésus-Christ.

(2) Ancienne colonie de vétérans (militaires en retraite) romains, située en Pisidie, région au centre de l'Asie mineure actuelle et rattachée à la province romaine de Galatie. Elle fut évangélisée par Paul et Barnabé (Ac 13,14 et 14,21).

## ARIMATHÉE (*)

Ou Arimathie. Petite localité de Judée située à environ 35 km au nord-ouest de Jérusalem. Lieu d'origine d'un certain Joseph, qui ensevelit Jésus (Mt 27,57).

## ARABIE

Nom donné dans l'antiquité à toute la région située entre la mer Rouge et l'Euphrate, de nature semi désertique mais comportant également des oasis et des routes commerciales. Elle est habitée depuis le IIIème voire le Vème siècle avant Jésus-Christ par les Nabatéens, peuple arabe utilisant la langue et l'alphabet araméen, avec quelques variantes, comme moyen de communication. Leur territoire, devenu vassal de Rome, s'étend depuis Damas vers le Nord, jusqu'à Leukè Komè et Hégra vers le sud dans le Hedjaj, et jusqu'au Nefoud vers l'ouest dans l'actuelle Arabie Saoudite. Leur capitale, Petra, à 180 kilomètres seulement au sud de Jérusalem, est en partie creusée dans le roc. Lors de son apogée sous les règnes d'OBODAS III( ~30 - ~9 ) et ARETAS IV (~9-40), elle atteignit de 20 à 40 000 habitants. De Petra, les routes commerciales continuaient vers Gaza sur la côte et vers Damas au nord. Maître du commerce des produits de luxe provenant d'Orient (épices de l'Inde, soie de Chine, perles de la mer rouge, encens du royaume de Saba au Yémen), les rois nabatéens entrèrent souvent en conflit avec les rois juifs, en particulier OBODAS I contre ALEXANDRE JAMNÉE en ~93-~90 et MALICHOS I contre HÉRODE LE GRAND en ~32. Les Arabes et leurs pays sont cités en Ac 2,11 et en Ga 1,17 ainsi que leur roi ARETAS IV, beau-père d'Hérode le Grand en 2 Co 11,32.

## ATHÈNES

A l'époque romaine, Athènes, sans être la capitale de la Grèce, restait un grand centre culturel, célèbre par ses écoles philosophiques: stoïcisme, épicurisme, platonisme et aristotélisme. Les gens riches, y compris de jeunes romains y venaient parfaire leurs études. Autour de la célèbre colline de l'Acropole où se dressait le Parthénon, temple du Vème siècle avant Jésus-Christ, s'étendaient vers le nord l'agora ou place du marché, où les gens se promenaient et discutaient (Ac 17,17) et vers le nord-ouest, la colline de Mars-Arès ou Aréopage où se réunissaient le conseil et tribunal du même nom. C'est devant cette assemblée (Ac 17,22) que Paul parla du "dieu inconnu", créateur du monde et Père de tous les hommes. Les fouilles modernes ont mis à jour l'agora et les trente-cinq marches en pierre, taillées dans le roc, qui conduisaient à la colline de l'Aréopage.

## ASIE

Ou Ionie. Nom de la province sénatoriale du même nom (Ac 20,16), créée en 133 avant Jésus-Christ et dirigée par un proconsul, ancien consul de haut rang.

[[img:/courses/geographie-nouveau-testament/p021_1.webp|en 133 avant Jésus-Christ et]]

Son territoire, à l'ouest et au sud-ouest de l'Asie mineure actuelle, se constituait de l'Ionie, de la Troade, de la Mysie, de la Lydie, de la Carie et de la Phrygie. Il était fort urbanisé et comprenait une centaine de villes. Sept d'entre elles sont mentionnées dans l'Apocalypse :

## Figure 10 Carte de l'Asie mineure

1. Éphèse, la capitale (Ap 1,11);

2. Smyrne (Ap 2,8);

3. Pergame (Ap 2,12);

4. Thyatire (Ap 2,18);

5. Sardes (Ap 3,1);

6. Philadelphie (Ap 3,7);

7. et Laodicée (Ap 3,4).

## AURANITIDE

[[img:/courses/geographie-nouveau-testament/p021_2.webp|re 11 Carte des régions du N]]

Région appartenant au tétrarque Philippe, actuellement appelée Hauran et constituant une région volcanique fort fertile et peuplée dans le sud-est de la Syrie actuelle, en dessous de la Trachonitide. Sa ville la plus importante, Bostra, deviendra au IIème siècle la capitale de la province romaine d’Arabie.

## Figure 11 Carte des régions du Nord- Est BATANÉE

Région au sud-est du lac de Galilée appartenant au tétrarque Philippe, actuellement appelée Ard-el-Bathanyeh et où subsistent intacts de nombreuses cités inhabitées aux murs massifs et impressionnants. Sa frontière sud est formée par le torrent du Yarmuk et elle se situe sur la route des pèlerins qui se rendent à Jérusalem en venant de Babylone. Deux endroits sont à signaler : la ville de Béthanie et le village de Kochaba (« le village de l’étoile »), où vivait, selon JULES l’Africain (vers 200 après Jésus-Christ), un clan davidique de retour d’exil de Babylone, appelé les Nazoréens. La Batanée était donc habitée par des juifs babyloniens, excellents soldats (cf. Lc 3,14 : les militaires venus se faire baptiser) ce qui justifie l’expression « Judée au-delà du Jourdain « de Mt 19,1 et Mc 10,1 au sens de « pays des juifs ». Á l’époque de Jésus, le chef de cette région, le prince YAKIMOS, vivait en bonne relation avec le tétrarque Philippe (Josèphe, Antiquités juives, 17,23-31).

## BÉTHANIE

(1) (*) village de Judée, situé au-delà du mont des Oliviers en bordure de la route de Jéricho, à l'est de Jérusalem (Mc 11,1) et à une distance de 15 stades (Jn 11,18) soit environ deux ou trois kilomètres. Au cours d'un repas que Jésus y prenait dans la maison de Simon le lépreux, une femme versa sur lui un flacon de parfum précieux (Mt 26,6). L'Évangile selon Jean (12,1) rapporte qu'à Béthanie habitaient trois frère et sœurs amis de Jésus: Lazare, Marthe et Marie (ne pas confondre Marie de Béthanie avec les autres Marie). Le nom arabe actuel (El- Azarieth) et le tombeau dit de Lazare mentionné au moins depuis Origène (185 – 254) mais situé sans preuve rappellent encore aujourd’hui que c’est dans cette ville que Jésus ressuscita Lazare (Jn 11,1-44) et qu’il y rencontra les deux sœurs. Cette tombe dite de Lazare, creusée dans le roc et situés sous une église, devait avoir à l’origine une porte au niveau du sol. Aujourd’hui celle-ci est fermée et c’est par un escalier de vingt-deux marches qu’on y accède.

C’est là également que Jésus passa la nuit (Mc 11,11) avant son entrée triomphale à Jérusalem et c’est dans ses environs également qu’eut lieu l’Ascension (Lc 24,50)

(2) (?) Ville de Batanée, plutôt que de Pérée, au-delà du Jourdain où Jean le Baptiste exerçait son ministère (Jn 1,38), sans doute au bord du torrent du Karit, à identifier avec le Yarmuk. C’est la localisation retenue par EGERIE lors de son pèlerinage en 384 après Jésus-Christ et par des interprétations récentes. Son autre nom d’Ecbatane signifie qu’un clan juif, revenu de Babylone et de Perse pour pacifier la Batanée à la demande d’Hérode le Grand, y habitait.

## BETHLÉEM (*) N°76 sur la carte de la Judée

[[img:/courses/geographie-nouveau-testament/p023_1.webp|]]

## Figure 12 Plan de l'église de la Nativité

Littéralement " la maison du pain ". Petit village de Judée situé à environ dix kilomètres au sud de Jérusalem, sur la route d’Hébron qui est célèbre comme patrie de David (1S 16,4) qui y naquit, y passa son enfance et y reçut l'onction royale des mains du prophète Samuel , comme lieu de la mort de Rachel en donnant naissance à son fils Benjamin, comme lieu de rencontre entre Ruth et Booz (Rt 2,4) et comme lieu de naissance du Messie annoncé par le prophète Michée (5,1). Mais c'est surtout le lieu de la naissance du Christ (Lc 2,4), dans une grotte déjà citée par Justin, martyr en 165, plutôt que dans l'étable de la tradition occidentale. C’est sur celle-ci, recouverte d'un bois sacré par l'empereur Hadrien en 135 après Jésus-Christ que l’empereur Constantin en 328-330 fit construire la basilique de la Nativité.

Celle-ci fut incendiée en 529 et rebâtie par Justinien (527-565) sous la forme qui existe toujours actuellement.

L’aspect extérieur est celui d’une forteresse dont l’entrée, plusieurs fois rétrécie jusqu’à 1,2 mètre de hauteur, oblige tout homme à se courber pour y pénétrer (« Porte dite de l’Humilité ») . En forme de croix de 60 m de long sur 30 m de large, la basilique est divisée en cinq nefs par quatre rangées de colonnes et des mosaïques du IV ème siècle sont visibles sous le pavement actuel. A l‘extrémité orientale du chœur se trouve un escalier qui conduit jusqu’à la grotte de la Nativité (en orange sur le dessin), à six mètres sous le niveau du sol de l’église, transformée en une chapelle de douze mètres sur trois environ. Une étoile d'argent à quatorze branches et une inscription latine y rappellent l’Incarnation du Christ (Lc 2,7). (Hic de Maria Virgine Iesus Christus natus est - Jésus Christ naquit ici de la Vierge Marie).

En contrebas, une petite chapelle contient une sorte de mangeoire qui serait l’endroit où Marie déposa son fils.

A un kilomètre de Bethléem, à Beith Sahour ("le village des pasteurs") ont été construites une église franciscaine et une église grecque orthodoxe qui commémorent l'Annonciation aux bergers (Lc 2,8-14) N°78 SUR LA CARTE

## DE LA JUDÉE BETHPHAGÉ (*)

Hameau de Judée, situé à proximité de Jérusalem, entre le mont des Oliviers (Mc 11,1) et Béthanie. Jésus y envoya chercher un ânon pour son entrée à Jérusalem (Mt 21,1).

## BETHSAÏDA (*)

Littéralement " le lieu de la pêche ". Village de la Gaulanitide situé dans une plaine de trois kilomètres de long au bord du lac de Galilée, sur la rive nord, à deux kilomètres environ à l’est du point où le Jourdain pénètre dans le lac. En l’honneur de Julie, la fille de l’empereur Auguste, le tétrarque Philippe la transforma en une cité du nom de Julias. (JOSEPHE, Antiquités juives,18,28).

Jésus y guérit un aveugle (Mc 8,22) et accomplit dans ses environs la seconde multiplication des pains (Lc 9,10), peut-être sur la colline de Tell Hadar, à trois kilomètres au nord de Kursi.

C’est aussi le lieu de naissance des premiers disciples : André, Pierre et Philippe. Avec Corozaïn et Capharnaüm (Mt 11,23), ce village est l’objet de sévères reproches de la part de Jésus (Mt 11,21).

## CANA (?)

Petit village de Galilée à la localisation discutée : Khirbet Qana, monticule situé à 14 kilomètres au nord de Nazareth ou plus habituellement le village de Kafr Cana sur la route qui mène de Nazareth, à sept kilomètres au nord-est vers Tibériade à l’est. C’est là qu’eut lieu le premier miracle et signe de Jésus lors d’un mariage décrit en Jn 2,1-12 ainsi que la guérison du fils du fonctionnaire royal qui était malade à Capharnaüm (Jn 1,45-49). Cana est également le lieu de naissance de l'apôtre Nathanaël qui doutait que le Messie puisse venir de Nazareth.

## CAPHARNAÜM (*)

Nom d'un ville de Galilée, situé à quatre kilomètres à l’ouest de l'embouchure du Jourdain dans le lac de Galilée et à 145 kilomètres au nord de Jérusalem, à la population estimée à 1000 ou 1500 habitants. Quand Jésus quitta Nazareth, il choisit ce lieu où Pierre avait sa maison (Mc 2,3 - Mt 8,14) comme lieu de résidence pendant près de deux ans. Jésus s’y sentait si bien que les évangiles en parlent comme si c’était sa propre maison ("sa ville" en Mt 9,1) .

C’est là également que Jésus enseigna dans la synagogue (Mc 1,21), qu’il guérit un lépreux (Mt 8,2-4) et la belle-mère de Pierre (Mt 8,14-15), qu’il rendit aux siens un possédé muet (Mt 9,32-34), qu’il arracha à la mort la petite fille de Jaïre, un des chefs de la synagogue, qu’il guérit la femme souffrant d’hémorragies (Mt 9,20-22) ainsi que deux aveugles (Mt 9,27-31), un homme à la main desséchée (Mt 12,9) et le paralytique qui se remit à marcher (Mt 9,2). Le centurion qui demanda à Jésus de guérir son serviteur y habitait également (Lc 7,1) Un bureau de douane où se tenait le futur apôtre Matthieu (9,9) se trouvait également dans ce lieu de passage fréquenté. Et pourtant, avec Béthsaïda et Corozaïn, cette ville est l’objet de sévères reproches de la part de Jésus (Mt 11,21) pour leur incrédulité : il n’en reste aujourd’hui qu’un champ de ruines.

Les fouilles ont permis de dégager une synagogue, une des mieux conservées de Galilée. Bâtie au IIIème siècle, elle forme un vaste quadrilatère de 24 x 16 mètres, de style gréco-romain et orienté vers Jérusalem. Elle se trouve sans doute sur le site de celle qui existait au temps de Jésus (Lc 4,33) et qui est reste visible grâce à son soubassement en basalte noir. Elle aurait été bâtie par ce même centurion (Lc 7,5). A cent mètres de là une structure du Ier siècle fut identifiée à la maison de Pierre depuis les fouilles de 1968. Agrandie et entourée d’une enceinte sacrée au IVème siècle, celle-ci fut transformée en une basilique byzantine octogonale aux nombreux graffiti en plusieurs langues : grec, syriaque, araméen. Une basilique ultramoderne recouvre tous ces vestiges sans les cacher.

Des fouilles récentes ont également découvert l’existence d’une garnison de mercenaires païens, des Phrygiens et des gaulois et non des Romains, dirigés par un commandant au service d’Hérode Antipas. Ils habitaient un quartier en-dehors de la ville, équipé de bains romains typiques et étaient donc impurs aux yeux des juifs. Ceci explique la demande du centurion en Lc 7,6-7 : il ne veut pas que Jésus se souille à son contact. Son rôle était de protéger les publicains chargés de la perception des taxe ainsi que l’important centre de communication qu’était Capharnaüm sur la Via Maris.

## CÉSARÉE

(1) Nom d'une immense cité portuaire (une centaine d'hectares) construite au bord de la Méditerranée par le roi Hérode le Grand entre 22 et 10 avant Jésus- Christ, à 90 kilomètres au nord-ouest de Jérusalem. Elle est également appelée Césarée Maritime.

Hérode transforma un ancien site peu développé, la Tour de Straton, pour en faire le plus grand complexe portuaire de son royaume et même de toute la région, grâce à de gigantesques infrastructures artificielles en pleine mer. Hérode y fit bâtir un hippodrome, un théâtre, un amphithéâtre, un palais et un temple d'Auguste et de Rome destiné au culte impérial. Plus tard, la ville devint une colonie romaine, situation rare en Orient, la capitale administrative de la province de Judée au sens administratif (sauf sous le règne d'Agrippa I entre 41 et 44) et la résidence habituelle du procurateur romain – on a retrouvé en 1961 dans le théâtre de Césarée une inscription au nom de Ponce-Pilate, préfet de Judée. Sa population fort mélangée comptait un plus grand nombre de païens que de juifs. De nombreux conflits éclatèrent entre les deux groupes, en particulier sous le procurateur Felix. En 61 après, Jésus-Christ, l'empereur Néron priva les juifs de leurs droits et en 66 après Jésus-Christ, ceux-ci furent massacrés par les nonjuifs, 20000 selon JOSÈPHE, Guerre des Juifs,2,457). Ce fut le début de la grande insurrection. Antioche est citée lors de l’épisode du centurion Corneille, païen craignant Dieu qui rencontra Pierre (Ac 10,1) et comme point de débarquement de Paul (Ac 18,22). Les vestiges de l'aqueduc romain y sont encore visibles

## aujourd'hui. N°25 SUR LA CARTE DE LA GALILEE

(2) (*) Une autre ville, située à 46 km à l'est de Tyr au pied du Mont Hermon, le plus haut sommet de toute la région (2780 m) et à plus de 520 mètres au-dessus du lac de Tibériade, dans un site très fertile près de la source orientale du Jourdain.Elle est également appelée Césarée de Philippe.

Hérode le Grand y fit construire vers 20 avant Jésus-Christ un temple en l'honneur d'Auguste comme à Césarée Maritime et à Samarie-Sebasté. Ce fut également la capitale de son fils, le tétrarque Philippe qui l’agrandit vers 3-2 avant Jésus-Christ et la rebaptisa en l’honneur du même empereur César Auguste. C’est dans ses environs que Pierre professa sa foi (Mc 8,27 ; Mt 16,16) à la demande de Jésus. qui lui adressa ensuite la fameuse injonction "Tu es Pierre et sur cette Pierre , je bâtirai mon église." (Mt 16,18).

Cette cité s’appelle aujourd’hui Banyas, nom arabe de la ville hellénistique de Paneas qui tire son nom d'une grotte dédiée à Pan, le dieu grec de la nature, où se trouvaient les sources du Jourdain. Par la suite, le nom ancien de Paeneas remplaça celui de Philippe et la population non juive continua d'y être majoritaire.

L’historien de l’Église, EUSEBE de Césarée (265-340) rapporte dans son Histoire Ecclésiastique,7,18 qu’il a vu dans cette ville la maison et la statue de la femme souffrant d’hémorragies qui avait été guérie par Jésus (Mc 5,24-27). Aux yeux des juifs, elle devait doublement être impure, comme païenne et pour ses pertes de sang.

## CHYPRE

Ile de la mer Méditerranée, qui apparaît en Ac 4,36 ; 11,19-20 ; 13, 4 (lieu de la première mission de Paul) ; 15,39 ; 21,3 (troisième mission de Paul) et 27,4. Cette province sénatoriale romaine dirigée par un proconsul comportait deux cités importantes, Salamine, port en relation avec la Syrie (Ac 13,4) et Papphos (Ac 13,6), où siégeait le gouverneur. L'île présentait des liens étroits avec la dynastie hérodienne. Grâce à la faveur de l'empereur Auguste, Hérode le Grand reçut une partie des revenus des mines de cuivre de Chypre. L’importante colonie juive de Chypre dont est issu Barnabé (Ac 4,36) subit sous Trajan le même sort que celle de Cyrène.

## CILICIE

Région du sud-est de l'Asie mineure, bordée à l'ouest par la Pamphylie et la Pisidie, au nord par la Lycaonie et à l'est par la Syrie. Paul était originaire de Tarse (Ac 9,11), capitale de la Cilicie, ville importante et célèbre (Ac 21,39) par son activité intellectuelle

## COROZAÏN (*)

Ou Chorozaïn. Petite village de Capharnaüm. Une plus petite synagogue y a été découverte ainsi qu’une chaise d’honneur en pierre, au dossier surélevé, qui doit correspondre à la chaire de Moïse citée en Mt 23,2. Avec Béthsaïda et Capharnaüm (Mt 11,23), il est l’objet de sévères reproches de la part de Jésus (Mt 11,21).

## CORINTHE

Citée en Ac 18,1 ; 1Co 1,2; 2Co 1,23 et 2Tm 4,20, la capitale de l'Achaïe est située sur l'isthme de 6,5 kilomètres de long qui relie le Péloponnèse au reste de la Grèce. Ses deux ports, Cenchrées à l'est et Lechée à l'ouest en font le plus grand centre commercial grec. Paul arriva à Corinthe en l'an 52 sous le proconsulat de GALLION et y demeura environ un an et demi, fondant une communauté chrétienne à laquelle il adressa plus tard deux lettres célèbres. Les fouilles de la fin du XIXème siècle ont mis à jour l'agora ou place du marché, l'estrade du tribunal ou Paul a comparu sans doute devant GALLION ainsi que deux inscriptions, l'une mentionnant sur un linteau de porte "la synagogue des hébreux" (Ac 18,17), l'autre un certain ÉRASTE qui est peut-être le trésorier cité en Rm 16,23.

## CYRÈNE (*)

Cette ville d'Afrique du Nord, située à l'ouest du delta du Nil en Lybie (Ac 2,10), est la capitale de la province romaine sénatoriale de Cyrénaïque. Elle comptait depuis le IIIème siècle avant Jésus-Christ une communauté juive importante et influente. Les Juifs cyrénéens avaient une synagogue à Jérusalem (Ac 6,9). Cyrène était également la localité d'origine d'un certain Simon, qui fut réquisitionné (Mc 15,21) pour aider Jésus à porter sa croix. Outre Simon, des juifs de Cyrène habitaient à Jérusalem (Ac 2,10 ; 6,9) et à Antioche ( Ac 11,20 ; 13,1).

Deux insurrections juives anti-romaines se produisirent à Cyrène en 70 et en 115-117 après Jésus-Christ.

## DAMAS

Parfois considérée comme la plus vieille ville du monde habitée sans interruption, Damas, située dans une immense oasis à 700 mètres au-dessus du niveau de la mer, fut la capitale de la Syrie avant la fondation d'Antioche par les rois grecs séleucides au III ème siècle avant Jésus-Christ.

A la période romaine elle fut parfois englobée dans la Décapole et même contrôlée temporairement par ARETAS III (~84 - ~62) , le roi nabatéen. Son successeur ARETAS IV, sans l'occuper nécessairement, y tenait un rôle important à l'époque de Paul ( 2Co 11,32) puisqu'il voulut s'emparer de lui.

La ville est également citée lors de la conversion de l’apôtre des gentils en Ac 9,2-3; 9,22; 26,12 ainsi qu'en Ga 1,17. Au cœur de la vieille ville subsiste encore aujourd'hui la Rue Droite citée en Ac 9,11 même si elle est plus étroite actuellement et située plus haut que dans l'antiquité. On y voit, à cinq mètres de profondeur, une chapelle qui pourrait être la maison d'ANANIAS qui accueillit Paul lors de sa cécité temporaire. (Ac 9,10) Au début de la grande révolte, plus de dix mille juifs de Damas furent massacrés par la population non-juive. (Flavius JOSEPHE, Guerre des Juifs,2, 561).

## DÉCAPOLE (*)

[[img:/courses/geographie-nouveau-testament/p029_1.webp|]]

District ne faisant pas partie de la Palestine et comprenant traditionnellement dix villes (en grec "deka polis"), situées principalement à l'est du Jourdain : du nord au sud, Hippos, Gadara (Mt 8,28), Scythopolis (par exception à l’ouest du Jourdain), Pella, Gerasa (Mc 5,1), Philadelphie, l’actuelle Aman, capitale de la Jordanie ainsi que d’autres villes au nord-est moins connues en lettres capitales sur la carte ci-contre: Canatha, Dion et Raphana. Damas y est parfois incluse. Le nombre exact, l'identification et l'étendue de ces cités restent incertains.

## Figure 13 Carte des villes de la Décapole

"Près de la Judée, du côté de la Syrie, est la Décapole, ainsi nommée du nombre de ses villes, sur lequel tous les auteurs ne sont pas d'accord " (PLINE l'Ancien) . La ligue disparut après la création de la province d'Arabie par l'empereur Trajan, au cours du IIème siècle après Jésus-Christ.

La Décapole était habitée principalement par des Grecs et avait reçu, lors de la conquête romaine, certains privilèges comme de ne pas être une province mais une ligue de cités autonomes sous le contrôle du gouverneur de Syrie. Bien que principalement habitée par des païens, Jésus s’y rendit car il y était connu (Mt 4,25) et y guérit un sourd-muet (Mc 7,31).

## EIN KAREM N°54 sur la carte de la Judée

Une tradition remontant au Vème siècle et qui reste la plus plausible (Yatta, à 12 km d’Hébron est une autre localisation possible) identifie ce petit village à l’ouest de Jérusalem comme le lieu de la Visitation (Lc 1,39-40) et comme le village natal de Jean le Baptiste. En effet, son père Zacharie servait au Temple et sa demeure devait en être proche. Deux églises y ont été construites :

L’église de la Visitation, sur une colline tout proche du village et sur un ancien sanctuaire du Vème siècle où Élisabeth aurait choisi de vivre jusqu’à la naissance de son fils. On y commémore la visite de Marie, sa cousine, et sur un des murs, s’inscrit la célèbre bénédiction du Magnificat en plus de quarante langues L’église de Saint Jean-Baptiste, au centre du village, sur une grotte sacrée reconnue habituellement comme le lieu de naissance de Saint Jean-Baptiste et la maison d’été de Zacharie et de sa femme Élisabeth (Lc 1,5-13). C’est le plus ancien témoignage de son culte puisque cette église est bâtie sur un ancien sanctuaire du IVème siècle.

## EMMAÜS (?) N°50 sur la carte de la Judée

Village de Judée où deux pèlerins, dont l'un se nommait Cleophas, cheminèrent avec le Christ sans le reconnaître (Lc 24,13-35). Découragés après la crucifixion, ce n'est qu'après son départ qu'ils comprirent son identité.

Cet endroit est souvent identifié depuis Origène (185-254) et Jérôme (347- 420) avec le site d’Amwas, situé à trente kilomètres à l’ouest de Jérusalem sur la route qui conduit à la plaine côtière ce qui correspond aux 160 stades mentionnés dans certains manuscrits de Lc 24,13. Comme la majorité des manuscrits mentionne seulement 60 stades soit 11 kilomètres, d’autres localisations ont été proposées comme celle d’El-Kubeileh au bord d’une route romaine et au nordouest de Jérusalem.

## EPHÈSE

Ancienne colonie grecque refondée plus au sud par Lysimaque, l’un des généraux d’Alexandre, pour y creuser un nouveau port et éviter l’envasement. Capitale de la province sénatoriale d’Asie dirigée par proconsul ancien consul, Éphèse était à la fois une métropole fort peuplée à la population estimée à 200 000 habitants, une cité maritime au carrefour des voies de communication entre l’Occident et l’Orient, un centre de culture grecque fort célèbre (le philosophe Héraclite y vit le jour et Apollonios de Tyane y mourut à la fin du premier siècle) et un important centre cultuel avec son temple d’Artémis, déesse de la chasse et de la fécondité, Diane pour les Romains.

Celui-ci, détruit par un incendie criminel la nuit de la naissance d’Alexandre le Grand en 356 avant Jésus-Christ, fut reconstruit à environ un kilomètre et demi au nord-est de la ville sur une grande plate-forme de 127 mètres sur 71 mètres avec une dimension intérieure de 104 mètres de long sur 50 de large. Avec ses 127 colonnes ioniennes de 18 mètres de haut, il était réputé comme l’une des sept merveilles du monde (Ac 19,23 et 34). On y gardait une statue de la déesse prétendue tombée du ciel (Ac 19,35), la tête entourée d’une sorte de panier et au torse orné de plusieurs rangées de mamelles. Des Asiarques, magistrats et prêtres annuels qui présidaient les jeux sacrés célébrés en commun à Éphèse par les villes grecques d'Asie, sont cités en Ac 19,31 et le commerce de la ville s’appuyait entre autre sur les orfèvres fabricant des petites répliques en argent du temple et de la statue de la déesse. Ce sont eux, dirigés par un certain Démétrios qui s’opposèrent à Paul qui travailla dans la ville pendant plus de deux ans (Ac 19,10) et y fonda une solide communauté chrétienne (Ac 19,18-20).

Jésus confia sa mère Marie à Jean l’évangéliste qui l’aurait emmenée à Éphèse où elle aura sans doute passé ses dernières années dans une petite maison située à 8 kilomètres du centre de la ville, sanctuaire vénéré à l’heure actuelle par les chrétiens et par les musulmans.

La ville fut touchée en 17 après Jésus-Christ par un tremblement de terre et son temple, pillé par Néron fut incendié par les Goths en 262 après Jésus-Christ. C’est la métropole antique la mieux conservée aujourd’hui sur une superficie d’environ 400 hectares avec sa célèbre bibliothèque de Celsus, érigée sur deux étages entre 110 et 135 après Jésus-Christ, son gigantesque théâtre pouvant accueillir 24 000 spectateurs, lieu de rencontre des foules où eut lieu le complot monté par Démétrios qui y entraîna Gaius et Aristarque, les compagnons de Paul et auquel mit fin le secrétaire de l’assemblée (Ac 19,35-40) . On y découvre également de nombreuses voies rectilignes dont celle de 800 mètres de long qui conduit du théâtre au port et un temple dédié au culte de l’empereur où se trouvait une statue de Domitien, l’empereur qui bannit Jean sur l’île de Patmos et persécuta les chrétiens à l’époque de l’Apocalypse.

Au premier siècle, Éphèse comptait une importante communauté juive qui y formait une politeuma, une sorte de cité dans la cité, permettant à ses membres de s'intégrer dans le monde gréco-romain sans être citoyen de la cité au sens strict et tout en conservant ses caractéristiques propres, religieuses et culturelles.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('836db8f5-c2c2-5661-892d-8a39cfe16381:4', '836db8f5-c2c2-5661-892d-8a39cfe16381', 4, $bl$GLOSSAIRE GÉOGRAPHIQUE DU NOUVEAU TESTAMENT (2)$bl$, $bl$## GALATIE

Région centrale de l’Asie mineure dont le nom provient d’un peuple celte, les Galates, qui s’y est établi au III ème siècle avant Jésus-Christ. La province romaine de Galatie, constituée en 25 avant Jésus-Christ et dont la capitale est Ancyre (moderne Ankara) englobait également les régions environnantes de Pisidie et de Lycaonie au sud.

Lors de ses voyages missionnaires, Paul séjourna à Antioche de Pisidie (Ac 13,14) ainsi que dans trois villes de Lycaonie :

• à Iconium (Ac 14,1),

• à Lystre (Ac 14,6)

• à Derbé (Ac 14,20) .

Il y prêcha et il y fonda des communautés chrétiennes.

## Figure 14 Carte de la Galilée

Source : Atlas biblique du voyageur en Terre sainte, Prions en Eglise, hors série 2007, p.28

[[img:/courses/geographie-nouveau-testament/p033_1.webp|]]

[[img:/courses/geographie-nouveau-testament/p033_2.webp|Figure 15 Voyages autour du lac de Galilée]]

## Figure 15 Voyages autour du lac de Galilée

Source : Bargil PIXNER o.s.b, Avec Jésus à travers la Galilée d'après le Cinquième Évangile, Corazin, Israël, 1992

## Figure 16 Carte de la Judée

Source : Carte des pèlerins de la Terre Sainte, Ministère du tourisme d'Israël, Jérusalem

[[img:/courses/geographie-nouveau-testament/p034_1.webp|]]

## GALILÉE L'ensemble de la Galilée En hébreu : le " district (des nations) " parce que situé loin de Jérusalem, ouvert sur les nations voisines et parce que les Assyriens au VIIème siècle avant Jésus-Christ y avaient établi beaucoup de colons étrangers. Région septentrionale de la Palestine bordée au nord par les territoires de Tyr et de Sidon et au sud par la Samarie, elle comprend la Basse-Galilée au sud (Nazareth : 500 m, mont Thabor 580 m) et la Haute- Galilée, région montagneuse atteignant les 1050 mètres. Dirigée au temps de la naissance de Jésus par Hérode le Grand, sa population était fort mélangée et le climat agréable avec des précipitations pouvant atteindre près de 1000 millimètres par an, soit autant que dans les Alpes. Jésus y passa sa vie cachée et y commença sa vie publique (Mc 1,14 ; 1,39). Les alentours du lac de Galilée

Si les bourgs de Nazareth (Mc 1,9), de Cana (Jn 2,1) et de Naïn (Lc 7,11) n'avaient aucune importance historique, les localités du lac de Galilée, appelé aussi mer de Galilée ou lac de Génésaret) (Mc 1,16; Jn 6,1 ) étaient actives et prospères : Magdala, Capharnaüm, Génésaret, Bethsaïda, Corozaïn et surtout Tibériade, résidence du tétrarque de Galilée et de Pérée, Hérode-Antipas jusqu’en 39 après Jésus-Christ. Le lac de Galilée se situe à 210 mètres en dessous du niveau de la mer et mesure 20 kilomètres de long sur 12 kilomètres de large. Pendant l’hiver 1986, on a découvert dans le lac un exemplaire unique de barque romaine de pêche qui pourrait avoir été utilisé entre la fin du 1er siècle av. J. C. et la seconde moitié du 1er siècle de notre ère. Ce bateau de quinze mètres de long et de deux à trois mètres de large pouvait transporter une quinzaine de personnes. De Galilée sont originaires tous les apôtres sauf peut-être Judas.

## GALILÉEN

Habitant de la Galilée, parfois avec un sens péjoratif ou méprisant (Lc 22,59).

## GAULANITIDE

Région actuellement appelée Golan constituant les territoires de Philippe le tétrarque les plus à l’ouest. La ville de Gamla (" le chameau ") fut fortifiée par Flavius Josèphe comme un des centres de la révolte juive et fut prise par les Romains en 68 après Jésus-Christ. Césarée de Philippe, l'ancienne Paneas, représente une autre ville importante.

## GÉNÉSARET (*)

Littéralement " le jardin du prince ". Localité située (Mt 14,34 – Mc 6,53) sur la rive nord-ouest du lac de Galilée (souvent appelé lac de Génésaret cf. Lc 5,1), entre Magdala et Capharnaüm, dans une petite plaine très fertile de six kilomètres de long sur trois de large.

## GÉRASA

Actuellement Djerach en Jordanie. Ville de la Décapole située à environ cent kilomètres au nord-est de Jérusalem, et soixante kilomètres au sud-est du lac de Galilée. Une communauté juive y habitait en harmonie avec les autres habitants.

## GÉRASÉNIENS

L’expression pays des Gadaréniens (Mc 5,1) ou des Géraséniens (Lc 8,26) a été comprise de différentes manières, par exemple comme habitant de la ville de Gerasa. Toutefois il pourrait plutôt s’agir de la transcription grecque de l’hébreu « Gerashim », « les expulsés ». En effet, d’après le Talmud de Jérusalem et d’après Origène, cette région de l’Hippène était habitée par des Gergésites, expulsés d’Israël lors de la conquête de Josué (Jg 3,10 : « Dieu expulsera de vous les Gergésites »)

## HÉBRON

Ville de Judée à 40 kilomètres au sud-ouest de Jérusalem, Hébron est surtout connue comme le lieu appelé Makpela, du tombeau des patriarches (Abraham, Isaac, Jacob) et de leurs femmes (Sara, Rebecca et Lea). Autour d'un mausolée surplombant une grotte aménagée en crypte, Hérode le Grand fit construire une magnifique enceinte, du même type que celle du Temple de Jérusalem.

## HÉRODION

Seule forteresse à porter le nom du roi Hérode le Grand qui la fit construire à partir de 37 avant Jésus-Christ, à cinq kilomètres au sud-est de Bethléem et à la limite du désert de Juda. Elle s’inscrit dans un ensemble plus vaste comprenant les palais forteresses de Jéricho, de Massada et de Machéronte ainsi que la forteresse Antonia qui domine le Temple de Jérusalem. L’Hérodion se présente comme une colline naturelle de forme cylindrique, rehaussée et fortifiée par quatre tours, circulaires et semi-circulaires disposées aux quatre points cardinaux. Il comprenait des cours intérieures, des jardins, des thermes et des salles de réception. Selon Flavius Josèphe (Antiquités juives, XVII,10) c’est dans cette forteresse qu’Hérode fut enterré mais sa sépulture n’a été découverte que très récemment, en 2007.

## IDUMÉE (*)

Région située au sud de la Judée dans la direction du désert du Néguev, citée en Mc 3,8 . Le roi Hérode le Grand en était originaire par ses ancêtres et l’avait annexée à son royaume. Son fils Archélaos l’obtint en héritage en même temps que la Samarie et la Judée. L'une des cités principales était Adora, à 8 kilomètres au sud-ouest d'Hébron, à la population majoritairement juive. Précisons que l'ancien Edom s'étendait au sud-est de la Mer morte alors que l'Idumée de même nom, s'étendait au sud-ouest de la Mer Morte

## ISCARIOTE

Surnom donné à Judas. La signification de ce nom d'Iscariote est peut-être celle de l'hébreu " ish qarioth ", qui veut dire "homme de Qarioth", un village de Judée. Dans ce cas, Judas serait le seul apôtre à ne pas être galiléen.

## ISRAËL

Au temps de l'Ancien Testament, nom que porta le royaume du nord après le schisme de 931 avant Jésus-Christ. Il était encore unifié sous David (environ 1010-970) et Salomon (environ 970-931). Le royaume de Juda au sud eut pour capitale Jérusalem, et celui du nord (Israël) eut pour capitale Samarie. Cette ancienne signification politique n’est pas reprise dans le Nouveau Testament où Israël désigne le peuple juif (Mc 12,29 ; 15,32).

## JÉRICHO (*) N°71 sur la carte de la Judée

Ville de Judée, située dans la vallée du Jourdain à 270 mètres en dessous du niveau de la mer, à un endroit très fertile parmi les jardins et les palmeraies. Jéricho fut reconstruite près d'une ancienne cité du même nom par Hérode le Grand qui s’y fit bâtir un magnifique palais pour en faire sa capitale hivernale. Elle était reliée à Jérusalem par une route de 25 kilomètres à travers le désert de Judée et de près de mille mètres de dénivellation (d’où l’expression " descendre de Jérusalem à Jéricho " en Lc 10,30) ce qui pouvait mettre les voyageurs à la merci de brigands. Jésus y guérit un aveugle (Mt 20,30 ; Lc 18,35). Un poste de douane dont le responsable au temps de Jésus s’appelait Zachée (Lc 19,1) s’était établi dans cette ville célèbre par son baume et ses fruits tropicaux au trafic commercial considérable, la plus importante cité de Judée après Jérusalem.

## JOPPÉ

En hébreu Yafo. Nom biblique qui signifie " la belle " de l’actuelle ville de Jaffa, sur le littoral d’Israël. Utilisée par SALOMON comme port de transport pour les cèdres du Liban servant à la construction du Temple (2Ch 2,6), Joppé fut conquise lors de la révolte de Maccabées et détruite lors de la grande révolte juive par Vespasien qui y installa une garnison romaine. C’est dans cette ville qu’eut lieu la résurrection de la veuve nommée Tabitha (Ac 9,36-42) et c’est là que saint Pierre reçut la vision de Dieu lui demandant de ne pas distinguer entre aliment pur et impur, et par conséquent entre juifs et païens (Ac 10,10-16)

## JOURDAIN (*)

Fleuve de Palestine (" Le Descendeur") qui coule du nord au sud dans la plus profonde dépression terrestre, descend du massif de l'Hermon en Syrie, traverse ensuite le petit lac Hulé, aujourd’hui disparu, à 68 mètres au-dessus du niveau de la mer puis le lac de Génésareth (210 mètres en dessous du niveau de la mer) et se jette enfin dans la mer Morte ( - 400 mètres) après plus de trois cent kilomètres de méandres pour une longueur de cent kilomètres à vol d'oiseau. Sur la fin de son parcours, ce n'est plus qu'un mince ruban d'une trentaine de mètres de largeur. La vallée du Jourdain est soit verdoyante et luxuriante au climat subtropical, soit pratiquement désertique, contrairement au reste du pays. Jean le Baptiste faisait faire dans le Jourdain un baptême de conversion (Mc 1,15 – Jn 1,28). C’est le fleuve biblique par excellence, la rivière sainte dont le rôle est capital dans l’histoire d’Israël : Jésus y fut baptisé par Jean (Mt 3,13-17 ; Mc 1,9-11 ; Lc 3,21-22 ; Jn 1,29-34), à dix kilomètres à l'est de Jéricho selon la tradition la plus répandue.

## JUDÉE (*)

Terre ravinée, dure et ingrate, au climat chaud et aride, généralement accidentée avec des hauteurs dépassant 1010 mètres près d’Hébron et s’étendant sur une longueur de quarante kilomètres.

Du point de vue géographique, elle constitue la partie méridionale de la Palestine, limitée à l'est par le Jourdain et la mer Morte, au sud par l'Idumée, à l'ouest par la mer Méditerranée, au nord par la Samarie. Aux portes de Jérusalem commence le redoutable désert de Juda qui descend régulièrement vers la vallée du Jourdain et vers la mer Morte, avec une dénivellation de pratiquement 1400 mètres.

Depuis le retour de l'exil, ce terme désigne au sens strict les territoires autour de Jérusalem habités par les juifs (Lc 2,4) mais aussi au sens large l’ensemble Judée – Samarie – Idumée (7300 km2) qui fut réduit en province romaine à partir de 6 après Jésus-Christ (Lc 3,1 ; 5,17 ; Jn 4,3 ; Ac 9,31). À l'époque du Christ, dans la langue des Grecs, le mot Judée désigne également tout pays habité par des juifs (Lc 1,5 ; 4,44 ; 6,17 : Ac 10,37), soit l'ensemble Judée – Samarie – Idumée plus la Galilée et d'autres territoires au nord, comme la Batanée. Les deux sens se retrouvent chez le même auteur, en particulier chez saint Luc, et doivent être soigneusement distingués.

Villes importantes : Jérusalem, la capitale, Bethléem, la ville de David, Hébron, le lieu de séjour d'Abraham et Jéricho, la ville des palmiers. La Judée fut dirigée au temps de Jésus par Hérode le Grand puis par son fils Archélaos (4 avant

– 6 après Jésus-Christ).

Après le règne d’Agrippa I qui reconstitua dans son intégralité de 41 à 44 le royaume de son grand-père Hérode le Grand, la province romaine de Judée au sens large regroupa les cinq régions : Galilée, Samarie, Judée, Idumée et Pérée jusqu’à la grande révolte juive de 66 après Jésus-Christ.

## KURSI

Lieu sur la côte occidentale du lac de Galilée où Jésus a exorcisé l’esprit impur d’un homme possédé d’une multitude de démons en les expulsant dans un troupeau de porc (Lc 8,26-39). Kursi était un village païen, dépendant de la ville grecque d’Hippos, une des cités de la Décapole, qui apparaît en Mc 5,14 sans être expressément mentionnée. Il faisait partie du pays des Géraséniens qui se trouve vis-à-vis de la Galilée (Lc 8,26). Depuis 1970, un important complexe byzantin y a été mis à jour, comportant une église et un monastère, un des plus grands de la région. En 1980, fut découverte « la chapelle du miracle des porcs », édifice construit pour protéger un gros rocher, considéré comme l’endroit où les porcs se sont précipités dans le lac, lors de la guérison du démoniaque par Jésus

## LYCAONIE

Région de l'Asie mineure, bordée à l'ouest par la Pamphylie et par la Pisidie, au nord par la Galatie, au sud par la Cilicie et à l'est par la Cappadoce. Lors de son premier voyage, Paul s'est rendu dans trois villes de Lycaonie: à Iconium, l'actuelle Konya (Ac 14,1-4) puis à Lystres d'où il a du s'enfuir (Ac 14,19-20) et enfin à Derbé (Ac 14,26). À son époque, la Lycaonie dépendait administrativement de la Galatie.

[[img:/courses/geographie-nouveau-testament/p040_1.webp|]]

## MACÉDOINE Figure 17 Carte de la Macédoine romaine

En latin Macedonia. Fondée en 146 avant Jésus-Christ, la province romaine de Macédoine était gouvernée par un ancien prêteur, depuis la réorganisation d’Auguste en 27 avant Jésus-Christ, sauf de 14 à 44 après Jésus- Christ où elle devint une province impériale dirigée par un légat propréteur. Son territoire s’étendait sur plusieurs régions de plusieurs pays actuels dont les dénominations peuvent prêter à confusion :

## Grèce

o La région de Macédoine occidentale sans accès à la mer Égée et avec la ville de Pella o La région de Macédoine centrale avec la ville de Thessalonique et la presqu’île de Chalcidique o Une petite partie de la région de Macédoine orientale avec les villes d’Amphipolis et de Philippes o La région de Thessalie au sud Les trois dernières régions offrent un accès à la mer Égée

• République de Macédoine (FYROM pour l’ONU actuellement) o Près des deux tiers du territoire actuel, sans accès à la mer et sans la capitale actuelle, Skopje dans le Nord

## • Albanie

o Toute la région centrale du pays avec accès à la mer Adriatique La Macédoine est citée en Ac 16,9 ; 19,21 ; Rm 15,26 ; 2Co 7,5 et 8,1. Saint Paul séjourna dans plusieurs cités de cette province : à Néapolis, Philippes, Amphipolis, Thessalonique (Ac 17,1) et Bérée (Ac 17,10).

## MAGDALA (*)

Bourg situé sur la rive occidentale du lac de Galilée, à cinq kilomètres au nord de Tibériade. Une femme appelée Marie en était originaire (Mt 27,55; Mc 15,40) et fut surnommée la Magdaléenne ou Madeleine après avoir été délivrée par Jésus (Lc 8,2). C’est l’origine de ce prénom.

## NAÏN (*) Ce petit village de Galilée situé au sud du mont Thabor n’est cité qu’en Lc 7,11 lorsque Jésus y ressuscita le fils unique d’une veuve. Une modeste église catholique y commémore cette miraculeuse résurrection. NAZARETH (*)

[[img:/courses/geographie-nouveau-testament/p041_1.webp|]]

## Figure 18 Maison de Marie

Petite bourgade de Galilée (100 à 150 habitants à l'époque du Christ ?), au milieu des collines, à 110 kilomètres au nord de Jérusalem et à 30 kilomètres à l’ouest du lac de Galilée. Elle n’apparaît ni dans l’Ancien Testament ni dans le Talmud mais bien dans une inscription d’environ quinze centimètres sur douze, datée d’environ trois cent ans après le Christ, découverte en 1962 dans les ruines de Césarée et conservée depuis au musée archéologique de Jérusalem. Elle contient une liste de famille sacerdotales de l'époque romaine tardive.

Nazareth est la résidence de Marie, mère de Jésus et de Joseph (Mt 2,23 ; Lc 2,39 ; Jn 1,43).

La basilique moderne de l’Annonciation à deux étages, construite à partir de 1960 et dédicacée en 1968, représente la plus grande église catholique du moyen orient (44 mètres sur 27). Elle englobe une église byzantine et un édifice antérieur que la découverte d'une base de colonne portant l'inscription grecque "Réjouis-toi, Marie" permet de dater du IIIème siècle. On y a également mis à jour " la maison de Marie " constituée

• d’une grotte naturelle creusée dans le roc, toujours visible en dessous de la basilique

• et devant l’ouverture de cette grotte, d’un espace entouré par trois murs de 2,5 à 3 mètres de haut, qui ont été transférés à Lorette (Italie) depuis 1294. Les fouilles de 1962 ont permis de comparer les graffiti judéo-chrétiens de la Sainte Maison de Lorette avec ceux sur les parois de la grotte de Nazareth, datés du IIème siècle.

Trois autres bâtiments ont également été trouvés à Nazareth, l'église construite sur le site traditionnel de la synagogue où se rendait Jésus (Mt 13,54- 58 ; Mc 6,1-6 ; Lc 4,15-30) et l'église grecque orthodoxe dédiée à l'archange Gabriel dans laquelle coule l'unique source d'eau de Nazareth. Ce serait, selon une tradition orthodoxe, le lieu de la rencontre avec la Vierge Marie (Lc 1,26-38). Tout récemment, fin 2009, des fouilles archéologiques israéliennes ont mis au jour les restes des murs d'une maison datant du temps de Jésus, à moins d'une centaine de mètres de la grotte de l'Annonciation et de l'église-synagogue. Cette découverte confirme l'existence d'un village à Nazareth à cette époque.

La bourgade ainsi que la Galilée tout entière n’avait pas bonne réputation auprès des juifs de Jérusalem. (Jn 1,46 ; 7,52).

Toutefois, une hypothèse récente (Bargil PIXNER) fait de Nazara-Nazareth le lieu de résidence d'un clan davidique, revenu de Babylone à la fin du IIème siècle avant Jésus-Christ. Son nom viendrait de "netzer, le rejeton" (de Jessé) en Is 11,1. L'expression "nazoréen ", trouvée en Mt 2,23 signifierait alors "fils de David" et non "habitant de Nazareth".

## PALESTINE

A l’époque du Christ, cette région géographique en forme de trapèze s’étendait sur 220 kilomètres du nord au sud et sur 50 à 100 kilomètres au maximum d’est en ouest soit approximativement une superficie de 20 000 kilomètres carré comparable à celle de la Sicile actuelle. Elle comprenait une population de 600 000 à 1 000 000 d'habitants environ, soit une densité assez dense pour l’époque antique et était divisée administrativement en cinq parties :

À l’est du Jourdain, du nord au sud,

• la Galilée, la Samarie, la Judée, l’Idumée À l’ouest du Jourdain,

• la Pérée.

Pour des raisons historiques, car elles ont parfois eu des souverains identiques ou issus de la famille d’ Hérode, les régions du nord-est : Auranitide, Batanée, Gaulanitide (Golan) et Trachonitide peuvent s’y ajouter.

Mais les villes de la côte philistine ainsi que de la Décapole en sont exclues. C’est un pays montagneux aux régions fortement différenciées par le climat et le relief.

Le terme de Palestine n’apparaît pas dans le Nouveau Testament car la province de Syrie-Palestine n’a été créée par les romains qu’au IIème siècle, après l’échec de la révolte juive de 135 après Jésus-Christ. N’utilisons donc pas les dénominations anciennes à des fins politiques modernes. L’interdiction ordonnée aux juifs par l’empereur Hadrien de séjour à Jérusalem, transformée en colonie romaine du nom d’Ælia Capitolina ainsi que l’inclusion de la Pentapole philistine qui lui a donné son nom ont rendu la population juive minoritaire dans cette nouvelle province de rang plus élevé que l’ancienne Judée. Elle avait en effet à sa tête un gouverneur impérial de rang prétorien et non plus un procurateur et une garnison d’une légion (X Fretensis) résidait en permanence à Jérusalem. Une autre légion, la VI Ferrata, stationnait à Caparcotna en Galilée, également appelée Legio pour cette raison.

## PAMPHYLIE

Région du sud de l'Asie mineure, bordée à l'est par la Cilicie, à l'ouest par la Lycie et au nord par la Pisidie. Paul s'est rendu deux fois dans la capitale de Pamphylie, la ville de Perge lors de son premier voyage (Ac 13,13-14 et 14,24- 25). Il embarqua ensuite depuis le port d'Attalia (Ac 14,24) pour se rendre à Antioche de Syrie.

## PÉRÉE

Littéralement " au-delà " (du Jourdain). Cette région se présente comme un haut plateau peu peuplé et creusé par de puissants torrents. Elle s'étend à l'est du Jourdain, de Pella au nord et de Philadelphie à l’est jusqu'au cours de l'Arnon au sud, sous l'autorité d'Hérode-Antipas, également tétrarque de Galilée qui y fonda la ville de Julias (ou Livias). Les juifs étaient minoritaires dans sa population. L'ensemble Galilée - Pérée s'étendait sur environ 3200 km2.

## PHILIPPES

Ville de Macédoine orientale, fondée par le roi Philippe II en 356 avant Jésus- Christ, pour contrôler des mines d’or voisines du site ainsi que la route stratégique, future via Egnatia, qui relie la Grèce du Nord à la mer Noire et à l’Asie en passant par Byzance. A l’époque romaine, bien que moins importante qu’Amphipolis, la cité fut refondée par Octave comme colonie romaine et son territoire distribué à ses vétérans militaires italiens, citoyens romains. Venant de Troas, saint Paul s’y rendit vers 49-50 après Jésus-Christ, accompagné de Silas et de Timothée (Ac 16,11-12).

C’est la première fois qu’il prêcha sur le sol européen. Il y baptisa une négociante de pourpre, du nom de Lydia, au bord d’une rivière en-dehors des murs (Ac 16,13-14). Entre 1914 et 1938, les fouilles de l’École française d’Athènes ont mis à jour une grande partie de la ville de Philippes, en particulier les fondations d’une porte qui conduit à l’extérieur du quartier nord-ouest de la ville, près d’une rivière à un kilomètre environ. C’est sans doute par cette porte que Paul sortit avec ses compagnons. Bien que battu et emprisonné (Ac 16,23), il fonda une communauté dans cette ville à laquelle il écrira plus tard une lettre, l’épître aux Philippiens.

## PHILISTINS

Nom d'un des peuples qui occupaient la Terre promise à l'époque où y sont entrés les Hébreux sortis d'Égypte. Les Philistins, qui adoraient des idoles, furent repoussés par les Hébreux dans des territoires adjacents. Le nom français de la Philistie est une déformation du nom d'origine "Peleset", qui a également donné lieu à "Palestine". Les principales villes, situées le long de la mer étaient, du nord au sud, Azot ou Ashdod occupant 40 hectares sur une colline à 4 kilomètres de la mer (Ac 8,4), Ascalon ou Ashkelon, port important et lieu de naissance du roi Hérode le Grand, à 15 kilomètres au sud d’Ashdod et à 15 kilomètres au nord de Gaza, et Gaza elle-même (Ac 8,26), sur une colline à 5 kilomètres de la mer, située à 80 kilomètres au sud-ouest de Jérusalem et à 18 kilomètres d’Ashkelon. Avec les cités de l’intérieur, Eqron et Gath, elles formaient la " Pentapole philistine ". Les villes d’Ashdod et de Jamnia, cette dernière un peu plus au nord et à l’extérieur de la Pentapole, furent confiées de Salomé, sœur d’ Hérode le Grand, morte vers 10 après Jésus-Christ qui les remit à Livie, la femme de l'empereur Auguste alors qu'Ashkelon restait une ville libre, même à l'époque romaine et que les autres villes philistines dépendaient du gouverneur de Syrie.

## PISIDIE

Région de l'Asie mineure, bordée au nord par la Phrygie et au sud par la Pamphylie. Paul et Barnabé se sont rendus à Antioche de Pisidie, en venant de Pamphylie. à son époque, la Pisidie dépendait administrativement de la Galatie.

## QUARANTAINE (MONT DE LA)

Bien que les évangiles ne fournissent aucune précision, une tradition assez tardive (VI ème siècle) situe la première et la troisième tentation du Christ (Mt 4,1-11 ; Lc 4,1-2 ; Mc 1,12) au mont Qarantal, au nord-ouest de Jéricho et à vingt minutes à pied. Le sommet du mont de la Quarantaine offre une magnifique vue sur la vallée du Jourdain, en contrebas, « d’où on peut voir tous les royaumes du monde ». Un monastère grec orthodoxe y a été bâti à même le roc, au flanc de la falaise. Il comprend vingt-cinq grottes d’ermites ainsi que celle que Jésus luimême aurait occupée pendant sa tentation, la Chapelle de l’Épreuve.

## SAMARIE Figure 19 Carte de la Samarie

Source : Carte des pèlerins de la Terre Sainte, Ministère du tourisme d'Israël, Jérusalem

[[img:/courses/geographie-nouveau-testament/p046_1.webp|]]

(1) Cette région de Palestine était limitée au nord par la Galilée, à l'est par le Jourdain, au sud par la Judée . C’est une terre fertile où poussent l’olivier, l’amandier, le figuier et l’abricotier mais assez accidentée avec deux montagnes qui se font face près de Sichem : l’Ebal (938 mètres) et le Garizim (880 mètres)

## N°68 SUR LA CARTE DE LA GALILEE

Dirigée au temps de Jésus par Hérode le Grand puis par son fils Archélaos, elle fut soumise à l’autorité romaine à partir de 6 après Jésus-Christ. Villes principales : Samarie-Sebasté et Sichem-Sichar.

(2) ville à 65 kilomètres au nord de Jérusalem, capitale de la région du même nom qui avait remplacé l’ancienne Sichem. Détruite par le roi juif Jean Hyrcan en 107 avant Jésus-Christ, elle fut reconstruite à la romaine entre 27 et 12 avant Jésus-Christ par Hérode le Grand qui la rebaptisa Sebaste en l’honneur de l’empereur Auguste (Sebastè est l’équivalent grec du latin Augustus) pour y installer les nombreux vétérans étrangers de son armée, probablement en 25 avant Jésus-Christ. La ville ancienne fut agrandie ainsi à près de soixante hectares, pour y recevoir six mille colons et ses fortifications furent refaites. Comme à Césarée Maritime, Hérode y construisit un temple d'Auguste et de Rome. Les soldats originaires de Sebaste constituaient un élement important des troupes romaines en Judée, ce qui pourrait expliquer certains comportements agressifs de soldats lors de la Passion de Jésus ( Mt, 27, 27-31; Mc 15,19-20).

## N°28 SUR LA CARTE DE LA GALILEE SAMARITAIN

Habitant de la Samarie. Ses habitants étaient méprisés par les juifs pour avoir édifié sur le mont Garizim un temple, rival de celui de Jérusalem (Lc 9 52; Jn 4 9 ; Jn 8 48). Cependant ils observaient la plupart des préceptes du judaïsme, croyaient en un Dieu unique et parmi les livres saints ne reconnaissaient que le Pentateuque (les cinq premiers livres de la Bible, dits livres de Moïse, ou encore la Torah, ou la Loi). Les samaritains refusaient l’hospitalité aux pèlerins galiléens se rendant à Jérusalem (Lc 9,53), les obligeant ainsi à allonger le trajet en passant par la rive orientale du Jourdain.

## SICHEM (*)

Ou Sichar. Ville construite dans le passage entre le mont Ebal au nord et le mont Garizim au sud, où se produisit la rupture entre le royaume d’Israël et de Juda. Capitale de la Samarie depuis la fin du IVème siècle avant Jésus-Christ, elle fut détruite par le roi juif Jean Hyrcan en 128 avant Jésus-Christ et reconstruite dans un autre site proche par l’empereur Vespasien en 72 après Jésus-Christ sous le nom de Flavia Neapolis, l'actuelle Naplouse. C’est un peu au sud de cette ville, sur la route qui mène à Jérusalem, que se situe le célèbre puits de Jacob, de vingt à trente mètres de profondeur, au bord duquel Jésus discuta avec la femme samaritaine (Jn 4,5). Il n’a pas beaucoup changé au fil des siècles bien qu'il soit actuellement englobé dans une église grecque orthodoxe, inachevée depuis sa construction en 1914. Les anciennes traditions juives et chrétiennes confirment l'identification puisqu'il y avait déjà une église autour du puit dès le IVème siècle, église qui fut détruite à plusieurs reprises.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('836db8f5-c2c2-5661-892d-8a39cfe16381:5', '836db8f5-c2c2-5661-892d-8a39cfe16381', 5, $bl$GLOSSAIRE GÉOGRAPHIQUE DU NOUVEAU TESTAMENT (3)$bl$, $bl$## SIDON (*)

Port sur la Méditerranée, au nord de la Palestine, ancienne ville phénicienne, comprise dans la province romaine de Syrie. Aujourd'hui: Saïda, au Liban (Mt 11,22 ; Mc 3,8 ; Mc 7,31).

## SINAÏ

Le monastère de Sainte-Catherine, au pied du mont Sinaï, au sud de la péninsule du même nom (62 000 km2), fut érigée, selon la tradition chrétienne, sur le site du Buisson Ardent. Lors de la fuite en Égypte, l’enfant Jésus évita le Sinaï en passant par Gaza et par la bande côtière.

## SYRIE Figure 20 Carte de la Syrie romaine

[[img:/courses/geographie-nouveau-testament/p048_1.webp|]]

Cette région du Proche-Orient, conquise par le général romain Pompée en 64 avant Jésus-Christ, avait pour limite au nord, la chaîne montagneuse du Taurus, à l’est, le cours de l’Euphrate, à l’ouest la mer Méditerranée et au sud les massifs du Liban et de l’Anti-Liban. Devenue une des provinces les plus riches et les plus importantes de l’empire romain, elle était dirigée par un légat impérial ancien consul qui commandait trois légions. Son autorité s’étendait également sur les cités philistines et sur celles de la Décapole, qui jouissaient d'une large autonomie. La population de la province, fort importante et fort diversifiée, comprenait des paysans syriens dans la campagne, des descendants de colons grecs dans les cités, des soldats romains, des communautés juives et des nomades arabes. Elle parlait essentiellement grec ou araméen. Les principales villes de la Syrie étaient au nord la capitale, Antioche, la troisième ville de l’empire après Rome et Alexandrie, Damas à l’intérieur du pays, Tyr et Sidon sur le littoral phénicien au sud.

## SYROPHÉNICIEN

Un habitant de la partie phénicienne de la province romaine de Syrie. La région de Syro-Phénicie dont les principales villes étaient Tyr et Sidon se trouvait en bord de Méditerranée, et jouxtait le nord-ouest de la Galilée et de la Samarie. La Palestine était ainsi entourée de nations païennes, qui adoraient des idoles.

## TABGHA (*) Figure 21 Carte de Tabgha

Source : Bargil PIXNER o.s.b, Avec Jésus à travers la Galilée d'après le Cinquième Évangile, Corazin, Israël, 1992, p.133

[[img:/courses/geographie-nouveau-testament/p049_1.webp|]]

Sur la rive occidentale du lac de Galilée, au nord et à trois kilomètres de Capharnaüm, s’étend la fertile vallée de Tabgha. Ce nom actuel est la corruption du grec « Heptapegon » , « les sept sources », le nom ancien était sans doute Magadan (« Ma-Gad », « les Eaux de Fortune) (Mt 15,39). Á l’époque romaine, la Via Maris passait dans cette région qui, venant de la côte et de Tibériade, menait jusqu’à Damas via Capharnaüm et les sources du Jourdain. Quelques restes subsistent encore sur place. C’est dans ce lieu, riche en eaux courantes, que la tradition a fixé la première multiplication des cinq pains et des deux poissons. (Mt 14,13-21 ; Mc 6,30-44). Ses douze paniers pleins de morceaux, évoque, selon une tradition ancienne, les douze tribus d’Israël, les premières appelées au festin messianique.

En 1932, furent retrouvés les restes de deux églises byzantines,

• la première de la seconde moitié du IVème siècle

• et la deuxième du Vème siècle, d'une plus grande surface. Ses mosaïques, représentant la vie animale et végétale du lac, d’une superficie de 520 m2 et comportant pas moins de sept millions de petits cubes de 8 x 8 mm figurent parmi les plus belles de la Terre Sainte. Parmi elles, la célèbre mosaïque de la Corbeille ne représente que quatre pains, le cinquième étant le Christ lui-même sous la forme du pain eucharistique sur l’autel.

C’est devant cette mosaïque et sous l’autel de l’actuelle église des bénédictins allemands consacrée en 1982, que les visiteurs peuvent voir encore aujourd’hui le bloc de pierre sur lequel le Seigneur aurait posé les pains et les poissons.

• Cette troisième église moderne a été construite sur le même emplacement et sur le même plan que la deuxième. De l’esplanade qui s’étend devant l’atrium de l’église de la Multiplication, descend vers le lac un chemin qui conduit à un emplacement appelé « Dalmanuta » (« le séjour du Seigneur ») où le Christ aurait discuté avec des pharisiens (Mc 8,10). Tous les jours l’eucharistie y est célébrée en plein air, vis-à-vis du lac de Galilée.

C’est également entre Tabgha et Capharnaüm, que se situe sans doute le lieu désert (« eremos ») où, d’après Mc 6,46 ; Mt 15,39 et 28,16, Jésus avait l’habitude de se retirer, dans une grotte située à mi-pente d’une colline. Un replat, au-dessus de la grotte et toujours visible, est l’endroit même où la tradition la plus ancienne situe le Sermon sur la montagne (Mt 5,1-12). Au sommet de cette colline, à deux cent mètres au-dessus du lac, a été construite en 1937, l’église franciscaine des Béatitudes, en forme d’octogone, qui offre une vue magnifique et où les huit célèbres béatitudes sont inscrites sur chaque mur.

C’est toujours à Tabgha, à trois cent mètres à l’est de l’église de la Multiplication, que se situe la petite chapelle en basalte de la Primauté de Pierre, édifiée en 1934, au bord du lac et au-dessus d’un rocher connu au moyen âge sous le nom de « Mensa Christi : la table du Christ » La Tradition a toujours placé ici la rencontre du Seigneur ressuscité avec les siens, autour d’un feu allumé près du rivage (Jn 21).

## THABOR

Du haut de ses 588 mètres, cette montagne isolée de Galilée, d’une forme conique régulière et harmonieuse, domine la riche plaine qui s’étale à ses pieds. C’est là que la tradition chrétienne situe la scène de la Transfiguration (Mt 17,1-9 ; Mc 9,2-8 ; Lc 9,28-36) où le Christ apparut dans sa Lumière et dans sa Gloire, avec Moïse et Élie, sous les yeux de ses disciples Pierre, Jacques et Jean. Le sommet du Thabor se présente comme un plateau long de plus d’un kilomètre pour une largeur moyenne de quatre cent mètres : deux églises y ont été construites, une orthodoxe et une catholique. Remarquons qu’une autre tradition transmise par EUSEBE de Césarée situe la Transfiguration au massif du mont Hermon, en Syrie.

## TARSE

Port maritime de la province de Cilicie dans le sud de l’Asie mineure, à la population mélangée, grecque et juive. Réputée pour le tissage de la toile, cette ville fut le lieu de naissance de saint Paul, à la fois juif pharisien du nom de Saül, citoyen grec de Tarse et citoyen romain. Cf. Ac 9,11 ; 11,25 ; 21,39 où Paul se présente lui-même à un tribun romain comme juif, citoyen de Tarse et 25,11 où il revendique d’en appeler au tribunal de l’empereur, privilège réservé aux citoyens romains.

## THESSALONIQUE

Aujourd'hui Salonique, une des villes les plus importantes de la Grèce contemporaine. Capitale d'un des quatre districts de la Macédoine romaine, la ville était dirigée par des polémarques (Ac 17,6). En venant de Philippes, Praul y rencontra une communauté juive importante qui y possédait une synagogue et se révéla hostile à son égard (Ac 17,2-3). Accompagné de Silas et de Timothée, il y fonda cependant une église, constituée en grande partie par des païens convertis. A la suite d'une émeute provoquée par les juifs, Paul dut s'enfuir de nuit pour Bérée.

## TIBÉRIADE

Autour d’une source sulfureuse jaillissant près du lac de Galilée, le tétrarque Hérode Antipas fit construire en 18 après Jesus-Christ une ville qu’il baptisa du nom de l’empereur régnant Tibère pour en faire sa capitale en remplacement de Sepphoris, à sept kilomètres au nord de Nazareth. Sa population était en majorité païenne car Tibériade était bâtie sur un ancien cimetière et aucune présence de Jésus n’y est mentionnée. L'organisation de la ville était entièrement hellénistique, avec une assemblée ("boulè") de sis cent membres, un président ("archonte") et dix délégués. Au moment de la grande révolte de 66 après Jésus-Christ, la population qui était peut-être devenue majoritaire, se divisa en deux groupes : l'un favorable aux Romains et l'autre, qui l'emporta, favaorable à la révolte. Après les deux révoltes juives manquées de 66-72 et 132-135, c’est autour de cette ville que se regroupa la communauté juive, l’accès à Jérusalem leur étant interdit. Car la ville se rendit au général romain Vespasien et sa population fut ainsi épargnée.

## TRACHONITIDE (*)

Région (" la rude ") appartenant au tétrarque Philippe citée par Lc 3,1 et constituées de deux districts volcaniques peu habités situés au sud-est de Damas.

## TROAS

En grec Alexandria Troas, en mémoire d’Alexandre le Grand. Ancienne cité du nord-est de la province romaine d’Asie, située sur la mer Égée, non loin de l’emplacement de la Troie homérique. À l’époque romaine, ce port prospère permettait des liaisons rapides entre l’Asie d’un côté, la Macédoine et la Grèce de l’autre. Saint Paul s’y rendit depuis Antioche, lors de son second voyage (Ac 16,8). Il y eut la vision d’un homme qui l’appelait au secours en Macédoine (Ac 16,9). Paul y retourna pour la traversée inverse (Ac 20,6) et y sauva la vie d’un jeune garçon nommé Eutychès (Ac 20,7-12). Il y fonda également une communauté (2 Co 2,12 et 2 Tm 4,13 : la mention du manteau et des livres de Paul, laissés à Troas chez un certain Carpus).

## TYR

Double port sur la Méditerranée, au nord de la Palestine, comprise dans la province romaine de Syrie. Aujourd'hui: Sûr, au Liban (Mt 11,22 ; Mc 3,8 ; Mc 7,24). Cette ancienne ville phénicienne, à 32 kilomètres au sud de Sidon, était bâtie sur une île située dans l’antiquité à 1200 mètres de la rive. Alexandre le Grand fit construire une jetée pour la relier à la terre ferme et pour s’en emparer.

## VOYAGES DE SAINT PAUL Figure 22 Premier voyage de saint Paul

Ac 13,4 - 14,28 vers les années 45 à 48

[[img:/courses/geographie-nouveau-testament/p053_1.webp|Syrie Antioche - Séleucie Chypre Salamine - Paphos Pamphylie Pergé - Attalia Pisidie Antioche Lycaonie Iconium - Lystres - Derbé Syrie Antio]]

[[img:/courses/geographie-nouveau-testament/p053_2.webp|]]

## Figure 23 Deuxième voyage de saint Paul

Ac 15,36 - 18,22 - vers les années 50 à 53

[[img:/courses/geographie-nouveau-testament/p054_1.webp|Syrie Antioche Cilicie Tarse Lycaonie Derbé - Lystres - Iconium Pisidie Antioche Asie Troas Macédoine Neapolis - Philippes - Thessalonique -]]

[[img:/courses/geographie-nouveau-testament/p054_2.webp|]]

## Figure 24 Troisième voyage de saint Paul

Ac 18,23 - 21,16 vers les années 53 à 58

[[img:/courses/geographie-nouveau-testament/p055_1.webp|Syrie Antioche Cilicie Tarse Galatie Asie Ephèse - Troas Macédoine Neapolis - Philippes - Thessalonique - Bérée Achaïe Athènes - Corinthe Ma]]

[[img:/courses/geographie-nouveau-testament/p055_2.webp|]]

## Cartes tirées de Piero OTTAVIANO, Les fondements du christianisme, Salvator, 2009$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('836db8f5-c2c2-5661-892d-8a39cfe16381:6', '836db8f5-c2c2-5661-892d-8a39cfe16381', 6, $bl$GLOSSAIRE TOPOGRAPHIQUE DE JÉRUSALEM (NOUVEAU TESTAMENT) (1)$bl$, $bl$## ANNE

Construite par les Croisés après 1100, en pur style roman, l’église de sainte Anne est sans doute la plus belle église de ce style de tout le Proche Orient. Elle est construite au-dessus d’une crypte où, selon la Tradition, aurait vécu Joachim et Anne, les parents de Marie. Celle-ci y serait également née. Depuis 1856, cette église appartient à la république française et est confiée aux Pères Blancs. A proximité se situent les ruines de l’ancienne piscine de Bethesda.

## ANTONIA

Cette forteresse située au nord-ouest du Temple fut construite par les rois hasmonéens au IIème siècle avant Jésus-Christ et restaurée par Hérode le Grand qui la rebaptisa du nom de son protecteur, le célèbre triumvir romain Marc Antoine. Une cohorte dirigée par un tribun y résidait en permanence (Ac 21,31). C’est à la fois une immense plate-forme massive, encadrée de quatre tours, dominant le temple en contrebas et un véritable palais aux nombreuses pièces bien équipées. Ce vaste ensemble, totalement détruit depuis le 24 juillet 70, regroupe aujourd’hui une école musulmane, un monastère franciscain et le couvent des Sœurs de Sion. Dans la cour de cette école, considérée traditionnellement comme le lieu du procès du Christ commence la Via Dolorosa, le Chemin de Croix. Dans le couvent, les fouilles de 1931 à 1937 ont mis à jour un magnifique dallage avec, gravé dans la pierre, une représentation du jeu du roi. Ce jeu d’osselets pouvait servir de distraction aux militaires de la garnison romaine. Ce dallage a été appelé le Lithostrotos, par référence au texte de Jn 19,13 bien qu’il n’est plus du tout prouvé qu’il s’agisse bien du lieu du jugement du Christ. En effet il appartient plutôt au forum construit par HADRIEN, étant construit au-dessus d’une citerne comblée et voûtée par TITUS lors du siège de 70 après Jésus-Christ. On y voit également une partie d’une porte triple romaine qui se prolonge dans la rue adjacente par un arc dit de l’Ecce Homo, en souvenir des paroles de Ponce Pilate en Jn 19,5. Toutefois celui-ci fut sans doute construit par le roi AGRIPPA I (41-44) ou par l’empereur HADRIEN, en 135 de notre ère lorsqu’il rebâtit Jérusalem sous le nom d’Aelia Capitolina.

## BETHESDA

Ou Bezatha, en araméen "la fente". Nom d’une piscine située au nord-est de l’enceinte du Temple près de l'église sainte Anne et de la Porte des Brebis d’où son nom également de piscine probatique (" probata " en grec signifie " brebis ") .

C'est là que Jésus guérit un homme infirme depuis trente-huit ans (Jn 5,8). Cet ensemble construit au IIème siècle avant Jésus-Christ est constitué de deux bassins séparés par une digue centrale formait un quadrilatère d’environ 100 mètres de long sur une largeur de 60 à 90 mètres ce qui justifie l’expression " aux cinq portiques " (et non un pentagone) utilisée en Jn 5,2. C’était en fait un sanctuaire dédié à Asclépios ou Esculape, le dieu gréco-romain de la médecine où de nombreux ex-voto païens ont été découverts. Une foule de malades et d'handicapés s'y pressaient dans l'espoir d'une guérison miraculeuse. Au Vème siècle, la nef centrale d'une basilique byzantine fut construite sur la digue qui séparait les deux bassins avec son choeur, reposant par huit grandes arches audessus des anciens bains païens en partie comblés.

## CENACLE

Le Cénacle (en latin cenaculum, " la chambre haute ") se situe au sud-ouest de la vieille ville, sur le mont Sion et à l’extérieur des remparts de Soliman, contrairement à l’époque du Christ. C’est dans cette chambre haute qu’une tradition situe le dernier repas de Jésus avec les siens, la Cène (Mt 26,17-25 ; Lc 22,14-27). Mais selon la plus ancienne tradition de Jérusalem, ce serait ici également que Marie, les Douze et d’autres disciples se rassemblèrent après la crucifixion, assistèrent aux apparitions du Christ (Jn 20,19-23) et à la descente de l’Esprit Saint, " comme des langues de feu " (Ac 2,1-4).Dès le premier siècle, les premiers chrétiens y bâtirent une petite église qui échappa aux destructions de 70 et de 135 et qui représente peut-être la première de toutes les églises. Les Byzantins l’agrandirent vers 390 pour en faire un des plus grands édifices de Palestine et lui donnèrent le nom de Sainte Sion, nom qui fut étendu ensuite à toute la colline où elle se situe. Cette église fut détruite par les Perses en 614, reconstruite par les croisés au XIIème siècle et à nouveau détruite en 1219. Par la suite, en 1333, les moines franciscains ne reconstruisirent que la seule salle actuelle, de forme rectangulaire, à plafond haut et voûté, soutenu par des colonnes à chapiteaux gothiques.

## DOMINUS FLEVIT

Située a mi-pente du mont des Oliviers, cette petite église franciscaine, construite en 1955 en forme de larme, commémore les pleurs de Jésus se lamentant sur le sort de Jérusalem (Lc 19,41-44 : Dominus flevit, en latin " le Seigneur a pleuré "). Elle est bâtie sur une autre église croisée et sur les vestiges d’un monastère remontant au Vème siècle. La verrière derrière l’autel procure une magnifique vue sur la ville sainte.

## DORMITION ET TOMBEAU DE MARIE

La basilique de la Dormition de la Vierge Marie a été construite en 1910 par les chrétiens allemands au sommet de la colline de l’ouest, sur les ruines de l’ancienne basilique byzantine de la Sainte Sion. Selon la tradition de Jérusalem, c’est là que Marie vécut ses derniers jours et s’endormit pour l’éternité, le Christ emportant son âme vers le ciel et son corps restant épargné par la corruption. Selon un texte apocryphe du Vème siècle, le Transitus Mariae (" le passage de Marie " en latin), les apôtres déposèrent son corps dans un sépulcre neuf, dans la vallée de Josaphat identifiée au Cédron au pied du mont des Oliviers. Sur les ruines d’une première église byzantine, les Croisés y construisirent un sanctuaire roman, au-dessus d’une crypte qui contient une chambre funéraire avec une banquette de marbre.

L’accès se fait actuellement par un escalier d’une cinquantaine de marches. Remarquons toutefois qu’une autre tradition situe l’Assomption de Marie à Éphèse, en Asie mineure, où elle aurait vécu auprès de saint Jean.

## GALLICANTE

Gallicante (saint Pierre en) Ou saint Pierre au chant du coq, selon le latin " in gallicantu ".

Cette église, qui domine la vallée du Cédron, est dédiée à Pierre, le prince des apôtres, qui renia par trois fois Jésus (Mt 26,31-34 pour l’épisode du chant du coq). Construite au Vème siècle au-dessus d’une fosse profonde vénérée par les chrétiens, elle fut détruite une première fois en 614 par les Perses et à nouveau en 1009 en même temps que le Saint Sépulcre. Cette fosse, profonde de trois mètres, a pu servir de bain rituel juif avant d’être transformé en citerne et/ou en prison.

De plus, de nombreuses autres excavations, grottes, caves ou citernes situées à proximité restent bien mystérieuses.

L’église actuelle fut bâtie en 1931 au dessus des ruines byzantines, sur l’emplacement où la tradition situe la résidence du grand prêtre Caïphe. La présence de nombreuses croix byzantines, une collection de poids et mesures officiels ainsi que des témoignages littéraires comme celui du Pèlerin anonyme de Bordeaux en 333 peuvent être interprétés en ce sens.

Ce serait donc là que Jésus fut conduit après sa capture, qu’il comparut devant le sanhédrin et qu’il fut condamné. De là il fut ensuite livré au gouverneur romain Ponce Pilate.

Un chemin en escalier fort pentu descend des beaux quartiers de la ville haute du mont Sion vers les quartiers populaires de la vallée du Cédron : il est encore bien visible de nos jours et semble contemporain du Christ. Peut-être a-t-Il utilisé ces marches lors de la semaine sainte lorsqu’ Il a quitté la chambre haute du Cénacle, située à dix minutes de marches, en en sens inverse, après son arrestation à Gethsémani.

Remarquons toutefois qu’une autre tradition, moins vraisemblable, situe le lieu de l’arrestation, trois cent mètres plus haut, à l’église arménienne de Caïphe, près de la porte de Sion et du Cénacle.

## GÉHENNE

Cette vallée au sud de Jérusalem, dont le nom hébreu Gê Ben Himmôm signifie "vallée des fils de Hinnom" débouche dans la vallée du Cédron au pied du village de Siloé. Avant l'Exil en Mésopotamie, au temps du roi Achab (IXème siècle), des Juifs idolâtres y ont sacrifié aux dieux Moloch et Baal en brûlant vifs leurs enfants. Après l'Exil, les Juifs ont voulu montrer l'horreur qu'ils avaient de ce lieu en y entretenant un feu, peut-être permanent, qui brûlait ce que la ville rejetait: ordures, mais aussi cadavres d'animaux et de criminels. Ainsi, la Géhenne fut associée, d'une part à la souffrance de ceux qui y avaient été sacrifiés, mais aussi à l'image de destruction continuelle de l'impureté.

## GETHSÉMANI

(en hébreu, "pressoir aux olives") Lieu-dit situé au pied du mont des Oliviers , à quelques centaines de mètres du Temple, sur la rive orientale du torrent du Cédron où Jésus aurait vécu son agonie (Mt 26,36 – Mc 14,32 – Jn 18,1). C’est un verger planté d’oliviers, avec un pressoir à huile. Une tradition non vérifiée du IVème siècle le situe à cinquante mètres à l’est du pont sur le Cédron, dans un petit jardin fermé. Dans cet endroit paisible poussent toujours huit oliviers très anciens, dont certains sont sans doute âgés de plusieurs siècles. Il est fort probable que le Christ sortit du Cénacle, descendit par l’escalier de la colline de Sion, encore utilisable aujourd’hui et traversa le Cédron pour se rendre à Gethsémani. Une grotte, dite grotte de la Trahison, est connue traditionnellement comme le lieu de l’arrestation du Christ ou d’un repas accompagné d’un lavement des pieds.

Une première basilique s’éleva en ce lieu dès 379 mais fut détruite par les Perses en 615. Elle fut ensuite reconstruite par les Croisés au XIIème siècle et se dégrada au cours du temps. La magnifique basilique actuelle ou Église des Nations fut bâtie entre 1919 et 1924 grâce au soutien de seize pays différents, d’où son nom. L’intérieur, volontairement assombri, recouvre ce qui reste du rocher de l’Agonie : l’atmosphère qui y règne pousse à la prière et au recueillement. La célèbre mosaïque du fronton extérieur représente le Christ en prière offrant à son Père ses souffrances et celles de l’humanité.

## GOLGOTHA Figure 25 Evolution du Golgotha

[[img:/courses/geographie-nouveau-testament/p062_1.webp|]]

Le toponyme araméen Golgoltha qui signifie "crâne" a été transcrit " Golgotha " en grec (Mt 27,33 ; Mc 15,22 ; Lc 23,33) et traduit en latin par " calvaria " qui a donné notre mot " calvaire ". Sans doute à cause de la disposition du lieu : un petit tertre rocheux de 4 à 5 mètres (ou 10 ?) de haut, situé hors des remparts de Jérusalem, du côté nord-ouest, qui servait de lieu d’exécution des condamnés : neuf tombes ont été découvertes lors de fouilles. Jésus fut crucifié dans ce lieu sauvage et impressionnant malgré sa petite taille. Il était situé dans une carrière abandonnée seulement à l'époque romaine et n'avait subsisté que parce qu'il était composé d'une roche calcaire friable et donc inutilisable. D'après l'Évangile selon Jean (19,41), on y trouvait un jardin et un tombeau où Jésus fut placé. Depuis l’empereur Constantin au IVème siècle, le Golgotha est inclus avec le tombeau du Christ (Anastasis) dans la basilique du Saint-Sépulcre.

## Évolution chronologique du site :

1. À l'époque royale , la colline fut exploitée comme carrière qui laissa des marches de 2 mètres de hauteur environ

2. Après l'exil, la carrière abandonnée servit pour creuser des tombes

3. Au temps d'Hérode le fond de la carrière devient un jardin et le bloc isolé qui s'élève à environ 5 mètres au-dessus du jardin sert de gibet.

Au sommet, accessible par un escalier intérieur, se situent deux chapelles : l’une, catholique, à l’endroit où le Christ fut dépouillé de ses vêtements et cloué à la croix, l’autre, grecque orthodoxe, à l’endroit même de la crucifixion. Toutes les deux reposent en partie sur le rocher d’origine, encore visible à l’étage inférieur dans la chapelle d’Adam.

## HACELDAMA

C’est dans une étendue rocailleuse située à l’extrémité orientale du versant sud de la vallée de la Géhenne que, selon une tradition remontant au IVème siècle, se situe " le champ du potier ", transformé en " champ du sang " ou Haceldama (Ac 1,19) après la remise de l’argent de la trahison de Judas (Mt 27,8). Une grotte, où les apôtres se seraient enfuis après avoir abandonné Jésus lors de son arrestation, est connue sous le nom de "refuge des apôtres".

## JÉRUSALEM

Capitale de la Judée, située à 50 kilomètres de la mer Méditerranée et à 22 kilomètres de la mer Morte. Elle se situe sur la ligne de partage des eaux et présente un relief fort prononcé car la ville s’élève sur deux promontoires rocheux, séparés par la dépression du Tyropéon, aujourd'hui pratiquement comblée :

1. sur un versant verdoyant et arrosé, le promontoire occidental avec la ville haute (jusque 780 m) contourné par la vallée de la Géhenne ou Hinnom

2. le promontoire oriental (ville basse) constitué par le mont Sion (660 m) et le mont Moriah, où s’élève le Temple (entre 720 et 740 m)

A l'est, en-dehors de la ville antique, une autre vallée, celle du Cédron (entre 610 et 690 mètres d’altitude) au pied d'un versant presque désertique culminant au Mont des Oliviers (815 m) . Vers le sud, ce ravin rejoint la vallée de la Géhenne.

## Figure 26 Carte de la Jérusalem hérodienne

Source : Bargil PIXNER, Avec Jésus à Jérusalem, Corazin, 1996

[[img:/courses/geographie-nouveau-testament/p064_1.webp|]]

## Figure 27 Les vallées de Jérusalem

Source : Guide Gallimard de Terre Sainte

[[img:/courses/geographie-nouveau-testament/p064_2.webp|]]

## Figure 28 Schéma des murs de Jérusalem

Source : Jacqueline GENOT-BISMUTH, Jérusalem ressuscitée, FX de Guibert, 1992

[[img:/courses/geographie-nouveau-testament/p065_1.webp|]]

L’historien juif Flavius JOSÈPHE (1er siècle après Jésus-Christ), lors du siège en 70 de la ville de Jérusalem par les Romains nous rapporte que trois murs entouraient la ville à cette époque :

• le Premier Mur, que de nombreuses fouilles ont mis à jour en plusieurs endroits, est bien connu sauf pour sa jonction avec l’enceinte du Mont du Temple à l’est. Il date sans doute du roi EZÉCHIAS et fut restauré par les Hasmonéens.

• le Deuxième Mur, qui date probablement du temps d’HÉRODE le Grand, n’a pas encore livré de vestiges évidents. Il devait relier le Palais supérieur d’HÉRODE à l’ouest avec la forteresse Antonia, à l'est. C’est à l’intérieur de cette espace que se trouvaient des marchés mais à l’extérieur que se situait le Golgotha.

• le Troisième Mur, commencé par HÉRODE AGRIPPA I (41-44), interrompu par l’empereur CLAUDE et achevé en 66, au début de la révolte contre Rome, est controversé quant à son tracé. Certains chercheurs le confondent avec l’actuelle enceinte turque alors que la majorité d’entre eux estime qu’il se trouvait près de trois cent mètres plus au nord.

Hérode le Grand a fait construire l’Antonia ainsi qu’un palais forteresse défendu par trois grandes tours. A l’époque du Christ, les murailles de la ville s’étendaient au sud jusqu’au confluent du Cédron et de la Géhenne alors qu’au nord, le Golgotha se trouvait en-dehors des remparts. Cette situation persistera jusqu’à la construction du rempart septentrional par Mt 2,1 et Lc 13,14). À l'époque de Jésus, la ville était dotée d'un grand Temple (Mc 11,11 et 11,15), unique lieu de culte, vers lequel les Juifs montaient (Mc 10,32) notamment à l'occasion des trois grandes fêtes de pèlerinage : Pâque, Pentecôte et Tentes (Dt 16,6). A ces différentes occasions, aux trente ou quarante mille habitants de la ville venaient s’ajouter de cent à deux cent mille pèlerins ; cette foule pouvait constituer une menace pour les autorités juives et romaines. Aussi le gouverneur venait s’installer avec des troupes soit dans l’ancien palais d’Hérode le Grand, soit dans la forteresse Antonia.

C’est dans cette ville que Jésus vécut ses derniers moments, sa passion, sa mort et sa résurrection.

Principaux lieux mentionnés dans le Nouveau Testament : l’Antonia, la piscine Bethesda, Gethsémani, le Golgotha, la Géhenne, Haceldama, le mont des Oliviers, le Temple.

Localités autour de Jérusalem :

• à l'ouest : Emmaüs et Ein Karem

▪ au nord : Sichem et la Samarie

▪ au nord-est : Jéricho et le mont de la Tentation ( ou de la Quarantaine)

• immédiatement à l'est : le mont des Oliviers, Bethphagée et Béthanie avec le tombeau de Lazare

• au sud : Bethléem et Hébron

## OLIVIERS (MONT DES)

[[img:/courses/geographie-nouveau-testament/p067_1.webp|]]

Située à l’est de Jérusalem dont elle est séparée par la vallée du Cédron large d’environ huit cent mètres, cette colline (Mt 21,1 ; Mc 11,1; Lc 19,29), à mille cinq cent mètres du Temple, se constitue de trois sommets : le Scopus au nord, le Mauvais Conseil au sud et le mont des Oliviers proprement dit au centre (818 mètres d’altitude). Sur le sommet de ce dernier se trouve la chapelle de l’Ascension (Ac 1,9-12) construite au IVème siècle, un petit octogone à ciel ouvert, où le Christ aurait laissé l'empreinte de ses pieds avant de quitter les siens. Depuis 1198, l'édifice a été recouvert d'une coupole et transformé en mosquée. Un peu plus bas se dressent l'église Dominus Flevit et l’église du Pater, bâtie en 1868 sur le lieu où, selon la tradition, Jésus enseigna cette prière à ses disciples (Lc 11,1). Au pied du mont des Oliviers, se situent le jardin de Gethsémani et le tombeau de la Vierge Marie. À l’époque du Christ, le Mont des Oliviers portait le nom hébraïque de " Mont de l’Onction ". C’était le lieu d’accomplissement solennel du rite rarissime de la vache rousse, indispensable à la fabrication des eaux lustrales nécessaires à la purification majeure du Temple.

## PATER NOSTER

La basilique Eleona ou église du Pater se dresse sur les pentes du mont des Oliviers, au-dessus de la grotte du même nom (selon le grec elaion " [la grotte du jardin] des oliviers " ou elyona en araméen " la très haute ") où, selon une tradition tardive remontant aux Croisés, Jésus apprit à ses disciples la prière du Notre Père (Mt 6,9-13). C’est là aussi, selon EUSÈBE de Césarée vers 312, qu’il aurait prédit la destruction de Jérusalem et annoncé son retour à la fin des Temps (Mt 24,1-3 ; Lc 21,5-7). Une première église, construite par l’empereur romain CONSTANTIN au IVème siècle fut détruite par les Perses en 614 et reconstruite par les croisés au XIIème siècle. Aujourd’hui la basilique fait partie d’un monastère de carmélites fondé en 1875 ; sur les murs du cloître figure la célèbre prière du Notre Père en plus de soixante langues, dont une traduction récente en araméen, la langue parlée par le Christ.

## SÉPULCRE (SAINT) Figure 29 Saint sépulcre : répartition actuelle

Source : Terre Sainte, Guide Gallimard, d'après PIERROTTI

[[img:/courses/geographie-nouveau-testament/p068_1.webp|]]

## Figure 30 Saint Sépulcre : constructions de Constantin

Source : Jacques THOMAS, Jérusalem traditionnelle et initiatique, Jean-Cyrille Godefroy,1995

[[img:/courses/geographie-nouveau-testament/p069_1.webp|]]

La basilique du Saint-Sépulcre recouvre et réunit ce qui reste de la colline du Golgotha où le Christ fut crucifié et le tombeau où son corps fut déposé et qui fut retrouvé vide (Lc 23,33 ; Mt 27,33).

Selon Jn 19,20 la crucifixion eut lieu hors de la cité mais à proximité des murailles. Or ce site se situe presque au centre de la vieille ville actuelle de Jérusalem. Toutefois des restes d’anciens murs ont été retrouvés à proximité.

De plus la présence d’anciennes tombes juives à l’intérieur de l’enceinte de l’église confirme que ce lieu se trouvait à cette époque hors de la ville car la loi juive n’autorisait pas l’ensevelissement des morts à l’intérieur du périmètre de la ville sainte.

Vers 135, l’empereur romain HADRIEN fit recouvrir les lieux et y érigea un temple dédié à Jupiter. Loin de détruire le site le plus sacré de la chrétienté, cette action la préserva au contraire. Elle permit à l’empereur CONSTANTIN de bâtir en 324, sur l’emplacement du calvaire et du tombeau, la basilique du Saint Sépulcre, plus correctement appelée basilique de l’Anastasis, " la Résurrection " en grec. Les édifices construits par CONSTANTIN comportaient un atrium à trois portiques, un petit monument couvrant le Golgotha dans le coin sud-est et une église tournée vers le tombeau, recouvert d’une coupole. Cette basilique fut détruite par les Perses en 614, reconstruite ensuite fort modestement et rasée par le calife HAKEM en 1009. Elle fut restaurée par les Croisés à partir de 1048, sous une forme qui s’est conservée jusqu’à notre époque, malgré les ajouts ultérieurs, en réunissant sous le même toit, le tombeau, l’atrium et le Golgotha mais sans la basilique primitive.

Selon le Statu-quo de 1852 et l’accord plus récent de 1959, l’église est mise à la disposition de plusieurs communautés chrétiennes qui y possèdent leurs propres chapelles : catholique, grecque orthodoxe, arménienne, syrienne, copte et éthiopienne. Les trois premières administrent également les zones communes de passage. Conformément aux traditions juives, la tombe comprenait deux parties : une chambre où se réunissait la famille lors des fêtes, correspondant à la chapelle de l’Ange actuelle et une seconde avec une plate-forme aménagée pour recevoir le corps.

1 Parvis 7 Rocher du Golgotha 11 Tombeau du Christ , chapelle copte et rotonde de l'Anastasis 14 Choeur des Grecs 20 Chapelle sainte HÉLÈNE 21 Invention de la Vraie Croix

Cette disposition classique se retrouve dans la " Tombe du jardin ", au nordest de la porte de Damas.

Cet endroit, bien conservé, donne une bonne idée de ce que devait être un tombeau à l’époque du Christ mais ne peut pas être le lieu de la mort de Jésus comme l’affirment certaines églises protestantes.

## Figure 31 Saint sépulcre : coupe est - ouest

Source : Jacques THOMAS, Jérusalem traditionnelle et initiatique, Jean-Cyrille Godefroy,1995

[[img:/courses/geographie-nouveau-testament/p071_1.webp|]]

Détruite en 1009 elle aussi, la tombe ne contient plus qu’une dalle de marbre recouvrant le rocher d’origine, sous un édifice en marbre de style baroque, d’origine russe et datant de 1810. Celui-ci se situe lui-même sous la vaste rotonde de l’Anastasis. Dans une crypte excentrée par rapport au reste de la basilique appartenant à la communauté arménienne, l’impératrice HÉLÈNE, mère de CONSTANTIN, fit construire la chapelle de l’invention de la Croix, en souvenir de la redécouverte de la vraie Croix par ses soins.

## SILOÉ (PISCINE DE)

Au VIIIème siècle avant Jésus-Christ, le roi EZÉCHIAS fit construire un tunnel de cinq cent trente mètres de long pour faciliter et protéger l’accès à la fontaine de Gihon, l’unique source d’eau de la ville de Jérusalem. Au débouché du tunnel il fit également construire une piscine, dite de Siloé dont le nom signifie " l’envoyé ".

Lors de la fête des tentes, les prêtres descendaient chaque jour à la piscine de Siloé pour y puiser de l’eau et la répandre ensuite sur l’autel dans le Temple. C’est à cet endroit et dans ce contexte liturgique que se situe le célèbre épisode de l’aveugle-né guéri par Jésus en Jn 9,1-40.

De même, c’est avec l’eau de cette piscine que l’on fabriquait l’eau lustrale, en y mêlant de la cendre de la vache rousse.

Une église, construite en ces lieux au Vème siècle, fut détruite par les Perses en 614 et ne fut plus jamais reconstruite.

## SION

A l’époque de David, Sion est le nom qui désigne l’éperon rocheux de 4 ou 5 ha, appelé également Ophel, situé entre la vallée du Cédron et celle du Tyropéon, sur lequel le roi bâtira sa capitale, Jérusalem.

Au 2ème siècle de notre ère, ce nom sera donné à la haute colline, à l’ouest du Tyropéon, où se situent également le Cénacle, la maison de Caïphe et la basilique de la Dormition.

## TEMPLE

PRESENTATION

La tradition juive a identifié le mont qui domine la vallée du Tyropéon à Jérusalem avec le mont Moriah où ABRAHAM avait décidé d’immoler son fils ISAAC (Gn 22,1-22). C’est à cet endroit également que se situait l’aire d’ARAUNA le Jébuséen que DAVID acquit à la fin de son règne (2S 24,1) pour y édifier un temple à YHWH. Mais c’est son fils SALOMON qui réalisera ce projet en construisant le Temple, magnifique édifice qui sera détruit par la roi de Babylone, NABUCHODONOSOR en 586 avant Jésus-Christ. Bien que relevé par ZOROBABEL, il ne retrouvera sa splendeur que grâce au roi HÉRODE le Grand, de 20 avant Jésus-Christ jusqu’à 70 après Jésus-Christ, date de sa destruction par les troupes romaines de TITUS. Celle-ci ne laissèrent que l’esplanade actuelle et le Mur Occidental, appelé improprement Mur des Lamentations.

Celui-ci comprend, outre trois rangées supérieures constituées de petites pierres de restauration, une trentaine d’assisses d’époque hérodienne, formées par d’énormes pierres à bossage plat soit une vingtaine de mètres actuellement visibles et une quinzaine sous le niveau du sol moderne.

C’est cette merveille, appelée habituellement le Second Temple, que connut Jésus et ses disciples (Jn 7,37-39 : l’Eau vive ; Jn 2,13-21 : les vendeurs). Après sa profanation par l’empereur HADRIEN en 135, le mont MORIAH resta à l’abandon jusqu’à l’arrivée des arabes au VIIème siècle qui y édifièrent deux importants monuments toujours existants : le Dôme du Rocher et la mosquée El- Aqsa.

## Figure 32 Plan du Temple sous le roi Hérode Source : Bargil PIXNER, Avec Jésus à Jérusalem, Corazin, 1996

[[img:/courses/geographie-nouveau-testament/p073_1.webp|]]

## La pente générale du terrain étant orientée vers le sud, HÉRODE fit reposer l’esplanade dans cette direction sur de gigantesques voûtes murées appelées conventionnellement les écuries de Salomon ; vers le nord, au contraire, il fit entamer la colline de Bethesda pour y construire la forteresse Antonia. L’ensemble, d’une superficie d’environ 14 hectares, était appelé le Mont du temple. Il formait et forme encore un trapèze d’environ 500 mètres sur 300, de structure concentrique, se présentant comme une succession de places et d’enceintes, permettant le passage progressif du profane au sacré , selon sept niveaux successifs:$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('836db8f5-c2c2-5661-892d-8a39cfe16381:7', '836db8f5-c2c2-5661-892d-8a39cfe16381', 7, $bl$GLOSSAIRE TOPOGRAPHIQUE DE JÉRUSALEM (NOUVEAU TESTAMENT) (2)$bl$, $bl$## Figure 33 Reconstitution du Temple sous Hérode Source : CD-ROM de la "Cité de l'Évangile " (Roubaix)

[[img:/courses/geographie-nouveau-testament/p074_1.webp|]]

▪ Un ensemble de portiques extérieurs, formant une première enceinte : le parvis des Gentils.

▪ Une seconde enceinte surélevée, réservée aux membres d’Israël et interdite aux païens

▪ A l’intérieur de cette dernière, le Temple proprement dit décomposé en plusieurs espaces et salles Voici quelques détails, de l’extérieur vers l’intérieur, du moins sacré vers le plus sacré, selon sept degrés successifs.

L’Esplanade actuelle ou Haram es Sharif forme un trapèze irrégulier, mesurant à l’est 462 mètres, à l’ouest 491 mètres, au sud 281 mètres et au nord 310 mètres. Les dimensions de l’Esplanade du Temple d’Hérode ne devaient pas être très différentes, soit cinq fois la superficie de l’Acropole d’Athènes ce qui en fait le sanctuaire le plus étendu de l’antiquité classique. Elle était entourée de portiques (3), sorte de galeries soutenues par des colonnes, de dimensions différentes. Celui de l’est, le portique de Salomon, qui faisait face au mont des Oliviers, était plus bas pour ne pas gêner la vue alors que celui du sud, le Portique Royal ou Basilique (2), beaucoup plus haut, s’élevait sur deux étages. Au coin nord-ouest se dressait la forteresse Antonia qui, du haut de sa butte, dominait les environs et au sud-est le Pinacle (Mt 4,5 ; Lc 4,9), l’endroit le plus élevé où l’on pouvait monter et d’où un prêtre annonçait le shabbat en sonnant de la trompe.

De la terrasse du Pinacle jusqu'au niveau du Cédron, la dénivellation atteignait pratiquement 90 mètres, dont 45 mètres pour les murailles ellesmêmes.

## L’ESPLANADE Figure 34 Accès à l'esplanade du Temple

Source : Michael AVI-YONAH, Guide illustré de la reconstitution de la Jérusalem antique, Palphot, Israël.

[[img:/courses/geographie-nouveau-testament/p075_1.webp|]]

## Les chiffres correspondant sont sur fond grisé dans le texte

L’accès à cette Esplanade se faisait par de nombreuses portes :

▪ Au nord, une liaison par un escalier grimpant jusqu’à l’Antonia et la Porte des Brebis ou de Tadi (8)

▪ À l’est, vers le Mont des Oliviers, la célèbre Porte Dorée

(9) qui existait déjà à l’époque romaine. Elle fut murée par la suite pour empêcher le retour du Messie qui devait passer par ce chemin.

▪ Au sud-est, une porte surélevée permettant un accès au Portique Royal

▪ Au sud, la Porte Triple (à droite, pour l’entrée) et la Porte Double (à gauche, pour la sortie), conduisant directement au parvis des Gentils en passant pardessous le Portique Royal. Elles étaient en relation avec un dispositif de rampes, d’escaliers monumentaux et de bains de purification récemment mis à jour et constituaient l’accès principal au Temple ; elles portaient l’appellation de Portes de Hulda (1), du nom du mausolée de la prophétesse de l’époque du roi JOSIAS qui se trouvait à proximité.

• A l’ouest, quatre portes s’ouvraient le long du Mur Occidental : o Au coin sud-ouest, un escalier en forme de L reposant sur des arches dont la plus haute s’élevait à 25 mètres au-dessus du sol, reliait la rue du Tyropéon au Portique Royal par la porte Coponius . Les restes portent le nom d’Arche de ROBINSON (4).

o Une seconde porte s’ouvrait au niveau de cette même rue, d’une hauteur de 11 mètres pour une largeur de 5 mètres. Elle donnait accès à l’Esplanade par un passage souterrain d’une vingtaine de mètres, prolongé vers le sud par une rampe en pente et à angle droit, de 16 mètres de long. C’est la porte de BARCLAY (5). o Vers le milieu, un pont reliant la ville haute au mont du Temple en passant par-dessus la vallée du Tyropéon : les voûtes existantes portent le nom d’Arches de WILSON. (6) Cette affirmation est toutefois contestée par l’archéologue BEN DOV qui y voit un autre escalier.

o Une quatrième porte, située au nord des trois autres, donnait peutêtre directement accès à l’enceinte intérieure du Temple. Une arche, ajoutée par les Croisés par dessus la porte, a été appelée porte de WARREN. (7)

## DESCRIPTION DES PARVIS

Entre l’espace profane ("hol" en hébreu) accessible aux païens, appelé Parvis des Gentils et l’espace sacré ("qodes" en hébreu) s’étendait un espace intermédiaire, le Hel (20), constitué par une plate-forme surélevée de 6 coudées (3,7 mètres). C’était le septième niveau de sacralité, le moins important. Le Hel conduisait aux neuf portes de l’enceinte sacrée intérieure. La plus importante, située dans l’axe du Temple, portait le nom de Belle Porte ou Porte orientale. C’est là qu’eut lieu la guérison du paralytique décrite en Ac 3,6-8 ; les autres étant des portes latérales sans doute utilisées par les prêtres dans l’exercice de leurs fonctions. On accédait au Hel par des marches et devant celles-ci le septième niveau de sacralité était délimité par le Soreg (21) (mot hébreu), mur bas fait de colonnettes d’ 1,3 mètre de hauteur environ, réunies par des stèles où étaient gravée en grec et en latin l’interdiction faites aux païens d’y pénétrer. Le Soreg était percé de treize entrées mais sa disposition exacte reste mal connue.

A l’intérieur du Parvis des Gentils et complètement entouré par lui, était inscrit de manière décentrée l’enceinte intérieure du Sanctuaire qui se subdivisaient en plusieurs parties, à accès strictement réglementé :

Le Parvis des Femmes (13) (F), constituant le sixième niveau de sacralité, délimité par la Belle Porte et la Porte de Nicanor (12) du côté opposé, auquel avait accès les femmes en état de pureté rituelle. C’était une cour carrée de 135 coudées de côté, soit environ 60 mètres, avec quatre grandes salles d’angle entourées d’un portique :

▪ Au nord-ouest la salle des lépreux (15) (19), réservée à la purification rituelle des lépreux par immersion dans un bain spécial situé dans cette salle. La législation du Lévitique (chapitres 13 et 14) incluait, outre la lèpre proprement dite qui était incurable à l’époque, de nombreuses maladies de la peau guérissables d’où ce passage possible de l’impur au pur.

▪ Au sud-ouest la salle aux huiles (18) (18). À la différence des autres qui étaient entièrement à ciel ouvert, cette salle était en partie recouverte par une petite terrasse qui permettait aux femmes d’observer les cérémonies qui se déroulaient dans le Parvis des Prêtres, en contrebas.

▪ Au sud-est la salle aux nazirs (17) (21). Ceux-ci, de sexe masculin, s’engageaient par vœu à de nombreuses abstinences pour devenir consacré à Dieu. Dans cette salle prévue à cet effet, le rite de passage inverse consistait en la coupe de la chevelure et au nettoyage de la tunique spéciale qu’ils portaient.

▪ Au nord-est la salle au bois (16) (20), réservée au tri, par les prêtres affligés d’une infirmité physique, du bois qui alimentait le foyer de l’autel. En effet, tout bois attaqué par la vermine devenait impur.

C’est à l’entrée de cette cour que se trouvaient également des troncs en forme de trompette, où les pèlerins pouvaient offrir leur contribution au trésor du Temple (Mc 12,43-44 : le don de la pauvre veuve). Quinze marches en amphithéâtre permettaient de monter vers une porte monumentale appelée Porte de Nicanor (17), en correspondance avec les quinze cantiques des degrés du livre des Psaumes. Elle était fabriquée en cuivre et portait le nom de son donateur, un juif d’Alexandrie. Sur celles-ci se tenaient le grand chœur des lévites, dirigé par un maître de chœur tandis en dessous se trouvait la salle des Lévites, servant au rangement des instruments de musique sacrée.

Le Parvis d’Israël (14) (E), cinquième niveau de sacralité, était réservé aux hommes et garçons juifs non prêtres, sans distinction de rang, pour leur permettre d’assister au culte du Temple. Long de 60 mètres sur 5, il se situait à 7 coudées (3,3 mètres) au-dessus du Parvis des Femmes et à 15 coudées (6,75 mètres) au-dessus du Hel. À l’inverse du précédent, il était étroit, couvert et entouré de colonnes.

Une balustrade de mosaïque d’une hauteur d’une coudée le délimitait du parvis suivant.

Le Parvis des Prêtres (D), quatrième niveau de sacralité, comprenait l’espace entre le Parvis d’Israël et l’endroit où la dernière marche de l’escalier d’accès au Temple venait buter sur l’autel. Réservé aux prêtres sans infirmités physiques et en état de pureté rituelle, il constituait le lieu de la réalisation des sacrifices représentés par

▪ L’autel (11) (12): au sud, de 32 coudées de côté et comportant trois étages en retrait l’un par rapport à l’autre, le foyer lui-même mesurant 24 coudées de côté. La hauteur totale était d’environ 10 coudées (4,3 mètres) et à 6 coudées du sol, se situait une sorte de chemin de ronde, le Sovev. Au sommet, des sortes de cornes d’une coudée de largeur s’élevaient aux quatre angles de l’autel. Sur le côté sud, on y accédait par une rampe d’accès (13) de 35 coudées de long, l’autel et la rampe étant construits avec des pierres brutes, non travaillées par l’homme.

▪ Les abattoirs sacrés, eux-mêmes constitués de deux parties :

▪ une série d’anneaux qui servaient à maintenir les animaux, la tête vers l’autel, pour procéder à leur égorgement rituel (14) une série de huit tables d’écorchage et de découpe des quartiers de viande sacrée à présenter sur l’autel. (15)

▪ On peut y ajouter, vers la gauche, le kiyor (16), un bassin à douze becs servant pour la purification des mains et des pieds des prêtres ainsi que près de la porte de Nicanor, l’estrade de prédication (I) servant à la récitation, par les Lévites, des Psaumes d’accompagnement. Surélevée, on y accédait par trois marches d’une demi coudée.

Une douzaine de salles se trouvaient réparties le long de l’enceinte intérieure, sur trois côtés sauf à l’ouest. Citons en autre :

▪ Au coin sud-ouest, la salle à la Pierre de taille, siège du grand sanhédrin de 70 membres, endroit où les neuf prêtres officiant du matin venaient réciter le Shema, profession de foi d’Israël ainsi que le Décalogue et les bénédictions (3)

▪ La salle des Facteurs des pains de proposition, sorte de boulangerie sacrée où se préparaient et se cuisaient les douze pains de proposition exposés sur la table de l’Hekhal (7)

▪ la salle de préparation des galettes, offrande complémentaire à celle de l'agneau quotidien (10)

▪ La salle contenant le sel nécessaire pour les sacrifices (4)

▪ La salle où la panse et les intestins des animaux sacrifiés sur les abattoirs sacrés étaient vidés et nettoyés (6)

▪ la salle où les peaux des animaux sacrifiés étaient traitées au sel puis séchées.

C’est là également que le grand prêtre changeait de vêtement lors de la fête de l’Expiation (Yom Kippour). (5)

▪ Trois salles de garde, dont deux en terrasse à l’étage supérieur

▪ à droite de la porte de Nicanor, le vestiaire sacré du grand prêtre. (11)

[[img:/courses/geographie-nouveau-testament/p080_1.webp|]]

## Figure 35 Plan détaillé du Temple de Jérusalem

Source : Jacqueline GENOT-BISMUTH, Jérusalem ressuscitée, FX de Guibert, 1992. Chiffres et lettres en couleur blanche sur fond noir

## Figure 36 Plan détaillé du sanctuaire du Temple

Source : Jacques THOMAS, Jérusalem traditionnelle et initiatique, Jean-Cyrille Godefroy,1995

[[img:/courses/geographie-nouveau-testament/p081_1.webp|]]

Le Sanctuaire lui-même (20) était composé principalement de trois salles en enfilade :

▪ Le Porche (C) (" Oulam " en hébreu ) de 20 coudées de large sur 10 de profondeur et sur 60 coudées (livre d’Esdras) ou 100 coudées (traité Middoth pour le Temple d’Hérode) en hauteur soit 10 x 5 x 30 ou 50 mètres et un rapport de 2/3/4. C’est le troisième niveau de sacralité, avec l’escalier d’accès de 12 marches et de 3 mètres de dénivellation, s’étendant jusqu’à la limite de l’autel d’un côté et la porte de l’Hekhal de l’autre. Il est fort probable mais non certain qu’une chambre haute existait au-dessus du Porche, dans un massif de façade donnant sa hauteur à l’édifice. Deux colonnes, d’environ 12 mètres de hauteur totale, dont un chapiteau de deux mètres de diamètre étaient placées de chaque côté du porche, en avant de lui et ne supportant rien : Yakhin au sud et Boaz au nord.

▪ Le Saint (B) (" Hekhal " en hébreu) de 20 coudées de large sur 40 de profondeur et sur 30 coudées en hauteur soit 10 x 20 x 15 mètres et un rapport de 1/2/3. Il renfermait en son milieu l’Autel des parfums, revêtu d’or vers le sud, le célèbre chandelier à sept branches représenté sur les basreliefs de l’arc de TITUS à Rome et vers le nord la Table du pain de la Face ou pains de propositions. Ceux-ci, sans levain et au nombre de douze, étaient renouvelés à chaque sabbat comme offrande à Dieu ; ils ne pouvaient être mangés que par les prêtres. Cette pièce était fermée par une porte à deux ventaux et la lumière du jour y pénétrait par de nombreuses fenêtres.

C’est le deuxième niveau de sacralité, accessible uniquement aux prêtres désignés pour le service du culte, après purification des mains et des pieds.

▪ Le Saint des Saints (A) (" Debir " en hébreu) de 20 coudées de large sur 20 de profondeur et sur 20 coudées en hauteur soit 10 x 10 x 10 mètres soit un cube parfait plongé dans l’obscurité et un rapport de 1, représentant la plénitude de Dieu. Isolé de l’Hekhal par deux voiles séparés d’une coudée et non par un mur, le Debir était complètement vide lors de sa profanation par le général romain POMPÉE en 63 avant Jésus-Christ et à l’époque d’Hérode. Au contraire, sous SALOMON, il avait abrité l’Arche d’Alliance, où se trouvaient les Tables de la Loi ainsi que deux gigantesques statues de chérubins.

C’est le degré de sacralité maximale (premier degré), accessible uniquement au grand prêtre, une fois par an à la fête du Yom Kippour, pour y prononcer correctement le nom du Tétragramme divin (YHWH), afin d’obtenir l’expiation de toutes les fautes d’Israël.

Remarquons que le Hekhal et le Debir ont conservé les dimensions exactes du Temple de Salomon (voir dimensions en coudées ci-contre).

Enfin, sur trois côtés s’ouvraient trois étages de chambres, de 5 coudées de hauteur et de largeur croissante selon les étages, soit 5,6 et 7 coudées, dont la reconstitution demeure hypothétique.

## VIA DOLOROSA

" La voie douloureuse " en latin ou " Chemin de Croix ". C’est le nom donné à l’itinéraire traditionnel, depuis le Prétoire jusqu’au Calvaire, qu’emprunta Jésus, portant sa lourde croix, depuis le lieu de son jugement (Mc 15,1-20) jusqu’à celui de sa crucifixion et de son inhumation au Saint Sépulcre (Jn 19,16-22).

Quatorze emplacements marquent les quatorze stations traditionnelles de Jésus le long de la via Dolorosa, située dans les ruelles de la vieille ville de Jérusalem. Le parcours de cet itinéraire est arbitraire : il se fonde à la fois sur les récits évangéliques pour neuf stations et sur les affirmations de la Tradition pour cinq stations (les trois chutes de Jésus ou la rencontre avec Véronique). De plus le sol a été surélevé de plusieurs mètres depuis l’époque romaine.

## Figure 37 Les stations de la Via Dolorosa

[[img:/courses/geographie-nouveau-testament/p083_1.webp|Station Description Source Lieu traditionnel Jésus est condamné Cour de l’école coranique I Jn 19,13-16 à mort (Antonia) Jésus est chargé de]]

[[img:/courses/geographie-nouveau-testament/p084_1.webp|Jésus console les VIII femmes de Lc 23,27-31 Via Dolorosa Jérusalem Jésus tombe pour la IX Tradition Via Dolorosa troisième fois Jésus est d]]

Au XIIIème siècle, son point de départ a été fixé par la tradition franciscaine sur l’emplacement de l’ancienne forteresse de l’Antonia, recouvert aujourd’hui par le couvent des Sœurs de Sion, dit de l’Ecce Homo (" Voici l’homme " en latin par référence à Jn 19,5), le couvent franciscain de la Flagellation et une école musulmane.

D’autres hypothèses, plus récentes, situent le prétoire de Pilate au palais forteresse du roi HÉRODE le Grand, appelé également mais par erreur Tour de David, situé à l’ouest de la vieille ville. Dans ce cas le le chemin de croix serait long de 150 mètres à vol d’oiseau et sortirait par la porte des Jardins, au pied de la tour Hippicos . Cependant aucune tradition ancienne ne s’y rapporte. Ou bien au palais royal des Hasmonéens, situé plus près du Temple et dont l’emplacement est resté longtemps inconnu. Une ancienne tradition de Jérusalem connaît une église du Prétoire, appelée plus tard église Sainte-Sophie, située au nord-est de la célèbre basilique de l’empereur byzantin JUSTINIEN, la Haghia Maria Nea. L’emplacement de cette dernière a été retrouvé en 1970 lors des fouilles du quartier juif ce qui a conduit des archéologues à identifier le Prétoire de Pilate avec la belle et grande maison découverte lors de ces mêmes fouilles qui ne serait autre que l’ancien palais royal des rois hasmonéens. Dans ce cas, le chemin de croix, de moins de 500 mètres, passe par l’agora, une sorte de marché public et sort de la ville par la porte de Gennat ou porte du Jardin.

Cependant d’autres archéologues identifient les découvertes avec le palais du grand prêtre Anne et de sa famille, le Beth Hanin.

Toutefois la localisation traditionnelle ne peut pas être entièrement rejetée, avec un prétoire situé au nord de l’Antonia, un chemin de croix de 200 mètres et une sortie par la porte du Crâne ( ?).

## Sur les pas de Jésus

Les lieux suivants évoquent la vie et le ministère du Christ, selon un ordre relativement chronologique ? : localisation hypothétique ou plusieurs localisations possibles

* : localisation possible

** : localisation probable

1. * Jérusalem – église Ste Anne (Judée) : lieu traditionnel de la naissance de la Vierge Marie, dans la maison de ses parents Anne et Joachim

2. ** Nazareth – basilique de l’Annonciation (Galilée) : lieu où l’ange Gabriel apparut à Marie pour lui annoncer la naissance de Jésus

3. ? Ein Karem – église de la Visitation (Judée) : lieu de la visite de la Vierge Marie à sa cousine Élisabeth

4. ** Bethléem – basilique de la Nativité (Judée) : construite au-dessus de la grotte où la tradition situe la naissance du Christ

5. Bethléem – champ des bergers (Judée) : lieu de l’apparition de l’ange aux bergers pour leur annoncer la naissance du Christ

6. Sinaï – désert : traversée du désert du Sinaï pour se rendre en Égypte

7. * Nazareth – église-synagogue (Galilée) : annonce messianique de Jésus

8. ? rive du Jourdain (Galilée) : baptême de Jésus par Jean le Baptiste

9. ? mont de la Tentation (Judée) : lieu traditionnel de la tentation de Jésus au désert

10. ? Cana (Galilée) : lieu du premier miracle de Jésus

11. * mont des Béatitudes – chapelle des Béatitudes (Lac de Tibériade) : endroit où, selon la tradition, Jésus prononça le sermon sur la montagne

12. * Capharnaüm – synagogue (Lac de Tibériade) : centre du ministère de Jésus en Galilée.

13. * Tabgha – église de la Multiplication (Lac de Tibériade) : lieu traditionnel de la multiplication des pains et des poissons

14. ? Kursi (Lac de Tibériade) : endroit où Jésus exorcisa l’homme possédé d’un esprit impur

15. ? Banias (Gaulanitide) : endroit de la confession de Pierre

16. ? Naïn (Galilée) : endroit où Jésus ressuscita un jeune homme

17. ? Mont Thabor – basilique de la Transfiguration (Galilée) : lieu traditionnel de la Transfiguration du Christ

18. ** Sichar- puit de Jacob : lieu de la rencontre avec la Samaritaine

19. ** Jérusalem – piscine de Bethesda (Judée) : lieu de la guérison miraculeuse d’un infirme

20. ** Jérusalem – piscine de Siloé (Judée) : lieu de la guérison miraculeuse de l’aveugle-né

21. * Jérusalem – église Saint Lazare (Judée) : lieu du miracle de la résurrection de Lazare

22. * Jérusalem – église Pater Noster (Judée) : endroit où, selon la tradition, Jésus enseigna le Notre Père à ses disciples

23. * Jérusalem – église Dominus Flevit (Judée) : endroit où, selon la tradition, Jésus pleura sur Jérusalem

24. * Jérusalem – le Cénacle (Judée) : endroit où, selon la tradition, Jésus et ses disciples prirent leurs derniers repas

25. * Jérusalem – basilique de Gethsemani (Judée) : endroit traditionnel où Jésus passa ses dernières heures avec ses disciples avant son arrestation

26. *(*)Jérusalem – église Saint Pierre en Gallicante (Judée) : emplacement traditionnel de la maison de Caïphe où Pierre renia son maître

27. ? Jérusalem – Via Dolorosa (Judée) : itinéraire traditionnel de la Passion du Christ

28. ** Jérusalem – basilique du Saint Sépulcre : site traditionnel du crucifiement, de l’ensevelissement et de la résurrection du Christ.

29. ? Emmaüs (Judée) : apparition de Jésus à deux disciples après sa résurrection

30. * Tabgha – église de la Primauté de Pierre (Lac de Tibériade) : endroit où, après sa résurrection, Jésus se montra à ses disciples

31. ? Jérusalem – chapelle de l’Ascension (Judée) : lieu traditionnel d’où Jésus fut emporté au ciel

32. ? Jérusalem – église de la Dormition (Judée) : lieu traditionnel du dernier sommeil de Marie$bl$);

insert into public.manual_books (id, title, author, category, description, published, sort) values ('78fc4fee-7aa6-5d2c-8174-6131c3aff328', $bl$Étude de base de la Bible : le Nouveau Testament$bl$, $bl$Harvestime International Institute$bl$, 'course', null, true, 1330)
  on conflict (id) do update set title = excluded.title, author = excluded.author, category = excluded.category, description = excluded.description, published = excluded.published, sort = excluded.sort;
delete from public.manual_chapters where book_id = '78fc4fee-7aa6-5d2c-8174-6131c3aff328';
insert into public.manual_chapters (id, book_id, number, title, content) values ('78fc4fee-7aa6-5d2c-8174-6131c3aff328:1', '78fc4fee-7aa6-5d2c-8174-6131c3aff328', 1, $bl$COMMENT UTILISER CE MANUEL$bl$, $bl$## FORMAT DU MANUEL

Chaque leçon se compose comme suit :

Objectifs : Ce sont les buts que vous devriez atteindre en étudiant le chapitre. Lisez-les avant d’entamer la leçon.

Verset clé : Ce verset souligne le concept principal du chapitre. Mémorisez-le.

Contenu du chapitre : Étudiez chaque section. Utilisez votre Bible pour rechercher toutes les références non imprimées dans le manuel.

Autotest : Passez cet examen après que vous aurez fini d'étudier le chapitre. Essayez de répondre aux questions sans utiliser votre Bible ou ce manuel. Lorsque vous aurez fini l'autotest, vérifiez vos réponses dans la section de réponses fournies à la fin du livre.

Pour davantage d'étude : Cette section vous aidera à continuer votre étude de la Parole de Dieu, à améliorer vos qualifications d'étude, et à appliquer ce que vous aurez appris à votre vie et votre ministère.

Examen final : Si vous êtes inscrit à ce cours pour une admission, vous avez reçu un examen final avec ce cours. A la fin de ce cours, vous devriez passer cet examen et le renvoyer pour évaluation comme exigé.

## MATERIELS ADDITIONNELS REQUIS

Vous aurez besoin d'une version King James de la Bible.

## SUGGESTIONS POUR L'ÉTUDE DE GROUPE

## PREMIÈRE RENCONTRE

Ouverture : Ouvrez votre session avec la prière et les présentations. Familiarisez-vous les uns aux autres et enregistrez les étudiants.

Établir les procédures de groupe : Déterminez qui mènera les réunions, le moment, le lieu, et les dates pour les sessions.

Louange et adoration : Invitez la présence du Saint-Esprit dans votre séance de formation.

Distribuer les manuels aux étudiants : Présentez le titre, le format, et les objectifs du cours présentés dans les premières pages du manuel.

Faire la première tâche : Les étudiants liront les chapitres assignés et feront les autotests en prélude à la prochaine rencontre. Le nombre de chapitres que vous couvrirez par rencontre dépendra de la longueur des chapitres, du contenu, et des capacités de votre groupe.

## A PARTIR DE LA SECONDE RENCONTRE

Ouverture : Priez. Accueillez et enregistrez tous les nouveaux étudiants et donnez-leur un manuel. Faites la liste de présence. Prenez un moment de louange et d’adoration.

Révision : Présentez un bref résumé de ce que vous avez étudié lors de la dernière rencontre.

Leçon : Discutez chaque section du chapitre en vous servant des GRANDS TITRES EN LETTRES MAJUSCULES GRAS comme plan d’enseignement. Demandez aux étudiants leurs questions ou commentaires sur ce qu'ils ont étudié. Appliquez la leçon à la vie et au ministère de vos étudiants.

Autotest : Passez en revue les autotests que les étudiants ont réalisés. (NB : Si vous ne voulez pas que les étudiants aient accès aux réponses des autotests, vous pouvez enlever les pages de réponses à la fin de chaque manuel.)

Pour davantage d'étude : Vous pourriez faire ces projets sur une base collective ou individuelle.

Examen final : Si votre groupe est inscrit à ce cours pour l’admission, vous avez reçu un examen final avec ce cours. Reproduisez une copie pour chaque étudiant et faites-leur passer cet examen à la fin du cours.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('78fc4fee-7aa6-5d2c-8174-6131c3aff328:2', '78fc4fee-7aa6-5d2c-8174-6131c3aff328', 2, $bl$INTRODUCTION$bl$, $bl$Les nombreuses références faites à l’Ancien Testament par Jésus pendant son ministère terrestre montrent l’importance qu’il plaçait dans le fait de connaître le contenu des Saintes Ecritures. Parce que Jésus a mis l’accent sur l’importance de la Parole de Dieu aux hommes qu’il a formés, la Harvestime International Institute présente le cours intitulé "Etude de Base de la Bible" comme faisant partie de son programme de formation pour équiper des hommes et femmes afin d’atteindre leurs nations avec le message de Dieu.

Le premier volume, "Etude de Base de la Bible I", introduit la Bible et discute ses traductions et ses diverses versions. Il présente une vue générale de l’histoire biblique, la géographie et la vie aux temps de la Bible. Il fournit un plan pour chaque livre de l’Ancien Testament et enseigne des techniques de création de plan pour développer (accroître) ces esquisses fondamentales de la Parole de Dieu en des études plus détaillées.

Ce manuel, le volume deux, continue l’étude avec un plan pour chaque livre du Nouveau Testament. Les informations présentées sur chaque livre incluent l’auteur, les personnes à qui le livre fut écrit, le but du livre, le verset clé, une liste des personnages principaux, et un plan du contenu.

Un Principe de Vie et de Ministère est aussi formulé pour chaque livre. Ces principes sont des vérités fondaùmentales vitales pour la maturité chrétienne et le ministère que vous devriez chercher à incorporer dans votre propre vie. Des tableaux utiles, des cartes, et des échelles du temps résumant des faits importants dans une forme condensée sont aussi inclus dans les deux volumes de "Etude de Base de la Bible".

Le cours "Etude de Base de la Bible" est complémentaire du cours "Méthodes d’Etude Créative de la Bible". Tous ces deux cours sont conçus pour enrichir votre étude personnelle de la Parole de Dieu.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('78fc4fee-7aa6-5d2c-8174-6131c3aff328:3', '78fc4fee-7aa6-5d2c-8174-6131c3aff328', 3, $bl$OBJECTIFS DU COURS · INTRODUCTION AUX EVANGILES$bl$, $bl$A la fin de ce cours, vous serez capable de :

- Créer et développer des plans des livres de la Bible.

- Pour chaque livre du Nouveau Testament, énoncer les choses suivantes :

L’auteur

• A qui le livre fut écrit

• Quand il a été écrit

• Le but du livre

• Le verset clé

• Le principe de vie et ministère

•

- Poursuivre une étude plus détaillée de la Parole de Dieu à la fin de ce cours.

## INTRODUCTION AUX EVANGILES

Les quatre premiers livres du Nouveau Testament sont les Evangiles. Ces livres enregistrent la naissance, la vie, le ministère, les enseignements, la mort, et la résurrection de Jésus Christ. L’approche de chaque livre diffère:

Matthieu : Met l’accent sur Jésus-Christ comme Roi et fut adressé spécialement aux Juifs. Le livre débute avec la généalogie royale et s’achève avec le Roi envoyant en mission Ses disciples.

Marc : Met l’accent sur Jésus Christ comme le Serviteur de Dieu et était dirigé aux Romains. Aucune généalogie n’est donnée dès lors que Jésus fut présenté comme un serviteur et que personne n’était intéressée par le pedigrée d’un serviteur. Le livre s’achève avec le Seigneur “oeuvrant avec eux”, travaillant comme un serviteur avec Ses disciples.

Luc : Présente Jésus-Christ comme le “Fils de l’homme”, l’homme parfait et serviteur des hommes imparfaits. Luc 3 retrace la généalogie de Jésus depuis Adams. Le livre de Luc prend fin avec cet homme parfait, Jésus, qui monte retrouver son Père dans le ciel.

Jean : Met l’accent sur Jésus dans sa position de Fils de Dieu. Le livre débute avec Jésus, le Verbe, révélé comme étant Dieu. Le verset final de Jean indique que le monde ne pourrait pas contenir tout ce qu’a fait Jésus durant son ministère terrestre. Ceci est une évidence de plus qu’Il était vraiment le Fils de Dieu.

## LES SECTES JUIVES

Les Juifs du temps du Nouveau Testament appartenaient à différentes sectes ou groupes. Les groupes suivants sont mentionnés dans les Evangiles:

Les Pharisiens: Leur religion est centrée sur l’obéissance à la loi qu’ils ont interprétée, entendue, suivie et appliquée. Ils ont suivi non seulement la loi écrite, mais aussi la tradition orale qui a été transmise de génération en génération. Ils étaient le plus grand groupe de Juifs et le plus influent. Ils croyaient à la résurrection après la mort.

Les Sadducéens: Ils étaient le groupe qui gouvernait. Ils ne croyaient pas à la résurrection. Ils acceptaient uniquement l’enseignement écrit dans la loi et non ce qui avait été transmis oralement. Ils étaient politiquement alignés avec les Romains qui gouvernaient Israël au temps du Christ.

Les Essences: Ceux-ci étaient des stricts légalistes qui cherchaient deux messies à venir. Ils vivaient dans des communautés pratiquant la ségrégation.

Les Zélotes: Ils étaient des fanatiques nationalistes qui préconisaient la violence comme moyen de libération de l’empire Romain.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('78fc4fee-7aa6-5d2c-8174-6131c3aff328:4', '78fc4fee-7aa6-5d2c-8174-6131c3aff328', 4, $bl$CHAPITRE UN — MATTHIEU$bl$, $bl$## OBJECTIFS:

Au terme de ce chapitre, vous serez à mesure de :

Nommer l’auteur du livre de Matthieu.

Identifier à qui fut écrit le livre de Matthieu.

Enoncer le but pour le livre de Matthieu.

Ecrire de mémoire les versets clés du livre de Matthieu.

Enoncer le principe de vie et de ministère pour le livre de Matthieu.

## INTRODUCTION

AUTEUR : Matthieu

A QUI : A tous les croyants, bien que le premier public cible était les Juifs à qui il a présenté Jésus comme le Messie, le Fils de David.

BUT: Présenter le ministère de Jésus accentuant sur son rôle en tant que Roi des Juifs.

VERSET CLÉS: 28:19-20

PRINCIPE DE VIE ET DE MINISTERE : La dernière mission de Jésus à Ses disciples était d’aller dans toutes les nations avec l’Evangile.

PRINCIPAUX PERSONNAGES : Jésus, les douze disciples.

## PLAN Première Partie: La Généalogie du Roi: 1:1-17

I. Introduction 1:1

II. Les personnes dans la généalogie 1:2-16

III. Le plan de la généalogie 1,17

## Deuxième Partie: La Naissance du Roi: 1:18 - 2:23

I. La conception 1:18-23

II. La naissance: 1:24-25

III. Evènements liés à la naissance : 2:1-23

A. Visite des hommes sages et le complot d’Hérode : 2 : 1-12

B. La fuite en Egypte: 2 : 13-15

C. La revanche d’Hérode 2 : 16-18

D. Retour à Nazareth 2 : 19-23

## Troisième Partie: Préparation 3:1-4:11

I. Préparation pour la venue du Roi : 3 : 1-17

A. Le ministère et le message de Jean-Baptiste : 3 : 1-12

B. Le Baptême du Roi: 3 : 13-17

II. Préparation du Roi: 4 : 1-11

A. Sa nature humaine attaquée par Satan : 4 : 1-4

B. Sa nature divine attaquée par Satan : 4 : 5-7

C. Sa Seigneurie attaquée par Satan : 4 : 8-11

## Quatrième Partie: Ministère du Roi dans la Galilée 4:12-13:58

I. Un appel à la repentance : 4 : 12-17

II. Quatre pêcheurs appelés à être disciples : 4 : 18-22

III. Succès prématuré et renommée: 4 : 23-25

IV. Principes de conduite pour les citoyens du Royaume 5 : 1 – 7 : 28

A. Attitudes qui devraient caractériser les citoyens du Royaume 5:1-12

B. Le témoin des citoyens du Royaume : lumière et sel 5 : 13-16

C. Les principes du Royaume en relation avec la loi et les prophètes : 5:17-48

1. La loi de Dieu en général : 15 : 17-20

2. La nouvelle loi : 15 : 21-48 a- Le meurtre : 15 : 21-26 b- L’adultère : 15 : 27-30 c- Le divorce : 15 : 31-32 d- Les serments : 15 : 33-37 e- Le traitement des autres : 15:38-48

D. Trois attitudes d’adoration (culte) dans le Royaume : 6:1-18

1. Donner : regarder vers l’extérieur : 6:1-4

2. Prier : regarder vers le haut : 6:5-15

3. Jeûner : regarder vers l’intérieur : 6:16-18

E. Les priorités pour les citoyens du Royaume : 6:19-33

1. En relation aux valeurs : 6 : 19-21

2. En relation au service : 6 : 22-24

3. En relation aux besoins matériels : 6 : 25-34

4. La bonne priorité : le Royaume : 6 : 33

F. Conduite convenable pour les citoyens du Royaume : 7:1-29

1. Juger: 7:1-5

2. Se soucier pour ce qui est saint : 7 : 6

3. Prière : 7 : 7-12 a- Trois sortes de prières : demander, chercher, frapper : 7 : 7-8 b- Une comparaison entre la réponse des pères naturels et celle du Père Divin : 7 : 9-11

G. Des avertissements spéciaux aux citoyens du Royaume : 7 : 13-29

1. Deux portes : 7 : 13-14

2. Faux prophètes : 7 : 15-20

3. La preuve de l’homme de Dieu : faire sa volonté : 7 : 21-23

4. Une comparaison des hommes sages et étourdis : 7 : 24-27

H. Etonnement à la doctrine de Jésus : 7 : 28-29

V. L’autorité du Roi : 8 : 1 – 9 : 38

A. L’autorité sur la maladie : 8 : 1-17

1. Guérison d’un lépreux : 8 : 1-4

2. Guérison du serviteur du centurion : 8 : 5-13

3. Guérison de la belle-mère de Pierre : 8 : 14-15

4. Guérison de tous types de maladies : 8 : 16-17

B. Autorité sur ses disciples : 8 : 18-22

C. Autorité sur les éléments naturels : 8 : 23-27

D. Autorité sur les démons : 8 : 28-34

E. Autorité sur le péché : 9 : 1-8

F. Autorité sur les hommes : 9 : 9-17

1. L’appel de Matthieu : 9 : 9

2. Manger avec les pécheurs : 9 : 10-13

3. Répondre à un défi : 9 : 14-17

G. Autorité sur la mort : la fille du Souverain : 9 : 18-19 ; 23-26

H. Autorité sur les conditions physiques : 9 : 20-38

1. Une femme avec une perte de sang : 9 : 20-22

2. La cécité : 9 : 27-31

3. La surdité et la possession de démon : 9 : 32-34

4. La compassion de Jésus : 9 : 35-38

VI. Envoyé en mission par le Roi : 10 : 1-42

A. Les douze missionnaires et leur autorité : 10 : 1-4

B. Les instructions pour leur voyage : 10 : 5-42

1. Où aller : 10 : 5-6

2. Le ministère : 10 : 7-8

3. Instructions matérielles : 10 : 9-15

4. Instructions spirituelles : 10 : 16-42

VII. Les attitudes envers le Royaume : 11 : 1-30

A. Le Royaume mal compris : 11 : 1-11

B. Le Royaume perverti : 11 : 12-19

C. Le Royaume rejeté : 11 : 20-24

D. Le Royaume accepté : 11 : 25-30

VIII. Controverses avec les Pharisiens : 12 : 1-14

IX. Le péché impardonnable : 12 : 22-37

X. La réponse du Christ aux demandes des Pharisiens : 12 : 38-45

XI. La priorité du spirituel sur les relations dans le Royaume : 12 : 46-50

XII. Les paraboles du Royaume : 13 : 1-5

A. La parabole du semeur : 13 : 1-9

B. La raison pour parler en paraboles : 13 : 10-17

C. Interprétation de la parabole du semeur : 13 : 18-23

D. La parabole de la mauvaise herbe : 13 : 24-30

E. La parabole de la graine de moutarde : 13 : 31-32

F. La parabole du levain : 13 : 33

G. Un résumé concernant les paraboles : 13 : 34-35

H. Interprétation de la parabole de la mauvaise herbe : 13 : 36-43

I. La parabole du trésor caché dans un champ : 13 : 44

J. La parabole de perles de grandes valeurs : 13 : 45-46

K. La parabole du filet : 13 : 47-50

L. Les remarques de conclusion des paraboles : 13 : 51-52

XIII. La réception du Roi dans sa demeure : 13 : 53-58

## Cinquième Partie: Ministère dans les régions proches de Galilée

14:1-18:35

I. La mort de Jean le Baptiste : 14 : 1-12

II. Le retrait de Jésus de l’autre côté de la mer : 14 : 13 – 15 : 20

A. Nourrir les 5.000 : 14 : 13-21

B. Suivre pour du pain et des poissons : 14 : 22-23

C. Marcher sur l’eau : 14 : 24-33

D. Ministère en Génésareth : 14 : 34-36

E. Controverses avec les Pharisiens et les Scribes : 15 : 1-20

III. Le retrait de Jésus dans la région de Tyr et Sidon : 15 : 21-28

A. Les femmes de Tyr et Sidon 15 : 21-28

IV. Le retrait de Jésus au voisinage de Decapolis : 15 : 29-38

A. Ministère de guérison près de la mer de Galilée : 15 : 29-31

B. Nourrir les 4.000 : 15 : 32-38

V. Ministère dans les régions de Magadan : 15 : 39 – 16 : 4

VI. Avertir les disciples concernant les Pharisiens et les Sadducéens :

16:5-12

A. Chercher un signe 16 : 1-4

B. Avertir concernant leur doctrine : 16 : 5-12

VII. Retrait à Caesarea-Philippi : 16 : 13 – 17 : 21

A. Tester les disciples : 16 : 13-20

B. L’annonce de sa mort, sa résurrection et son retour : 16 : 21-28

C. La transfiguration : 17 : 1-13

D. Guérir d’une folie : 17 : 14-20

VIII. Une brève visite à Galilée : 17 : 22 – 18 : 35

A. Un mémorial de sa mort et sa résurrection 17 : 22-23

B. Payer la taxe du temple 17 : 24-27

C. Une leçon de la grandeur 18 : 1-6

D. Avertissement concernant les offenses : 18 : 7-9

E. Parabole de la brebis égarée : 18 : 10-14

F. Régler les disputes parmi les citoyens du Royaume : 18 : 15-35

1. Comment régler les disputes : 18 : 14-17

2. Les responsabilités et les privilèges des citoyens du Royaume : 18:18-20

3. Une question sur le pardon : 18 : 21-22

4. Le Roi et ses débiteurs : 18 : 23-35

## Sixième Partie: Ministère du Roi dans la Peré: 19: 1-20: 34

I. Guérir les multitudes en Judée : 19 : 1-2

II. La question concernant le divorce : 19 : 3-12

III. Les enfants bénis par Jésus : 19 : 13-15

IV. Entrevue avec un jeune riche souverain : 19 : 16-22

V. Le péril des riches : 19 : 23-30

VI. Parabole du propriétaire de la vigne : 20 : 1-16

VII. Mort imminente et resurrection prochaine de Jésus: 20 : 17-19

VIII. La requête d’une mère égoïste : 20 : 20-28

IX. Deux hommes aveugles guéris près de Jéricho : 20 : 29-34

## Septième Partie: La dernière semaine du Roi: 21 : 1 – 27 : 31

I. L’entrée triomphale à Jérusalem : 21 : 1-11

II. Nettoyer le temple : 21 : 12-17

III. Le figuier maudit : 21 : 18-22

IV. L’autorité de Jésus défiée : 21 : 23-32

V. Parabole des méchants vignerons : 21 : 33-46

VI. La parabole du grand repas de mariage : 22 : 1-14

VII. Tentatives de discréditer Jésus : 22 : 15-45

A. Question sur le paiement des taxes à César : 22 : 15-22

B. Question au sujet de la résurrection des morts : 22 : 23-33

C. Question sur le plus grand commandement : 22 : 34-40

D. Questions de Jésus : 22 : 41-46

VIII. Discussion concernant les Scribes et les Pharisiens : 23 : 1-39

A. Ils prétendent l’autorité religieuse : 23 : 1-3

B. Ils imposent de lourds fardeaux : 23 : 4

C. Ils convoitent la louange : 23 : 5-7

D. Conseil à Ses disciples : 23 : 8-12

E. Malheurs sur les Scribes et les Pharisiens : 23 : 13-36

F. Le cri sur Jérusalem : 23 : 37-39

IX. L’avenir du Royaume : 24 : 1 – 25 : 46

A. La destruction du temple : 24 : 1-2

B. Les signes de la fin des temps : 24 : 3-14

C. La période de tribulation : 24 : 15-22

D. Le retour de Jésus : 24 : 23-31

E. La parabole du figuier : 24 : 32-35

F. Le jour du Seigneur : 24 : 36-41

G. Le commandement de veiller (être vigilant) : 24 : 42-51

H. Paraboles concernant la fin des temps : 25 : 1-46

1. Les dix vierges : 25 : 1-13

2. Les talents : 25 : 14-30

3. Les brébies et les chèvres : 25 : 31-46

X. Les évènements antérieurs à la crucifixion : 26 : 1 – 27 : 31

A. Annonce de la mort prochaine de Jésus : 26 : 1-2

B. Le complot pour tuer Jésus : 26 : 3-5

C. Oint pour l’ensevelissement : 26 : 6-13

D. Consentement de Juda pour trahir Jésus : 26 : 14-16

E. Le dernier repas : 26 : 17-29

1. Préparatifs pour la Pâque : 26 : 17-19

2. Le dernier repas (souper) : 26 : 20-29

3. Avertissement de Jésus et vantardise de Pierre : 26 : 30-35

F. Gethsémani : 26 : 36-46

G. Trahison et arrestation : 26 : 47-56

H. Les procès de Jésus : 26 : 57 – 27 : 26

## Huitième Partie: Mort et triomphe du Roi: 27:27-28:20

I. La crucifixion et l’ensevelissement : 27 : 27-66

A. Les moqueries des soldats : 27 : 27-31

B. Le chemin et la mort au calvaire : 27 : 32-54

C. Les femmes fidèles, l’ensevelissement et la garde du tombeau : 27: 55-66

II. La résurrection : 28 : 1-15

III. La grande commission (envoie) : 28 : 16-20

## AUTOTEST

1. Qui fut l’auteur du livre de Mattieu?

_____________________________________________________________

2. Enoncez le but du livre de Mattieu.

_____________________________________________________________

_____________________________________________________________

_____________________________________________________________

3. A qui fut écrit le livre de Mattieu?

_____________________________________________________________

_____________________________________________________________

4. Enoncez le principe de vie et de ministère du livre de Mattieu.

_____________________________________________________________

_____________________________________________________________

_____________________________________________________________

5. Ecrivez de mémoire le verset clé de Mattieu.

_____________________________________________________________

_____________________________________________________________

## POUR DAVANTAGE D’ETUDE

1- Le livre de Matthieu peut être vu en trois groupes de dix (10) incidents:

Le Sermon sur la Montagne consiste en dix principales composantes (chapitres 5-6). Les chapitres suivants ((8-10) enregistrent dix miracles. Le groupe de chapitres suivants (11-18) enregistre dix réactions représentatives par les gens envers Jésus. Etudiez le livre de Matthieu en utilisant ce plan.

2- Etudiez la vie de Matthieu. Il était un publicain (Matthieu 5:3). Il est devenu un disciple de Jésus (Matthieu 9:9). Il fut plus tard nommé Apôtre (Matthieu 10:3) et il devint l’auteur de cet évangile qui porte son nom.

3- Etudiez la tentation de Jésus en Matthieu 4. Utilisez le tableau pour vous aider à comprendre l’histoire de la tentation :

## La Tentation du Christ Domaine de Réponse de Jésus à La tentation Les "Si" la tentation partir des Ecritures

Les pierres Physique Si tu es le Fils de Deutéronome 8 : 3 (faim) Dieu

Le sommet du Spirituel Si tu es le Fils de Psaume 91 : 11-12 Temple Dieu Deutéronome 6 : 16

Les royaumes du Matériel Si tu te prosternes Deutéronome 6 : 13 monde devant moi pour m’adorer 4- Dans Matthieu chapitres 1 et 2, il y a plusieurs Ecritures de l’Ancien Testament qui sont citées. Comparez ce qui suit.

Matthieu 1 : 23 Esaïe 7 : 14 Matthieu 2 : 2 Jérémie 23 : 5 ; Zacharie 9 : 9 Matthieu 2 : 6 Michée 5 : 2 Matthieu 2 : 15 Osée 11 : 1 ; Exode 4 : 22 Matthieu 2 : 18 Jérémie 31 : 15 Matthieu 2 : 23 Esaïe 11 : 1

5- A partir de Matthieu chapitre 10, énumérez autant de caractéristiques du disciple que vous pouvez trouver.

6- Etudiez Matthieu 20 : 17-28. Enumérez les contrastes entre les leaders du monde et le leadership décrit par Jésus.

7- Lisez Matthieu 23 et énumérez au moins 10 commandements pour les leaders chrétiens.

8- Etudiez les références suivantes de l’Ancien Testament en rapport avec Matthieu 21:1-17 : Zacharie 9:9 ; II Rois 9:13 ; Exode 30:13 ; Psaumes 118 : 26 ; Lévitiques 1 : 14 ; Esaïe 56 : 7 ; Jérémie 7 : 11 ; Psaumes 8 :2.

9- Etudiez les mots-clés suivants dans Matthieu: Royaume, Cieux, Royaume des Cieux, va.

10- Etudiez les prières de Jésus :

- A son baptême : Luc 3 : 21

- Dans un lieu désert : Marc 1 : 35

- Dans le désert : Luc 5 : 16

- Toute la nuit avant de choisir les disciples : Luc 6 : 22

- Avant son invitation, “Venez à Moi” : Matthieu 11 : 25-27

- A la nourriture des 5.000 : Jean 6 : 11

- Après la nourriture des 5.000 : Matthieu 14 : 23

- Quand il a donné la prière du Seigneur : Luc 11 : 1-4

- A Caesarea-Philippi : Luc 9 : 18

- Avant sa transfiguration : Luc 9 : 28-29

- Pour les petits enfants : Matthieu 19 : 13

- Avant la résurrection de Lazare: Jean 11 : 41-42

- Dans le temple : Jean 12 : 27-28

- Au repas : Matthieu 26 : 26-27

- Pour Pierre : Luc 22 : 32

- Pour les disciples et Ses futurs partisans: Jean 17

- A Gethsémani : Matthieu 26 : 36-39.

- Sur la croix : Luc 23 : 24

- A Emmaüs : Luc 24 : 30

11- Etudiez les miracles de Jésus :

## Matthieu Marc Luc Jean

Le lépreux 8 : 2-3 1 : 40-42 5 : 12-13 Le serviteur du centurion 8 : 5-13 7 : 1-10 La belle-mère de Pierre 8 : 14-15 1 : 30-31 4 : 38-39 Deux Gadaréniens 8 : 28-34 5 : 1-15 8 : 27-35 L’homme paralysé 9 : 2-7 2 : 3-12 5 : 18-25 Une femme avec une hémorragie 9:20-22 5 : 25-29 8 : 43-48 Les deux hommes aveugles 9:27-31 L’homme muet et possédé 9:32-33 Une main paralysée 12:10-13 3 : 1-5 6 : 6-10 Aveugle, muet possédé 12 : 22 11 : 14 La fille de la femme cananéenne 15:21-28 7 : 24-30 Un garçon épileptique 17:14-18 9 : 17-29 9 : 38-43 Les hommes aveugles 20:29-34 10:46-52 18:35-43 L’homme sourd et muet 7 : 31-37 L’homme possédé, synagogue 1 : 23-26 4 : 33-35 Un homme aveugle à Béthesda 8 : 22-26 Une femme courbée en deux 13:11-13 Un homme avec l’hydropisie 14 : 1-4 Les dix lépreux 17:11-19 L’oreille 22:50-51 Le fils du haut fonctionnaire 4 : 46-54 L’homme malade, Béthesda 5 : 1-9 L’aveugle de naissance 9 : 1-7 La tempête apaisée 8 : 23-27 4 : 37-41 8 : 22-25 La marche sur les eaux 14 : 25 6 : 48-51 5.000 personnes nourries 14:15-21 6 : 35-44 9 : 12-17 6 : 5-13 4.000 personnes nourries 15:32-38 8 : 1-9 Une pièce d’argent retirée de la bouche d’un poisson 17:24-27

Le figuier maudit et desséché 21:18-22 11:12-26 La prise de poissons 5 : 1-11 L’eau transformée en vin 2 : 1-11 Une autre prise de poissons 21 : 1-11 La fille de Jaïrus 9 : 18-25 5 : 22-42 8 : 41-56 Le fils de la veuve 7 : 11-15 La résurrection de Lazare 11 : 1-44

12- Etudiez les paraboles de Jésus :

## Matthieu Marc Luc

La lampe sous un boisseau 5 : 14-15 4 : 21-22 8:16 ; 11:3 La maison bâtie sur le roc 7 : 24-27 6 : 47-49 L’étoffe neuve 9 : 16 2 : 21 5 : 36 Le vin neuf (nouveau) 9 : 17 2 : 22 5 : 37-38 Le semeur et les terres 13 : 3-8 4 : 3-8 8 : 5-8 La parabole de la graine de moutarde 13 : 31-32 4 : 30-32 13 : 18-19 La parabole de la mauvaise herbe 13 : 24-30 Le levain 13 : 33 13 : 20-21 Le trésor caché 13 : 44 La parabole de la perle 13 : 45-46 La parabole du filet 13 : 47-48 La parabole de la brebis perdue 18 : 12-13 15 : 4-6 La parabole des deux débiteurs 18 : 23-24 Les ouvriers dans la vigne 20 : 1-16 Les deux fils 21 : 28-31 Les méchants vignerons 21 : 33-41 12 : 1-9 20 : 9-16 Le festin des noces 22 : 2-14 Le figuier 24 : 32-33 13 : 28-29 21 : 29-32 La parabole des dix vierges 25 : 1-13 La parabole des talents 25 : 14-30 19 : 12-27 La parabole des brebis et des chèvres 25 : 31-36 De la graine à la récolte 4 : 26-29 Le créancier et les débiteurs 7 : 41-43 Le bon Samaritain 10 : 30-37 L’ami dans le besoin 11 : 5-8 Le riche fou 12 : 16-21 Les serviteurs vigilants 12 : 35-40 Le serviteur fidèle 12 : 42-48 Le figuier sans figues 13 : 6-9 Les places d’honneur 14 : 7-14 Le grand festin 14 : 16-24 L’estimation du prix 14 : 28-33 La pièce d’argent perdue 15 : 8-10 Le fils prodigue 15 : 11-32 Le gérant malhonnête 16 : 1-8 L’homme riche et Lazare 16 : 19-31 Le devoir du serviteur 17 : 7-10 La veuve persistante 18 : 2-5 Le Pharisien et le collecteur d’impôt 18 : 10-14

## Notes

(Les réponses aux autotests sont fournies à la conclusion du dernier chapitre de ce manuel.)$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('78fc4fee-7aa6-5d2c-8174-6131c3aff328:5', '78fc4fee-7aa6-5d2c-8174-6131c3aff328', 5, $bl$CHAPITRE DEUX — MARC$bl$, $bl$## OBJECTIFS:

Au terme de ce chapitre, vous serez à mesure de:

- Nommer l’auteur du livre de Marc.

- Identifier à qui fut écrit le livre de Marc.

- Enoncer le but du livre de Marc.

- Ecrire de memoire le verset clé du livre de Marc.

- Enoncer le principe de vie et de ministère pour le livre de Marc.

## INTRODUCTION

AUTEUR : Marc

A QUI : A tous les croyants, bien que le premier public cible était les Romains à qui il a présenté Jésus comme un Serviteur.

BUT: Présenter le ministère de Jésus, mettre l’accent sur son rôle en tant que Serviteur et le Fils de l’homme.

VERSET CLÉ: 10 : 45

PRINCIPE DE VIE ET DE MINISTERE : Nous devrons chercher à servir plutôt que d’être servis.

PRINCIPAUX PERSONNAGES : Jésus et les douze disciples.

## PLAN

I. La période de préparation : 1 : 1-13

A. Le commencement de l’Evangile : 1 : 1-3

B. Le ministère de Jean-Baptiste : 1 : 4-8

C. Le Baptême de Jésus : 1 : 9-11

D. La tentation de Jésus : 1 : 12-13

II. Le Ministère Galiléen : 1 : 14 – 6 : 30

A. Le commencement du ministère de Jésus : 1 : 14-15

B. L’appel de quatre pêcheurs : 1 : 16-20

C. Guérison d’un homme possédé par un démon : 1 : 21-28

D. Guérison de la belle-mère de Pierre : 1 : 29-31

E. Une popularité croissante : 1 : 32-34

F. Le moment tranquille : 1 : 35-37

G. Le premier voyage en Galilée : 1 : 38-39

H. Guérison d’un lépreux : 1 : 40-45

I. Guérison d’un homme paralysé : 2 : 1-12

J. L’appel de Matthieu : 2 : 13-14

K. Un repas, une critique et une réponse : 2 : 15-22

L. La controverse du Sabbat : 2 : 23 – 3 : 6

M. Ministère par la mer : 3 : 7-12

N. Le choix des douze disciples : 3 : 13-19

O. Le zèle de Jésus : 3 : 20-21

P. Le péché impardonnable : 3 : 22-30

Q. La vraie relation avec Jésus : 3 : 31-35

R. Une série de paraboles : 4 : 1-34

1. La parabole des terres : 4 : 1-20

2. La parabole de la lampe : 4 : 21-25

3. La parabole de la semence qui pousse toute seule : 4 : 26-29

4. La parabole de la graine de moutarde : 4 : 30-34

S. Une tempête à la mer : 4 : 35-41

T. La guérison d’un homme possédé par des esprits mauvais : 5 :1-20

U. La fille de Jaïrus et la femme avec des pertes de sang : 5 : 21-43

V. Le rejet à Nazareth : 6 : 1-6

W. La mission des douze disciples : 6 : 7-13

X. La mort de Jean-Baptiste : 6 : 14-29

Y. Le rapport des douze disciples : 6 : 30

III. La période du retrait : 6 : 31 – 9 : 50

A. La nourriture des 5.000 personnes : 6 : 31-46

B. La marche sur l’eau : 6 : 47-52

C. Le ministère à Génésareth : 6 : 53-56

D. La réprimande des Pharisiens : 7 : 1-23

E. La femme de Phénicie de Syrie : 7 : 24-30

F. La guérison d’un sourd et muet : 7 : 31-37

G. 4.000 personnes nourries : 8 : 1-9

H. La demande d’un signe miraculeux : 8 : 10-13

I. Un avertissement sur le levain : 8 : 14-21

J. La guérison d’un homme aveugle : 8 : 22-26

K. Un interrogatoire et leçon à Césarée de Philippe : 8 : 27 – 9 : 1

L. La transfiguration de Jésus : 9 : 2-10

M. Le problème d’Elie : 9 : 11-13

N. La guérison d’un enfant tourmenté par un esprit mauvais : 9:14-29

O. L’enseignement final en Galilée : 9 : 30-50

IV. Le ministère à Perea et en Judée : 10 : 1-52

A. Un enseignement sur le divorce : 10 : 1-12

B. La bénédiction des enfants : 10 : 13-16

C. Le jeune riche fonctionnaire : 10 : 17-22

D. Un avertissement sur le péril des riches : 10 : 23-27

E. Une discussion sur la récompense : 10 : 28-31

F. La prédiction de la mort de Jésus : 10 : 32-34

G. Une requête d’importance : 10 : 35-45

H. La guérison de l’aveugle Bartimée : 10 : 46-52

V. Les évènements de la dernière semaine : 11 : 1 – 15 : 47

A. L’entrée triomphale à Jérusalem : 11 : 1-11

B. Jésus maudit un figuier stérile : 11 : 12-14

C. Le nettoyage du temple : 11 : 15-19

D. Une leçon sur la foi : 11 : 20-26

E. L’autorité du Christ défiée : 11 : 27-33

F. La parabole des méchants vignerons : 12 : 1-12

G. Une question sur l’impôt : 12 : 13-17

H. Une question sur la résurrection : 12 : 18-27

I. Une question sur le plus grand commandement : 12 : 28-34

J. Une question sur le Messie : 12 : 35-37

K. Un avertissement contre les Scribes : 12 : 38-40

L. Le denier de la veuve : 12 : 41-44

M. Foi pour le futur : 13 : 1-37

N. Le complot des chefs : 14 : 1-2

O. Le repas à Béthanie : 14 : 3-9

P. Le complot de Judas : 14 : 10-11

Q. La Pâque : 14 : 12-21

R. Le dernier repas : 14 : 22-26

S. Le reniement de Pierre prédit : 14 : 27-31

T. La prière de Jésus à Gethsémani : 14 : 32-42

U. La trahison et l’arrestation : 14 : 43-52

V. Le procès Juif : 14 : 53-65

W. Les reniements de Pierre : 14 : 66-72

X. Le procès Romain : 15 : 1-21

Y. La crucifixion de Jésus : 15 : 22-41

Z. La mise au tombeau de Jésus : 15 : 42-47

VI. La résurrection de Jésus : 16 : 1-8

A. D’abord au tombeau : 16 : 1-3

B. Le tombeau vide : 16 : 4-6

C. La mission d’annoncer la résurrection : 16 : 7-8

VII. Les apparitions de Jésus : 16 : 9-14

A. A Marie de Magdala : 16 : 9-11

B. A deux disciples : 16 : 12-13

C. Aux onze disciples : 16 : 14

VIII. La grande mission : 16 : 15-18

IX. La montée de Jésus au Ciel : 16 : 19

X. L’accomplissement de la mission : 16 : 20

## AUTOTEST

1. Qui fut l’auteur du livre de Marc?

_____________________________________________________________

2. Enoncez le but du livre de Marc.

_____________________________________________________________

_____________________________________________________________

_____________________________________________________________

3. A qui fut écrit le livre de Marc?

_____________________________________________________________

_____________________________________________________________

4. Enoncez le principe de vie et de ministère du livre de Marc.

_____________________________________________________________

_____________________________________________________________

_____________________________________________________________

5. Ecrivez de mémoire le verset clé de Marc.

_____________________________________________________________

_____________________________________________________________

## POUR DAVANTAGE D’ETUDE

1- Etudiez les mots clés du livre de Marc.

2- Etudiez la vie de Marc, l’auteur de ce livre qui porte son nom. Voir Actes 12 : 12-25 ; 13 : 5-13 ; 15 : 37-39 ; Colossiens 4 : 10 ; Philémon 23 : 24 et I Pierre 5 : 13. Marc est aussi mentionné dans les Evangiles (Matthieu, Marc, Luc et Jean) comme il était l’un des douze disciples de Jésus.

3- Jésus est apparu plusieurs fois après sa résurrection confirmant qu’il s’est vraiment levé de la mort. Il est apparu aux personnes suivantes :

- Marie de Magdala Marc 16 : 9-10

- Aux autres femmes Matthieu 28 : 9-10

- A deux disciples sur le chemin

d’Emmaüs Marc 16:12-13 ; Luc 24:13-32

- Pierre Luc 24 : 34

- Aux disciples sans Thomas Marc 16:14 ; Luc 24:36 ; Jean 29:19

- Aux disciples avec Thomas Jean 20 : 26-31

- Aux sept à côté de la mer de Galilée Jean 21

- Aux disciples en Galilée Matthieu 28 : 16-20

- Jacques I Corinthiens 15 : 7

- Ceux présents avec Lui sur le

Mont de l’Ascension Marc 16:19 ; Luc 24:44; Actes 1:3

- Paul I Corinthiens 15 : 5-8 4- Jésus a fait face à plusieurs fausses accusations des ennemis. Etudiez Marc 2 : 1 – 3 : 6 et complétez le tableau suivant : 2:1-12 2:13-17 2:18-22 2:23-28 3:16 _____________________________________________________________ Occasion _____________________________________________________________ Accusateurs _____________________________________________________________ Accusation _____________________________________________________________ Adressée à qui _____________________________________________________________ Défense de Jésus _____________________________________________________________ Résultat _____________________________________________________________

## Notes

(Les réponses aux autotests sont fournies à la conclusion du dernier chapitre de ce manuel.)$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('78fc4fee-7aa6-5d2c-8174-6131c3aff328:6', '78fc4fee-7aa6-5d2c-8174-6131c3aff328', 6, $bl$CHAPITRE TROIS — LUC$bl$, $bl$## OBJECTIFS:

Au terme de ce chapitre, vous serez à mesure de:

- Nommer l’auteur du livre de Luc.

- Identifier à qui fut écrit le livre de Luc.

- Enoncer le but du livre de Luc.

- Ecrire de memoire le verset clé du livre de Luc.

- Enoncer le principe de vie et de ministère pour le livre de Luc.

## INTRODUCTION

AUTEUR : Luc

A QUI : A tous les croyants, bien que les premières personnes visées étaient les Grecs à qui il a présenté Jésus comme l’homme parfait. Il s’adresse à un croyant spécifique, Théophile.

BUT: Le but est d’écrire un compte rendu fidèle du ministère de Jésus (Luc 1:1-4).

VERSET CLÉ: Luc 19 : 10

PRINCIPE DE VIE ET MINISTERE : Notre mission est identique à celle de Jésus : Atteindre ceux qui sont égarés avec la bonne nouvelle de l’Evangile.

PRINCIPAUX PERSONNAGES : Jésus, les douze disciples.

## PLAN Première Parti: Préparation: 1: 1 – 2: 52

I. Introduction :

A. La note à Théophile : 1 : 1-4

B. La vision de Zacharie : 1 : 5-25

C. La vision de Marie : 1 : 26-38

D. La visite de Marie à Elisabeth : 1 : 39-56

E. La naissance de Jean le Baptiste : 1 : 57-80

II. Naissance et enfance de Jésus

A. La naissance de Jésus : 2 : 1-7

B. La visite des bergers : 2 : 8-20

C. La circoncision et le nom de Jésus : 2 : 21

D. La présentation de Jésus : 2 : 22-40

E. La visite de Jésus au Temple : 2 : 41-52

## Deuxième Partie: Le commencement du ministère du Christ: 3: 1 – 4: 3

I. Le ministère de Jean le Baptiste : 3 : 1-20

II. Le Baptême de Jésus : 3 : 21-22

III. La généalogie de Jésus : 3 : 23-38

IV. La tentation de Jésus : 4 : 1-13

## Troisième Partie: Jésus en Galilée: 4: 14 – 9: 26

I. Jésus est rejeté à Nazareth : 4 : 14-30

II. L’homme tourmenté par un esprit mauvais dans la synagogue à Capharnaüm : 4 : 31-37

III. La guérison de la belle-mère de Pierre : 4 : 38-39

IV. Beaucoup plus de miracles et d’annonce de la bonne nouvelle :

4:40-44

V. Une pêche miraculeuse de poissons et l’appel de Simon Pierre, Jacques et Jean : 5 : 1-11

VI. La purification d’un lépreux : 5 : 12-16

VII. Le pardon et la guérison d’un homme paralysé : 5 : 17-26

VIII. L’appel de Matthieu : 5 : 27-28

IX. Le grand repas avec les Publicains : 5 : 29-32

X. Les remarques sur le jeûne : 5 : 33-39

XI. Cueillir et manger des grains le jour du Sabbat : 6 : 1-5

XII. La guérison d’une main paralysée : 6 : 6-11

XIII. Le choix des douze Apôtres : 6 : 12-16

XIV. L’enseignement sur le mont : 6 : 17-49

XV. La guérison du serviteur d’un officier Romain : 7 : 1-10

XVI. Le fils d’une veuve ramené à la vie : 7 : 11-17

XVII. La question de Jean le Baptiste : 7 : 18-35 XVIII. L’onction d’huile et le pardon des péchés d’une femme de mauvaise réputation : 7 : 36-50

XIX. Jésus annonce la Bonne Nouvelle en compagnie de certaines femmes : 8:1-3

XX. La parabole de la graine et des terres : 8 : 4-15

XXI. La parabole de la lampe : 8 : 16-18

XXII. La vraie relation spirituelle : 8 : 19-21 XXIII. Jésus apaise une tempête : 8 : 22-25

XXIV. Guérison d’un homme possédé par des esprits mauvais : 8:26-40

XXV. Guérison d’une femme avec une perte de sang et le réveil de la fille de Jairus : 8 : 40-56

XXVI. La mission des douze Apôtres : 9 : 1-6 XXVII. La mort de Jean le Baptiste : 9 : 7-9 XXVIII. 5.000 personnes nourries : 9 : 10-17

XXIX. La confession de Pierre : 9 : 18-21

XXX. La prédiction de la mort du Christ : 9 : 22

XXXI. Un appel au disciple : 9 : 23-27 XXXII. La transfiguration : 9 : 28-36 XXXIII. La guérison d’un enfant tourmenté par un esprit mauvais : 9:37-45 XXXIV. Une leçon sur la grandeur : 9 : 46-48

XXXV. Des remarques sur la tolérance : 9 : 49-50

## Quatrième Partie: Jésus sur le chemin de Jérusalem: 10: 1 – 19: 48

I. La détermination de Jésus à aller à Jérusalem et le rejet par un village Samaritain : 9 : 51-56

II. Les remarques sur ceux qui désirent suivre Jésus : 9 : 57-62

III. La mission des soixante-douze disciples : 10 : 1-24

IV. La parabole du bon Samaritain : 10 : 25-37

V. Un repas avec Marie et Marthe : 10 : 38-42

VI. Une leçon de prière : 11 : 1-13

VII. Défendre contre l’emprise du pouvoir satanique : 11 : 14-26

VIII. L’importance de garder la Parole de Dieu : 11 : 27-28

IX. La demande d’un signe miraculeux : 11 : 29-36

X. Jésus dévoile les Pharisiens et les Scribes : 11 : 37-54

XI. Les avertissements : 12 : 1-59

A. Contre l’hypocrisie : 12 : 1-12

B. Contre la convoitise : 12 : 13-21

C. Contre l’anxiété : 12 : 22-34

D. Des serviteurs qui attendent leurs maîtres : 12 : 35-48

E. Sur la compréhension de la mission du Christ : 12 : 49-59

XII. Un appel à la repentance : 13 : 1-9

XIII. La guérison d’une femme infirme : 13 : 10-17

XIV. Les paraboles : 13 : 18-30

A. La graine de moutarde : 13 : 18-19

B. Le levain : 13 : 20-21

C. La porte étroite : 13 : 22-30

XV. Un message en provenance et pour Hérode : 13 : 31-33

XVI. Une lamentation sur Jérusalem : 13 : 34-35

XVII. Guérison d’un homme atteint d’hydropisie : 14 : 1-6 XVIII. Paraboles :

A. Le repas du mariage : 14 : 7-14

B. Le grand repas : 14 : 15-24

C. Le constructeur : 14 : 25-30

D. Le roi qui va à la guerre : 14 : 31-35

E. La brebis égarée : 15 : 1-7

F. La pièce d’argent perdue : 15 : 8-10

G. Le fils prodige : 15 : 11-32

H. Le gérant injuste et plus de commentaires sur les Pharisiens : 16:1-18

I. L’homme riche et Lazare : 16 : 19-31

XIX. Les offenses : 17 : 1-4

XX. La foi : 17 : 5-10

XXI. Guérison des lépreux : 17 : 11-19

XXII. La venue du Royaume de Dieu : 17 : 20-37 XXIII. La parabole de la veuve et du juge injuste : 18 : 1-8

XXIV. La parabole du Pharisien et du collecteur d’impôts : 18 : 9-14

XXV. La bienvenue aux petits enfants : 18 : 15-17

XXVI. Le jeune homme riche : 18 : 18-30 XXVII. La prédiction de la mort et de la résurrection de Jésus : 18 : 31-34 XXVIII. La guérison d’un homme aveugle près de Jéricho : 18 : 35-43

XXIX. La conversion de Zachée : 19 : 1-10

XXX. La parabole des pièces d’or : 19 : 11-27

## Cinquième Partie: Jésus à Jérusalem 19 : 28 – 24 : 53

I. Les évènements antérieurs à la mort de Jésus : 19 : 28 – 23 : 25

A. L’entrée triomphale : 19 : 28-48

B. Les disputes au temple : 20 : 1-47

1. La question de l’autorité de Jésus : 20 : 1-8

2. La parabole des méchants vignerons : 20 : 9-18

3. La question de l’impôt à payer : 20 : 19-26

4. La question de la résurrection des morts : 20 : 27-40

5. La question et l’avertissement : 20 : 41-47

C. Les enseignements au Temple : 21 : 1-38

1. Le don de la veuve : 21 : 1-4

2. Le futur : 21 : 5-28

3. L’avertissement à guetter –veiller) : 21 : 29-38

D. La Pâque et *la dernière nuit* : 22 : 1-71

1. Le complot contre Jésus : 22 : 1-6

2. La préparation pour la Pâque : 22 : 7-13

3. Le dernier repas : 22 : 14-23

4. Le plus important : 22 : 24-30

5. L’avertissement à Pierre : 22 : 31-34

6. L’avertissement aux disciples : 22 : 35-38

7. La prière au mont des oliviers : 22 : 39-46

8. L’arrestation de Jésus : 22 : 63-71

9. Les reniements de Pierre : 22 : 54-62

10. Le procès de Jésus : 22 : 63-71 a- Jésus injurié par les soldats : 22 : 63-65 b- Condamnation par le grand consul : 22 : 66-71 c- Jésus entendu par Pilate : 23 : 1-12 d- Jésus entendu par Hérode : 23 : 13-25

II. La mort de Jésus : 23 : 26-56

A. La crucifixion : 23 : 26-49

1. Sur le chemin de Golgotha : 23 : 26-31

2. La crucifixion et les moqueries subies par Jésus : 23 : 32-38

3. Le criminel repentant : 23 : 39-43

4. La mort de Jésus : 23 : 44-49

5. La mise au tombeau de Jésus : 23 : 50-56

III. La résurrection de Jésus : 24 : 1-12

IV. Le ministère de l’après résurrection : 24 : 13-49

A. La marche vers Emmaüs : 24 : 13-35

B. L’apparition à Jérusalem : 24 : 36-49

C. Une mission finale : 24 : 44-49

D. L’ascension de Jésus : 24 : 50-53

## AUTOTEST

1. Qui fut l’auteur du livre de Luc?

_____________________________________________________________

2. Enoncez le but du livre de Luc.

_____________________________________________________________

_____________________________________________________________

_____________________________________________________________

3. A qui fut écrit le livre de Luc?

_____________________________________________________________

_____________________________________________________________

4. Enoncez le principe de vie et de ministère du livre de Luc.

_____________________________________________________________

_____________________________________________________________

_____________________________________________________________

5. Ecrivez de mémoire le verset clé de Luc.

_____________________________________________________________

_____________________________________________________________

## POUR DAVANTAGE D’ETUDE

1- Luc, l’auteur de cet Evangile, a aussi écrit le livre des Actes. Vous étudierez plus tard les Actes dans ce cours.

2- Etudiez la vie de Luc, l’auteur de cet évangile qui porte son nom. Son histoire est enregistrée dans les quatre Evangiles et le livre des Actes.

3- Etudiez le tableau suivant sur les Apôtres de Jésus.

## Nom Occupation Lieu de ministère originale

Pierre Pêcheur Premier leader de l’Eglise Jacques de Zébédé Pêcheur Judée Jean Pêcheur Jérusalem, Ephèse, banni de Pathmos André Pêcheur Scythia, Grèce, Asie Philippe Inconnu Phyrgia Barthélemy Inconnu Arménie (aujourd’hui Turquie et Iran) Thomas Inconnu Parthia, Perse, Inde Matthieu Collecteur d’impôts Ethiopie Jacques Inconnu Palestine, Egypte Jude Inconnu Assyrie, Perse Simon le Zélote Inconnu Inconnu Judas Inconnu Aucun

## Notes

(Les réponses aux autotests sont fournies à la conclusion du dernier chapitre de ce manuel.)$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('78fc4fee-7aa6-5d2c-8174-6131c3aff328:7', '78fc4fee-7aa6-5d2c-8174-6131c3aff328', 7, $bl$CHAPITRE QUATRE — JEAN$bl$, $bl$## OBJECTIFS:

Au terme de ce chapitre, vous serez à mesure de:

- Nommer l’auteur du livre de Jean.

- Identifier à qui fut écrit le livre de Jean.

- Enoncer le but du livre de Jean.

- Ecrire de memoire le verset clé du livre de Jean.

- Enoncer le principe de vie et de ministère pour le livre de Jean.

## INTRODUCTION

AUTEUR : Jean

A QUI : A tous les croyants, à qui Jean peint Jésus comme le Fils de Dieu.

BUT: Convaincre que Jésus était le Messie, le Fils de Dieu, et qu’il conduit les hommes à la vie éternelle.

VERSET CLÉ: Jean 20:31

PRINCIPE DE VIE ET DE MINISTERE : Jésus est le Christ, le Fils du Dieu vivant, source du salut et chemin de la vie éternelle.

PRINCIPAUX PERSONNAGES : Jésus, Jean-Baptiste, les douze apôtres.

## PLAN Première Partie: Introduction: 1: 1-51

I. Introduire Jésus, le Christ : 1 : 1-18

A. Jésus, le Verbe, était : 1 : 1-3

1. Au commencement : 1 : 1

2. Avec Dieu : 1 : 1

3. Etait Dieu : 1 : 1

4. La parole créative : 1 : 2-3

B. Jésus, la vie et la lumière : 1 : 4-13

1. La vie et la lumière des hommes : 1 : 4

2. La lumière qui brille dans l’obscurité : 1 : 5

3. La lumière de qui Jean a rendu témoignage : 1 : 6-8

4. La vraie lumière de l’homme : 1 : 9

5. Pas reçu par certains : 1 : 10-11

6. Reçu par d’autres : 1 : 12-13

C. Jésus dans la chair : 1 : 14-18

1. Né de Dieu : 1 :14

2. La Parole s’est faite chair et a vécu parmi nous : 1 : 14

3. Jean le Baptiste a rendu témoignage à la Parole faite chaire : 1 : 15

D. Jésus, la plénitude de la grâce de Dieu : 1 : 16-18

II. Le témoignage de Jean-Baptiste : 1 : 19-34

A. A Jésus le Messie : 1 : 19-28

1. Le questionnement : 1 : 19-22

2. La réponse : 1 : 23

3. Les questionneurs : 1 : 24

4. Plus de questions : 1 : 25

5. La réponse : 1 : 26-27

6. Le lieu de dialogue : 1 : 28

B. A jésus l’Agneau et le Fils de Dieu : 1 : 29-36

1. Le Baptême : 1 : 29-34

2. L’aveu : 1 : 35-36

III. Les premiers disciples de Jésus : 1 : 35-51

A. André : 1 : 34-40

B. Simon : 1 : 40-42

C. Philippe : 1 : 43-44

D. Nathanaël : 1 : 45-51

## Deuxième Partie: Le Ministère Public: 2: 1 – 12: 50

I. Changer l’eau en vin : 2 : 1-10

A. Le cadre : 2 : 1

B. Les participants : 2 : 2

C. Le problème : 2 : 3-5

D. La solution miraculeuse : 2 : 6-11

II. L’autorité au temple : 2 : 12-25

A. Détour à Jérusalem : 2 : 12-13

B. Le nettoyage du temple : 2 : 14-22

1. Le nettoyage : 2 : 14-16

2. Les disciples se rappellent : 2 : 17

3. La prophétie : 2 : 18-21

4. Les disciples se rappellent : 2 : 22

C. La réaction au nettoyage : 2 : 23-25

III. Conversation avec Nicodème : 3 : 1-21

A. Le cadre : 3 : 1-2

B. La déclaration : 3 : 2

C. La réponse : 3 : 3

D. La première question : 3 : 4

E. La réponse : 3 : 5-8

F. La deuxième question : 3 : 9

G. La réponse : 3 :10-21

IV. Vérification de Jésus par Jean le Baptiste : 3 : 22-36

A. Le cadre : 3 : 22-24

B. La question : 3 : 25-26

C. La réponse : 3 : 27-36

V. Une mission parmi les Samaritains : 4 : 1-42

A. Le cadre en Samarie : 4 : 1-6

B. Le témoignage d’une femme : 4 : 7-26

C. La surprise des disciples : 4 : 27

D. Le témoignage de la femme de Samarie : 4 : 28-30

E. Une vision pour les disciples : 4 : 31-38

F. Les résultats de la mission samaritaine : 4 : 39-42

VI. Un miracle en Galilée : 4 : 43-54

A. Un détour en Galilée : 4 : 43-45

B. Guérison du fils d’un haut fonctionnaire : 4 : 46-54

VII. De la maladie à la santé le jour du Sabbat : 5 : 1-47

A. Guérir le jour du Sabbat : 5 : 1-9

B. Les Juifs et l’homme qui a été guéri : 5 : 10-13

C. Jésus et l’homme qui a été guéri : 5 : 14

D. Les Juifs et l’homme qui a été guéri : 5 : 15-18

E. Un enseignement après la guérison : 5 : 19-47

1. Jésus déclare l’égalité avec Dieu : 5 : 19-29 a- Dans les œuvres : 5 : 19-21 b- Dans la résurrection des morts : 5 : 21 c- Dans le jugement : 5 : 22-29 d- Dans l’honneur : 5 : 23

2. Témoignage en faveur de Jésus : 5 : 30-40 a- Un témoignage de lui-même : 5 : 30-32 b- Jean le Baptiste : 5 : 33-35 c- Les œuvres de Jésus : 5 : 36 d- Le Père : 5 : 37-38 e- Les Ecritures : 5 : 39

3. La condamnation des non-croyants : 5 : 40-47

VIII. Christ le Pain de Vie : 6 : 1-15

A. Le cadre : 6 : 1-4

B. Le problème : 6 : 5-7

C. 5.000 personnes nourries : 6 : 8-13

D. Les résultats décevant : 6 : 14-15

IX. Avoir peur malgré la foi au milieu d’une tempête : 6 : 16-21

X. La foule cherche Jésus : 6 : 22-71

A. Les 5.000 personnes nourries rassemblées : 6 : 22-24

B. Dialogue sur le Pain de Vie : 6 : 25-71

1. Le pain de Moïse comparé à celui de Jésus : 6 : 25-34

2. Le pain qui donne la vie éternelle : 6 : 35-40

3. Le pain vivant descendu du ciel : 6 : 41-51

4. Le corps du Christ en nourriture : 6 : 52-59

C. Les résultats du dialogue : 6 : 60-71

1. Beaucoup s’en retournèrent : 6 : 60-66

2. Les douze étaient restés : 6 : 67-71

XI. Jésu s, pendant la fête des huttes à Jérusalem : 7 : 1-53

A. Voyage à Jérusalem : 7 : 1-10

B. Jésus à Jérusalem : Une figue controversée : 7 : 11-13

C. L’inconsistance des critiques de Jésus : 7 : 14-24

D. Jésus : L’objet se spéculation : 7 : 25-36

E. La proclamation de Jésus : 7 : 37-39

F. La foule se divise à cause de Jésus : 7 : 40-44

G. Les membres du conseil divisés : 7 : 45-53

XII. L’enseignement de Jésus au temple : 8 : 1-59

A. Jésus et la femme adultère : 8 : 1-11

B. Jésus la lumière du monde : 8 : 12-20

C. L’annonce de la croix et la réaction de la foule : 8 : 21-30

D. Les Juifs et les disciples : 8 : 31-59

1. La liberté à travers la connaissance de la vérité : 8 : 31-36

2. Les fils d’Abraham : 8 : 37-40

3. Les fils de Satan : 8 : 41-47

4. Une accusation de possession de démon : 8 : 48-52

E. La réaction à l’enseignement : Jésus contre Abraham : 8 : 52-59

XIII. Jésus guérit un homme aveugle de naissance : 9 : 1-41

A. L’homme aveugle de naissance est guéri : 9 : 1-7

B. La réaction des voisins de l’homme aveugle : 9 : 8-12

C. La réaction des Pharisiens : 9 : 13-34

1. Entrevue avec l’homme aveugle : 9 : 13-17

2. Entrevue avec les parents : 9 : 18-23

3. Une autre entrevue avec l’homme aveugle : 9 : 24-34

D. La conclusion : Jésus, l’homme aveugle et les Pharisiens : 9:35-41

XIV. Le dialogue pastoral : 10 : 1-42

A. Le vrai berger des brebis : 10 : 1-6

B. La porte de l’enclos des brebis : 10 : 7-10

C. Le bon berger du troupeau : 10 : 11-18

XV. Reprise des hostilités envers Jésus : 10 : 19-42

A. Division sur la possession d’un démon : 10 : 19-21

B. La demande d’un discours clair : 10 : 22-24

C. La réponse de Jésus : 10 : 25-30

D. L’exécution pour le blasphème est empêchée : 10 : 31-39

E. Le refuge de l’autre côté du Jourdain : 10 : 40-42

XVI. La mort transformée en vie : 11 : 1-44

A. Le cadre : 11 : 1-6

B. Le plan : 11 : 7-16

C. Discussion sur le sens des évènements à venir : 11 : 17-27

D. Le désespoir de la mort : 11 : 28-39

E. La résurrection de Lazare : 11 : 40-44

F. Les résultats du miracle : 11 : 45 – 12 : 11

1. La réaction de ceux qui ont cru : 11 : 45

2. La réaction du conseil : 11 : 46-53

3. Les implications pour la sécurité de Jésus : 11 : 54-57

4. Oindre pour la mort : 12 : 1-8

5. Les réactions variées : 12 : 9-11

XVII. Le Roi Jésus : 12 : 12-50

A. La croissante popularité du Roi : 12 : 12-19

B. La visite des Grecs au Roi : 12 : 20-22

C. La mort du Roi : 12 : 23-50

1. La prédiction de la mort du Roi : 12 : 23-27

2. L’assurance du Père du Roi : 12 : 28-30

3. Témoin pour le Roi : 12 : 30-36

4. La non croyance en le Roi : 12 : 37-43

5. La croyance en le Roi : 12 : 44-50

## Troisième Partie: Le Ministère Privé 13: 1 – 17: 26

I. Le dernier repas : 13 : 1-38

A. Une leçon d’objet: Le lavage des pieds : 13 : 1-11

1. L’occasion : 13 : 1-3

2. L’acte : 13 : 4-5

3. L’interprétation de l’acte : 13 : 6-17

B. La trahison de Judas : 13 : 18-30

C. La prédiction du départ de Jésus : 13 : 31-35

D. La prédiction des reniements de Pierre : 13 : 36-38

II. Un message de préparation et de réconfort : 14 : 1-27

A. La préparation : 14 : 1-4

B. Le chemin : 14 : 5-15

C. Le réconfort : 14 : 16-21,26

D. La manifestation du messager : 14 : 22-31

III. L’union vitale avec Jésus : 15 : 1-27

A. L’union avec le vin : 15 : 1-8

B. L’union dans l’amour : 15 : 9-17

C. La désunion avec le monde : 15 : 18-25

D. L’union avec le réconforteur : 15 : 26-27

IV. L’annonce du futur : 16 : 1-33

A. Prédiction de la persécution à venir : 16 : 1-6

B. Le réconforteur vient : 16 : 7-16

C. La prophétie du retour du Christ au ciel : 16 : 16

D. Les disciples perplexes : 16 : 17-19

E. La tristesse se changera en joie : 16 : 20-30

F. La foi pour le futur : 16 : 31-33

V. La prière de Jésus : 17 : 1-26

A. La prière pour lui-même : 17 : 1-8

B. La prière pour ses disciples : 17 : 9-19

C. Pour ses disciples à venir : 17 : 20-26

## Quatrième Partie: Les derniers jours: 18: 1 – 19: 42

I. La capture : 18 : 1-14

A. La rencontre au jardin : 18 : 1

B. La trahison de Judas : 18 : 2-3

C. La non-résistance de Jésus : 18 : 4-9

D. Jésus renonce à la violence : 18 : 10-11

E. Jésus est amené devant Hanne : 18 : 12-14

II. Pierre renie Jésus pour la première fois : 18 : 15-18

III. Le grand prêtre Hanne interroge Jésus : 18 : 19-24

A. Un témoignage de défense : 18 : 19-21

B. Le jugement de Hanne : 18 : 22-24

IV. Pierre renie Jésus pour la deuxième fois : 18 : 25-26

V. Pierre renie Jésus pour la troisième fois : 18 : 26-27

VI. Jésus est entendu devant Pilate : 18:28 – 19:16

A. Pilate écoute le public : 18 : 28-23

B. Pilate écoute Jésus en privé : 18 : 33-38

C. Les Juifs réclament Barabbas : 18 : 38-40

D. Jésus est injurié par les Romains : 19 : 1-3

E. Les grands chefs exigent la mort de Jésus : 19 : 4-8

F. La grâce rejetée : 19 : 9-16

VII. La mort de Jésus : 19 : 17-30

A. La crucifixion : 19 : 17-18

B. Le titre de la notice nécrologique : 19 : 19-22

C. Une démonstration d’indifférence : 19 : 23-24

D. Le deuil : 19 : 25-27

E. La mort de Jésus : 19 : 28-30

VIII. La mise au tombeau : 19 : 31-42

A. L’inspection du corps de Jésus : 19 : 31-37

B. La mise au tombeau : 19 : 38-42

## Cinquième Partie: Résurrection et apparitions: 20: 1 – 21: 33

I. La résurrection de Jésus : 20 : 1-31

A. L’évidence d’un tombeau ouvert : 20 : 1-10

B. Le témoignage de deux messagers : 20 : 11-13

C. Le témoin de Jésus ressuscité : 20 : 14-29

1. Jésus se montre à Marie de Magdala : 20 : 14-18

2. Aux disciples sans Thomas : 20 : 19-25

3. Aux disciples avec Thomas : 20 : 26-29

D. Une conclusion résumée : 20 : 30-31

II. Une rencontre à la mer : 21 : 1-23

A. Une nuit de pêche infructueuse : 21 : 1-3

B. La solution d’un Maître Pêcheur (Jésus) : 21 : 4-6

C. Le petit déjeuner avec Jésus : 21 : 7-14

D. La reconfirmation de Pierre : 21 : 15-19

E. L’origine d’une légende : selon laquelle le disciple Jean ne moura jamais : 21 : 20-23

## Conclusion 21: 24-25

I. Jean est le disciple qui a témoigné et écrit ces faits : 21 : 24

II. Il y a beaucoup d’autres choses que Jésus a fait qui ne sont pas enregistrées par Jean : 21 : 25

## AUTOTEST

1. Qui fut l’auteur du livre de Jean?

_____________________________________________________________

2. Enoncez le but du livre de Jean.

_____________________________________________________________

_____________________________________________________________

_____________________________________________________________

3. A qui fut écrit le livre de Jean?

_____________________________________________________________

_____________________________________________________________

4. Enoncez le principe de vie et de ministère du livre de Jean.

_____________________________________________________________

_____________________________________________________________

_____________________________________________________________

5. Ecrivez de mémoire le verset clé de Jean.

_____________________________________________________________

_____________________________________________________________

## POUR DAVANTAGE D’ETUDE

1- Jésus fait plusieurs déclarations sur lui-même dans le livre de Jean.

Chacune de ses déclarations est précédée par les mots “Je suis…”. Etudiez les références suivantes :

- Je le suis (le Messie) : 4:26 ; 8:24-28 ; 13:19 ; 18:5,6,8

- Je suis le Pain de Vie : 6:35,41,48,51

- Je suis la Lumière du Monde : 8:12

- Je suis la Porte : 10:7,9

- Je suis le Bon Berger : 10:11,14

- Je suis la Résurrection et la Vie : 11:25

- Je suis le Chemin, la Vérité et la Vie : 14:6

- Je suis la Vigne : 15:1,5

- Avant Abraham, Je suis : 8:58

2- Etudiez la relation de Jésus avec Dieu :

- Dans le travail : 5 : 19 - Dans l’honneur : 5 : 23

- Dans la connaissance : 5 : 20 - Dans la régénération : 5 : 24-25

- Dans la résurrection : 5 : 28-29 - Source de vie : 5 : 26

3- Jean parle de huit discussions privées de Jésus avec des individus ou avec un petit groupe :

- Pierre et Nathanaël : 1 : 35-51

- Nicodème : 3 : 1-21

- La femme à Sychar : 4 : 6-26

- L’homme aveugle de naissance : 10 : 35-51

- Marthe et Marie : 11 : 1-57

- Les Apôtres : 13 : 1 – 16 : 33

- Marie de Magdala : 20 : 1-18

- Pierre : 21 : 15-23 4- Il y a sept témoignages dans le livre de Jean qui proclament Jésus comme le Messie :

- Jean le Baptiste : 1 : 34 - Thomas : 20 : 28

- Nathanaël : 1 : 49 - Jean : 20 : 31

- Marthe : 11 : 27 - Jésus lui-même : 10 : 36

5- Etudiez la vie de Jean-Baptiste :

- Sa fonction : Jean 1 : 6-18

- Ses habits et nourriture : Matthieu 3 : 4

- Son message : Matthieu 3: 2-10 ; Luc 3 : 3-6,13-14 ; Jean 1 : 29

- Prédit par : Isaïe 40 : 3-5 et Malachie 3:1

- Son témoignage : Jean 1 : 20,23,27 ; 3 : 29-30

- Ses prédictions : Jean 3 : 34-38 ; Luc 3 : 16

- L’assurance que Christ était le Messie : Matthieu 11 : 2-6

6- Le disciple Jean qui a écrit cet évangile a aussi écrit I, II et III Jean et le livre de Révélation. Vous étudierez plus tard ces livres dans ce cours.

7- Etudiez les noms du Saint Esprit utilisés par Jean:

- Une supportable présence : 14 : 16-17

- Un enseignant : 14 : 25-26

- Un témoin : 15 : 26

- Un convaincant : 16 : 7-11

- Un guide : 16 : 13-15

8- Jean présente Jésus à la fois comme le Fils de Dieu (Sa nature divine) et comme le Fils de l’Homme (Sa nature humaine). Etudiez les versets suivants :

Fils de Dieu : 1 : 34,49 ; 3 : 18 ; 5 : 25 ; 10 : 36 ; 11 : 4,27 ; 19 : 7 ; 20 : 31

Fils de l’Homme : 1 : 51 ; 3 : 13-14 ; 5 : 27 ; 6:27,53,62 ; 8:28 ; 9:35 ; 12:23-24 9- En plus de l’utilisation du titre “Fils de Dieu” pour mettre l’accent sur la divinité de Jésus, Jean a utilisé plusieurs autres références pour confirmer sa nature divine. La divinité de Jésus est mentionnée au moins une fois dans chaque chapitre du livre de Jean : 1 : 49 ; 2 : 11 ; 3 : 16 ; 4 : 26 ; 5 : 25 ; 6 : 33 ; 7 : 29 ; 8 : 58 ; 9 : 37 ; 10 : 30 ; 11 : 27 ; 12 : 32 ; 13 : 13 ; 14 : 11 ; 15 : 1 ; 16 : 28 ; 17 : 1 ; 18 : 11 ; 19 : 7 ; 20 : 28 ; 21 : 14.

10- Etudiez Jean, l’auteur de ce livre :

- Sa famille : Jean 21:2 ; Matthieu 27:56 ; Marc 15 : 40

- Son métier : Marc 1 : 19-20

- Son leadership dans l’Eglise primitive: Actes 4 : 1-22 ; 8 : 14-15 ; Galates : 2 : 9

- Son exil : Révélation 1 : 1,4,9

11- Etudiez dans le livre de Jean les diverses oppositions qui se sont élevées contre Jésus. Complétez le tableau ci-dessous :

## Source Cause de Référence Type d’opposition d’opposition l’opposition

5 : 16 _________________ _________________ _________________

18 _________________ _________________ _________________

43 _________________ _________________ _________________

6 : 41 _________________ _________________ _________________

52 _________________ _________________ _________________

61,66 _________________ _________________ _________________

70 _________________ _________________ _________________

7 : 1 _________________ _________________ _________________ 5 _________________ _________________ _________________

11 _________________ _________________ _________________

12 _________________ _________________ _________________

20 _________________ _________________ _________________

27,30 _________________ _________________ _________________

32 _________________ _________________ _________________

41,44 _________________ _________________ _________________

45 _________________ _________________ _________________

47 _________________ _________________ _________________

8 : 6 _________________ _________________ _________________

13 _________________ _________________ _________________

8,53,59 _________________ _________________ _________________

9 : 16 _________________ _________________ _________________

22 _________________ _________________ _________________

24 _________________ _________________ _________________

10 : 19 _________________ _________________ _________________

24,31 _________________ _________________ _________________

39 _________________ _________________ _________________

11 : 46 _________________ _________________ _________________

53 _________________ _________________ _________________

56-57 _________________ _________________ _________________

12 : 4 _________________ _________________ _________________

10 _________________ _________________ _________________

19 _________________ _________________ __________________

## Notes

(Les réponses aux autotests sont fournies à la conclusion du dernier chapitre de ce manuel.)$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('78fc4fee-7aa6-5d2c-8174-6131c3aff328:8', '78fc4fee-7aa6-5d2c-8174-6131c3aff328', 8, $bl$INTRODUCTION AU LIVRE D’HISTOIRE · CHAPITRE CINQ — ACTES$bl$, $bl$Le livre des Actes est le seul livre d’histoire dans le Nouveau Testament. Il enregistre les évènements qui ont eu lieu après l’ascension de Jésus au ciel et le jour de la Pentecôte, incluant la naissance et les rapports écrits de l’Eglise primitive.

Utilisez les cartes suivantes pour étudier la localisation géographique des évènements dans le livre des Actes:

## CHAPITRE CINQ — ACTES

## OBJECTIFS:

Au terme de ce chapitre, vous serez à mesure de:

- Nommer l’auteur du livre des Actes.

- Identifier à qui fut écrit le livre des Actes.

- Enoncer le but du livre des Actes.

- Ecrire de memoire le verset clé du livre des Actes.

- Enoncer le principe de vie et de ministère pour le livre des Actes.

## INTRODUCTION

AUTEUR: Luc

A QUI: Tous les croyants, bien que le livre soit spécialement adressé à Théophile.

BUT: Le livre concerne ce que Jésus à continuer de faire et enseigner après son ascension à travers son corps spirituel, l’Eglise (Actes 1 : 1-2)

VERSET CLÉ: Actes 1:8

PRINCIPE DE VIE ET DE MINISTERE: La vraie évidence du Saint Esprit est dirigée par la puissance: Puissance pour devenir des témoins pour le but d’étendre l’Evangile à travers le monde.

PERSONNAGES PRINCIPAUX : Jean, Pierre, Paul, Silas, Barnabé, Jean Marc, Philippe, Etienne, Ananias et Saphira, Dorcas, Corneille, Felix, Agrippa.

## PLAN

(Note : Ce plan suit le commandement du Seigneur donné dans Actes 1 : 8 pour l’extension de l’Evangile de Jérusalem en Judée, en Samarie, et jusqu’aux extrémités de la terre).

## Introduction

Actes 1 : 1-11

I. Introduire : 1 : 1-2

A. A Théophile : 1 : 1

B. Concernant ce que Jésus a continué de faire et enseigné après son ascension par son corps spirituel, l’Eglise : 1 : 1-2

II. Le ministère de Jésus après la résurrection : 1 : 3

A. Sa durée : quarante jours : 1 : 3

B. Son but : une preuve infaillible : 1 : 3

C. Son message : le Royaume de Dieu : 1 : 3

III. La rencontre finale de Jésus avec ses disciples : 1 : 4-8

A. L’instruction à ses disciples : 1 : 4-5

B. La question de ses disciples : 1 : 6

C. L’avertissement à ses disciples : 1 : 7

D. La commission à ses disciples : 1 : 8

IV. L’ascension de Jésus dans le ciel : 1 : 9-11

A. La description de l’ascension : 1 : 9-10

B. La déclaration de sa seconde venue : 1 : 10-11

## Première Partie: Formant les témoins à Jérusalem

Actes 1:12-2:4

I. La formation des témoins : 1:12-2:4

A. Les disciples du Christ attendant à Jérusalem : 1 : 12-16 1- Le rassemblement des disciples : 1 : 12-15

a. Leur lieu de rencontre : 1 : 12-13

b. Leur nombre et leur nom : 1 : 13-15

c. Leur but : 1 : 14 2- L’exhortation donnée aux disciples : 1 : 15-22

a. Le porte-parole : Pierre : 1 : 15

b. Le message : 1 : 16-22

(1) Le fond : 1 : 16-20

(2) Les instructions : 1 : 21-22 3- La réponse des disciples : 1 : 23-26

a. La renomination : 1 : 23

b. La prière : 1 : 24-25

c. L’élection : 1 : 26

B. Le Baptême dans le Saint Esprit : 2 : 1-4 1- L’occasion : 2 : 1 2- Les personnes : 2 : 1 3- Le lieu : 2 : 1 4- L’évènement : 2 : 2-4

a. Le vent : 2 : 2

b. Les langues pareilles des flammes de feu : 2 : 3

c. Parler en langues : 2 : 4

## Deuxième Partie: Fonctionnement du Témoignage à Jérusalem

Actes 2:5-8:1

I. Le premier témoignage: 2 : 4-40

A. La manière dont le témoignage fut donné : 2 : 4-6

B. La réaction au témoignage : 2 : 7-13

C. Le discours de Pierre : 2 : 14-36 1- La prophétie concernant le temps : 2 : 17 2- Prophétie concernant l’esprit : 2 : 17-18 3- Prophétie concernant l’évènement : 2 : 19-20 4- Prophétie concernant le salut : 2 : 21 5- Le travail (œuvre) de Jésus : 2 : 22-36

a. Jésus était approuvé de Dieu : 2 : 22

b. Jésus a été crucifié : 2 : 23

c. Jésus est ressuscité : 2 : 24-32

d. Jésus a été élevé à la droite de Dieu : 2 : 33-35

e. Jésus est maintenant le Seigneur et le Christ : 2 : 36

D. La réponse au message : 2 : 37-40 1- La conviction : 2 : 37 2- Le renseignement : 2 : 37 3- L’instruction : 2 : 38 4- Les promesses : 2 : 38-39 5- L’exhortation : 2 : 40

II. La première Eglise locale : 2 : 41-47

A. Les membres de la première Eglise : 2 : 41 1- Leur identité : ceux qui ont reçu la Parole 2- Leur nombre : 3.000 personnes

B. Les pratiques spirituelles de la première Eglise : 2 : 42 1- La doctrine des Apôtres 2- L’association des Saints 3- La communion 4- La prière

C. Le modèle de vie de la première Eglise : 2 : 44-46 1- Un système communal volontaire : 2 : 44-45 2- Le culte quotidien et le témoignage : 2 : 46 3- Réunion dans les maisons : 2 : 46 4- L’unité : 2 : 46

D. Le témoignage de l’Eglise locale : 2 : 46-47 1- La nature du témoignage : 2 : 46-47 2- Les résultats du témoignage : 2 : 47

III. Le premier miracle : 3 : 1-26

A. Le premier miracle décrit : 3 : 1-11 1- Le cadre : 3 : 1 2- L’homme et son besoin : 3 : 2-3 3- Le message : 3 : 4-6 4- Le miracle : 3 : 7-8 5- La réaction de la multitude : 3 : 9-11

B. Le miracle expliqué : 3 : 12-18 1- L’homme n’a pas été guéri par la puissance des apôtres : 3 : 12 2- L’homme a été guéri par Dieu pour le but de glorifier Jésus : 3 : 13-15 3- L’homme a été guéri par la foi dans le nom de Jésus : 3 : 16 4- L’homme a été guéri pour démontrer l’accomplissement de la prophétie : 3 : 17-18

C. Le message de Pierre : 3 : 19-26 1- La promesse faite par Pierre : 3 : 19-21

a. Ce que Dieu a défié Israël de faire : 3 : 19

b. Ce que Dieu a promis qu’Il fera : 3 : 19-21 2- La prophétie des prophètes : 3 : 22-26

a. La prophétie par Moïse et les prophètes : 3 : 22-24

b. La promesse de l’alliance : 3 : 25

c. Le plan du Messie : 3 : 26

IV. La première opposition : 4 : 1-31

A. L’arrestation : 4 : 1-4 1- La source de l’opposition : 4 : 1 2- La raison de l’opposition : 4 : 2 3- La forme de l’opposition : 4 : 3

B. Le procès : 4 : 5-14 1- Le tribunal : 4 : 5-6 2- La question du tribunal : 4 : 7 3- La déclaration de Pierre : 4 : 8-12

a. La source de sa réponse : 4 : 8

b. Sa réponse : 4 : 9-10

c. Son témoignage concernant Jésus : 4 : 10-12

d. Sa déclaration sur le salut : 4 : 12 4- Les membres du conseil voient l’évidence : 4 : 13-14

a. Le caractère du témoignage : 4 : 13

b. Le témoignage de l’homme qui a été guéri : 4 : 14 5- La décision : 4 : 15-22

a. La consultation : 4 : 15-17

b. La décision : 4 : 17-18

c. La réponse de Pierre et Jean : 4 : 19-20

d. La libération : 4 : 21-22 6- La réaction : 4 : 21-31

a. La prière de l’Eglise : 4 : 23-30

b. L’activité de l’Eglise : 4 : 31

V. La première punition du péché : 4 : 32 – 5 : 16

A. L’organisation de l’Eglise : 4 : 32-37 1- Son groupe de croyants : 4 : 32 2- Son témoignage : 4 : 33 3- Son économie : 4 : 32-37

B. Le premier péché perturbe les croyants : 5 : 1-10 1- Le péché : 5 : 1-2 2- Le péché dévoilé : 5 : 3-4 3- La punition du péché : 5 : 5-10

C. Les résultats de la punition : le témoignage fructueux des croyants : 5 : 11-16 1- L’attitude respectueuse des membres : 5 : 11 2- L’unité : 5 : 12 3- Les signes miraculeux : 5 : 12, 5 : 16 4- La réponse de la communauté : 5 : 12-14

VI. La première persécution : 5 : 17-43

A. L’origine de la persécution : 5 : 17

B. L’action menée contre les apôtres : 5 : 18

C. Les apôtres délivrés par Dieu : 5 : 19-26 1- L’acte de délivrance : 5 : 19 2- La mission des apôtres : 5 : 20 3- La réponse à son envoi : 5 : 21 4- La découverte de son acte : 5 : 21-23 5- Les résultats de son acte : 5 : 24-26

D. Le procès : 5 : 27-40 1- L’accusation du grand prêtre : 5 : 27-28 2- Pierre défend les apôtres : 5 : 29-32 3- L’enquête du maître de la loi : 5 : 33-39 4- L’injustice de la décision du grand chef : 5 : 40

E. La réponse à la persécution : 5 : 41-42 1- La réjouissance : 5 : 41 2- L’unité : les apôtres se rencontraient chaque jour : 5 : 42 3- Le témoignage : enseignement et prédication : 5 : 42

VII. La première organisation : 6 : 1-7

A. Le besoin d’organisation : 6 : 1

B. L’organisation suggérée : 6 : 2-4 1- L’origine de la suggestion : 6 : 2 2- La raison de la suggestion : 6 : 2 3- La suggestion : 6 : 3 4- L’avantage de la suggestion : 6 : 4

C. La mise en place de l’organisation : 6 : 5-6 1- La méthode utilisée : 6 : 5-6 2- Les hommes choisis : 6 : 5 3- Leur ordination : 6 : 6

D. Les résultats de l’organisation : 6 : 7 1- La Parole de Dieu se rependait de plus en plus : 6 : 7 2- Les disciples augmentaient beaucoup : 6 : 7 3- L’obéissance à la foi : 6 : 7

VIII. Le premier Martyr : 6 : 6 – 8 : 1

A. La description d’Etienne : 6 : 3-15 1- L’un des sept : 6 : 3,5 2- Rempli du Saint Esprit : 6 : 5 3- Un homme de bonne réputation : 6 : 3 4- Un homme de foi : 6 : 5 5- Un homme de sagesse : 6 : 3,10 6- Un homme doté de pouvoir spécial : 6 : 8 7- Un témoignage efficace : 6 : 9-10

B. La persécution d’Etienne : 6 : 11-15

C. Le message d’Etienne : 7 : 1-53 1- Abraham : 7 : 1-8 2- Les Patriarches : 7 : 9-16 3- Moïse : 7 : 17-43

a. En Egypte : 7 : 17-28

b. Dans les contrées sauvages : 7 : 29-43 4- Le Tabernacle : 7 : 44-50

a. De Moïse : 7 : 44

b. De Josué : 7 : 45

c. De David : 7 : 45-46

d. De Salomon : 7 : 47-50

e. De Dieu : 7 : 48-50 5- Les Prophètes : 7 : 51-53

D. Le témoignage d’Etienne : 7 : 54 – 8 : 1 1- L’attitude du conseil : 7 : 54 2- L’annonce d’Etienne : 7 : 55-56 3- L’action du conseil : 7 : 57-59 4- La mort d’Etienne : 7 : 59 – 8 : 1

## Troisième Partie: Le Témoignage dans la Judée

Actes 8:1-12:25

I. Transition : Les résultats de la mort d’Etienne : 8 : 1-4

A. La persécution : 8 : 1-3

B. L’enterrement d’Etienne : 8 : 2

C. Le témoignage répandu de l’Eglise : 8 : 4

II. Le témoignage de Philippe : 8 : 5-40

A. Le ministère dans Samarie : 8 : 5-25 1- Le témoignage de Philippe : 8 : 5-13

a. L’œuvre de Philippe : 8 : 5-7, 12

b. La réponse des Samaritains : 8 : 6-12

c. Simon le magicien : 8 : 9-13 2- L’œuvre de Pierre et Jean : 8 : 14-17

a. La venue de Pierre et Jean : 8 : 14

b. La venue du Saint Esprit : 8 : 15-17

c. La réponse de Simon : 8 : 18-19

d. L’avertissement de Simon : 8 : 20-24

B. Philippe et le fonctionnaire éthiopien : 8 : 26-40 1- La préparation : 8 : 26-28 2- Le témoignage : 8 : 29-35 3- La réplique : 8 : 36-38

C. Détour à Azot : 8 : 39-40

III. Le témoignage de Saul : 9 : 1-31

A. La conversion de Saul : 9 : 1-9 1- Son objectif : 9 : 1-2 2- Sa vision : 9 : 3-9 3- La voix : 9 : 4-7 4- La cécité : 9 : 8-9

B. L’envoi en mission de Saul à travers Ananias : 9 : 10-19 1- L’appel : 9 : 10-16 2- L’envoi : 9 : 17-19

C. La mission de Saul : 9 : 20-31 1- Saul à Damas : 9 : 20-25

a. Son témoignage : 9 : 20-22

b. La réplique : 9 : 21-23

c. Sa fuite : 9 : 23-25 2- Saul à Jérusalem : 9 : 26-30

a. Son accueil : 9 : 26-28

b. Son activité : 9 : 28-29

c. Son départ : 9 : 29-30

d. Transition : la paix dans l’Eglise : 9 : 31

IV. Le témoignage de Pierre : 9 : 32 – 12 : 35

A. A Lydda : 9 : 32-35 1- Les croyants : 9 : 32 2- L’homme malade : 9 : 33 3- La guérison de l’homme malade : 9 : 34 4- La réplique : 9 : 35

B. A Jaffa : 9 : 36-43 1- La mort de Dorcas : 9 : 36-37 2- L’appel de Pierre : 9 : 38-39 3- Le ministère de Pierre : 9 : 40-41 4- La réponse au ministère : 9 : 42-43

C. A Césarée : 10 : 1-48 1- La vision de Corneille : 10 : 1-8

a. L’homme appelé Corneille : 10 : 1-2

b. La vision de Corneille : 10 : 3-6

c. La réplique de Corneille : 10 : 7-8 2- La vision de Pierre : 10 : 9-22

a. La vision : 10 : 9-12

b. La voix : 10 : 13-16 3- L’arrivée des messagers : 10 : 17-22 4- La visite dans la maison de Corneille : 10 : 23-48

a. Le voyage : 10 : 23

b. L’accueil : 10 : 24-27

c. L’explication : 10 : 27-28

d. La question : 10 : 29

e. La réplique : 10 : 30-33

f. Le sermon inachevé : 10 : 34-35

(1) Dieu n’avantage/favorise personne : 10 : 34-35

(2) La diffusion de l’Evangile : 10 : 36-37

(3) Le message de l’Evangile : 10 : 38-43

g. La réplique de Corneille : 10 : 44-48

D. A Jérusalem : 11 : 1 – 12 : 25 1- Le problème de la conversion des non-juifs : 11 : 1-18

a. Le problème : 11 : 1-3

b. L’explication de l’œuvre de Dieu parmi les non-Juifs : 11 :

(1) La vision : 11 : 4-10

(2) Les visiteurs : 11 : 11

(3) La visite : 11 : 12-16

c. La décision : 11 : 18

V. L’Eglise à Antioche de Syrie : 11 : 19-30

A. L’évangélisation d’Antioche : 11 : 19-30

B. La visite de Barnabas : 11 : 22-24

C. Saul choisi comme Docteur et Pasteur : 11 : 25-26

D. L’information révélée par Agabus : 11 : 27-30

VI. La persécution conduite par Hérode : 12 : 1-25

A. Le meurtre de Jacques : 12 : 1-2

B. L’arrestation de Pierre : 12 : 3-4

C. La délivrance de Pierre : 12 : 5-19

D. La mort d’Hérode : 12 : 20-23

VII. La déclaration de la Parole de Dieu : 12 : 24-25

## Quatrième Partie: Le Témoignage aux extrémités de la terre

Actes 13-28

I. Le premier voyage missionnaire : 13 : 1 – 14 : 28

A. L’appel au ministère : 13 : 1-3

B. Ministère à Paphos sur l’île de Chypre : 13 : 4-12

C. Ministère à Antioche de Pisidie : 13 : 13-50 1- Détour à Pisidie : 13 : 13-16 2- Le message : 13 : 17-37

a. La délivrance de l’exode : 13 : 17

b. Les errances dans le désert : 13 : 18

c. La conquête de Canaan : 13 : 19

d. Le règne de Saül et David : 13 : 20-23

e. Le ministère de Jean le Baptiste : 13 : 24-25

f. La crucifixion et la résurrection de Jésus : 13 : 26-37

g. L’invitation : 13 : 38-41 3- La réplique : 13 : 42-50

D. Ministère à Iconium : 13 : 51 – 14 : 5

E. Ministère à Lystre : 14 : 6-25

F. Ministère en Syrie : 14 : 26-28

II. L’assemblée de Jérusalem : 15 : 1-35

A. Le problème : 15 : 1-3

B. Les sessions : 15 : 4-21 1- La première session publique : 15 : 4-5 2- La session privée des Apôtres et des anciens : 15 : 6 3- La deuxième session publique : 15 : 7-21

a. Le rapport de Pierre : 15 : 7-11

b. Le rapport de Paul et Barnabas : 15 : 12

c. Le rapport de Jacques : 15 : 13-21

C. La décision : 15 : 19-21

D. Les lettres : 15 : 22-35

III. Le deuxième voyage missionnaire : 15 : 36 – 18 : 22

A. L’argument : 15 : 36-41

B. Ministère à Lystre : 16 : 1-5

C. Ministère à Troas : 16 : 6-10

D. Ministère à Philippes : 16 : 11-40

E. Ministère à Thessalonique : 17 : 1-9

F. Ministère à Bérée : 17 : 10-14

G. Ministère à Athènes : 17 : 15-34

H. Ministère à Corinthe : 18 : 1-18

I. Ministère à Ephèse : 18 : 19-21

J. Jérusalem et Antioche : 18 : 22

IV. Troisième voyage missionnaire : 18 : 23 – 19 : 21 : 14

A. En Asie mineure : 18 : 23

B. Ministère à Ephèse : 18 : 24 – 19 : 41 1- Apollos : 18 : 24-28 2- Les disciples de Jean : 19 : 1-7 3- L’école de Tyrannus : 19 : 8-12 4- Les fils de Scéva : 19 : 13-17 5- La consécration des convertis : 19 : 18-20 6- La décision : 19 : 21 7- Les défenseurs de la déesse Artémis : 19 : 23-41

C. Ministère en Macédoine et en Grèce : 20 : 1-5

D. Ministère à Troas : 20 : 6-12

E. Ministère à Milet : 20 : 13-38 1- Le voyage : 20 : 13-16 2- Rencontre avec les anciens d’Ephèse : 20 : 17-35

a. Compte-rendu de son ministère : 20 : 17-35

b. En face de l’avenir : 20 : 22-24

c. La conscience de Paul : 20 : 25-27

d. L’avertissement : 20 : 28-31

e. Confié à Dieu : 20 : 32

f. L’exemple de Paul dans le travail : 20 : 33-35 3- L’adieu : 20 : 36-38

F. Ministère à Tyr : 21 : 1-6

G. Ministère à Ptolémaïs : 21 : 7

H. Ministère à Césarée : 21 : 8-14

V. La dernière visite à Jérusalem et le voyage à Rome: 21:15-28:31

A. Jérusalem : 21 : 15 – 23 : 32 1- Détour à Jérusalem : 21 : 15-17 2- Des rumeurs contre Paul : 21 : 18-30

a. Qu’il avait dégradé la loi de Moïse : 21 : 18-26

b. Qu’il avait profané le Temple : 21 : 27-30 3- La réaction de Paul : 21 : 23-26 4- Sauvetage de Paul : 21 : 30-32 5- Les réponses de Paul : 21 : 33 – 23 : 10

a. La bande (groupe) de Juifs : 22 : 1-23

b. Le centurion Romain : 22 : 24-26

c. Le capitaine chef : 22 : 26-30

d. Le conseil supérieur : 23 : 1-10

(1) La confession de Paul : 23 : 1

(2) Affrontement avec le grand prêtre : 23 : 2-5

(3) Une cours divisée : 23 : 6-10 6- La révélation de Paul : 23 : 11 7- Complot contre Paul : 23 : 12-15 8- Sauvetage de Paul : 23 : 16-32

a. Le complot révélé : 23 : 16-22

b. La lettre : 23 : 25-30

c. La fuite : 23 : 32

B. Césarée : 23 : 33 – 26 : 32 1- Avant Félix : 23 : 33 – 24 : 27

a. Les accusations de Tertullus : 24 : 1-9

b. La réponse de Paul : 24 : 10-21

c. La réponse de Félix : 24 : 22-27 2- Avant Festus : 25 : 1-12 3- Festus et Agrippa : 25 : 13-27 4- Avant Agrippa : 26 : 1-32

a. Paul parle pour lui-même : 26 : 1-23

b. L’invitation à venir au Sauveur : 26 : 24-29

c. Le verdict : 26 : 30-32

C. En route pour Rome : 27 : 17 – 28 : 31 1- La tempête : 27 : 1-44 2- Le serpent : 28 : 1-6 3- La guérison : 28 : 7-10 4- Le voyage continue : 28 : 11-15

D. Rome : 28 : 16-31 1- Rencontre avec les Juifs : 28 : 16-29 2- Le ministère : 28 : 30-31

## AUTOTEST

1. Qui fut l’auteur du livre des Actes?

_____________________________________________________________

2. Enoncez le but du livre des Actes.

_____________________________________________________________

_____________________________________________________________

_____________________________________________________________

3. A qui fut écrit le livre des Actes?

_____________________________________________________________

_____________________________________________________________

4. Enoncez le principe de vie et de ministère du livre des Actes.

_____________________________________________________________

_____________________________________________________________

_____________________________________________________________

5. Ecrivez de mémoire le verset des Actes.

_____________________________________________________________

_____________________________________________________________

## POUR DAVANTAGE D’ETUDE

1- Créez un tableau pour étudier tous les miracles qui sont enregistrés dans le livre des Actes.

## Type de Méthode Occasion Personne Résultats miracle utilisée impliquée

2- Etudiez les sermons des Actes. Créez un tableau pour enregistrer vos études :

## Référence L’orateur Public Résumé du message

3- Etudiez toutes les prières enregistrées dans le livre des Actes. Utilisez un tableau pour organiser votre étude.

## Référence Occasion Qui priait Résumé de Résultats de la prière la prière

4- Etudiez la vie de l’Apôtre Paul en utilisant le plan suivant :

- Le début de la vie de Paul : Actes 22 : 3

- La persécution du Christianisme par Paul : Actes 8 : 1-4 ; 9 : 1-2

- La conversion de Paul : Actes 9 : 3-21

- Les premières années de service de Paul : Actes 9 : 22-31 ; 11 : 22-30

- Le premier voyage missionnaire : Actes 13 : 1 – 14 : 28

- L’assemblée de Jérusalem : Actes 15 : 1-35

- Le deuxième voyage missionnaire : Actes 15 : 36 – 18 : 22

- Le troisième voyage missionnaire : Actes 18 : 23 – 21 : 27

- Paul visite Jérusalem, il est arrêté et envoyé à Césarée où il reste en prison sous Félix pendant deux ans, ensuite il est appelé à Césaré : Actes 21 : 17 – 26 : 32

- Le voyage à Rome par la mer : Actes 27 : 1-44

- Le premier emprisonnement Romain de Paul (deux ans) : Actes 28 : 1-31

- Les derniers voyages de Paul : Romains 15 : 28

- Le second emprisonnement de Paul à Rome et sa mort en martyr : II Timothée 4 : 6

5- Dans l’Evangile de Luc, l’Apôtre Luc a écrit sur tout ce qu’a commencé à faire et enseigner Jésus dans son corps charnel. Dans le livre des Actes, Luc enregistre les choses que Jésus continue de faire et d’enseigner à travers son corps spirituel, l’Eglise.

6- Etudiez les similitudes entre les ministères de Pierre et de Paul comme enregistrés dans le livre des Actes dans les chapitres indiqués :

Pierre Paul

Premier sermon : 2 Premier sermon : 13 Homme boiteux guéri : 3 Homme boiteux guéri : 14 Simon le magicien : 8 Elymas le magicien : 13 Influence de l’ombre : 5 Influence des mouchoirs : 19 L’imposition des mains : 8 L’imposition des mains : 19 Pierre adoré : 10 Paul adoré : 14 Tabitha ramenée à la vie : 9 Eutyche ramené à la vie : 20 Pierre emprisonné : 12 Paul emprisonné : 28

7- La vie dans l’Eglise primitive, c’était:

- La confession: 2 : 4

- L’étonnement: 2 : 7

- La conversion: 2 : 37

- La cohérence: 2 : 42

- La continuation: 2 : 46

- La communion: 2 : 46

- Elle était contagieuse 8- Le résumé suivant vous aidera à vous souvenir du contenu du livre des Actes :

- Personne : Jésus-Christ

- Puissance : Saint-Esprit

- Prédicateurs : Pierre, Paul, Etienne, Philippe

- Lieux : Jérusalem, Judée, Samarie, les extrémités de la terre

- Programme : Extension (diffusion) du message de l’Evangile

9- Dans Actes 2, Pierre fait référence à la prophétie donnée par le Prophète Joël. Vous pouvez lire cette prophétie dans Joël 2 : 28-32.

## Notes

(Les réponses aux autotests sont fournies à la conclusion du dernier chapitre de ce manuel.)$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('78fc4fee-7aa6-5d2c-8174-6131c3aff328:9', '78fc4fee-7aa6-5d2c-8174-6131c3aff328', 9, $bl$INTRODUCTION AUX LETTRES$bl$, $bl$La prochaine division dans le Nouveau Testament concerne les lettres aussi connues sous le nom « d’Epîtres ». Elles incluent les livres suivants:

Romains : Une présentation de l’Evangile qui met l’accent sur le Salut par la foi seule.

I Corinthiens : Est écrit pour corriger les erreurs de conduite des chrétiens dans l’Eglise Locale.

II Corinthiens : Parle du vrai ministère de l’Evangile, la dispensation et l’autorité apostolique de Paul.

Galates : Traite de l’erreur de mélanger la loi et la foi. Le thème est la justification par la foi seule.

Ephésiens : Encourage les croyants de partout qui partagent une position céleste avec Jésus comme membres de l’Eglise.

Philippiens : Met l’accent sur la joie de l’expérience chrétienne.

Colossiens : Traite de l’erreur du "Gnosticisme", un enseignement faux qui refuse que Jésus était vraiment le Fils de Dieu et le Fils de l’homme. Le livre met aussi l’accent sur Jésus comme la tête de l’Eglise.

I Thessaloniciens : Donne des conseils dans la vie chrétienne et met l’accent sur le retour de Jésus.

II Thessaloniciens : Donne plus d’instructions sur le retour du Seigneur et comment la connaissance de ce fait devrait affecter la vie de chaque jour. I Timothée : Met l’accent sur la vraie doctrine profonde, gouvernement de l’Eglise disciplinée et les principes pour guider l’Eglise dans les années à venir.

II Timothée : Décrit le vrai serviteur de Jésus-Christ. Prévient de l’apostasie (déclin spirituel) qui avait déjà commencé et présente la Parole de Dieu comme le remède pour corriger toute erreur.

Tite : La lettre de Paul a un jeune ministre nommé Tite qui servait Dieu sur l’Île de Crète. La sainte doctrine et une vie pieuse sont mis en exergue.

Philémon : L’intercession de Paul pour un esclave fugitif d’un riche chrétien Colossien. Il illustre l’intercession de Jésus au nom des croyants qui étaient une fois esclaves du péché.

Hébreux : Explique la supériorité du Christianisme sur le Judaïsme. Il présente Jésus comme le Grand Prêtre par excellence et le seul Médiateur entre Dieu et l’homme coupable.

Jacques : Enseigne que la vraie foi est manifestée par les œuvres, bien que le salut soit par la foi seule.

I Pierre : Une lettre de réconfort et d’encouragement aux croyants, spécialement ceux qui souffrent d’attaques spirituelles venant de l’extérieur à travers les non-croyants.

II Pierre : Un avertissement contre les attaques spirituelles de l’intérieur. Par exemple, les faux docteurs qui avaient déjà gagné une position dans l’Eglise.

I Jean : Est écrit pour combattre le gnosticisme qui rejetait la position de Christ comme le Fils de Dieu et le Fils de l’homme. Met l’accent sur la fraternité et l’amour parmi les croyants et assure aux vrais croyants la vie éternelle.

II Jean : Prévient contre tout compromis avec l’erreur doctrinale et met l’accent sur le fait que la vérité devrait être gardée dans l’amour.

III Jean : Prévient du péché de refuser la camaraderie avec ceux qui sont les vrais croyants.

Jude : Un autre avertissement contre l’apostasie et la fausse doctrine. Le thème est similaire à celui de II Pierre.

## LES GROUPES D’EPITRES

Celles-ci peuvent être regroupées en…

Les livres qui concernent le retour du Christ : I et II Thessaloniciens

Les livres qui mettent l’accent sur l’Evangile : Romains, Galates, I et II Corinthiens

Les livres écrits par Paul en prison : Ephésiens, Colossiens, Philippiens, Philémon.

Les lettres pastorales : Ces livres se concentrent sur les problèmes pratiques de leadership et d’organisation dans l’Eglise: I et II Timothée et Tite.

Les Epîtres générales : Les Epîtres restantes.

## L’Apostasie

“L’Apostasie” est un terme avec lequel vous seriez familier lorsque vous étudierez les Epîtres. Ce mot signifie “l’abandon de la foi”. Dans plusieurs des Epîtres, les écrivains traitent du problème de l’apostasie dans l’Eglise.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('78fc4fee-7aa6-5d2c-8174-6131c3aff328:10', '78fc4fee-7aa6-5d2c-8174-6131c3aff328', 10, $bl$CHAPITRE SIX — ROMAINS$bl$, $bl$## OBJECTIFS:

Au terme de ce chapitre, vous serez à mesure de:

- Nommer l’auteur du livre de Romains.

- Identifier à qui fut écrit le livre de Romains.

- Enoncer le but du livre de Romains.

- Ecrire de memoire le verset clé du livre de Romains.

- Enoncer le principe de vie et de ministère pour le livre de Romains.

## INTRODUCTION

AUTEUR : Paul

A QUI : Les croyants de Rome.

BUT: Présenter le sens de l’Evangile par rapport aux lois, prophéties et au besoin universel de l’homme pour la justification par la foi.

VERSETS CLÉS: 1:16-17

PRINCIPE DE VIE ET DE MINISTERE : Le juste vivra par la foi.

PRINCIPAUX PERSONNAGES : Paul, Adam, Abraham, Isaac (voir la liste de noms au chapitre 16).

## PLAN

I. Introduction : 1 : 1-7

A. Le messager: Paul : 1 : 1-6 1- Serviteur de Jésus-Christ 2- Appelé comme Apôtre 3- Mis à part pour l’Evangile de Dieu

B. Les lecteurs : 1 : 7 1- Les croyants de ROme 2- Le bien aimé de Dieu 3- Ceux appelés à être saints

C. La salutation : Grâce et paix de la part de Dieu et Jésus : 1 : 7

II. La relation de Paul avec les Romains : 1 : 8-16

A. Son action de grâce pour eux : 1 : 8

B. Sa prière pour eux : 1 : 9-10

C. Son désir de les visiter : 1 : 11-16 1- Le désir : 1 : 11 2- L’objectif du désir : 1 : 14-16

a. Le désir de porter du fruit : 1 : 14

b. Son sentiment d’obligation pour tous les non juifs : 1 : 14

c. Sa promptitude à prêcher / enseigner à Rome : 1 : 15

d. Sa confiance dans le message de l’Evangile : 1 : 16

III. Enoncé du thème du livre : La puissance de l’Evangile révèle la justice de Dieu : 1 : 16-17

## Première Partie: Doctrinal La justice de Dieu comme révélée dans l’Evangile

1:18-8:39

I. Le besoin de justice à cause du péché universel : 1 : 18 – 3 : 20

A. Une recommandation du monde de païens : 1 : 18-32 1- La colère de Dieu contre le péché : 1 : 18 2- Les raisons de la colère de Dieu : 1 : 19-23

a. Leur connaissance de Dieu les laisse sans excuse : 1 : 19-20

b. Leur corruption de la connaissance de Dieu confirme leur culpabilité : 1 : 21-23 3- La colère de Dieu : 1 : 24-32

a. Ils sont livrés à l’impureté : 1 : 24-25

b. Ils sont abandonnés à des passions mauvaises : 1 : 26-27

c. Ils sont abandonnés à une intelligence déréglée : 1 : 28-32

(1) Les conséquences de leur choix : 1 : 28

(2) La description de leur condition : 1 : 28-32

B. La condamnation du Juif : 2 : 1 – 3 : 8 1- Le principe du jugement divin : 2 : 1-16

a. Le jugement de Dieu selon la vérité : 2 : 1-5

(1) La culpabilité de celui qui juge les autres : 2 : 1

(2) Le principe de jugement : 2 : 2

(3) Un appel au coupable : 2 : 3-5

b. Le jugement de Dieu selon les œuvres : 2 : 6-15

(1) Le principe de jugement : 2 : 6

(2) Les deux groupes de jugement : 2 : 7-12

(3) L’obéissance à la lumière comme le test dans le jugement : 2 : 13-15

c. Le jugement par rapport à l’Evangile de Paul : 2 : 16 2- L’échec moral du Juif : 2 : 17-29

a. La prétention du Juif : 2 : 17-20

b. La réfutation de la prétention du Juif : 2 : 21-24

c. L’échec de vivre en accord avec les responsabilités : 2:25-29

(1) De la circoncision : 2 : 25

(2) De l’obéissance : 2 : 26-27

(3) Une vue vraie ou fausse d’un Juif : 2 : 28-30 3- Les objections du Juif : 3 : 1-8

a. La question des Juifs : 3 : 1-4

(1) La question : 3 : 1

(2) La réponse : 3 : 2-4

(3) L’objection : 3 : 5

(4) Le reniement de l’objection : 3 : 6-8

C. La condamnation du monde entier : 3 : 9-20 1- L’accusation que tous ont péché : 3 : 9 2- La preuve du péché universel provenant des écritures : 3:10-18

a. Le caractère du péché : 3 : 10-12

b. La pratique du péché : 3 : 13-17

(1) En parole : 3 : 13-14

(2) En action : 3 : 15-17

c. La raison du péché : 3 : 18 3- L’application au Juif qui est soumis à la loi : 3 : 19-20

II. La justice de Dieu dans la justification : 3:21 – 5:21

A. La justification par la foi : 3:21-26 1- C’est la manifestation de la justice de Dieu : 3 : 21 2- La description de la justification par la foi : 3 : 21-26

a. Sa relation à l’Ancien Testament : 3 : 21

b. La disponibilité à travers la foi : 3 : 22-23

c. Son fondement dans le rédemption du Christ : 3 : 24-25

d. La démonstration de la justice de Dieu : 3 : 25-26

B. Résumé de la doctrine de justification : 3 : 27-31 1- L’exclusion du mérite personnel : 3 : 27-28 2- La description du caractère de Dieu : 3 : 29-30 3- L’établissement de la loi : 3 : 31

C. La preuve de la justification par la foi à partir des écritures : 4:1-25 1- La justification d’Abraham : 4 : 1-12

a. La question de l’expérience d’Abraham : 4 : 1

b. Le sens de sa justification : 4 : 2-3

c. La comparaison de deux moyens de justification : 4 : 4-5

d. La confirmation émanant du témoignage de David : 4 : 6-8 2- La justification par la foi en dehors de la circoncision : 4 : 9-12

a. La question sur la circoncision : 4 : 9-10

b. Les réponses émanant de la condition d’Abraham : 4 : 10

c. La circoncision d’Abraham : 4 : 11-12 3- La promesse accomplie par la foi : 4 : 13-17

a. Le sens de la réalisation de l’héritage : 4 : 13

b. La raison pour la méthode de la foi : 4 : 14-15

c. Les destinataires de la promesse : 4 : 16

d. L’harmonie avec les Ecritures : 4 : 17 4- L’exemple de la foi d’Abraham : 4 : 17-25

a. L’objet de sa foi : 4 : 17

b. La nature de sa foi : 4 : 18-21

c. La récompense de sa foi : 4 : 22

d. L’importance de sa foi : 4 : 23-25

D. Le caractère permanent de la justification : 5 : 1-11 1- Les résultats actuels de la justification : 5 : 1-2 2- L’incapacité des épreuves à détruire cette espérance : 5 : 3-5

a. L’effet des épreuves : 5 : 3-4

b. L’expérience de l’amour de Dieu : 5 : 5 3- L’amour de Dieu dans le Christ confirme cette espérance : 5 : 6-11

a. L’amour de Dieu : 5 : 6-10

(1) La démonstration de son amour pour les égarés : 5 : 6-8

(2) L’assurance du salut : 5 : 9-10

b. L’expérience de la réconciliation : 5 : 11

E. Le fondement de la justice : 5 : 12-21 1- Deux représentants : 5 : 12-14

a. Le résultat de l’acte d’Abraham : 5 : 12-14

b. La qualité de chef d’Adam comme un type de Christ : 5 : 14 2- Les différences entre Adam et Christ : 5 : 15-17

a. En qualité : 5 : 15

b. En action : 5 : 16

c. En résultats : 5 : 17 3- Les similitudes d’Adam avec Christ : 5 : 18-21

a. Similitude dans la portée des actions : 5 : 18

b. Similitude dans l’action : 5 : 19

c. Similitude dans la mesure : 5 : 20-21

III. La justice de Dieu dans la sanctification : 6 : 1 – 8 : 39

A. La relation du croyant au péché : 6 : 1-23 1- La mort au principe du péché : 6 : 1-14

a. La question de rester dans le péché : 6 : 1

b. Le rejet de la suggestion : 6 : 2

c. Notre position dans le baptême : 6 : 3-11

(1) La question de l’ignorance concernant le baptême : 6 : 3

(2) L’importance du baptême : 6 : 4

(3) L’application aux croyants : 6 : 5-10

(4) L’appel à cette position : 6 : 11 2- La mort à la pratique du péché : 6 : 15-23

a. La question de continuer le péché : 6 : 15

b. Le rejet de la suggestion : 6 : 16

c. Une réponse émanant de l’illustration de l’esclavage : 6 :

(1) La question concernant deux services : 6 : 16

(2) L’expérience du croyant avec les deux services : 6 :17-18

(3) Un appel pour une nouvelle position : 6 : 19

(4) Le contraste entre les deux : 6 : 20-22

(5) Le résultat de deux services : 6 : 23

B. Le rapport du croyant à la loi : 7 : 1-25 1- Mort à la loi mais vivant en Dieu : 7 : 1-6

a. La domination de la loi : 7 : 1

b. Une illustration émanant de la loi du mariage : 7 : 2-3

c. L’application du principe au croyant : 7 : 4-6 2- L’incapacité de la loi à délivrer du péché : 7 : 7-25

a. La relation de la loi au péché : 7 : 7-13

(1) La nature de la loi n’est pas liée au péché : 7 : 7

(2) La révélation du péché à travers la loi : 7 : 7-13

(3) L’oeuvre du péché à travers la loi : 7 : 8-11

(4) La révélation du caractère coupable du péché par la loi : 7 : 12-13

b. L’incapacité de la loi à donner la victoire sur le péché : 7 :

(1) La première confession de la défaite par le péché : 7 :

(2) La seconde confession du péché qui habite en lui : 7 :

(3) La troisième confession et le chemin de la victoire : 7:21-25

C. La victoire du croyant à travers l’Esprit : 8 : 1-39 1- La délivrance du pouvoir de la chair par l’Esprit : 8 : 1-11

a. La liberté du croyant de la condamnation : 8 : 1-2

b. Le fondement pour la délivrance : 8 : 3

c. Le but de la délivrance : 8 : 4

d. La méthode de la délivrance : 8 : 5-10

(1) Les deux catégories d’hommes : 8 : 5

(2) Les deux esprits : 8 : 6-7

(3) Les deux sphères : le corps charnel et l’esprit : 8 : 8-11

e. La délivrance de la mort physique : 8 : 11 2- La vie du Fils de Dieu à travers l’Esprit : 8 : 12-17

a. L’obligation de vivre dans l’Esprit : 8 : 12-13

b. L’évidence de la vie dans l’Esprit : 8 : 14-17

(1) Sous la conduite dans l’Esprit : 8 : 14

(2) La nature dans l’Esprit : 8 : 15

(3) Le témoignage dans l’Esprit : 8 : 16

(4) L’héritage du croyant : 8 : 17 3- La glorification dans la souffrance (actuel présente) : 8 : 18-30

a. L’évaluation de la souffrance présente : 8 : 18

b. Les assurances de la glorification : 8 : 19-30

(1) L’assurance émanant de la création : 8 : 19-22

(2) L’assurance émanant de l’espérance présente : 8 : 23-25

(3) L’assurance par l’Esprit : 8 : 26-27

(4) L’assurance par Dieu à l’oeuvre dans les circonstances de la vie : 8 : 28

(5) L’assurance par l’oeuvre continuelle de Dieu en nous : 8 : 29-30 4- L’assurance de la victoire du croyant : 8 : 31-39

a. Le rapport du croyant à Dieu : 8 : 31-33

b. Le rapport du croyant au Christ : 8 : 34

c. Le rapport du croyant aux circonstances du mal : 8 : 35-39

(1) L’incapacité des maux visibles du monde à séparer du Christ : 8 : 35-37

(2) L’incapacité des maux invisibles du monde à séparer du Christ : 8 : 38-39

## Deuxième Partie: Historique: La justice de Dieu dans ses rapports avec Israël et tout le genre humain

9: 1 – 11: 36

I. Le chagrin de Paul à cause du rejet d’Israël : 9 : 1-5

A. Son sentiment : 9 : 1

B. L’intensité de son sentiment : 9 : 2-3

C. Le fondement de son sentiment : 9 : 3-5

II. Le regret d’Israël et la souveraineté de Dieu : 9 : 6-29

A. Le rejet de Dieu et la promesse de Dieu : 9 : 6-13 1- Le reniement de l’échec de la Parole de Dieu : 9 : 6 2- La preuve que la promesse n’est pas basée sur la chute physique : 9 : 6-13

a. La preuve émanant de la famille d’Abraham : 9 : 6-9

b. La preuve émanant de la famille d’Isaac : 9 : 10-13

B. Le rejet de Dieu et la justice de Dieu : 9 : 14-29 1- La justice de Dieu dans la manifestation de sa volonté : 9 : 14-18

a. La question de la justice de Dieu : 9 : 14

b. La révélation de la volonté de Dieu : 9 : 15-17

(1) La pitié révélée selon sa volonté : 9 : 15-16

(2) Son jugement est exercé selon sa volonté : 9 : 17

c. L’action selon sa volonté : 9 : 18 2- La puissance souveraine de Dieu : 9 : 19-29

a. La question et la réprimande : 9 : 19-20

b. Le droit de Dieu d’agir : 9 : 20-21

c. L’exercice de la puissance de Dieu : 9 : 22-24

(1) Sa patience avec le méchant : 9 : 22

(2) Sa révélation de gloire : 9 : 22-24

d. L’anticipation de l’appel du Juif et du non Juif : 9 : 25-29

(1) L’appel du non Juif : 9 : 25-26

(2) L’annonce concernant la destinée d’Israël : 9 : 27-29

III. Le rejet d’Israël : 9 : 30 – 10 : 21

A. L’échec d’Israël à réaliser la justice : 9 : 30-33 1- Le fait de l’échec d’Israël : 9 : 30-31 2- La raison de l’échec d’Israël : 9 : 32 3- Une explication de l’échec d’Israël : 9 : 32

B. Le refus d’Israël à accepter la justice de Dieu : 10 : 1-11 1- La cause du rejet d’Israël : 10 : 1-4 2- La nature de la justice par la foi : 10 : 5-11

a. La comparaison de deux méthodes de justice : 10 : 5-8

(1) La justice à travers le respect de la loi : 10 : 5

(2) La justice à travers la foi : 10 : 6-9

b. La réalisation de la justice à travers la foi : 10 : 9-10

c. L’assurance des Ecritures de la justice par la foi : 10 : 11

C. La négligence d’Israël de l’Evangile universel : 10 : 12-21 1- Le fait d’un Evangile universel : 10 : 12-13 2- La proclamation de l’Evangile universel : 10 : 14-15 3- La réaction d’Israël à cet Evangile universel : 10 : 16-21

a. Mépris : 10 : 16-17

b. Rejet : 10 : 18-21

IV. Le rejet d’Israël et le but de Dieu pour le futur : 11 : 1-32

A. Le rejet d’Israël a laissé un reste : 11 : 1-10 1- Le reniement que Dieu a séparé de son peuple : 11 : 1-2 2- La preuve d’un reste restant : 11 : 2-6

a. La preuve provenant des écritures : 11 : 2-4

b. La preuve de l’existence d’un reste : 11 : 5-6 3- Le contraste d’un reste avec la nation : 11 : 7-10

B. Le rejet d’Israël n’est pas permanent : 11 : 11-32 1- La condition d’Israël : 11 : 11-16

a. La chute d’Israël n’est pas permanente : 11:11

b. La chute d’Israël est annulée pour le salut des non juifs : 11:11

c. La restauration d’Israël apportera une bénédiction universelle : 11 : 12-15

d. L’indication du futur d’Israël à partir du passé : 11:16 2- L’avertissement aux non Juifs : 11 : 17-24

a. Contre la vantardise : 11:17-18

b. Contre l’orgueil : 11:19-21

c. Contre la présomption: 11:22-24 3- L’argument pour la restauration d’Israël : 11 : 23-24 4- Prophétie concernant la future restauration d’Israël: 11:25-32

a. La révélation concernant la restauration d’Israël: 11:25-26

b. Harmonie de la restauration avec la prophétie: 11:26-27.

c. Harmonie avec l’appel divin d’Israël: 11:28-29

d. Harmonie avec les buts de Dieu: 11:30-32

V. La bénédiction dans la louange à Dieu: 11:33-36

A. La déclaration concernant Dieu: 11:33

B. Les questions au sujet de Dieu: 11:34-35

C. Louange à Dieu: 11:36

## Troisième Partie: Pratique La justice de Dieu appliquée à la vie du croyant

12:1-15:13

I. Le croyant en relation avec Dieu: 12:1-2

A. La présentation de soi à Dieu: 12:1

B. L’expérience continue de la transformation: 12:2

II. Le croyant en relation avec l’Eglise: 12:3-13

A. L’usage des dons spirituels avec humilité: 12:3-8

l. Le besoin de l’humilité: 12:3

2. La relation des membres les uns avec les autres dans le corps: 12:4-5

3. L’expression de l’humilité dans le service: 12:6-8

a. La diversité des dons accordés: 12:6

b. Les dons de ministère: 12:6-8

B. La pratique de l’amour envers les membres dans l’Eglise: 12:9-13

l. La nature de cet amour: 12:9

2. La manifestation d’un tel amour: 12:9-13

a. Sans hypocrisie: 12:9

b. Ayez en horreur ce qui est mal: 12:9

c. Attachez-vous à ce qui est bon: 12:9

d. Soyez pleins d’affection les uns pour les autres: 12:10

e. Faites preuve d’amour fraternel: 12:10

f. Dans l’honneur, préférez-vous les uns les autres: 12:10

g. Ne soyez pas paresseux au travail: 12:11

h. Soyez fervents d’esprit: 12:11

i. Servez le Seigneur: 12:11

j. Réjouissez-vous dans l’espérance: 12:12

k. Soyez patients dans l’affliction: 12:12

l. Persévérez dans la prière: 12:12

m. Pourvoyez aux besoins des saints: 12:13

n. Soyez hospitaliers: 12:13

o. Bénissez ceux qui vous persécutent: 12:14

p. Réjouissez-vous avec ceux qui se réjouissent: 12:15

q. Pleurez avec ceux qui pleurent: 12:15

r. Soyez en accord les uns avec les autres: 12:16

s. N’aspirez pas à ce qui est élevé, mais laissezvous attirés par ce qui est humble: 12:16

t. Ne soyez point sages à vos propres yeux: 12:16

u. Ne rendez à personne le mal pour le mal: 12:17

v. Recherchez ce qui est bien devant tous les hommes: 12:17

w. Vivez en paix avec tous les hommes: 12:18

x. Ne vous vengez point vous-mêmes: 12:19

y. Répond avec amour et attention à ton ennemis: 12:20

z. Ne te laisse pas vaincre par le mal, mais surmonte le mal par le bien: 12:21

III. Le croyant en relation avec le genre humain: 12:14-21

A. Aimez vos ennemis: 12:14

B. L’amour envers les intérêts des autres: 12:15

C. L’amour les uns pour les autres: 12:16

D. L’amour envers un monde pécheur: 12:17-21

1. Supporter passivement le mal: 12:17-19

2. Réagir activement envers le mal: 12:20-21

IV. Le croyant en relation avec l’Etat: 13:1-14

A. Les devoirs du croyant envers le gouvernement: 13:1-7

1. Le devoir d’obéissance envers le gouvernement: 13:1

2. La raison pour l’obéissance au gouvernement: 13:1

3. Réfuser l’obéissance au gouvernement: 13:2

4. Les motifs pour obéir à l’Etat: 13:3-5

a. A partir des fonctions du gouvernement: 13:3-4

b. A partir de la conscience Chrétienne: 13:5

5. Une illustration de l’obéissance au gouvernement: 13:6

6. L’appel à l’obéissance au gouvernement: 13:7

B. Les devoirs du croyant envers les concitoyens: 13:8-10

C. La motivation du croyant dans l’espérance du retour de Jésus: 13:11-14

1. Un appel à la vigilance: 13:11

2. La raison pour la vigilance: 13:11-12

3. Exhortation à la vigilance: 13:12-13

4. La provision pour la vigilance: 13:14

V. Le croyant en relation avec un frère plus faible: 14:1-15:13

A. L’avertissement de ne pas juger un frère: 14:1-12

1. La bonne attitude envers le faible: 14:1

2. Les domaines de difficulté: 14:2-5

a. Le premier problème et son règlement: 14:2-4

b. Le second problème et son règlement: 14:5

3. Procéder au règlement: 14:6

4. La motivation: 14:7-9

5. La réprimande pour le fait de juger un frère: 14:10-12

a. Les questions de la réprimande: 14:10

b. La base de la réprimande: 14:10-12

c. L’interdiction contre la violation de la conscience d’un frère: 14:13-23

(1) Exhortation à ne pas se juger les uns les autres: 14:13

(2) La conviction de l’apôtre concernant les aliments: 14:14

(3) L’application de cette conviction à la conduite: 14:15-20

(4) Le principe de guide pour un frère fort: 14:21

(5) Un appel à la fois au fort et au faible: 14:22-23

B. L’effort pour l’unité en suivant l’exemple de Christ: 15:1-13

1. L’obligation d’un frère plus fort: 14:1

2. L’appel à l’unité à partir de l’exemple de Christ: 4:2-4

a. L’énoncé de l’appel: 14:2

b. Les arguments de l’appel: 14:3

(1) L’exemple de Christ: 14:3

(2) Le but des Ecritures: 14:4

3. La demande de l’Apôtre: 15:5-6

4. Le commandement de s’accueillir les uns les autres: 15:7

5. L’illustration à partir de la relation de Christ aux Juifs et aux Gentils: 15:8-12

a. Le ministère de Christ: 15:8-9

b. La preuve spirituelle: 15:9-12

6. La prière Apostolique: 15:13

## Conclusion

15:14-16:20

I. Questions personnelles: 15:14-33

A. L’explication de Paul pour avoir écrit: 15:14-21

1. Son attitude en écrivant: 15:14-16

a. Sa reconnaissance des croyant de Rome: 15:14

b. Son audace en leur écrivant: 15:15

c. L’énoncé de son envoi (sa vocation): 15:16

2. Son autorisation d’écrire: 15:17-21

a. Sa vantardise personnelle: 15:17

b. Son humilité en parlant de son oeuvre: 15:18

c. Son ministère envers les Gentils: 15:18-19

d. Son objectif en choisissant un champ de travail: 15:20-21

B. Ses projets personnels au moment de la rédaction de la lettre: 15:22-29

1. Des projets non réalisés: 15:22-24

a. Son projet de visiter Rome: 15:22-23

b. Son projet pour l’Espagne: 15:24

2. Ses projets immédiats: 15:25-27

a. Ses plans présents: 15:25

b. La signification de ces plans présents: 15:26-27

3. Ses plans pour le futur: 15:28-29

C. Sa demande pour leurs prières: 15:30-33

1. La demande de priière: 15:30-32

2. La bénédiction: 15:33

II. Questions d’amitié: 16:1-23

A. Une recommendation à Phébé: 16:1-2

B. La salutation aux amis à Rome: 16:3-16

1. Salutations à des individus à Rome: 16:3-15

2. salutations parmi les croyants à Rome: 16:16

3. Salutation de la part des Eglises aux croyants Romains: 16:16

C. L’avertissement aux croyant à Rome: 16:17-20

1. Contenus de l’avertissement: 16:17

2. Description des hommes de qui il donne l’avertissement: 16:18

3. La raison de l’avertissement: 6:19

4. La promesse de la victoire: 16:20

5. La bénédiction: 16:20

D. Salutations de la part de ses compagnons: 16:21-24

III. La bénédiction finale: 16:25-27

A. Le destinataire de la louange: 16:25-27

1. Celui qui peut les affermir: 16:25-29

2. Dieu, le seul sage, par Jésus-Christ: 16:27

B. La louange: 16:27

## AUTOTEST

1. Qui fut l’auteur livre de Romains?

_____________________________________________________________

2. Enoncez le but pour le livre de Romains.

_____________________________________________________________

_____________________________________________________________

_____________________________________________________________

3. A qui fut écrit le livre de Romains?

_____________________________________________________________

_____________________________________________________________

4. Enoncez le principe de vie et de ministère du livre de Romains.

_____________________________________________________________

_____________________________________________________________

_____________________________________________________________

5. Ecrivez de mémoire le verset clé de Romains.

_____________________________________________________________

_____________________________________________________________

_____________________________________________________________

## POUR DAVANTAGE D’ETUDE

1- Le livre de Romains fournit l’enregistrement le plus détaillé de la haine de Dieu des perversions sexuelles : 1 : 18-32.

2- Le livre de Romains donne l’explication la plus détaillée de la relation de Dieu avec la nation d’Israël dans le passé, le présent, et le futur. Voir les chapitres 9-11.

3- Le livre de Romains contient cinq bénédictions qui terminent les portions du livre. Voir 11 : 33-36 ; 15 : 30-33 ; 16 : 20 ; 16 : 24-27.

4- Sept résultats de la justification par la foi sont énumérés dans Romains 5 : 1-11. Etre justifiés par la foi signifie que nous :

- avons la paix avec Dieu ;

- avons accès par la foi ;

- nous réjouissons dans l’espérance de la gloire ;

- la gloire dans la tribulation ;

- avons l’amour de Dieu qui est rempli dans nos cœurs ;

- serons sauvés de la colère de Dieu ;

- possédons la joie en Dieu.

5- Il y a trois morts dont il est question dans le livre de Romains :

- Morts au péché, vivant en Dieu : 6 : 11

- Morts à la loi, mariés au Christ : 7 : 4

- Morts à la chair, conduits par l’Esprit : 8 : 13

## Notes

(Les réponses aux autotests sont fournies dans la conclusion du dernier chapitre de ce manuel.)$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('78fc4fee-7aa6-5d2c-8174-6131c3aff328:11', '78fc4fee-7aa6-5d2c-8174-6131c3aff328', 11, $bl$CHAPITRE SEPT — I ET II CORINTHIENS$bl$, $bl$## OBJECTIFS:

Au terme de ce chapitre, vous serez à mesure de:

- Nommer l’auteur des livres de I et II Corinthiens.

- Identifier à qui furent écrits les livres de I et II Corinthiens.

- Enoncer le but des livres de I et II Corinthiens.

- Ecrire de mémoire le verset clé des livres de I et II Corinthiens.

- Enoncer le principe de vie et de ministère pour ces livres.

## I CORINTHIENS INTRODUCTION

AUTEUR : Paul

A QUI : Les croyants de Corinthe.

BUT: Paul traite des problèmes qui ont été portés à son attention et des questions que les croyants de Corinthe ont posées.

VERSET CLÉ: 13:13

PRINCIPE DE VIE ET DE MINISTERE : L’amour est la plus grande clé spirituelle pour une vie et un ministère chrétiens efficaces.

PRINCIPAUX PERSONNAGES : Paul, Timothée, Appolos, Etienne (voir aussi les noms dans les salutations finales au chapitre 16).

## PLAN

I. Introduction: 1:1-9

A. Les auteurs : Paul et Sosthène : 1:1

B. Les lecteurs: 1:2

1. L’Eglise de Dieu à Corinthe.

2. Ceux qui sont sanctifiés en Christ Jésus.

3. Ceux qui sont appelés à être saints.

4. Tous ceux de partout qui sont appelés au nom de Jésus-Christ.

C. Salutation : Grâce et Paix de la part de Dieu le Père et Jésus notre Seigneur: 1:3

D. Action de grâce: 1:4-8

1. La nature de l’action de grâce: 1:4

2. La base pour l’action de grâce: 1:4

3. L’action de grâce pour leur enrichissement passé: 1:5-6

4. Action de grâce pour leur condition présente : 1:7-8

E. L’affirmation de la foi : 1:9

II. Les divisions dans l’Eglise: 1:10-4:21

A. Réaction au rapport de leurs divisions: 1:10-17

1. Un appel à l’unité: 1:10

2. La source de son information au sujet de leurs divisions: 1:11

3. La nature de leurs divisions: 1:12

4. Interrogation au sujet des divisions: 1:13

5. Leurs divisions non causes pas son ministère: 1:14-17

B. Arguments contre les divisions dans l’Eglise: 1:18-4:5

1. La division est incompatible avec l’Evangile: 1:18-3:4

a. L’Evangile, ce n’est pas la sagesse du monde: 1:18-2:5

(1) La preuve à partir des réactions à l’Evangile: 1:18-25

(2) La preuve à partir de la composition de l’Eglise: 1:26-31

(3) La preuve à partir de l’œuvre de Paul: 2:1-5

b. L’Evangile, c’est la sagesse céleste (divine): 2:6-3:4

(1) Les destinataires de cette sagesse: 2:6

(2) La nature de la sagesse: 2:6-12

(3) L’acquisition de cette sagesse: 2:13-3:4

2. Description des vrais ministres: 3:5-4:5

a. Les ministres sont des ouvriers dans le champ de Dieu: 3:5-9

(1) La fonction de ministres: 3:5

(2) L’œuvre et la récompense des ministres: 3:6-8

(3) Résumé de l’enseignement: 3:9

b. Les ministres sont des bâtisseurs du sanctaire (temple) de Dieu: 3:10-23

(1) L’œuvre du bâtisseur sera éprouvée: 3:10-15

(2) La destruction du temple de Dieu est punie: 3:16-17

(3) Exhortation concernant leur image des ministres: 3:18-23

c. Les ministres sont des dispensateurs des mystères de Dieu: 4:1-5

(1) L’image à avoir des ministres : 4 : 1

(2) La demande de fidélité chez le gérant : 4 : 2

(3) Le Seigneur comme Juge des gérants (dispensateurs) : 4:3-4

(4) L’appel à refuser (ne pas) de juger jusqu’à ce que le Seigneur revienne : 4 : 5

C. L’appel aux Corinthiens : 4 : 6-21 1- Application de l’argument de leurs divisions : 4 : 6-21

a. Le but de l’application : 4 : 6

b. L’incapacité à reconnaître les talents comme étant des dons : 4:7

c. Les résultats : 4 : 8

d. L’expérience des Apôtres : 4 : 9-13

(1) Les Apôtres à la dernière place : 4 : 9

(2) Le contraste entre eux et les Corinthiens : 4 : 10

(3) La description de leurs expériences : 4 : 11-13 2- L’appel à suivre son exemple : 4 : 14-17

a. Son objectif en écrivant : 4 : 14

b. Son rapport en tant que leur père spirituel : 4 : 15-16

c. Sa raison pour leur avoir envoyé Timothée : 4 : 17 3- L’avertissement que leur attitude déterminera ses actions : 4 :

a. L’attitude gonflée de certains croyants : 4 : 18

b. La venue de Paul à Corinthe : 4 : 19-21

III. Les problèmes moraux dans l’Eglise : 5 : 1 – 6 : 20

A. L’Immortalité : 5 : 1-13 1- Discipline de la personne incestueuse : 5 : 1-8

a. La nature du péché : 5 : 1

b. Incapacité de l’Eglise à agir : 5 : 2

c. Jugement de la personne coupable : 5 : 3-5

d. Appel à l’Eglise à agir : 5 : 6-8 2- Le principe général dans la gestion de tells cas: 5:9-13

a. Ses anciennes instructions : 5 : 9-11

b. L’appel à agir en fonction de ce principe : 5 : 12-13

B. Le mal des litiges (conflits) présentés devant les tribunaux du monde : 1- La question de tels litiges : 6 : 1 2- Les raisons de régler les problèmes dans l’Eglise : 6 : 2-6

a. A cause de l’œuvre de jugement future de l’Eglise : 6 : 2-3

b. Parce que leurs “lawsuits” établissent des juges non qualifiés : 6 : 4-5

c. Parce que cela montre l’échec (incapacité) de l’Eglise à exercer le jugement : 6 : 5-6 3- Les résultats : 6 : 7-8 4- L’avertissement contre l’injustice : 6 : 9-11

C. La Sainteté du corps : 6 : 12-20 1- Les limites dans la liberté chrétienne : 6 : 12 2- L’application du principe dans deux domaines : 6 : 13-14

a. A la nourriture : 6 : 14

b. Au sexe : 6 : 13-14 3- La nature du corps du croyant proscrit la fornication (l’impudicité) : 6 : 15 4- Un contraste entre deux unions : 6 : 16-17 5- Avertissement à fuir l’impudicité : 6 : 18 6- La nature du péché de fornication : 6 : 18 7- Le bon usage du corps : 6 : 19-20

IV. Le Mariage : 7 : 1-40

A. Le problème du mariage et du célibat (rester seul pour des buts spirituels) : 7 : 1-9 1- L’approbation de la vie de célibat : 7 : 1 2- Instructions concernant la vie de marié : 7 : 2-6

a. La raison de préférer le mariage : 7 : 2

b. La nature des relations du mariage : 7 : 2

c. Les devoirs dans la relation du mariage : 7 : 3-4

d. Règlement des relations sexuelles : 7 : 5-6 3- La reconnaissance à la fois du mariage et du célibat comme bons : 7 : 7 4- Conseil aux non mariés : 7 : 8-9

B. Le problème du mariage et la séparation : 7 : 10-16 1- Un ordre aux couples chrétiens : 7 : 10-11

a. L’autorité pour l’ordre : 7 : 10

b. Contenu de l’ordre : 7 : 10-11 2- Un ordre aux personnes des mariages mixes : 7 : 12-16

a. Nature de l’ordre : 7 : 12

b. Contenu de l’ordre (recommandation) : 7 : 12-16

(1) La séparation ne doit pas être causée par le croyant : 7:12-14

(2) La séparation lorsque provoquée par le non-croyant : 7:15-16

C. La vie et la position (condition) terrestre du croyant : 7 : 17-24 1- Le principe fondamental de vie pour le croyant : 7 : 17 2- L’application du principe à la vie : 7 : 18-24

a. Le principe appliqué pour former des distinctions religieuses: 7 : 18-20

b. Le principe appliqué au statut social des croyants : 7:21-24

D. Conseils concernant les non mariés : 7 : 25-40 1- Conseils concernant les vierges : 7 : 25-35

a. La nature du conseil : 7 : 25-27

b. La raison du conseil : 7 : 28-31

c. La liberté résultant de son conseil : 7 : 33-35 2- Conseils aux parents des filles en âge de se marier : 7 : 36-38

a. Les conditions dans lesquelles le mariage devrait être autorisé : 7 : 36

b. Les conditions dans lesquelles la permission pour le mariage devrait être refusée : 7 : 37

c. Les deux sont bons : 7 : 38 3- Conseils aux veuves : 7 : 39-40

V. La nourriture offerte aux idoles : 8 : 1 – 11 : 1

A. La rapport de l’amour à la connaissance : 8 : 1-13 1- Le besoin d’amour et de connaissance : 8 : 1-3 2- La revendication à travers la connaissance : 8 : 4-8

a. La liberté de manger : 8 : 4-6

b. Danger pour les frères faibles: 8:7

c. La nourriture ne détermine pas la relation avec Dieu : 8 : 8 3- Avertissement à ne pas amener un frère (plus) faible à pécher : 8 : 7

a. L’avertissement à ceux qui possèdent la connaissance : 8 : 9

b. L’effet de cette connaissance : 8 : 10

c. Les connaissances d’agir selon la connaissance : 8 : 11-12

d. La restriction volontaire de la liberté : 8 : 13

B. L’exemple de restriction volontaire de liberté de Paul : 9 : 1-27 1- Son autorité en tant qu’Apôtre : 9 : 1-3 2- Ses droits en tant qu’Apôtre : 9 : 4-12

a. Les droits revendiqués : 9 : 4-7

b. Justification de la revendication : 9 : 8-12 3- Ses raisons de renoncer à ces droits : 9 : 12-23

a. Il ne gênerait pas l’Evangile : 9 : 12-14

b. Cela lui donne un terrain pour se vanter (un sujet de fierté) : 9 : 15-18

c. Cela lui permet de gagner plus d’âmes à Christ : 9 : 19-23 4- Un appel lancé à eux de suivre l’exemple de Paul : 9 : 24-27

C. L’histoire d’Israël comme un avertissement contre l’abus de la liberté : 10 : 1-13 1- Le rappel de l’histoire d’Israël : 10 : 1-5

a. Les privilèges d’Israël : 10 : 1-4

b. Le destin d’Israël : 10 : 5 2- Avertissement à partir de l’histoire d’Israël : 10 : 6-10

a. Les leçons dans l’histoire d’Israël : 10 : 6-10

(1) L’avertissement général contre les mauvais désirs : 10:6

(2) Exemples spécifiques : 10 : 7-10

b. La signification des expériences d’Israël : 10 : 11 3- L’exhortation qui en résulte pour ceux qui subissent des épreuves : 10 : 12-13

a. Réaliser le danger de chuter : 10 : 12

b. Encouragement à ceux qui subissent des tentations : 10 : 13 4- L’appel à éviter l’idolâtrie : 10 : 14

a. Fuyez l’idolâtrie : 10 : 14

b. L’argument contre la participation (à l’idolâtrie) : 10:15-22

(1) Les destinataires de l’argument : 10 : 15

(2) La signification de la participation : 10 : 16-22

D. Résumé des principes généraux régissant la conduite : 10:23–11:1 1- Le limitations sur la liberté chrétienne : 10 : 23 2- La bonne considération pour les autres : 10 : 24 3- Instructions concernant la viande vendue pour la nourriture : 10 : 25-30

a. Instructions à ceux qui mangent à la maison : 10 : 25-26

b. Instructions à ceux qui mangent avec les non-croyants : 10:27-30

E. Conclusion des instructions : 10 : 31 – 11 : 1 1- Faites tout pour la gloire de Dieu : 10 : 31 2- Gardez de bonnes relations avec tous les hommes : 10 : 32-33 3- Suivez l’exemple apostolique : 11 : 1

VI. Le culte public : 11 : 2 – 14 : 40

A. La couverture de la tête des femmes (port de voile) : 11 : 2-16 1- Louange pour leur obéissance : 11 : 2 2- Le principe de la subordination : 11 : 3-6 3- Etablir le principe de la subordination : 11 : 7-15

a. A partir de la relation créative : 11 : 7-12

b. A partir du rapport spirituel : 11 : 13-15

c. Conclusion de la discussion : 11 : 16

B. Les désordres associés au Repas du Seigneur : 11 : 17-34 1- Les désordres des Corinthiens au Repas du Seigneur : 11:17-22

a. La nature de leurs désordres : 11 : 18-21

(1) Le rapport de leurs divisions : 11 : 18-19

(2) La description des désordres au repas du Seigneur : 11:20-21

b. La réprimande pour les désordres : 11 : 22 2- Le Repas du Seigneur : 11 : 23-28

a. Révélation concernant le Repas du Seigneur : 11 : 23

b. L’ordre du Repas du Seigneur : 11 : 23-25

c. Le sens du Repas du Seigneur : 11 : 26

d. La participation de façon indigne : 11 : 27

e. La participation de façon indigne : 11 : 28 3- Les conséquences de la participation désordonnée : 11 : 27-34

C. Le problème concernant les dons spirituels dans l’Eglise : 12:1–14:40 1- La dotation des dons : 12 : 1-31

a. Le test de l’Esprit : 12 : 1-3

(1) Le désir qu’ils soient informés : 12 : 1

(2) Le rappel de leur condition passée : 12 : 2

(3) Le test de celui qui parle (selon l’Esprit) : 12 : 3

b. La diversité des dons : 12 : 4-11

(1) La source commune : 12 : 4-6

(2) Le but des dons : 12 : 7

(3) Les dons : 12 : 8-10

(4) La source de tous les dons : 12 : 11

c. La nature du Corps du Christ : 12 : 12-31

(1) L’unité du corps : 12 : 12

(2) L’entrée dans le corps : 12 : 13

(3) L’harmonie dans le corps : 12 : 14-26

(4) L’identification du corps : 12 : 27

(5) Les fonctions diverses (différentes) des membres : 12 :

2- Utiliser les dons : 13 : 1-13

a. La nécessité de l’amour dans l’usage des dons : 13 : 1-3

(1) Le besoin de l’amour avec les dons de langues : 13 : 1

(2) L’amour et les dons supérieurs : 13 : 2

(3) L’amour et la liberté : 13 : 3

b. Les caractéristiques de l’amour : 13 : 4-7

(1) Les caractéristiques négatives de l’amour : 13 : 4-6

(2) Les caractéristiques positives de l’amour : 13 : 6-7

c. La supériorité de l’amour : 13 : 8-13

(1) Comparaison de l’amour avec les choses qui passent (disparaissent) : 13 : 8-12

(2) La supériorité de l’amour parmi les choses permanentes (qui demeurent) : 13 : 13 3- Le bon usage des dons spirituels : 14 : 1-40

a. Comparaison de la valeur des langues et de la prophétie : 14 : 1-25

(1) La comparaison de leurs valeurs dans l’Eglise : 14 :1-19

(2) La comparaison de leurs fonctions envers les non croyants : 14 : 14 : 20-25

b. L’usage ordonné des langues et de la prophétie : 14 : 1-19

(1) L’ordre dans le culte : 14 : 26

(2) Instructions concernant les services d’adoration : 14:27-36

c. Conclusion des déclarations : 14 : 37-40

VII. La résurrection : 15 : 1-58

A. L’Evangile de la résurrection du Christ : 15 : 1-11 1- La proclamation et la réception de l’Evangile : 15 : 1-2 2- La nature de l’Evangile : 15 : 3-4 3- Témoins de la résurrection du Christ : 15 : 5-10 4- Déclaration (sommaire) : 15 : 11

B. La nécessité de la résurrection du Christ : 15 : 12-34 1- La nécessité de sa résurrection pour le salut : 15 : 12-19

a. Le reniement de la résurrection par certains : 15 : 12

b. Les conséquences de leur reniement : 15 : 13-19 2- La nécessité historique de la résurrection : 15 : 20-28

a. La nécessité historique : 15 : 20

b. La clause divine : 15 : 21-22

c. L’ordre divin d ans le programme : 15 : 23-28

(1) La résurrection du Christ en tant que le premier de tous (les prémices) : 15 : 23

(2) La résurrection de ceux qui appartiennent au Christ au moment de son retour : 15 : 23

(3) La fin du programme de Dieu : 15 : 24-28 3- La nécessité de la résurrection du Christ pour la conduite actuelle du chrétien : 15 : 219-34

a. La question concernant le baptême pour les morts : 15 : 29

b. La question de mettre en danger nos vies : 15 : 30-34

(1) La stupidité d’une telle conduite : 15 : 30-32

(2) La réprimande : 15 : 33-34 4- Le corps des ressuscités : 15 : 35-58

a. La nature du corps des ressuscités : 15 : 35-49

b. Le changement (transformation) qui produit le corps des ressuscités : 15 : 50-58

(1) La condition qui nécessite le changement : 15 : 50

(2) La nature du changement : 15 : 51-52

(3) Les exigences pour le changement : 15 : 53

(4) La victoire du changement : 15 : 54-57

(5) L’appel final pour la constante : 15 : 58

VIII. Questions pratiques et personnelles : 16 : 1-24

A. Instructions pour lever la collecte : 16 : 1-4 1- Instructions à donner également aux Eglises Galates : 16 : 1 2- La méthode à utiliser pour collecter de l’argent : 16 : 2 3- La transmission de la collecte : 16 : 3-4

B. Visites programmées à Corinthe : 16 : 5-12 1- La visite de Paul : 16 : 5-9 2- La visite de Timothée : 16 : 10-11 3- La visite d’Apollos : 16 : 12

C. Dernières recommandations aux Corinthiens : 16 : 13-14

D. Reconnaissance des représentants de Corinthe : 16 : 15-18 1- Un appel concernant la maison de Stéphanas : 16 : 15-16 2- Une déclaration au sujet de la venue des trois représentants : 16 : 17-18

E. Dernières salutations : 16 : 19-24 1- Salutations venant des autres : 16 : 19-20 2- Salutation venant de Paul lui-même : 16 : 21-24

a. Sa signature : 16 : 21

b. Un dernier avertissement : 16 : 22

c. La bénédiction : 16 : 23

d. L’expression de l’affection : 16 : 24

## II CORINTHIENS INTRODUCTION

AUTEUR : Paul

A QUI : Les croyants à Corinthe.

BUT: Rétablir son autorité apostolique était le but majeur, mais le livre traite également de questions additionnelles importantes (voir 8 : 10).

VERSET CLÉ: 12:9

PRINCIPE DE VIE ET DE MINISTERE : La faiblesse humaine fournit des opportunités pour la manifestation de la puissance de Dieu.

PRINCIPAUX PERSONNAGES : Paul, Timothée, Tite

## PLAN

I. Introduction : 1 : 1-11

A. Salutation : 1 : 1-2 1- De : Paul et Timothée : 1 : 1 2- A : l’Eglise de Dieu à Corinthe et tous les Saints dans l’Achaïe : 1:1 3- Grâce et paix de la part de Dieu le Père et de Jésus notre Seigneur : 1 : 2

B. La souffrance : 1 : 3-11 1- Louange à Dieu pour la souffrance : 1 : 3

a. Le Père de Jésus-Christ

b. Père riche en miséricorde

c. Dieu de tout réconfort : 2- La valeur de la souffrance : 1 : 4-7

a. Capacité à réconforter les autres avec le réconfort que nous avons reçu de Dieu : 1 : 4

b. Consolation personnelle en Christ : 1 : 5

c. Consolation et salut pour les autres : 1 : 6-7 3- Un exemple de souffrance : Paul en Asie : 1 : 8-11

## Première Partie : Exhortation par rapport au Ministère

1 : 12 – 7 : 16

I. La conduite de Paul : 1 : 12-14

A. Son témoignage : 1 : 12 1- La simplicité 2- La sincérité pieuse 3- Pas avec la sagesse charnelle 4- Par la grâce de Dieu

B. Ses lettres : 1 : 13

C. Ses rapports : 1 : 14

D. Ses plans : 1 : 15 – 2 : 4 1- Le plan d’origine : 1 : 15-16 2- Le changement de plans : 1 : 17-22 3- La raison du changement : 1 : 22 – 2 : 4

E. Instructions par rapport au coupable repenti : 2 : 5-11 1- L’offense : 2 : 5 2- L’action conseillée : 2 : 6-8 3- Le motif de l’action : 2 : 9-11

II. La nature du ministère : 2 : 12-17

A. Le triomphe du ministère : 2 : 12-17 1- Inquiétude à Troas : 2 : 12-13 2- La victoire en Jésus-Christ : 2 : 14-17

B. Autorisation du ministère : 3 : 1-3 1- Question au sujet de leur autorisation : 3 : 1 2- La base de l’autorité : 3 : 2-3

C. La gloire du ministère : 3 : 4-18 1- Il est autorisé par Dieu : 3 : 4-6 2- C’est un ministère glorieux : 3 : 7-11 3- C’est un ministère simple : 3 : 12 4- C’est un ministère ouvert, révélé : 3 : 13-16 5- C’est un ministère de liberté : 3 : 17 6- C’est un ministère qui transforme les vies à l’image du Seigneur : 3 : 18

D. La persévérance du ministère : 4 : 1 – 5 : 10 1- La persévérance malgré la cécité au message de l’Evangile : 4:1-7

a. La sincérité des ministres : 4 : 1-2

b. La cécité spirituelle de ceux qui se perdent : 4 : 3-4

c. Opposition satanique au ministère : 4 : 3-4

d. La lumière de l’Evangile pénètre les ténèbres : 4 : 5-6

e. Le trésor de ce ministère dans des vases d’argile : 4:7 2- La persévérance dans la souffrance : 4 : 7-15

a. Description de la souffrance : 4 : 8-9

b. Le but de la souffrance : 4 : 10-12

c. La victoire dans la souffrance : 4 : 13-15 3- La persévérance inspirée par l’espérance : 4 : 16 – 5 : 10

a. L’espérance dans cette vie : 4 : 16-18

b. L’espérance dans la vie future : 5 : 1-10 4- L’attitude présente à cause de cette espérance : 5 : 6-8

a. La confiance : 5 : 6

b. La foi : 5 : 7

c. Intrépidité face à la mort : 5 : 8

d. Une manière de vivre acceptable : 5 : 9 5- La fin de cette espérance : 5 : 10

E. La motivation pour le ministère : 5 : 11-17 1- Motifs de criante du Seigneur : 5 : 11 2- Motif de souci (attention) pour les autres : 5 : 12-13 3- Motif de l’amour de Christ : 5 : 14-15 4- Motif d’une nouvelle vie en Christ : 5 : 16-17

F. Le message du ministère : 5 : 18-21 1- La position des ministres : Réconciliés avec Dieu : 5 : 18 2- Le ministère des ministres : la Réconciliation : 5 : 18-19 3- La plaidoirie des ministres : la Réconciliation : 5 : 20 4- La base du message : 5 : 21

III. Un résumé du ministère : 6 : 1-10

A. La position des ministres : Collaborant avec Dieu : 6 : 1

B. La plaidoirie des ministres : 6 : 1-2

C. La conduite des ministres : 6 : 3-10 1- Négative : Ne scandalisant personne en quoi que ce soit : 6 : 3 2- Positive : S’approuvant eux-mêmes comme ministres de Dieu de Dieu en toutes chose : 6 : 4-10

a. Dans la patience : 6 : 4

b. Dans les afflictions : 6 : 4

c. Dans les nécessités : 6 : 4

d. Dans les détresses : 6 : 4

e. Dans les coups de fouet : 6 : 5

f. Dans les emprisonnements : 6 : 5

g. Dans les tumultes : 6 : 5

h. Dans les labeurs : 6 : 5

i. Dans les veillées : 6 : 5

j. Dans les jeûnes : 6 : 5

k. Dans la pureté : 6 : 6

l. Dans la connaissance : 6 : 6

m. Dans la patience : 6 : 6

n. Dans la bonté : 6 : 6

o. Par l’action du Saint-Esprit : 6 : 6

p. Par l’amour sincère : 6 : 6

q. Par la prédication de la vérité : 6 : 7

r. Par la puissance de Dieu : 6 : 7

s. Armure de justice : 6 : 7

t. Honneur et déshonneur : 6 : 8

u. Bon et mauvais rapports : 6 : 8

v. Regardés comme des menteurs, mais pourtant disent la vérité : 6 : 8

w. Regardés comme des inconnus alors qu’ils sont bien connus : 6 : 9

x. Regardés comme des mourants alors qu’ils sont bien vivants : 6 : 9

y. Punis sans pourtant être exécutés : 6 : 9

z. Attristés et pourtant toujours joyeux : 6 : 10 aa. Pauvres, mais enrichissent beaucoup : 6 : 10 bb. Paraissant ne rien avoir, mais en réalité possédant tout : 6:10

IV. Appel conséquent en vue de ce ministère

A. Un appel paternel : 6 : 11-13

B. Appel à la séparation : 6 : 14 – 7 : 1 1- Le commandement pour la séparation : 6 : 14 2- Les arguments pour la séparation : 6 : 14-16 3- Les résultats de la séparation : 6 : 17-18

a. Le détachement : 6 : 17

b. L’Accueil : 6 : 17

c. Le rapport Père – fils, fille : 6 : 18

C. Appel à la sainteté : 7 : 1

D. Appel à l’affection : 7 : 2-4

V. Reconnaissance du ministère : 7 : 5-16

A. Afflictions en Macédoine : 7 : 5

B. La venue de Tite : 7 : 6-7 1- Le réconfort à travers Tite : 7 : 6 2- Son message : 7 : 7

C. Lettre de Paul : 7 : 8-12 1- La lettre : 7 : 8 2- Les résultats : 7 : 8-11

a. Tristesse pieuse : 7 : 8-9

b. Repentance : 7 : 9-10

c. Salut : 7 : 10

d. Bonne volonté, attention : 7 : 11

e. Empressement à se défendre : 7 : 11

f. Indignation : 7 : 11

g. Crainte : 7 : 11

h. Désir : 7 : 11

i. Zèle : 7 : 11

j. Ardeur à punir le mal : 7 : 11

k. Approbation en toutes choses : 7 : 11 3- Le but de la première lettre : 7 : 12

D. Réconfort à partir de la joie de Tite : 7 : 13-15

E. Confiance exprimée dans les croyants de Corinthe : 7 : 16

## Deuxième Partie : La plaidoirie concernant la collecte

8 : 1 – 9 : 15

I. Exemple : la libéralité des Macédoniens : 8 : 1-6

A. L’explication concernant leur libéralité : 8 : 1

B. Les circonstances de leur libéralité : 8 : 2 1- Grandes épreuves de détresses : 2- Abondance de joie : 3- Pauvreté profonde : 4- Riches de libéralité :

C. La manière de leur libéralité : 8 : 3-5

D. Le résultat de libéralité : 8 : 6

II. Exhortation : L’appel à la libéralité chrétienne : 8 : 7-15

A. L’appel : 8 : 7

B. Les motifs d’une telle libéralité : 8 : 8-12 1- L’amour : 8 : 8 2- L’exemple de Jésus-Christ : 8 : 9 3- La bonne volonté : 8 : 10-12

C. Principes d’égalité dans la libéralité : 8 : 13-15

III. Les messages à Corinthe : 8 : 16 – 9 : 5

A. Approbation des messagers : 8 : 16-24 1- La venue de Tite à Corinthe : 8 : 16-17 2- Les frères accompagnant Tite à Corinthe : 8 : 18-22 3- Recommandation des messagers : 8 : 23 4- Demande de les recevoir convenablement : 8 : 24

B. Explication pour l’envoi des messagers : 9 : 1-5 1- La situation à Achaïe concernant la collecte : 9 : 1-2 2- Les buts pour l’envoi des frères au sujet de la collecte : 9 : 3-4 3- Envoi des frères au sujet de la collecte : 9 : 5

IV. Les bénédictions du don libéral (de la libéralité) : 9 : 6-15

A. Le principe de base de la libéralité : 9 : 6

B. Le bon esprit pour la libéralité : 9 : 7

C. Les résultats du don libéral : 9 : 8-14 1- Toutes sortes de grâces de Dieu : 9 : 8 2- La suffisance en toutes choses : 9 : 8 3- Abondant en toutes œuvres bonnes : 9 : 8 4- Bénédictions sur les pauvres : 9 : 9 5- Bénédictions matérielles : 9 : 10 6- Bénédictions spirituelles : 9 : 10 7- Croissance dans les fruits de la justice : 9 : 10 8- Enrichis en toutes choses : 9 : 11

D. Réaction de ceux qui reçoivent le don : 9 : 11-14 1- Gratitude à Dieu : 9 : 11-13 2- Egard (estime) pour les donateurs : 9 : 14

E. La base des bénédictions de la libéralité : 9 : 15

V. Paul défend son ministère : 10 : 1 – 13 : 10

A. Le pouvoir : L’autorité de l’Apôtre : 10 : 1-18 1- Son appel à l’Eglise : 10 : 1-6

a. La base de son appel : 10 : 1

b. Les contenus de son appel : 10 : 2

c. Une description de son combat : 10 : 3-6

(1) La nature spirituelle de son combat : 10 : 3

(2) Les armes spirituelles de son combat : 10 : 4

(3) La bataille dans le combat : 10 : 5-6

B. La réponse à un membre trompé : 10 : 7-11 1- Un appel à considérer la réalité : 10 : 7 2- La vérification de son autorité : 10 : 8-9 3- La critique : 10 : 10 4- L’avertissement à “un tel” : 10 : 11

C. Les prétentions des faux docteurs : 10 : 12-18 1- La vantardise des faux docteurs : 10 : 12 2- Vantardise justifiée : 10 : 13-18

a. Le critère de mesure : 10 : 13

b. La réalisation à mesurer: 10:14-18

VI. L’Apostolat : Vantardise de Paul : 11:1-12:13

A. Sa demande qu’il lui soit permis de se vanter : 11:1-4

1. Enoncé de la demande: 11:1

2. Raisons pour la demande: 11:2-4

a. Son souci personnel pour eux: 11:2

b. Son inquiétude les concernant: 11:3-4

B. Réfutant l’infériorité personnelle: 11:5-15

1. Sa position: 11:5

2. Sa prédication: 11:6

3. Son service: 11:7-15

C. Les raisons de Paul de se vanter: 11:16-12:10

1. La préparation à la vantardise: 11:16-21

a. La répugnance à se vanter: 11:16-17

b. Le besoin de la vantardise: 11:18

c. La consolation dans cette vantardise: 11:19-21

2. La première vantardise: 11:22-33

a. Vantardise pour ce qui est de la chair: 11:22

b. Vantardise concernant le service: 11:23-29

c. Vantardise dans les infirmités: 11:30-33

3. La seconde vantardise: 12:1-10

a. Son sentiment au sujet de la vantardise: 12:1

b. Vantardise au sujet des visions: 12:2-5

c. Vantardise dans la faiblesse: 12:6-10

D. Un passage en revue de ses vantardises: 12:11-13

1. Le sentiment au sujet des vantardises: 12:11

2. La cause des vantardises: 12:11-13

a. Leur échec à le recommander: 12:11

b. Leur obligation de le recommander: 12:11-13

VII. La visite proposée de l’Apôtre à Corinthe: 12:14-13:10

A. Son service à leur égard: 12:14-18

1. Son service gratuit à son arrivée: 12:14

2. Les raisons de son attitude: 12:14

3. Sa bonne disposition à se dépenser pour eux: 12:15

4. Réfutation de la calomnie à son encontre: 12:16-18

B. Son souci au sujet des conditions à son arrivée: 12:19-21

1. Correction des fausses impressions: 12:19

2. Son souci à leur sujet: 12:20-21

C. Son plan à son arrivée: 13:1-4

1. Les investigations qu’il entreprendra: 13:1-2

2. La preuve qui leur sera donnée: 13:3-4

D. Un dernier appelaux croyants Corinthiens: 13:5-10

1. Un appel à l’autoévaluation: 13:5-10

2. Une prière pour eux: 13:7-9

3. Le but de sa lettre qui leur fut adressée: 13:10

## Conclusion

13:11-14

I. Exhortation: 13:11

A. Le commandement: 13:11

1. Soyez parfaits.

2. Consolez-vous.

3. Ayez un même sentiment.

4. Vivez en paix.

B. Les résultats: 13:11

II. Salutations finales: 13:12-13

III. La bénédiction: 13:14

A. La grâce du Seigneur Jésus-Christ.

B. L’amour de Dieu le Père.

C. La communion de l’Esprit Saint.

## AUTOTEST

1. Qui fut l’auteur des livres de I et II Corinthiens?

_____________________________________________________________

2. Enoncez le but du livre de I Corinthiens.

_____________________________________________________________

_____________________________________________________________

_____________________________________________________________

3. A qui fut écrit le livre de I T Corinthiens?

_____________________________________________________________

_____________________________________________________________

4. Enoncez le principe de vie et de ministère du livre de I T Corinthiens.

_____________________________________________________________

_____________________________________________________________

_____________________________________________________________

5. Ecrivez de mémoire le verset clé de I Corinthiens.

_____________________________________________________________

_____________________________________________________________

6. Enoncez le but du livre de II Corinthiens.

_____________________________________________________________

_____________________________________________________________

_____________________________________________________________

7. A qui fut écrit le livre de II Corinthiens?

_____________________________________________________________

_____________________________________________________________

8. Enoncez le principe de vie et de ministère du livre de II Corinthiens.

_____________________________________________________________

_____________________________________________________________

_____________________________________________________________

9. Ecrivez de mémoire le verset clé de II Corinthiens.

_____________________________________________________________

_____________________________________________________________

## POUR DAVANTAGE D’ETUDE

1. Etudiez I Corinthiens 3:10-15 pour identifier ce qui suit :

- L’édifice - Les matériaux de construction

- Le propriétaire - L’évaluation de la construction

- Le bâtisseur

2. L’une des raisons pour lesquelles Paul a écrit I Corinthiens fut d’instruire l’Eglise pour ôter (enlever) un membre coupable non repenti (I Corinthiens 5:1-8). Dans II Corinthiens, il instruit l’Eglise d’accueillir à nouveau ce membre qui s’était depuis lors repenti (II Corinthiens 2:6-11).

3. II Corinthiens révèle beaucoup au sujet de la personne et l’œuvre de Satan. Voir 2:10-11; 4:4; 11:3, 13-15; 12:7.

4. Au moins quatre noms pour les croyants sont trouvés dans II Corinthiens et qui ne se trouvent nulle part ailleurs dans la Bible. Ce sont: Les épîtres vivantes: 3:2-3; Un parfum d’agréable odeur de Christ: 2:15; Des trésors portés dans des vases d’argile: 4:7; Les ambassadeurs de Christ: 5:20

5. L’une des raisons les plus importantes pour lesquelles Dieu permet qu’un croyant souffre est expliquée dans ce livre: 1:1-6.

6. Paul a dit aux croyants de Corinthe: "Soyez mes imitateurs, comme je le suis moi-même de Christ." (I Corinthiens 4:16 et 11:1). Etudiez l’exemple de Paul comme révélé dans I Corinthiens:

- Loyal dans le message, la méthode et le motif: 2:1-5

- Solide (bon) dans la construction: 3:10-23

- Mandataire de la vérité de l’Evangile: 4:1-6

- A enduré des afflictions pour Jésus: 4:9-16

- Attentionné à l’égard des frères faibles: 6:12; 8:13

- A renoncé à ses droits: 9:12-18

- S’est renié lui-même afin d’atteindre des âmes: 9:19-23

- Autodiscipliné: 9:27; 10:33

- A démontré une retenue convenable dans les assemblées publiques: 14:18-20

- Humble: 15:9-10

7. I Corinthiens 15 est le plus long passage dans la Bible concernant la résurrection future des croyants. Etudiez les changements qui auront lieu:

- Le corps est enterré (il meurt, est enseveli) dans la corruption, il est élevé (à travers la résurrection) dans l’incorruption.

- Il est enterré dans le déshonneur et élevé dans la gloire.

- Il est enterré dans la faiblesse (l’infirmité) et élevé dans la puissance.

- Il est enterré en corps physique et élevé en corps céleste.

- Il est enterré en corps de chair et de sang et élevé en corps transformé.

- Il est enterré en corps mortel et élevé en corps immortel.

8. Etudiez II Corinthiens 7:10. Faites une liste des contrastes (différences) entre la tristesse selon Dieu (pieuse) et la tristesse du monde.

9. Etudiez II Corinthiens 6:8-11. Faites une liste des contrastes dans ce passage.

10. Lisez au sujet de la fondation et l’histoire de l’Eglise à Corinthe: Actes 18:1-18; 19:1-22; 20:3,31

11. Dieu écrit-il toujours des "épîtres" ou lettres ? Lisez II Corinthiens 3:3. Le croyant est une épître vivante par laquelle Dieu révèle Son message au monde.

12. I Corinthiens chapitres 12-14 concernent l’usage des dons spirituels dans l’Eglise. Utilisez les notes suivantes pour étudier cette section:

## CONCERNANT LES DONS SPIRITUELS

Le Saint-Esprit partage ou distribue ces dons parmi les croyants comme Il veut: Chapitre 12

- Il y a plusieurs dons, mais un seul Esprit: 4-11

- Il y a plusieurs membres, mais un seul corps: 12-27

- Il y a plusieurs manières de servir, mais une seule Eglise: 28-31

Les dons n’ont aucune valeur à moins d’être utilisés avec amour: Chapitre 13

- Les dons spirituels ne sont pas efficaces sans amour: 1-3

- Les caractéristiques de l’amour: 4-8

- L’amour est le plus grand de tous les dons: 9-13

Le don le plus désirable est le don de prophétie: Chapitre 14

- Il édifie l’Eglise: 1-22

- Il convaint les gens du dehors (les non croyants ou non sauvés): 23-28

- Il devrait être utilisé convenablement: 29-40

## Notes

(Les réponses aux autotests sont fournies à la conclusion du dernier chapitre de ce manuel.)$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('78fc4fee-7aa6-5d2c-8174-6131c3aff328:12', '78fc4fee-7aa6-5d2c-8174-6131c3aff328', 12, $bl$CHAPITRE HUIT — GALATES$bl$, $bl$## OBJECTIFS:

Au terme de ce chapitre, vous serez à mesure de:

- Nommer l’auteur du livre de Galates.

- Identifier à qui fut écrit le livre de Galates.

- Enoncer le but du livre de Galates.

- Ecrire de memoire le verset clé du livre de Galates.

- Enoncer le principe de vie et de ministère pour le livre de Galates.

## INTRODUCTION

AUTEUR: Paul

AQUI: Les croyant en Galatie.

BUT: Corriger les faux enseignements du légalisme juif dans l’Eglise.

VERSET CLE: 5:1

PRINCIPE DE VIE ET DE MINISTERE: Jésus nous a délivré de la loi pour la liberté.

PERSONNAGES PRINCIPAUX: Paul, Pierre, Jacques, Céphas, Jean, Barnabas, Tite, Abraham

## PLAN

I. Introduction: 1:1-5

A. De: Paul: 1:1

1. Un apôtre.

2. Non de la part des hommes.

3. Par Jésus-Christ et Dieu le Père.

B. A: Les Eglises de la Galatie: 1:2

C. La grâce et la paix de la part de Jésus: 1:3-5

1. Qui s’est donné lui-même pour nos péchés: 1:4

2. Qui nous a délivré du présent siècle mauvais: 1:4

3. Selon la volonté de Dieu le Père: 1:4

4. A qui soit la gloire aux siècles des siècles: 1:5

II. Les reproches: 1:6-10

A. Etonnement au vu de l’abandon (détournement) de l’Evangile: 1:6

B. Enoncé du départ vers un "autre évangile" qui est faux: 1:6-7

C. La gravité du problème: Peu importe qui prêcherait un autre évangile, qu’il soit maudit: 1:8-9

D. L’attitude de Paul vis-à-vis du problème: 1:10

## Première Partie: La Liberté de l’Evangile Un argument personnel 1:11-2:21

I. Comment Paul a reçu l’Evangile: 1:11-24

A. L’origige par révélation: 1:11-12

B. Sa conduite avant qu’il reçoive l’Evangile: 1:13-14

1. Avait reçu l’enseignement du Judaïsme: 1:13

2. Persécutait l’Eglise de Dieu: 1:13

3. Avancé dans la religion Juive au dessus de ceux de son âge: 1:14

4. Avait un zèle excessif pour la tradition Juive: 1:14

C. Description de la révélation reçue: 1:15-17

1. La source de la révélation: Dieu: 1:15

2. Le sujet de la révélation: Son Fils: 1:16

3. Le but de la révélation: Que Paul le fasse connaître parmi les païens: 1:16

4. La réponse à la révélation: 1:16-17

a. Il ne consulta ni la chair ni le sang: 1:16

b. Il n’alla pas vers les apôtres à Jérusalem: 1:17

c. Il parti en Arabie et à Damas: 1:17

D. L’indépendance de Paul des apôtres à Jérusalem: 1:18-20

l. Sa première visite à Jérusalem: 1:18-20

a. Le moment de la visite: 1:18

b. Le but de la visite: 1:18

c. La durée de la visite: 1:18

d. Les contacts durant la visite: 1:19-20

E. L’absence par la suite de Paul de Jérusalem: 1:21-24

1. Le lieu de sa retraite: 1:21

2. Inconnu de visage aux Eglises de Judée: 1:22

3. La réponses des Eglises aux rapports faits à son sujet: 1:23-24

II. Comment l’Evangile reçue par Paul fut confirmée par les apôtres à Jérusalem: 2:1-10

A. Les circonstances sa présentation aux apôtres: 2:1-2

1. Le voyage à Jérusalem: 2:2

2. La présentation faite par Paul à Jérusalem: 2:2

B. Les résultats de la présentation de l’Evangile faite par Paul aux apôtres: 2:3-10

1. Sa position comme réflétée dans Tite: 2:3

2. Son conflit avec les faux frères: 2:4-5

a. Leur présence: 2:4

b. Le refus de Paul se soumettre à leurs exigences: 2:5

3. Approbation de l’Evangile reçue par Paul par les leaders de Jérusalem: 2:6-10

a. Leur incapacité à ajouter quoi que ce soit à son Evangile: 2:6

b. Leur approbation de son Evangile: 2:7-10

c. La base de leur approbation: 2:7-9

d. L’expression de leur approbation: 2:9

e. La seule recommandation faite dans leur approbation: 2:10

III. Les reproches faits à Pierre par Paul pour sa soumission à la pression du légalisme à Antioche: 2:11-21

A. La raison des reproches: 2:12

B. L’effet de la conduite incohérente de Pierre: 2:13

C. Justification pour avoir fait les reproches : 2:14-21

l. Question de Paul à Pierre: 2:14

2. Explication donnée par Paul de sa position doctrinale: 2:15-21

a. Insuffisance de la loi: 2:15-18

(1) Nous sommes justifiés par la foi, non pas par la loi ni les oeuvres: 2:16

(2) Si nous comptons sur la loi, nous sommes des transgresseurs: 2:17-18

b. La nouvelle vie en Christ: 2:19-21

(1) Les effets de la loi ont conduit à la nouvelle vie: 2:19

(2) La nature de la nouvelle vie: 2:20

(3) La grâce de Dieu est annulée par l’observance de la loi: 2:21

## Deuxième Partie: La liberté de l’Evangile Un argument doctrinal 3:1-4:31

I. La doctrine de la justification par la foi: 3:1-4:7

A. La justification par la foi: 3:1-14

1. Incohérence de leur conduite: 3:1-5

a. Se détournant de Christ: 3:1

b. Question au sujet du commencement de leur vie chrétienne: 3:2

c. Une question au sujet de leur méthode de perfection: 3:3

d. La question au sujet de leurs souffrances en tant que croyants: 3:4

e. La question au sujet du fondement de l’oeuvre de Dieu en eux: 3:5

B. L’exemple de la justification d’Abraham: 3:6-9

1. Les moyens de la justification d’Abraham: 3:6

2. L’identité des fils d’Abraham: 3:7

3. L’annonce de la justification par la foi faite à Abraham par Dieu.: 3:8

4. Les héritiers des benedictions d’Abraham: 3:9

C. Délivrance de la loi et des oeuvres à travers Jésus-Christ: 3:10-14

1. La malédiction de ceux qui s’attachent à la loi et aux oeuvres: 3:10

2. L’incapacité de la loi et des oeuvres à justifier: 3:11-12

3. Délivrance de la malediction à travers Jésus: 3:13-14

a. Les moyens de la déliverance de la malédiction: 3:13

b. Le but dans la déliverance de la malédiction: 3:14

D. Les restrictions de la loi et son rapport avec la foi: 3:15-14:7

1. L’alliance de foi avec Abraham: 3:15-18

a. L’alliance était irrévocable: 3:15

b. Elle a été faite à Abraham et à sa postérité: 3:16

c. La promesse n’était pas annulée par la loi: 3:17

d. L’héritage ne vient pas de la loi mais par la promesse (faite à Abraham): 3:18

2. La vraie place et le vrai but de la loi: 3:19-29

a. La nature temporaire de la loi: 3:19-20

b. L’incapacité de la loi à produire la vie: 3:21-22

c. La loi était un instrument pour nous amener à Christ: 3:23-29

E. Les contrastes de la loi et la foi: 4:1-7

1. L’illustration de la position d’un héritier en tant que mineur (enfant): 4:1-2

2. Application de l’illustration aux croyants: 4:3-6

a. Sous l’esclavage en tant qu’enfants: 4:3

b. Libres en tant que fils: 4:4-6

3. La conclusion pour le croyant: 4:7

II. Un appel aux croyants Galates à laisser tomber leur légalisme: 4:8-31

A. Accepter le légalisme Juif, c’est faire un retour à l’esclavage,: 4:8-11

1. Leur condition d’esclaves: 4:8

2. Leur délivrance de l’esclavage: 4:9

3. Le légalisme est un retour la servitude: 4:9-10

4. Leurs actions causent des soucis à Paul: 4:11

B. L’appel à partir de ses rapports avec eux: 4:12-20

1. Un appel afin qu’ils adoptent la position de Paul: 4:12

2. Un rappel de ses passés rapports avec eux: 4:12-14

3. Le changement dans leurs rapports avec lui: 4:15-18

4. Les douleurs de l’enfantement qu’il éprouve pour eux: 4:19-20

C. L’appel à partir des deux alliances contrastées, la loi et la grâce: 4:21-31

1. Une question à ceux qui désirent être sous la loi: 4:21

2. L’histoire des deux fils d’Abraham: 4:22-23

3. L’interprétation de l’histoire: 4:24-23

a. Les deux méthodes représentent deux alliances: 4:24

b. La description des deux alliances: 4:24-28

(l) L’un représente la servitude: 4:24-25

(2) L’autre représente la liberté: 4:26-28

c. L’expulsion du fils de la servitude (de l’esclave): 4:29-30

d. Conclusion de l’histoire: 4:31

## Troisième Partie: La lLiberté de l’Evangile Application pratique 5:1-6:18

I. L’appel à maintenir la liberté chrétienne: 5:1-12

A. Le péril dans la circoncision: 5:2-6

1. Cela rend Christ d’aucune utilité pour eux: 5:2

2. Cela les rend sujets à la loi tout entière: 5:3

3. Cela les sépare de Christ: 5:4

4. C’est une déchéance hors de la grâce: 5:4

5. La bonne attitude chrétienne: 5:5-6

B. La condemnation des faux docteurs: 5:7-12

1. Leur erreur: 5:7-8

2. Exemple de leur enseignement: 5:9

3. Condamnation de celui qui les trouble: 5:10-12

II. La vie de la liberté chrétienne: 5:13-6:10

A. La vie est dirigée par l’amour: 5:13-15

1. Le croyant est appelé à la liberté: 5:13

2. Le bon usage de la liberté chrétienne: 5:13

3. L’accomplissement de la loi à travers l’amour: 5:14

4. Les résultats d’un manqué d’amour: 5:15

B. C’est une marche selon l’Esprit et non selon la chair: 5:16-25

1. Le commandement de marcher selon l’Esprit: 5:16

2. Le conflit entre l’Esprit et la chair: 5:17-18

3. Le contraste entre les produits de la chair et ceux de l’Esprit: 5:19-23

a. Les oeuvres de la chair: 5:19-21

b. Le fruit de l’Esprit: 5:22-23

4. Ceux qui vivent par l’Esprit: 5:24-25

a. Ils ont crucifié la chair: 5:24

b. Ils vivent et marche selon l’Esprit: 5:25

C. C’est une vie d’entraide à porter les fardeaux les uns des autres: 5:26-6:10

1. Supportez les fautes: 5:26-6:5

a. L’avertissement contre les mauvaises attitudes envers les autres: 5:26

b. L’attitude d’humilité dans la restauration de celui qui a chuté: 6:1

c. Le devoir de porter les fardeaux les uns des autres: 6:2

d. La bonne attitude envers soi-même: 6:3-5

D. C’est une vie régie par des principes fondamentaux: 6:6-10

1. Le principe de la communication: 6:6

2. Le principe de la moisson spirituelle: 6:7-8

3. Le principe du bien-fait: 6:9-10

III. La conclusion:

A. Référence à ses grandes lettres: 6:11

B. Réprimande de ses adversaires: 6:12-13

C. Sa confiance en la croix: 6:14-16

1. Glorifiant la croix: 6:14

2. Crucifixion par la croix: 6:15

3. Bénédictions sur ceux qui acceptent ce principe: 6:16

4. Il porte les marques du Seigneur dans son propre corps: 6:17

IV. La bénédiction: 6:18

## AUTOTEST

1. Qui fut l’auteur du livre de Galates?

_____________________________________________________________

2. Enoncez le but pour le livre de Galates.

_____________________________________________________________

_____________________________________________________________

_____________________________________________________________

3. A qui fut écrit le livre de Galates?

_____________________________________________________________

_____________________________________________________________

4. Enoncez le principe de vie et de ministère pour le livre de Galates.

_____________________________________________________________

_____________________________________________________________

_____________________________________________________________

5. Ecrivez de mémoire le verset clé de Galates.

_____________________________________________________________

_____________________________________________________________

_____________________________________________________________

## POUR DAVANTAGE D’ETUDE

1. Voir Habacuc 2:4. Ce verset est cité dans Galates 3:11.

2. Etudiez le contraste entre le fruit du Saint-Esprit et les oeuvres de la chair: Galates 5:19-23.

3. Le mot clé de Galates est "liberté". Il est utilisé 11 fois. Localisez ces versets et résumez ce qu’ils enseignent au sujet de la liberté.

4. Comparez Paul avant et après sa conversion: Galates 1:13-17.

5. Paul fait référence à l’erreur doctrinale dans l’Eglise en Galatie comme étant "un autre évangile". Ces croyants cherchaient à être justifiés par la loi (5:4). Ils exigeaient l’observance des jours saints (fériés) spéciaux (4:10) et la circoncision comme étant nécessaires au salut (5:2; 6:12-13). Ils cherchaient à compléter l’oeuvre du Saint-Esprit par la loi et leurs propres oeuvres de justice (3:3). Ils insistaient sur la conformité à la loi de Moïse (4:21). Ce n’était pas que l’Evangile était rejeté, mais qu’ils ajoutaient à l’Evangile des idées de la loi et des rituels.

6. Etudiez les contrasts du livre de Galates. Ceux-ci incluent la foi et les oeuvres; l’Esprit et la chair; la grâce et la loi; la circoncision et la nouvelle création (naissance); la croix et le monde, la liberté et l’esclavage; le naturel (Ismaël) et le spiritual (Isaac).

7. Des choses à porter:

- Le port de fruit: Galates 5:22-23

- Le port de fardeau: Galates 6:2

- Le port de semence: Galates 4:7,9

- Le port de cicatrice: Galates 6:17 (La marque d’appartenance au Seigneur Jésus)

## Notes

(Les réponses aux autotests sont fournies dans la conclusion du dernier chapitre de ce manuel.)$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('78fc4fee-7aa6-5d2c-8174-6131c3aff328:13', '78fc4fee-7aa6-5d2c-8174-6131c3aff328', 13, $bl$CHAPITRE NEUF — EPHESIENS$bl$, $bl$## OBJECTIFS:

Au terme de ce chapitre, vous serez à mesure de:

- Nommer l’auteur du livre d’Ephésiens.

- Identifier à qui fut écrit le livre d’Ephésiens.

- Enoncer le but du livre d’Ephésiens.

- Ecrire de mémoire le verset clé du livre d’Ephésiens.

- Enoncer le principe de vie et de ministère pour le livre d’Ephésiens.

## INTRODUCTION

AUTEUR: Paul

A QUI: L’Eglise d’Ephèse.

BUT: Informer les croyants de leur richesse en Christ et les instruire au sujet de leur marche en Christ.

VERSET CLE: 1:3

PRINCIPE DE VIE ET DE MINISTERE: Les croyants sont héritiers à la fois des benedictions (la richesse) et des responsabilités de leur appel en Christ.

PERSONNAGES PRINCIPAUX: Paul, Tychique

## PLAN Première Partie: Notre richesse en Christ 1:1-3:21

I. Introduction: 1:1-2

A. De Paul: 1:1

B. Aux saints qui sont à Ephèse: 1:1

C. Grâce et Paix de la part de Dieu notre Père et du Seigneur Jésus-Christ: 1:2

II. Louange à Dieu pour la possession spirituelle: 1:3-14

A. Il nous a choisis: 1:4

B. Il nous a prédestinés: 1:5-6

C. Nous avons la rédemption en Lui: 1:7

D. Il fait preuve de sagesse envers nous: 1:8

E. Il révèle le mystère de Sa volonté: 1:9-10

F. En Lui, nous avons obtenu un héritage: 1:11-12

G. Nous avons été scellés par l’Esprit: 1:13-14

III. Prière pour la perception spirituelle à travers Christ: 1:15-23

A. La base de la prière: 1:15

B. La nature de la prière: 1:16

C. Le Dieu à qui il est adressé la prière: 1:17

D. Les dons demandés dans la prière: 1:17

1. La sagesse.

2. La révélation dans Sa connaissance.

E. Le but de la prière: 1:18-23

1. Afin qu’ils réalisent l’espérance qui s’attache à Son appel: 1:18

2. Afin qu’ils reçoivent la richesse de Son héritage: 1:18

3. Afin qu’il connaisse Sa puissance: 1:19-23

a. La nature de Sa puissance: 1:19

b. La manifestation de Sa puissance en Christ: 1:20-23

IV. Notre condition en Christ: 2:1-10

A. Avant Christ: 2:1-3

1. Morts spirituellement: 2:1

2. Marchions selon la manière du monde: 2:2

3. Sujets à Satan: 2:2

4. Esprit de la rébellion: 2:2

5. Attitude mauvaise: 2:3

6. Enfants de colère: 2:3

7. Convoitises de la chair: 2:3

a. Désirs de la chair: Appétits mondains

b. Désirs de la pensée: Ambitions mondaines

B. Notre nouvelle condition en Christ: 2:4-10

1. Ramenés à la vie: 2:5

2. Sauvés par la grâce: 2:5

3. Elevés dans les lieux célestes: 2:6

4. Dans la faveur de Dieu: 2:7

C. La raison de la nouvelle condition: 2:8-10

1. Le salut qui est: 2:8

a. Par la foi: 2:8

b. Un don de Dieu: 2:8

2. Le salut qui ne vient pas: 2:8-9

a. De nous-mêmes: 2:8

b. Par les oeuvres: 2:9

3. L’œuvre continuelle de Christ dans nos vies: 2:10

V. Nos rapports d’autrefois: 2:11-12 "Vous étiez en ce temps-là..."

A. Sans Christ: 2:12

B. Aliénés: 2:12

C. Etrangers: 2:12

D. Sans espérance: 2:12

E. Sans Dieu: 2:12

VI. La nouvelle relation: 2:19-22 "Maintenant, donc, vous êtes..."

A. Citoyens d’une ville: 2:19

B. Membres d’une famille: 2:19

C. Edifiés sur un fondement: 2:20

D. Parties d’un édifice: 2:21

E. Habités par un même Esprit: 2:22

VII. Comment le changement est-il survenu: 2:13-18 "Mais maintenant, en Jésus-Christ..."

A. La distance est supprimée: Vous avez été rapprochés: 2:13

B. La désunion est supprimée: Des deux, il n’en fait qu’un: 2:14

C. La division est supprimée: Il a renversé le mur de séparation: 2:14

D. La dissension est supprimée: L’inimitée abolie: 2:15

E. La distinction est supprimée: 2:15-18

1. Un homme nouveau: 2:15

2. Réconcilié avec Dieu: 2:16

3. La paix avec Dieu: 2:17

4. L’accès à Dieu: 2:18

5. Plus des étrangers, ni des gens du dehors: 2:19-22

a. Des concitoyens: 2:19

b. Edifiés sur le bon fondement: 2:20

c. Un véritable édifice spirituel: 2:21

d. Un temple saint dans le Seigneur: 2:21

e. Une habitation de Dieu par l’Esprit: 2:22

VIII. Révélant le mystère divin: 3:1-12

A. Paul comme un messager du mystère: 3:1-13

1. Son rapport au mystère: 3:1-5

a. Sa position en tant que prisonnier pour les Gentils: 3:1

b. Sa dispensation de la grâce de Dieu envers les Gentils: 3:2

c. Sa connaissance du mystère par la révélation: 3:3-5

2. Enoncé du mystère: 3:6

3. Le ministère de Paul en rapport avec ce mystère: 3:7-

a. La source de son ministère: 3:7

b. L’attitude de quelqu’un qui a reçu ce ministère: 3:8

c. Le contenu du ministère: 3:8-9

d. Le but du ministère: 3:10-11

e. Les bénédictions du ministère: 3:12

f. Les souffrances du ministère: 3:13

IX. Posséder le mystère divin: 3:14-21

A. Introduction à la prière pour la possession: 3:14-15

B. La demande: 3:16-17

1. Qu’ils soient puissamment fortifiés par son Esprit dans l'homme intérieur: 3:16

2. Qu’ils expérimentent la présence de Christ: 3:17

3. Qu’ils soient enracinés et fondés dans l’amour: 3:17

4. Qu’ils aient la comprehension spirituelle de l’amour de Christ: 3:18-19

a. Ses limites: 3:18

b. Sa nature divine: 3:19

5. Qu’ils soient remplis de toute la plénitude de Dieu: 3:19

C. Conclusion de la prière: 3:20-21

1. La capacité de Celui à qui il est adressé la prière: 3:20

2. Louange à Celui à qui il est adressé la prière: 3:21

## Deuxième partie: Notre marche en Christ 4:1-6:24

I. La marche collective de l’Eglise: Marche digne (louable): 4:1-16

A. A travers une attitude correcte (bonne): 4:2

1. Humilité.

2. Douceur.

3. Patience.

4. Se supportant les uns les autres dans l’amour.

B. A travers l’unité: 4:3-6

1. Dans la paix: 4:3

2. En un seul corps: 4:4

3. En un seul esprit: 4:4

4. Dans une seule espérance de votre appel: 4:4

5. En un seul Seigneur: 4:5

6. Dans une seule foi: 4:5

7. Dans un seul baptême: 4:5

8. En un seul Dieu: 4:6

a. Père de tous.

b. Au dessus de tous.

c. Parmi tous.

d. En tous.

C. En suivant l’exemple de Christ: 4:7-10

D. A travers une bonne structure: 4:11-13

1. Les dons spirituels: 4:11

a. Apôtres.

b. Prophètes.

c. Evangélistes.

d. Pasteurs.

e. Docteurs.

2. Leurs buts: 4:12-16

a. Le perfectionnement des saints: 4:12

b. L’œuvre du ministère: 4:12

c. L’édification du corps du Christ: 4:12

d. L’unité dans la foi: 4:13

e. La connaissance du Fils de Dieu: 4:13

f. La perfection à la suite du Christ: 4:14

g. La maturité spirituelle: 4:14-15

E. En devenant membre (partie) du Corps: 4:16

1. Formant un solide assemblage.

2. Chaque partie du corps fonctionnant à sa place.

3. S’accroissant à travers l’édification dans l’amour.

II. La marche individuelle des croyants: 4:17-5:2

A. Comment ne pas marcher: 4:17-25

1. Selon la vanité de la pensée: 4:17

2. Avec l’intelligence obscurcie: 4:18

3. Etrangers à la vie de Dieu à travers l’ignorance et la cécité: 4:18

4. Livrés à la dissolution, l’impureté et la cupidité: 4:19

B. Comment marcher: 4:20-5:2

1. En Christ: 4:20-21

2. Se débarrassant de l’homme ancien: 4:22

3. Renouvelant l’esprit de votre intelligence: 4:23

4. Revêtez l’homme nouveau: 4:24

5. Renoncez à la conduite pécheresse: 4:25-30

a. Le mensonge: 4:25

b. La colère: 4:26-27; 31

c. Le vol: 4:28

d. Les paroles mauvaises: 4:29

e. Attrister le Saint-Esprit: 4:30

f. L’amertume: 4:31

g. L’animosité: 4:31

h. La colère: 4:31

i. La calomnie: 4:31

j. La méchanceté: 4:31

6. Adoptez une attitude de justice: 4:32-5:1

a. Bons: 4:32

b. Compatissants: 4:32

c. Pardonnant: 4:32

d. Comme des enfants obéissants: 5:1

III. Notre marche par rapport au monde: 5:2-21

A. Marchez dans la charité, à l’exemple de Christ: 5:2

B. Marchez dans la sainteté: 5:3-5

1. Sans impudicité: 5:3

2. Sans impureté: 5:3

3. Sans cupidité: 5:3

4. Sans paroles déshonnêtes: 5:4

5. Sans propos insensés: 5:4

6. Sans plaisanteries: 5:4

7. Avec une attitude d’actions de grâce: 5:4

C. Marchez avec l’éternité dans vos pensées: 5:5

D. Ne soyez pas séduits par de vains discours: 5:6

E. Ne formez pas de mauvaises alliances: 5:7

F. Marchez dans la lumière: 5:8

G. Développez le fruit de l’Esprit: 5:9

l. La bonté.

2. La justice.

3. La vérité.

H. Examinez ce qui est agréable au Seigneur: 5:10

I. Ne marchez pas dans les ténèbres: 5:11-14

1. Ne prenez point part aux œuvres des ténèbres: 5:11

2. Condamnez les œuvres infructueuses des ténèbres: 5:11

3. Ne parlez pas des choses faites dans l’obscurité: 5:12

4. Répandez la lumière dans les ténèbres: 5:13

5. Réveillez ceux qui dorment dans l’obscurité spirituelle: 5:14

J. Marchez comme le sage, pas comme des insensés: 5:15

K. Rachetez le temps: 5:16

L. Comprenez la volonté de Dieu: 5:17

M. Ne vous enivrez pas de vin: 5:18

N. Soyez remplis de l’Esprit: 5:18

1. Entretenez-vous par des psaumes, par des hymnes, et par des cantiques spirituels: 5:19

2. Chantant et célébrant de tout votre coeur: 5:19

3. Rendant continuellement grâces pour toutes choses à Dieu le Père, au nom de notre Seigneur Jésus Christ: 5:20

IV. Notre marche par rapport aux rapports (relations) spéciaux: 5:21-6:9

A. Les autres croyants: Soumettez-vous les uns aux autres dans la crainte de Dieu: 5:21

B. Les femmes: 5:22-24

1. Soyez soumises à vos maris, comme au Seigneur: 5:22

2. Sachez que le mari est le chef de la femme comme Christ est le chef de l’Eglise: 5:23

3. Soyez soumises à vos maris en toute chose tout comme l’Eglise est soumise à Christ: 5:24

C. Les maris: 5:25-33

1. Aimez vos femmes comme Christ a aimé l’Eglise: 5:25-29

2. Soyez attachés à vos femmes comme l’Eglise est attachée à Christ: 5:30-33

a. Un seul corps: 5:30

b. Abandonnant tous les autres: 5:31-32

D. A la fois au mari et à la femme: 5:33

1. Mari, aime ta femme comme toi-même: 5:33

2. Femme, respecte ton mari: 5:33

E. Les enfants: Honorez vos parents: 6:1-3

F. Les pères: 6:4

1. N’irritez pas vos enfants.

2. Elevez-les en les corrigeant et en les instruisant selon le Seigneur.

G. Les serviteurs: 6:5-8

1. Obéissez à vos maîtres: 6:5

2. Ayez une attitude respectueuse: 6:5

3. Soyez loyaux (simplicité du coeur): 6:5

4. Servez-les comme vous servez Christ: 6:6-7

5. Sachez que votre récompense vient du Seigneur: 6:8

H. Les Maîtres: 6:9

1. Traitez vos serviteurs de la manière: 6:9

2. Sachez que vous aussi vous servez un Maître: 6:9

3. Il n’y a point d’acception de personne devant le Seigneur: 6:9

V. Notre marche par rapport aux puissances sataniques: 6:10-20

A. Fortifiez-vous dans le Seigneur et par Sa force toutepuissante: 6:10

B. Revêtez-vous de toutes les armes de Dieu: 6:11-20

1. Le but: Afin que vous puissiez tenir ferme contre Satan et ses ruses: 6:11,13

2. L’ennemi: 6:12

a. Les principautés (dominations).

b. Les autorités.

c. Les princes de ce monde de ténèbre.

d. Les esprits méchants dans les lieux célestes.

3. L’armure: 6:14-20

a. La vérité pour ceinture: 6:14

b. La cuirasse de la justice: 6:14

c. Mettez comme chaussure à vos pieds le zèle que donne l'Évangile de paix: 6:15

d. Le bouclier de la foi: 6:16

e. Le casque du salut: 6:16

f. L'épée de l'Esprit: 6:17

g. La prière: 6:18-20

VI. Conclusion: 6:21-24

A. Affaires personnelles: 6:21-22

1. L’envoi de Tychique comme messager: 6:21

2. Le but de l’envoi de Tychique vers eux: 6:21-22

a. Pour faire connaître le message: 6:21-22

b. Pour informer de ce qui concerne Paul: 6:22

c. Pour les consoler: 6:22

B. La conclusion: 6:23-24

1. Le désir pour les frères: 6:23

a. La paix.

b. L’amour.

c. La foi.

2. La bénédiction sur ceux qui aiment Christ: 6:24

## AUTOTEST

1. Qui fut l’auteur du livre d’Ephésiens?

_____________________________________________________________

2. Enoncez le but pour le livre d’Ephésiens.

_____________________________________________________________

_____________________________________________________________

_____________________________________________________________

3. A qui fut écrit le livre d’Ephésiens?

_____________________________________________________________

_____________________________________________________________

4. Enoncez le principe de vie et de ministère du livre d’Ephésiens.

_____________________________________________________________

_____________________________________________________________

_____________________________________________________________

5. Ecrivez de mémoire le verset clé d’Ephésiens.

_____________________________________________________________

_____________________________________________________________

_____________________________________________________________

## POUR DAVANTAGE D’ETUDE

1. Le livre d’Ephésiens compare les croyants à diverses choses:

- Des citoyens: 2:19 - Un corps: 1:22-23; 4:4,12,16

- Un Eglise: 5:22-23 - Des serviteurs: 6:6-9

- Un édifice: 2:20-22 - Des soldats: 6:10-17

2. Notre relation avec Dieu est semblable à celle d’une famille (3:15). Nous sommes : adoptés (1:5-6) ; une maison (2:19) ; et des enfants bien-aimés (5:1).

3. Etudiez les prières de Paul pour les Ephésiens. Il a prié qu’ils connaissent certaines choses (1:16-19) et qu’ils en aient certaines (3:14-19). Les deux sont nécessaires pour réclamer notre héritage spirituel. Nous devons en savoir à ce sujet et nous devons le revendiquer. Etudiez les directives données dans Ephésiens sur comment nous devons prier: 5:18-20; 6:18.

4. Il y a plusieurs passages dans Ephésiens concernant l’Eglise. Enumérez chaque verset et résumez ce qu’il enseigne.

5. Etudiez les mots clés dans Ephésiens: Mystère, marche, amour, grâce, gloire, pouvoir, en action, paix, riches, ensemble, un dans les cieux.

6. Etudiez Ephésiens 4:22-23 et 6:11-18. Enumérez les choses dont nous devons nous débarrasser et celles que nous devons revêtir. Comparez cette liste à une liste similaire donnée dans Colossiens chapitre 3.

7. Faites une liste des contrastes dans le livre d’Ephésiens. Voici des exemples pour vous aider à commencer votre étude : Le salut par les œuvres: 2:9 Le salut par la grâce: 2:8 Révélation inconnue: 3:5 Mystère révélé: 3:3 Fils de la rébellion: 5:6 Enfants de lumière: 5:8 Contrastez tout ce que Ephésiens enseigne au sujet de ce que nous sommes en Christ comparé à ce que nous étions dans le passé lorsque nous étions morts dans les transgressions et le péché.

8. Un homme du nom de Tychique est mentionné dans Ephésiens 6:21-22. Trouvez d’autres références faites à lui dans Actes 20:4 ; II Timothée 4:12 ; Tite 3:12 ; Colossiens 4:7.

9. Trouvez les douze références au Saint-Esprit dans le livre d’Ephésiens. Les références aux chapitres 1-3 racontent ce que le Saint-Esprit est et fait à l’endroit du croyant. Les références aux chapitres 4-6 nous disent ce que nous devons être et faire à son endroit.

## Notes

(Les réponses aux autotests sont fournies dans la conclusion du dernier chapitre de ce manuel.)$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('78fc4fee-7aa6-5d2c-8174-6131c3aff328:14', '78fc4fee-7aa6-5d2c-8174-6131c3aff328', 14, $bl$CHAPITRE DIX — PHILIPPIENS$bl$, $bl$## OBJECTIFS:

Au terme de ce chapitre, vous serez à mesure de:

- Nommer l’auteur du livre de Philippiens.

- Identifier à qui fut écrit le livre de Philippiens.

- Enoncer le but du livre de Philippiens.

- Ecrire de mémoire le verset clé du livre de Philippiens.

- Enoncer le principe de vie et de ministère pour le livre de Philippiens.

## INTRODUCTION

AUTEUR: Paul

A QUI: L’Eglise de Philippes

BUT: Présenter un appel à l’unité chrétienne.

VERSET CLE: 2:2

PRINCIPE DE VIE ET DE MINISTERE: L’unité en Jésus apporte la joie.

PERSONNAGES PRINCIPAUX: Paul, Timothée, Epaphrodite, César

## PLAN

I. Introduction: 1:1-26

A. Salutations: 1:1-2

1. De Paul et Timothée: 1:1

2. Aux: Saints en Christ Jésus, évêques, et diacres à Philip: 1:1

3. Grâce et paix: 1:2

B. Prière pour les philippiens: 1:3-11

1. Son action de grâce pour eux: 1:3-5

a. La motivation pour l’action de grâce: 1:3

b. L’expression de l’action de l’action de grâce: 1:4

c. La cause de l’action de grâce: 1:5

2. Sa confiance en eux: 1:6-7

a. La nature de la confiance: 1:6

b. La justification de sa confiance: 1:7

3. Son grand désir (envie): 1:8

4. Sa prière pour eux: 1:9-11

a. Que votre amour augmente de plus en plus en connaissance et en pleine intelligence: 1:9

b. Pour le discernement des choses les meilleures: 1:10

c. Que vous soyez purs et irréprochables: 1:10

d. Remplis du fruit de justice: 1:11

C. Affaires personnelles: 1:12-26

1. Les évènements qui ont servi à diffuser l’Evangile: 1:12-18

a. L’emprisonnement: 1:12-14

b. La prédication: 1:15-18

c. La prière: 1:19

2. Interrogation sur le fait qu’il soit mieux de vire ou mourir: 1:19-26

a. Le contraste de la vie et la mort: 1:20-21

b. L’appel à la vie: 1:22

c. Le désir opposé pour la mort: 1:23-24

d. Assurance d’une vie plus longue: 1:25-26

II. Exhortation à l’unité: 1:27-2:18

A. Appel à l’unité dans la souffrance: 1:27-30

1. La bonne conduite: 1:27

2. Demeurez fermes dans un même esprit: 1:27

3. combattant d'une même âme pour la foi de l'Évangile: 1:27

4. En rien effrayés par les adversaires: 1:28-30

B. L’unité en Christ: 2:1-11

l. A travers une conduite convenable (bonne): 2:1-4

a. L’amour: 2:1-2

b. La fraternité: 2:1

c. La miséricorde: 2:1

d. Un même accord: 2:2

e. Une même pensée: 2:2

f. Rien ne doit être fait rien par esprit de parti ou par vaine gloire, mais dans l'humilité regarder les autres comme étant au-dessus de vousmêmes: 2:3

g. Que chacun, au lieu de considérer ses propres intérêts, considère aussi ceux des autres: 2:4

2. L’humiliation de Christ: Unifiez vos pensées à suivre Son modèle: 2:6-8

a. Aucune réputation: 2:7

b. Une forme de serviteur: 2:7

c. Semblable aux hommes: 2:7

d. S’est humilié lui-même: 2:8

e. Obéissant jusqu’à la mort de la croix: 2:8

3. L’élévation de Christ: 2:9-11

a. Souverainement élevé: 2:9

b. Un nom au dessus de tous autres noms: 2:9

c. Tout genou fléchira: 2:10

d. Toute langue confessera: 2:11

C. La croissance spirituelle apporte l’unité: 2:12-18

1. Travaillez à votre salut avec crainte: C’est Dieu qui produit en vous le vouloir et le faire: 2:12-13

2. Faites toutes choses sans murmures: Afin que vous soyez irréprochables: 2:14-15

3. Portez en avant la Parole de vie: Afin que je puisse me réjouir: 2:16-18

III. Les projets de Paul: 2:19-30

A. Ses projets pour Timothée: 2:19-23

1. Le projet: 2:19

2. Le motif du projet: 2:19

3. Les raisons pour avoir choisi Timothée: 2:20-21

4. La relation de Timothée et Paul: 2:22

5. La période du voyage de Timothée: 2:23

B. Les projets de Paul pour lui-même: 2:24

C. Les projets pour Épaphrodite: 2:25-30

1. Enoncé du projet: 2:25

2. Témoignage de Épaphrodite: 2:25

3. La raison de l’envoi d’Épaphrodite: 2:26-27

4. L’accueil à lui réserver: 2:28-30

IV. Avertissements: 3:1-4:1

A. Contre les docteurs du Judaïsme: 3:1-16

1. La joie du Seigneur comme une défense contre eux: 3:1

2. Exhortation à être vigilants envers eux: 3:2

3. Identification des vrais Israélites: 3:3

4. Les expériences de Paul par rapport à ce sujet: 3:4-11

a. Ses motifs de fierté par rapport à la loi: 3:4-6

(1) Circoncis: 3:5

(2) De la race d’Israël: 3:5

(3) De la tribu de Benjamin: 3:5

(4) Un Pharisien: 3:5

(5) Zélé (persécutait l’Eglise): 3:6

(6) Irréprochable à l’égard de la justice de la loi: 3:6

b. Son changement de valeurs: 3:7-11

(1) La nature du changement: 3:7

(2) Les raisons du changement: 3:8

(3) Les motifs pour le changement: 3:8-11

5. La perfection comme une défense contre le légalisme: 3:12-16

a. Attitude envers la perfections perfection: 3:12

b. Efforts pour atteindre le but: 13-14

c. Exhortation à la perfection: 3:15-16

B. Contre les faux docteurs: 3:17-21

1. Leur caractère: 3:18

2. Leur sort: 3:19

3. La réponse des croyants: 3:20-21

V. Exhortations: 4:1-9

A. Unité entre Évodie et Syntyche: 4:1-3

B. Unité dans la joie: 4:4

C. Unité dans la modération: 4:5

D. Unité dans la prière: 4:6

E. Unité dans la paix: 4:7

F. Unité dans la pensée: Le cours correcte (bon) de la pensée: 4:8

1. Vraie.

2. Honnête.

3. Juste.

4. Pure.

5. Aimable.

6. Qui mérite l’approbation.

7. Des choses vertueuses.

8. Des choses dignes de louange.

G. Unité entre la connaissance et les actions: 4:9

VI. Remerciements pour leur don: 4:10-20

A. Le secret du contentement (de la joie): 4:10-13

1. Ses remerciements pour leur don: 4:10

2. Sa non dépendance des besoins matériels: 4:11

3. Explication de son secret: 4:11-12

4. Se source de force: 4:13

B. Le secret de la provision: 4:14-20

1. Son appréciation du don: 4:14

2. Son rappel de leur action passée: 4:15-16

3. Son attitude à l’égard de leur don: 4:17

4. Sa réception du don: 4:18

5. Le secret de la provision: 4:19-20

VII. Bénédiction 4:21-23

A. Salue les saints en Christ Jésus: 4:21

B. Les frères qui sont avec Paul envoient des salutations: 4:21

C. Tous les saints, et particulièrement ceux de la maison de César envoient des salutations: 2:22

D. La grâce soit avec vous: 2:23

## AUTOTEST

1. Qui fut l’auteur du livre de Philippiens?

_____________________________________________________________

2. Enoncez le but du livre de Philippiens.

_____________________________________________________________

_____________________________________________________________

_____________________________________________________________

3. A qui fut écrit le livre de Philippiens?

_____________________________________________________________

_____________________________________________________________

4. Enoncez le principe de vie et de ministère du livre de Philippiens.

_____________________________________________________________

_____________________________________________________________

_____________________________________________________________

5. Ecrivez de mémoire le verset clé de Philippiens.

_____________________________________________________________

_____________________________________________________________

## POUR DAVANTAGE D’ETUDE

1. Etudiez les mots clés "Réjouissez-vous" et "joie". Ils apparaissent au total 18 fois dans ce livre.

2. Voici une autre manière d’étudier Philippiens:

## Chapitre Verset clé Thème

1 21 La vie du croyant 2 5 La pensée du croyant 3 10 Le but du croyant 4 13 La force du croyant

3. L’Eglise de Philippes fut fondée comme le résultat d’une vision que Paul a eue. Lisez cela dans Actes 16:8-10.

4. Philippiens décrit l’un des deux genres de paix mentionnés dans la Bible. La paix avec Dieu expérimentée par tous les croyants est mentionnée dans Romains 5:1. La paix de Dieu disponible pour tous les croyants est mentionnée dans Philippiens 4:7.

5. Dieu a merveilleusement œuvré dans la vie de trois individus dans l’Eglise de Philippes:

- Un devin Grec: Actes 16:16-18

- Une femme d’affaires: Actes 16:13-15

- Un geôlier Romain: Actes 16:19-20

6. Notez les objectifs de Paul au chapitre 3:

- Afin de gagner Christ: 8

- Afin de connaître Christ: 10

- Afin de parvenir à la résurrection d’entre les morts: 11

- Pour tâcher de le saisir (Jésus-Christ): 12

7. Enumérez les qualifications mondaines de Paul: 3:8-12

8. Lisez Philippiens 1:12-21. Enumérez les différentes manières dont l’Evangile a progressé.

9. Enumérez les vertus mentionnées dans Philippiens 4:8-9.

## Notes

(Les réponses aux autotests sont fournies à la conclusion du dernier chapitre de ce manuel.)$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('78fc4fee-7aa6-5d2c-8174-6131c3aff328:15', '78fc4fee-7aa6-5d2c-8174-6131c3aff328', 15, $bl$CHAPITRE ONZE — COLOSSIENS$bl$, $bl$## OBJECTIFS:

Au terme de ce chapitre, vous serez à mesure de:

- Nommer l’auteur du livre de Colossiens.

- Identifier à qui fut écrit le livre de Colossiens.

- Enoncer le but du livre de Colossiens.

- Ecrire de mémoire le verset clé du livre de Colossiens.

- Enoncer le principe de vie et de ministère pour le livre de Colossiens.

## INTRODUCTION

AUTEUR: Paul

A QUI: Les croyants à Colosse qui devaient partager la lettre avec ceux de Laodicée.

BUT: Traiter des questions doctrinales dans l’Eglise.

VERSETS CLES: 3:1-3

PRINCIPE DE VIE ET DE MINISTERE: Christ est tout et est en tous.

PERSONNAGES PRINCIPAUX: Paul, Tychique, Anesemus, Aristarchus, Marc, Justus, Epaphras, Luc, Demas, Nymphas, Archippus

## PLAN

I. Introduction: 1:1-14

A. Salutations: 1:1-2

1. De: Paul et Timothée: 1:1

2. A: Les saints et frères en Christ à Colosse: 1:2

3. Grâce et paix de la part de Dieu et de Jésus: 1:2

B. Actions de grâce: 1:3-8

C. La prière de Paul pour les chrétiens à Colosse: 1:9-14

1. Continuelle: 1:9

2. Demandant qu’ils soient remplis de la connaissance de sa volonté, en toute sagesse et intelligence spirituelle: 1:9

3. Afin qu’ils puissent marcher d’une manière digne du Seigneur: 1:10

4. Afin qu’ils portent des fruits en toutes sortes de bonnes oeuvres: 1:10

5. Afin qu’ils puissent croître dans la connaissance de Dieu: 1:10

6. Afin qu’ils soient fortifiés à tous égards par sa puissance glorieuse pour être toujours avec joie, patients et persévérants: 1:11

7. Afin que la grâce soit rendue à Dieu le Père: 1:12-13

a. Pour nous avoir rendus capables d’avoir part à l’héritage des saints dans la lumière: 1:12

b. Pour nous avoir délivrés de la puissance des ténèbres: 1:13

c. Pour nous avoir transportés dans le Royaume de Son Fils: 1:13

II. La personne et l’œuvre de Jésus: 1:15-23

A. Seigneur de la création: 1:15-17

1. Par rapport à ses origines: 1:15-16

2. Par rapport à sa continuité: 1:17

B. Seigneur de l’Eglise: 1:18-19

1. La tête du corps: 1:18

2. Le commencement: 1:18

3. Le premier-né d’entre les morts: 1:18

4. Il doit avoir la prééminence en toutes choses: 1:18

5. En Lui, toute plénitude habite: 1:19

C. Réconciliateur: 1:20-23

1. Il a fait la paix par le sang de Sa croix: 1:20

2. Il a réconcilié toutes choses avec Lui-même, tant sur la terre que dans les cieux: 1:20

3. Ceux qui étaient étrangers par leurs mauvaises œuvres, Il les a réconciliés: 1:21

4. Par Sa mort, nous pouvons être présentés (paraître): 1:22

a. Saints.

b. Irréprochables.

c. Irrépréhensibles, devant Lui.

5. Nous devons demeurer dans la foi: 1:23

a. Fondés: 1:23

b. Inébranlables: 1:23

c. Sans nous détourner de l’espérance de l’Evangile qui fut: 1:23

(l) Entendu (par nous).

(2) Prêché à toute créature.

(3) Dont Paul a été fait ministre.

III. Paul: Ministre de la Réconciliation de Dieu: 1:24-2:7

A. Ses souffrances: 1:24

1. Physiques.

2. Avec un but spirituel.

B. Ministre du mystère de Christ: 1:25-29

1. Les circonstances de son ministère: 1:25

2. Le message de son ministère: 1:26-27

a. Le mystère de Dieu: 1:26-27

b. Jésus Lui-même: 1:27

3. Les méthodes de son ministère: 1:28

a. Prêcher.

b. Avertir.

c. Enseigner.

4. Le but de son ministère: Présenter tout homme devenu parfait en Christ Jésus: l:28

5. La puissance derrière son ministère: Combattant avec Sa force, qui agit puissamment: 1:29

C. Vœu d’unité et de stabilité en Christ: 2:1-7

1. Son combat pour les croyants: 2:1

a. A Colosse.

b. A Laodicée.

c. Pour ceux qu’il n’a pas vu.

2. Les personnes pour qui il combat : Dieu le Père et Christ: 2:2

3. Le but du combat: 2:2-7

a. Afin que leurs cœurs soient remplis de consolation: 2:2

b. Afin qu’ils soient unis dans l’amour: 2:2

c. Enrichis d'une pleine intelligence pour connaître le mystère de Dieu: 2:2

d. Afin qu’ils comprennent les trésors de la sagesse et de la science cachée en Christ Jésus: 2:3

e. Pour les prévenir contre le fait de se laisser tromper par des discours séduisants. 2:4

f. Afin qu’ils soient fermes dans la foi: 2:5

g. Afin qu’ils marchent en Christ: 2:6

h. Afin qu’ils soient enracinés en Lui: 2:7

i. Afin qu’ils soient fondés en Lui: 2:7

j. Afin qu’ils soient établis (affermis) dans la foi à mesure qu’ils étaient instruits: 2:7

k. Afin qu’ils abondent en actions de grâce: 2:7

IV. La Seigneurie de Christ au dessus des faux enseignements: 2:8-3:4

A. Seigneur de tout pouvoir: 2:8-10

1. La philosophie: 2:8

2. La vaine tromperie: 2:8

3. La tradition des hommes: 2:8

4. Les rudiments du monde, et non Christ: 2:8

a. En Lui habite toute la plénitude de la divinité: 2:9

b. Vous avez tout pleinement en Lui: 2:10

c. Il est le chef de toute domination et de tout pouvoir spirituel: 2:10

B. La nouvelle vie: 2:11-14

1. La circoncision du cœur: 2:11

2. Ensevelis avec Lui par le baptême: 2:12

3. Ressuscités avec Lui par la foi: 2:12

4. Ramenés ensemble à la vie avec Lui: 2:13

5. Toutes les offenses pardonnées: 2:13

6. Eliminant les ordonnances qui nous condamnaient: 2:14

C. Conquérant des dominations et des pouvoirs spirituels: 2:15

1. Il les a dépouillées: 2:15

2. Il les a livrées publiquement en spectacle: 2:15

3. Triomphant d’elles: 2:15

D. Les pratiques qui dénient la Seigneurie de Christ: 2:16-3:4

1. Les rituels: 2:16-17

a. Le manger: 2:16

b. Le boire: 2:16

c. Les fêtes 2:16

d. La nouvelle lune: 2:16

e. Les sabbats: 2:16

2. Le culte des anges: Une personne qui pratique cela: 2:18-19

a. S’abandonne à des choses qu’il n’a pas vu: 2:18

b. Est enflée d'un vain orgueil par ses pensées charnelles: 2:18

c. Ne s’attache pas à Christ qui est la Tête: 2:19

(1) Duquel le corps trouve sa nourriture.

(2) Par qui nous sommes soudés dans l’amour.

(3) Par qui nous croissons avec l’accroissement de Dieu.

3. Etre soumis aux rudiments du monde: 2:20-23

a. Nous ne devons pas y être soumis (forcés): 2:20

b. Ce qu’ils concernent: 2:21

c. Les ordonnances et doctrines des hommes: 2:22

d. Ils sont une apparence: 2:23

(1) De sagesse dans le culte volontaire.

(2) D’humilité.

(3) De mépris du corps.

(4) Sont sans aucun mérite et contribuent à la satisfaction de la chair.

4. Les affections mondaines, temporelles: 3:1-4

a. Cherchez les choses d’en haut: 3:1

b. Affectionnez-vous aux choses d'en haut, et non à celles qui sont sur la terre: 3:2

c. Cela est possible à cause de votre union avec le Christ Jésus: 3:3

(1) Passé: Vous avez été élevés avec Christ: 3:3

(2) Présent: Votre vie est cachée avec Christ en Dieu: 3:3

(3) Futur: Quand Christ, votre vie, paraîtra, alors vous paraîtrez aussi avec lui dans la gloire: 3:4

V. La Seigneurie de Christ et la vie chrétienne: 3:5-4:6

A. Nous avons la responsabilité de mortifier nos désirs charnels: 3:5

B. La colère de Dieu vient sur ceux qui désobéissent et marchent selon ces désirs: 3:6

C. Dans le passé, nous avons marchés dans ces voies pécheresses, mais maintenant nous devons nous en écarter (nous en débarrasser): 3:7-8

D. L’ancienne vie dont il faut se dépouiller: 3:5-9

1. L’impudicité: 3:5

2. L’impureté: 3:5

3. Les passions: 3:5

4. Les mauvais désirs: 3:5

5. La cupidité qui est une idolâtrie: 3:5-7

6. La colère: 3:8

7. L’animosité: 3:8

8. La méchanceté: 3:8

9. La calomnie: 3:8

10. Les paroles déshonnêtes qui pourraient sortir de votre bouche: 3:8

11. Les mensonges: 3:9

E. La nouvelle vie à revêtir: 3:10-17

1. L’homme nouveau: 3:10

a. Qui est renouvelé dans la connaissance, selon l’image de celui qui l’a créé: 3:10

b. En qui il n’y a aucune division: 3:11

2. Des entrailles de miséricorde: 3:12

3. La bonté: 3:12

4. L’humilité: 3:12

5. La douceur: 3:12

6. La patience: 3:12

7. Se supporter: 3:13

8. Le pardon: 3:13

9. La charité: 3:14

10. La paix de Dieu: 3:15

11. L’unité dans le corps: 3:15

12. La reconnaissance: 3:15

13. La Parole de Christ habitant en vous avec toute sa richesse: 3:16

a. En toute sagesse.

b. Vous instruisant.

c. Vous exhortant les uns les autres par des psaumes, des hymnes, et des cantiques spirituels.

14. Les bonnes œuvres: 3:17

a. A la fois la parole et les œuvres.

b. Doivent être faites au nom de Jésus.

c. En rendant grâce à Dieu.

F. Situations (lieux) spéciales: 3:18-4:6

1. La maisons: 3:18-21

a. Les femmes: 3:18

b. Les maris: 3:19

c. Les enfants: 3:20

d. Les pères: 3:21

2. Les rapports de travail: 3:22; 4:1

a. Obéissez à vos maîtres: 3:22

b. Servez comme vous servez Christ: 3:22

c. Les maîtres doivent donner à leurs serviteurs ce qui est juste et équitable: 4:1

3. Directives générales: 3:23-25

a. Faites tout de bon coeur, comme pour le Seigneur et non pour des hommes: 3:23

b. Sachez que vous servez le Seigneur et que de Lui vous recevrez votre récompense: 3:24

c. Comprenez que ceux qui agissent injustement recevront de Dieu selon leur injustice: 3:25

VI. Instructions finales: 4:2-6

A. Le devoir de la prière: 4:2-4

1. La responsabilité de persévérer dans la prière: 4:2

2. Y veillez avec des actions de grâce: 4:2

3. Prier pour des portes ouvertes pour ceux qui diffusent l’Evangile: 4:3-4

B. Le devoir du témoignage: 4:5-6

1. La bonne conduite dans la sagesse: 4:5

2. Le bon usage du temps: 4:5

3. Le bon discours: 4:6

a. Avec grâce.

b. Assaisonné de sel.

c. Avec la connaissance de comment répondre à tout homme.

VII. Fermeture: 4:7-18

A. Salutations personnelles: 4:7-17

1. Le porteur de la lettre: 4:7-9

a. Tychique: 4:7-8

b. Onésime: 4:9

2. Salutations de ses compagnons: 4:10-14

3. Salutations aux frères de Laodicée et ordre que l’épître y soit lue également: 4:15-16

4. Un message spécial à Archippe: 4:17

B. Salutation: 4:18

1. De la main de Paul.

2. Demande de se souvenir de ses liens.

3. Que la grâce soit avec vous.

## AUTOTEST

1. Qui fut l’auteur du livre de Colossiens?

_____________________________________________________________

2. Enoncez le but du livre de Colossiens.

_____________________________________________________________

_____________________________________________________________

_____________________________________________________________

3. A qui fut écrit le livre de Colossiens?

_____________________________________________________________

_____________________________________________________________

4. Enoncez le principe de vie et de ministère du livre de Colossiens.

_____________________________________________________________

_____________________________________________________________

_____________________________________________________________

5. Ecrivez de mémoire le verset clé de Colossiens.

_____________________________________________________________

_____________________________________________________________

## POUR DAVANTAGE D’ETUDE

1. Etudiez Colossiens 3:2-17. Faites une liste des choses dont les croyants devraient "se débarraser" et de celles qu’ils devraient "revêtir" dans leurs vies spirituelles.

2. Etudiez Colossiens 3:18-25. Ce passage parle à différents membres de l’Eglise. Enumérez les commandements donnés aux épouses, aux maris, aux enfants, aux pères, et aux serviteurs.

3. Le livre de Colossiens enseigne plusieurs choses au sujet de Jésus. Lisez tout le livre et énumérez chaque verset qui fait référence à Jésus et ensuite résumez ce que vous apprenez à Son sujet à partir de chaque verset.

4. Colossiens est l’une des deux épîtres du Nouveau Testament avec un commandement à l’Eglise d’échanger et de lire les lettres devant diverses assemblées locales. Comparez Colossiens 4:16 avec I Thessaloniciens 5:27.

5. Colossiens et Ephésiens sont liés. Dans Ephésiens, Paul discute du Corps du Christ, l’Eglise. Dans Colossiens, il écrit au sujet de la Tête de ce Corps, Jésus-Christ. Un total de 78 sur les 95 versets dans Colossiens sont presque identiques aux versets dans Ephésiens. Etudiez et comparez ces deux livres.

6. Lisez Colossiens 1:12-22. Il y a sept aspects importants du salut qui y sont mentionnés:

L’héritage: Cohéritiers des saints dans la lumière: 12

La délivrance: Qui nous a délivrés de la puissance des ténèbres: 13

La transportation: Et nous a transportés dans le royaume du Fils de son amour: 13 La rédemption: En qui nous avons la rédemption: 14

Le pardon: Et même la rémission des péchés: 14

La réconciliation: Et vous…Il vous a maintenant réconciliés par Sa mort dans le corps de Sa chair: 21

La transfiguration: Pour vous faire paraître devant Lui saints, irrépréhensibles et sans reproche: 22

## Notes

(Les réponses aux autotests sont fournies à la conclusion du dernier chapitre de ce manuel.)$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('78fc4fee-7aa6-5d2c-8174-6131c3aff328:16', '78fc4fee-7aa6-5d2c-8174-6131c3aff328', 16, $bl$CHAPITRE DOUZE — I ET II THESSALONICIENS$bl$, $bl$## OBJECTIFS:

Au terme de ce chapitre, vous serez à mesure de:

- Nommer l’auteur des livres de I et II Thessaloniciens.

- Identifier à qui furent écrits les livres de I et II Thessaloniciens.

- Enoncer le but des livres de I et II Thessaloniciens.

- Ecrire de mémoire le verset clé des livres de I et II Thessaloniciens.

- Enoncer le principe de vie et de ministère pour ces livres.

## I THESSALONICIENS INTRODUCTION

AUTEUR: Paul

A QUI: Les croyants à Thessalonique

BUT: Confirmer que le Seigneur revient: Ordonner et exhorter à la foi et corriger les fausses doctrines. Paul a aussi répondu aux fausses accusations contre son ministère.

VERSETS CLES: 4:16-18

PRINCIPE DE VIE ET DE MINISTERE: Le réconfort devrait se focaliser sur l’espérance glorieuse du retour de Jésus-Christ.

PERSONNAGES PRINCIPAUX: Paul, Silvain, Timothée

## PLAN

I. Introduction: 1:1

A. De: Paul, Silvain, et Timothée.

B. A: Les croyants à Thessalonique.

C. La grâce et la paix de la part de Dieu le Père et de notre Seigneur Jésus-Christ: 1:1

II. Regardant en arrière: 1:2-3:13

A. Conversion exemplaire à Christ: 1:2-10

1. La puissance de l’Evangile: 1:2-5

2. Les exemples de l’Evangiles: 1:5-6

a. Les croyants à Thessalonique ont suivi l’exemple de Paul: 1:5-6

b. Ils sont devenus des exemples pour d’autres croyants: 1:7

3. Témoins de l’Evangiles: 1:8-10

a. La foi des croyants Thessaloniciens était répandue en tout lieu: 1:8

b. Leur témoignage était un témoignage à la vérité de l’Evangile: 1:9-10

B. Evangélisation exemplaire: 2:1-20

1. Dans le motif: 2:1-6

a. Pas en vain (sans résultat): 2:1

b. Avec audace: 2:2

c. Pas dans la tromperie, l’impureté, ou la fraude: 2:3

d. Pour plaire à Dieu plutôt qu’aux hommes: 2:4

e. Sans paroles flatteuses: 2:5

f. Sans cupidité: 2:5

g. Pas pour chercher la gloire qui vient des hommes: 2:6

2. Dans la conduite: 2:7-11

a. La douceur: 2:7

b. Agir comme une infirmière avec les enfants: 2:7

c. Dans l’affection: 2:8

d. Dans le labeur et le travail: 2:9

e. Avec un comportement correct: 2:10

f. Comme un père avec ses enfants: 2:11

3. Dans le message: 2:12-13

a. Afin que vous marchiez d’une manière digne de Dieu: 2:12

b. Il était basé sur la Parole de Dieu: 2:13

4. Dans la réception: 2:13-16

a. La nature de leur réception de la Parole de Dieu: 2:13

b. Les résultats de leur réception de ka Parole de Dieu: 2:14-16

(l) Ils sont devenus les imitateurs des Eglises Judéennes: 2:14

(2) Ils sont entré dans la fraternité de souffrance pour la Parole: 2:14-16

C. Attention de suivi exemplaire des convertis: 3:1-13

1. Leur souci: 3:1-5

a. Leur motif: 3:1

b. Leur envoi de Timothée: 3:2

c. Description de la personne envoyée: 3:2

(1) Un frere.

(2) Ministre.

(3) Co-ouvrier dans l’Evangile.

d. Le but de l’envoi de Timothée: 3:2-4

(1) Pour les affermir: 3:2

(2) Pour les exhorter: 3:2

(3) Pour encourager la stabilité malgré les afflictions: 3:3-4

(4) Pour les garder du tentateur: 3:5

(5) Pour protéger leur oeuvre: 3:5

2. Le processus du suivi: 3:6-8

a. Les contenus du rapport de Timothée: 3:6

b. La réaction au rapport de Timothée: 3:7-10

(1) Réconfort et encouragement: 3:7-8

(2) Action de grace et prière: 3:9-13

III. Regardant en avant: La conduite dans la lumière du retour du Seigneur: 4:1-5:24

A. La conduite qui plait à Dieu: 4:1-2

B. La sanctification: 4:3-8

1. La base de la sanctification: C ’est la volonté de Dieu: 4:3

2. L ’application de la sanctification: 4:3-8

a. S’abstenir de l’impudicité: 4:3-5

b. S’abstenir de faire usage de fraude envers son frère: 4:6

C. Les raisons pour la bonne conduite: 4:6-8

1. Le péché suscite la vengeance de Dieu: 4:6

2. La bonne conduite est en accord avec l’appel de Dieu: 4:7

3. Le rejet de la bonne conduit, c’est le rejet de Dieu: 4:8

D. L’amour fraternel: 4:9-10

1. Eloge de leur amour: 4:9

2. Exhortation à plus d’amour: 4:10

E. Exhortation à etre travailleurs: 4:11-12

1. Mettez votre honneur à vivre tranquile: 4:11

2. Occupez-vous de vos propres affaires: 4:11

3. Travaillez de vos propres mains: 4:11

4. Conduisez-vous honnêtement envers les non croyants: 4:12

F. Instructions concernant les morts en Christ: 4:12-18

1. Le besoin d’une bonne instruction: 4:12-13

2. Le rapport des morts au Christ qui revient: 4:14-15

a. Les morts en Christ seront ramenés avec Lui: 4:14

b. Les vivants ne devanceront pas ceux qui sont morts en Christ: 4:15

3. La manière et les résultats de la venue du Christ: 4:16-17

a. La manière de Sa venue: 4:16

b. Les résultats de Sa venue: 4:16-17

(1) Les morts ressusciteront premièrement: 4:16

(2) Les vivants enlevés sur des nuées: 4:17

(3) Les croyants seront pour toujours avec le Seigneur: 4:17

4. La consolation dans ces paroles qui doit être utilisée par les croyants: 4:18

G. Vigilance en vue de la venue du Seigneur: 5:1-11

1. Incertitude dans le temps de Sa venue: 5:1-2

a. Le non besoin d’instruction à leur niveau: 5:1

b. Leur connaissance concernant la manière de Sa venue: 5:2

2. Le résultat de cette incertitude pour ceux qui ne sont pas préparés: 5:3

3. L’effet de cette incertitude sur les croyants: 5:4-11

a. Soyez préparés: 5:4

b. Marchez dans la lumière: 5:5

c. Ne dormez pas spirituellement: 5:6

d. Veillez: 5:6

e. Soyez sobres: 5:6-8

f. Revêtez la cuirasse de la foi et de l’amour: 5:8

4. L’assurance des croyants: 5:9-11

a. Destinés au salut, non à la colère: 5:9-10

b. Réconfort et edification à cause de cette espérance: 5:11

H. Les rapports de l’Eglise: 5:12-15

1. Ayez de la consideration pour ceux qui oeuvrent parmi vous et qui vous dirigent dans le Seigneur: 5:12

2. Ayez beaucoup d’affection pour eux à cause de leur oeuvre pour vous: 5:13

3. Avertissez ceux qui vivent dans le désordre: 5:14

4. Consolez ceux qui sont abattus: 5:14

5. Supportez les faibles: 5:14

6. Soyez patients envers tous: 5:14

7. Ne rendez pas le mal pour le mal: 5:15

8. Poursuivez le bien: 5:15

I. La conduite personnelle: 5:16-22

1. Soyez toujours joyeux: 5:16

2. Priez sans cesse: 5:17

3. Rendez grâce en toutes choses: 5:18

4. N’éteignez pas l’Esprit: 5:19

5. Ne méprisez pas les prophéties: 5:20

6. Examinez toutes choses: 5:21

7. Retenez ce qui est bon: 5:21

8. Abstenez-vous de toute espèce de mal: 5:22

IV. Conclusion: 5:23-28

A. Une bénédiction sur eux: 5:23-24

B. Demande de prière: 5:25

C. Salutations: 5:26

D. La charge: 5:27

E. Le vœu de la grâce du Seigneur pour eux: 5:28

## II THESSALONICIENS INTRODUCTION

AUTEUR: Paul

A QUI: L’Eglise de Thessalonique

BUT: Instruire les croyants attendant le retour du Seigneur.

VERSET CLE: 2:3

PRINCIPE DE VIE ET DE MINISTERE: Dès lors qu’il y aura une grande chute avant le jour du Seigneur, il est important d’enseigner et de vivre par la vraie doctrine.

PERSONNAGES PRINCIPAUX: Paul, Silvian, et Timothée

## PLAN

I. Introduction: 1:1-2

A. De : Paul, Silvanus, et Timothée: 1:1

B. A : L’Eglise des Thessaliniciens: 1:1

C. La grâce et la paix de la part de Dieu le Père et de notre Seigneur Jésus-Christ: 1:2

II. Réconfort dans l’espérance du retour de Christ: 1:3-12

A. Action de grâce pour leur exemple chrétien: 1:3-4

1. La raison pour l’action de grâce: 1:3

a. Leur foi fait de grands progrès: 1:3

b. Ils ont de la charité les uns à l’égard des autres: 1:3

2. L’effet de leur conduite sur ceux qui leur écrivent: 1:4

B. Réconfort dans le juste jugement de Dieu: 1:5-10

1. L’indication du juste jugement de Dieu: 1:5

2. La révélation du juste jugement de Dieu: 1:6-8

a. L’issue de Son jugement: 1:6-7

(1) Dieu envoie l’affliction sur ceux qui affligent: 1:6

(2) Ceux qui sont affligés trouveront le repos lorsque le Seigneur reviendra: 1:7

b. Le temps du jugement: Lorsque le Seigneur apparaîtra du ciel avec Ses anges: 1:7

c. Les sujets du jugement: 1:8

(1) Ceux qui ne connaissent pas Dieu.

(2) Ceux qui n’obéissent pas à l’Evangile du Seigneur Jésus.

3. Les conséquences du juste jugement de Dieu: 1:9-10

a. Le châtiment éternel des égarés: 1:9

b. La glorification des saints: 1:10

C. Prière pour les croyants: 1:11-12

1. Le contenu de la prière: 1:11

a. Que Dieu vous juge dignes de la vocation: 1:11

b. Que Dieu accomplisse Sa puissance dans tous les destins bienveillants de Sa bonté: 1:11

c. Que Dieu accomplisse l’œuvre de votre foi par sa puissance: 1:11

2. Le but de la prière: Que le nom de notre Seigneur Jésus soit glorifié en vous, et que vous soyez glorifiés en Lui: 1:12

III. Prudence par rapport au temps du retour de Chtrist: 2:1-17

A. Souci de Paul: 2:1-2

l. Son inquiétude est au sujet de l’avènement du jour du Seigneur: 2:1

2. Les attitudes à proscrire: 2:2

a. Être ébranlé dans l’esprit (le bon sens).

b. Être troubler par quelque inspiration, parole ou lettre.

c. Croire que le jour du Seigneur est déjà arrivé.

B. Les signes de la fin: 2:3-12

1. L’apostasie: 2:3

2. L’homme du péché (l’antéchrist) est révélé: 2:3-6

a. Il s’oppose et s'élève au-dessus de tout ce qu'on appelle Dieu: 2:4

b. Il s’assoira comme Dieu dans le temple: 2:4

c. Il se proclamera lui-même Dieu: 2:4

d. Il sera révélé en son temps: 2:5-6

3. Il est déjà à l’œuvre dans le monde, mais ne paraîtra pas avant que le Saint-Esprit n’ait été enlevé: 2:7-8

4. Sa destinée: 2:8

a. Le Seigneur le détruira par le souffle de Sa bouche: 2:8

b. Le Seigneur l’anéantira par l’éclat de Son avènement: 2:8

5. Les signes par lesquels reconnaître l’antéchrist: 2:9-12

a. Il apparaîtra par la puissance de Satan: 2:9

b. Il fera toutes sortes de miracles, de signes et de prodiges mensongers: 2:9

c. Il trompera avec toutes les séductions de l'iniquité ceux qui périssent parce qu'ils n'ont pas reçu l'amour de la vérité pour être sauvés: 2:10

d. Il causera un grand égarement: 2:11

e. Il conduira à la condamnation ceux qui: 2:12

(1) N’ont pas cru à la vérité.

(2) Ont pris plaisir à l’injustice.

C. Une prière pour les croyants Thessaloniciens: 2:13-17

1. Action de grâce à cause du choix de Dieu porté sur eux: 2:13-14

a. Il les a choisis pour le salut, par la sanctification de l'Esprit et par la foi en la vérité: 2:13

b. Il les a appelés par l’Évangile, pour l’obtention de la gloire du Seigneur Jésus Christ: 2:14

2. Exhortation à demeurer fermes: Retenez les instructions que vous avez reçues: 2:15

3. Une prière pour leur réconfort et leur stabilité: 2:16-17

a. Les Personnes à qui la prière est adressée: 2:16

b. Les contenus de la prière: 2:17

(1) Consolent vos coeurs.

(2) Vous affermissent en toute bonne oeuvre et en toute bonne parole.

IV. Recommandations à la lumière de l’avènement de Christ: 3:1-15

A. Recommandation de prier: 3:1-2

1. Pour la liberté de diffuser l’Evangile: 3:1

2. Pour la sécureté des messagers: 3:2

a. Contre les hommes déraisonnables.

b. Contre les hommes méchants.

c. Contre tous ceux qui n’ont pas la foi.

B. Recommandation de grandir spirituellement: 3:3-5

1. Soyez affermis dans le Seigneur: 3:3

2. Gardez-vous du mal dans le Seigneur: 3:3

3. Faites les choses recommandées: 3:4

4. Dirigez vos cœurs vers l’amour de Dieu: 3:5

5. Attendez patiemment le retour de Christ: 3:5

C. Recommandations par rapport à la conduite et aux rapports: 3:6-12

1. Eloignez-vous de tout frère qui vit dans le désordre, et non selon la Parole: 3:6

2. Suivez les bons exemples de leadership spirituel: 3:7-10

3. Chaque croyant doit être productif: 3:10-12

4. Ne vous lassez pas de faire le bien: 3:13

5. N’ayez point de communication avec ceux qui n’obéissent pas à la Parole: 3:14

6. Ne les regardez pas comme des ennemis, mais avertissez-les comme des frères: 3:15

V. Conclusion: 3:16-18

A. La supplication: 3:16

l. Que le Seigneur vous donne la paix.

2. Que le Seigneur soit avec vous tous.

B. L’authentification: Signature par la main de Paul: 1:17

C. La bénédiction: 1:18

## AUTOTEST

1. Qui fut l’auteur des livres de I et II Thessaloniciens?

_____________________________________________________________

2. Enoncez le but du livre de I Thessaloniciens.

_____________________________________________________________

_____________________________________________________________

_____________________________________________________________

3. A qui fut écrit le livre de I Thessaloniciens?

_____________________________________________________________

_____________________________________________________________

4. Enoncez le principe de vie et de ministère du livre de I Thessaloniciens.

_____________________________________________________________

_____________________________________________________________

_____________________________________________________________

5. Ecrivez de mémoire le verset clé de I Thessaloniciens.

_____________________________________________________________

_____________________________________________________________

6. Enoncez le but du livre de II Thessaloniciens.

_____________________________________________________________

_____________________________________________________________

_____________________________________________________________

7. A qui fut écrit le livre de II Thessaloniciens?

_____________________________________________________________

_____________________________________________________________

8. Enoncez le principe de vie et de ministère du livre de II Thessaloniciens.

_____________________________________________________________

_____________________________________________________________

_____________________________________________________________

9. Ecrivez de mémoire le verset clé de II Thessaloniciens.

_____________________________________________________________

_____________________________________________________________

## POUR DAVANTAGE D’ETUDE

1. Le livre de Thessaloniciens contient l’un des deux passages les plus étendus du Nouveau Testament sur l’avènement de l’antéchrist. (Voir II Thessaloniciens 2:1-12 et Révélation 13:1-8.)

2. L’Eglise de Thessalonique fut fondée par Paul au cours de son deuxième voyage missionnaire. (Voir Actes 17:1-10.)

3. Aucun autre livre dans la Bible ne prête autant d’attention au ravissement (l’enlèvement) de l’Eglise comme le fait I Thessaloniciens. Il est fait référance à l’évènement dans chacun des cinq chapitres. (Voir 1:10; 2:19; 3:13; 4:13-18; 5:1-11,23). Faites une liste récapitulative de ce que vous apprenez au sujet de l’avènement du Seigneur.

4. Notez les choses qui doivent arriver avant l’avènement final de Christ:

- Une apostasie des croyants: II Thessaloniciens 2:3

- L’homme du péché (l’antéchrist) révélé: II Thessaloniciens 2:3

- Le Saint-Esprit enlevé du monde: II Thessaloniciens 2:7

- Grand égarement (tromperie): II Thessaloniciens 2:11

5. Dans I Thessaloniciens chapitres 4 et 5, il y a plusieurs vérités au sujet de ceux "qui se sont endormis" et ceux "qui sont vivants et qui le restent". Enumerez ce que vous observez à leurs sujets.

6. Dans II Thessaloniciens, Paul vise plusieurs problèmes qui ont besoin de correction. Faites une liste de ces problèmes et notez les instructions ou recommandations relatives à chaque problème visé.

7. Dans II Thessaloniciens, Paul fait également l’éloge des Thessaloniciens ef les encourage au sujet des choses qu’ils font bien. Enumérez ces exhortations.

8. Selon II Thessaloniciens, qu’arrivera-t-il à ceux qui n’obéissent pas à l’Evangile ?

9. Des mots clés dans I Thessaloniciens : Evangile, foi, amour, espérance, Seigneur Jésus-Christ, Dieu, Saint-Esprit, affliction (tribulation, souffrance), jour du Seigneur.

10. Des mots clés dans II Thessaloniciens : Affliction, souffrance, venue de Jésus, Dieu, Esprit, gloire, homme de l’anarchie, indiscipliné, jour du Seigneur, vérité.

## Notes

(Les réponses aux autotests sont fournies à la conclusion du dernier chapitre de ce manuel.)$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('78fc4fee-7aa6-5d2c-8174-6131c3aff328:17', '78fc4fee-7aa6-5d2c-8174-6131c3aff328', 17, $bl$CHAPITRE TREIZE — I ET II TIMOTHEE$bl$, $bl$## OBJECTIFS:

Au terme de ce chapitre, vous serez à mesure de:

- Nommer l’auteur des livres de I et II Timothée.

- Identifier à qui furent écrits les livres de I et II Timothée.

- Enoncer le but des livres de I et II Timothée.

- Ecrire de mémoire le verset clé des livres de I et II Timothée.

- Enoncer le principe de vie et de ministère pour ces livres.

## I TIMOTHEE INTRODUCTION

AUTEUR: Paul

A QUI: Timothée

BUT: Paul a écrit cette lettre à un co-ouvrier nommé Timothée qui servait comme pasteur intérimaire dans l’Eglise à Ephèse. Le livre concerne certains des problèmes et des besoins qui existaient dans cette Eglise.

VERSET CLE: 4:12

PRINCIPE DE VIE ET DE MINISTERE: Nous devrions vivre une vie exemplaire de ministre auquel nous avons été appelés.

PERSONNAGES PRINCIPAUX: Paul, Timothée, Hymenaeus, Alexandre

## PLAN

I. Introduction: 1:1-3

A. De: Paul, Apôtre de jésus par ordre de Dieu et de Jésus- Christ: 1:1

B. A: Timothée, un fils dans la foi: 1:2

C. La grâce et la paix de la part de Dieu le Père et de notre Seigneur Jésus-Christ: 1:2

D. Instructions personnelles de rester à Ephèse: 1:3

## Première partie: Une charge confiée à Timothée Preservez la vraie doctrine

1:3-20

I. Préservez la pureté de l’Evangile: 1:3-11

A. La charge: 1:3-4

1. N’enseignez aucune autre autre doctrine: 1:3

2. Ne prêtez pas attention à des fables: 1:4

3. Ne prêtez pas attention à des généalogies: 1:4

B. L’objectif de la charge: La charité: 1:5

1. Venant d’un cœur pur.

2. D’une bonne conscience.

3. D’une foi sincère.

C. La raison de la charge: 1:6-11

1. Quelques uns se sont égarés dans de vains discours: 1:6

2. Ils veulent être docteurs de la loi, mais n’ont aucune compréhension: 1:6

3. Leur usage inconvenant (abusif) de la loi: 1:8-11

a. La loi est bonne si on en fait un bon usage (légitime): 1:8

b. La loi n’est pas faite pour les justes: 1:9

c. La loi est faite pour les anarchistes: 1:9-10

(l) Les rebelles: 1:9

(2) Les impies: 1:9

(3) Les pécheurs: 1:9

(4) Les irréligieux: 1:9

(5) Les profanes: 1:9

(6) Les meurtriers: 1:9

(7) Les impudiques: 1:10

(8) Les infâmes: 1:10

(9) Les voleurs d’hommes: 1:10

(10) Les menteurs: 1:10

(11) Les parjures: 1:10

(12) Tout ce qui est contraire à la saine doctrine: 1:10

4. La loi doit être en concordance avec l’Evangile: 1:11

II. Le rapport de Paul à l’Evangile: 1:12-17

A. Action de grâce pour son appel (vocation) au service de Dieu: 1:12

1. Son appel vient de Jésus: 1:12

2. Il a été fortifié par Jésus: 1:12

3. Il fut jugé fidèle: 1:12

4. Il fut établit dans le ministère: 1:12

B. La description de celui qui fut appelé: 1:13

1. Il était un blasphémateur: 1:13

2. Il était un persécuteur: 1:13

3. Il était offensif, violent: 1:13

4. Mais il a obtenu miséricorde parce qu’il agissait ainsi dans l’ignorance, dans l’incrédulité: 1:13

C. L’explication pour sa nommination: 1:13-26

1. Due à la grâce de Dieu: 1:13-14

2. Pour faire de lui un exemple pour les autres: 1:15-16

D. Louange de Paul à Dieu pour son rapport à l’Evangile: 1:17

III. Revue de la charge confiée à Timothée: 1:18-20

A. La remise de la charge: 1:18

B. Le travail de Timothée: 1:18-19

1. Combat le bon combat: 1:18

2. Garde la foi: 1:19

3. Ais une bonne conscience: 1:19-20

a. Avertissement concernant certains hommes qui ont perdu leur foi et leur conscience: 1:29

b. Hyménée et Alexandre qui ont été livrés à Satan: 1:20

## Deuxième Partie: Organisation et administration de l’Eglise

2:1-3:13

I. La prière: 2:1-8

A. Le devoir de la prière: 2:1

B. La nature de la prière: 2:1

1. La supplication.

2. Les prières.

3. Les intercessions.

4. Les actions de grâce.

C. La portée de la prière: 2:1-2

1. Pour tous les hommes: 2:1

2. Pour les rois: 2:2

3. Pour tous ceux qui détiennent l’autorité: 2:2

D. Les résultats de la prière: 2:2-3

1. Une vie paisible et tranquille, en toute piété et honnêteté: 2:2

2. L’approbation aux yeux de Dieu: 2:3

E. Le médiateur de la prière: 2:5-7

1. Jésus-Christ le Sauveur: 2:5-6

2. Par ce médiateur, Paul est ordonné comme prédicateur, apôtre, et docteur: 2:7

F. L’universalité de la prière: 2:8

1. Tous les hommes en tous lieux doivent prier: 2:8

2. Ils doivent élever des mains pures: 2:8

3. Ils doivent prier sans colère ni mauvaise pensée: 2:8

II. Les femmes dans l’Eglise: 2:9-15

A. Leur apparence: 2:9-10

1. Un habillement modest: 2:9

2. L’accent doit être mis sur l’attitude et les bonnes oeuvres plutôt que sur l’apparence: 2:9-10

B. Leur culte: 2:11-12

1. Apprendre avec une attitude humble: 2:11

2. Ne pas enseigner de leur propre autorité (Prendre sur vous-même l’autorité, c’est "usurper". Nous devons tous enseigner avec l’autorité de Dieu, non la nôtre): 2:12

C. Leur salut: Bien que la femme fut premièrement trompée, ce fut par une femme (la maternité) que le Messie vint au monde: 2:13-15

III. Les qualifications des évêques: 3:1-7

A. Sans reproche (irréprochable): 3:2

B. Mari d’une seule femme: 3:2

C. Sobre: 3:2

D. Modéré (raisonnable): 3:2

E. D’une bonne conduite, respectable: 3:2

F. Hospitalier: 3:2

G. Capable d’enseigner: 3:2

H. Pas adonné au vin: 3:3

I. Pas violent: 3:3

J. Patient: 3:3

K. Pacifique (non bagarreur): 3:3

L. Désintéressé: 3:3

M. Pas avide d’argent: 3:3

N. Doit bien diriger sa propre maison: 3:4-5

O. Pas un novice (un nouveau converti): 3:6

P. Doit recevoir un bon témoignage de ceux du dehors (les non croyants): 3:7

IV. Les qualifications des diacres: 3:8-13

A. Honnêtes: 3:8

B. Eloignés de la duplicité: 3:8

C. Eloignés des excès de vin: 3:8

D. Pas cupides: 3:8

E. Préservant la vraie doctrine avec une conscience pure: 3:9

F. Pas des novices (des nouveaux convertis): 3:10

G. Eprouvés (testés) et trouvés irréprochable: 3:10

H. S’ils sont mariés, qu’ils soient mari d’une femme pieuse: (Les femmes sont venues à être connues comme des diaconnesses.) Elles doivent être: 3:11

1. Honnêtes.

2. Non méchantes.

3. Sobres.

4. Fidèles en toutes choses

I. Le mari d’une seule femme: 3:12

J. Il doit bien diriger sa propre maison: 3:12

V. La raison de Paul d’écrire : Le bon comportement dans l’Eglise:

3:14-16

## Troisième Partie: Le ministre et sa conduite

4:1-6:21

I. Le ministre et les fausses doctrines: 4:1-5

A. Quelques uns abandonneront la foi dans les derniers temps: 4:1

B. Leurs erreurs: 4:1-5

1. S’attacher à des esprits séducteurs: 4:1

2. S’attacher à des doctrines de démons: 4:1

3. Disant des mensonges dans l’hypocrisie: 4:2

4. Portant la marque de la flétrissure dans leur propre conscience: 4:2

5. Proscrivant de se marier: 4:3

6. Commandant de s’abstenir de la viande: 4:3-5

II. Instructions diverses pour être un bon ministre: 4:6-16

A. Instruit les frères de la bonne doctrine: 4:6

B. Refuse les fables: 4:6

C. Exerce-toi à la piété: 4:7-8

D. Accepte les paroles fidèles: 4:9

E. Travaille et souffre pour Dieu: 4:10

F. Recommande et enseigne la vraie (bonne) doctrine: 4:11

G. Ne laisse pas ta jeunesse être méprisée, mais être un exemple de croyants: 4:12

1. En parole.

2. En conduite.

3. En charité.

4. En esprit.

5. En foi.

6. En pureté.

H. Applique-toi à: 4:13

1. La lecture.

2. L’exhortation.

3. L’enseignement.

I. Ne néglige pas le don qui est en toi: 4:14

J. Médite et donne-toi tout entier à ces choses: 4:15

K. Veille sur toi-même et sur ton enseignement: 4:16

1. Persévère dans la vraie doctrine.

2. Tu te sauveras toi-même.

3. Tu sauveras ceux qui t’écoutent.

III. Le ministre et sa conduite envers différents groupes dans l’Eglise:

5:1-6:10

A. Les vieillards et les jeunes: 5:1-2

1. Traite un vieillard comme un père: 5:1

2. Traite les jeunes comme des frères: 5:1

3. Traite les femmes âgées comme des mères: 5:2

4. Traite les jeunes femmes comme des soeurs, en toute pureté: 5:2

B. Les veuves: 5:3-16

1. Honore les veuves qui sont véritablement veuves: 5:3

2. Responsibilités des parents (enfants et petits enfants) des veuves: 5:4

3. Definition de "celle qui est véritablement veuve": 5:5-6

a. Malheureuse: 5:5

b. Met son espérance en Dieu: 5:5

c. Persévère dans les supplications et la prière: 5:5

d. Ne vit pas dans les plaisirs mondains: 5:6

4. Suite des responsibilités des parents (enfants et petits enfants) des veuves: 5:7-8

5. Qualifications pour les "veuves véritables": 5:9-13

a. Un nombre choisi qui consacrent leurs vies à Dieu: 5:9

b. Agées d’au moins soixante ans: 5:9

c. Femme d’un seul homme: 5:9

d. Recommandable par de bonnes oeuvres: 5:10

(l) Ayant élevé ses enfants.

(2) Exercé l’hospitalité.

(3) Lavé les pieds des saints.

(4) Secouru les affligés.

(5) Pratiqué toute espèce de bonne oeuvre.

6. Celles qui ne sont pas qualifiées: les jeunes veuves: 5:11-15

a. Elles se marieront à nouveau: 5:11

b. Cela briserait leur vœu d’être consacrées au service de Dieu: 5:12

c. Elles s’engageraient dans une conduite inconvenante: 5:13

(l) L’oisiveté.

(2) L’errance de maison en maison.

(3) Causeuses.

(4) Intrigantes.

(5) Disant ce qu’il ne faut pas dire.

7. Instructions aux jeunes veuves qui ne sont pas dans ce groupe vieilles veuves consacrées: 5:14-17

a. Mariez-vous: 5:14

b. Ayez des enfants: 5:14

c. Dirigez la maison: 5:14

d. Vivez au dessus de tout reproche: 5:14

e. Avertissement que quelques unes se sont détournées pour suivre Satan: 5:15

C. Les anciens: 5:17-25

1. Honorez ceux qui dirigent bien: 5:17

2. Pourvoyez aux besoins de ceux qui travaillent en plein temps dans cette position: 5:17-18

3. Ceux qui ne dirigent pas bien (qui pèchent): 5:19-20

a. L’accusation doit se faire sur la déposition de plus d’un témoin: 5:19

b. Ils doivent être réprimandés devant l’assemblée: 5:20

D. Divers: 5:21-25

1. Ne fais rien par faveur: 5:21

2. N’impose les mains à personne avec précvipitation: 5:22

3. Ne participe pas aus péchés des autres: 5:22

4. Garde-toi pure: 5:22-23

5. Reconnais que le jugement appartient à Dieu: 5:24-25

a. Certains péchés sont jugés maintenant, certains autres plus tard: 5:24

b. Certaines bonnes œuvres sont manifestes maintenant, certaines autres le sont plus tard: 5:25

E. Les serviteurs: 6:1-8

1. Honorez vos maîtres: 6:1

2. Ne profitez pas des maîtres qui sont croyants (ne les méprisez pas): 6:2

F. Tous les hommes:

1. S’ils enseignent des doctrines contraires à la vraie doctrine de Jésus-Christ, ils sont : 6:3:

a. Enflés d’orgueil: 6:4.

b. Ne savent rien: 6:4

c. Discutent sur des questions oiseuses et des disputes de mots, d’où naissent: 6:4-5

(1) L’envie: 6:4

(2) Les querelles: 6:4

(3) Les calomnies: 6:4

(4) Les mauvais soupçons: 6:4

(5) Les vaines discussions d'hommes corrompus d'entendement, privés de la vérité, et croyant que la piété est une source de gain: 6:5

2. Eloignez-vous de ce type d’hommes: 6:5

3. La piété avec le contentement une une grande source de gain: 6:6-7

a. Nous sommes venus au monde sans rien apporter: 6:7

b. Nous ne pouvons rien emporter du monde: 6:7

c. Nous devrions être contents d’avoir nos besoins élémentaires satisfaits: 6:8

G. Les riches: 6:9-19

1. Les problèmes des riches: 6:9

a. Ils tombent dans la tentation.

b. Ils tombent dans les pièges.

c. Ils s’engagent dans des désirs insensés et pernicieux.

d. Ils plongent dans la ruine et la perdition.

2. Le mauvais motif des riches: 6:10

a. L’amour de l’argent.

b. L’avidité (convoitise) qui aboutit à l’égarement loin de la foi et à bien des tourments.

3. Réponses du ministre à l’attention des riches: 6:11-19

a. Fuyez ces choses: 6:11

b. Recherchez: 6:11

(l) La justice.

(2) La piété.

(3) La foi.

(4) L’amour.

(5) La patience.

(6) La douceur.

c. Combattez le bon combat de la foi: 6:12

d. Saisissez la vie éternelle: 6:12

(l) A laquelle vous avez été appelés.

(2) Pour laquelle tu as fait une belle confession en présence d'un grand nombre de témoins.

e. Gardez ce commandement: 6:13-16

(l) Sans tache: 6:14

(2) Irréprochables: 6:14

(3) Jusqu’à l’apparition de notre Seigneur Jésus-Christ: 6:14-16

f. Recommande aux riches de ce monde: 6:17-19

(l) De ne pas être orgueilleux: 6:17

(2) De ne pas mettre leur espérance dans les richesses incertaines, mais de la mettre en Dieu: 6:17

(3) de faire le bien: 6:18

(4) D’être riches en bonnes oeuvres: 6:18

(5) D’avoir de la libéralité: 6:18

(6) D’avoir de la générosité: 6:18

(7) De poser un fondement solide, éternel: 6:19

(8) De saisir la vie éternelle: 6:19

IV. Conclusion: 6:20-21

A. Garde soigneusement ce qui t’a été confié: 6:20

B. Evite les dicours vains et profanes: 6:20

C. Evite les disputes de la fausse "science" dont font profession quelques-uns: 6:21

D. La grâce soit avec vous: 6:21

## II TIMOTHEE INTRODUCTION

AUTEUR: Paul

A QUI: Timothée

BUT: Paul a écrit ce livre quand il était en prison pour inviter Timothée à assumer la responsabilité du ministère qu’il lui transmettait en raison de sa mort prochaine.

VERSET CLE: 2:2

PRINCIPE DE VIE ET DE MINISTERE: Le modèle divin pour la multiplication du message de l’Evangile est : "chacun enseigne une personne qui soit capable d’atteindre une autre personne".

PERSONNAGES PRINCIPAUX: Paul, Timothée, Phygellus, Hermogénes, Onesiphore, Hymenaeus, Philetus, Demas, Tite, Luc, Marc, Tychique, Alexandre, Prisca, Aquilas, Erastus, Trophimus, Eubulus, Pudens, Linus, Claudia, Jannes, Jambres, Moïse.

## PLAN

I. Introduction: 1:1-2

A. De: Paul: 1:1

1. Un apôtre.

2. Selon la promesse de la vie qui est en Jésus.

B. A: Timothée: 1:2

1. Un fils dans la foi.

2. La grâce, la miséricorde et la paix te soient données de la part de Dieu le Père et de Jésus Christ notre Seigneur!

II. Action de grâce: 1:3-5

A. Gratitude à Dieu: 1:3

B. Les raisons de sa gratitude: 1:3-5

1. Son souvenir de Timothée: 1:3

2. Son désir de voir Timothée: 1:4

3. Son souvenir de la foi sincère de Timothée: 1:5

III. Exhortation à la fidélité dans le ministère: 1:6-2:13

A. Utilise tes dons spirituels: 1:6

B. Ais une attitude courageuse: 1:7-8

1. Ne sois pas apeuré: 1:7

2. Ais un esprit de force, d’amour et de sagesse: 1:7

3. N’ais point honte de ton témoignage: 1:8

4. Souffre avec moi pour l’Evangile en comptant sur la force de Dieu: 1:8

C. Reconnais que ta vocation (appel): 1:9-12

1. Vient de Dieu: 1:9

2. Par le salut, non par les oeuvres: 1:9

3. Pour accomplir le dessein de Dieu: 1:9

4. Par la grâce de Dieu: 1:9

5. Fondée sur Jésus-Christ: 1:10-11

6. Apportera la souffrance: 1:12

7. Basée sur des valeurs éternelles: 1:12

IV. Exhortation à la vraie doctrine: 1:13-2:26

A. Retiens-la: 1:13-14

B. La raison de l’exhortation: 1:15-18

1. L’abandon de la vraie doctrine par ceux qui sont en Asie: Phygelle et Hermogène: 1:15

2. La miséricorde de Dieu sur Onésiphore: 1:16-18

C. La mission d’enseigner la sainte doctrine à d’autres: 2:1-2

1. A des hommes fidèles: 2:2

2. Qui seront capables d’enseigner à d’autres: 2:2

D. La garde de la sainte doctrine comme un soldat: 2:3-4

1. Supporte les difficultés: 2:3

2. Ne t’embarrasse pas des affaires de cette vie: 2:4

3. Plais à celui qui t’a choisi pour être un soldat: 2:4

E. Combat pour la sainte doctrine comme un athlète: 2:5

F. Laboure pour la sainte doctrine comme un cultivateur: 2:6

G. Le devoir par rapport à la sainte doctrine: 2:7

H. La souffrance pour la sainte doctrine: 2:8-13

1. Basée sur l’exemple de Jésus: 2:8

2. La souffrance n’arrête pas la sainte doctrine: 2:9

3. Si nous sommes morts avec Lui, nous vivrons avec Lui: 2:10

4. Si nous persévérons, nous règnerons: 2:12

5. Si nous le renions, Il nous renira: 2:12

6. Si nous sommes infidèles, alors il demeure infidèle: 2:13

I. Ne luttes pas pour des choses non importantes: 2:14

J. Etudiez la sainte doctrine afin de: 2:15

1. Être approuvés par Dieu.

2. Ne pas être confus (honteux).

3. Dispenser droitement la Parole de vérité.

K. Evitez les discours vains et prophanes: 2:16-18

1. Ils avancent à plus d’impiété: 2:16

2. Hyménée et Philète en sont des exemples: 2:17-18

1. Etablissez-vous sur le vrai fondement: 2:19

1. En Christ.

2. Dans la justice.

M. Soyez des vases d’honneurs: 2:20-21

N. Fuyez les passions de la jeunesse: 2:22

O. Poursuivez: 2:22

1. La justice.

2. La foi.

3. La charité.

4. La paix.

5. Les gens pieux.

P. Evitez les discussions foles et inutiles: 2:23-26

1. Elles font naître des querelles: 2:23

2. Le serviteur de Dieu ne doit pas avoir des querelles, mais doit: 2:24-26

a. Être condescendant avec tous les hommes: 2:24

b. Capable d’enseigner: 2:24.

c. Patient: 2:24

d. Instruisant avec douceur à la repentance: 2:25-26

V. Exhortation pour les derniers temps: 3:1-4:8

A. Annonce des temps périlleux à venir: 3:1

B. Description des hommes mauvais des derniers jours: 3:2-7

1. Egoïstes: 3:2

2. Avides: 3:2

3. Vantards: 3:2

4. Orgueilleux: 3:2

5. Blasphémateurs: 3:2

6. Désobéissants aux parents: 3:2

7. Ingrats: 3:2

8. Irréligieux: 3:2

9. Insensibles: 3:3

10. Déloyaux: 3:3

11. Calomniateurs: 3:3

12. Intempérants: 3:3

13. Cruels: 3:3

14. Ennemis des gens de bien: 3:3

15. Traîtres: 3:4

16. Emportés: 3:4

17. Enflés d’orgueil: 3:4

18. Aimant le plaisir plus que Dieu: 3:4

19. Ayant l'apparence de la piété, mais reniant ce qui en fait la force: 3:5

20. S'introduisent dans les maisons, et captivent des femmes d'un esprit faible et borné: 3:6

21. Chargés de péchés,: 3:6

22. Agités par des passions de toute espèce: 3:6

23. Apprenant toujours et ne pouvant jamais arriver à la connaissance de la vérité: 3:7

C. Jannès et Jambrès en sont des exemple: 3:8

1. Se s’opposèrent à Moïse.

2 Se s’opposèrent à la vérité.

3. Hommes d’entendements corrompus.

4. Réprouvés en ce qui concerne la foi.

D. La limitation de tels hommes de mal: 3:9

1. Ils ne feront pas de plus grand progrès.

2. Leur folie sera manifeste pour tous.

E. La persécution dans les derniers jours: 3:10-12

1. Paul comme un exemple de personne qui supporté la persécution: 3:10-11

a. Son enseignement, sa manière de vivre (conduite), ses résolutions, sa foi, sa patience, sa charité, sa constance, ses persécutions, ses souffrances: 3:10

b. Dieu l’a délivré des persécutions à Antioche, Icone, et Lystre: 3:11

2. Tous ceux qui vivent dans la piété connaîtrons la persécution: 3:12

F. Les condition en détérioration des derniers jours: 3:13

1. Les homme méchants et imposteurs avanceront toujours plus dans le mal: 3:13

2. Ils égareront les autres: 3:13

3. Ils s’égareront eux-mêmes: 3:14

G. La réponse du ministre aux conditions des derniers jours: 3:14-4:5

1. Demeurez dans la sainte doctrine: 3:14-15

2. Soyez affermis dans les Ecritures: 3:15-17

a. Elles peuvent vous rendre sages au salut par la foi en Jésus Christ: 3:15

b. Elles furent données par inspiration de Dieu: 3:16

c. Elles sont profitables: 3:16

(l) Pour enseigner.

(2) Pour faire des reproches.

(3) Pour corriger.

(4) Pour instruire dans la justice.

d. La Parole aboutit à la perfection: 3:17

e. La Parole aboutit à l’équipement pour les bonnes œuvres: 3:17

H. Supporte la charge sacrée: 4:1

I. Prêche la Parole: 4:2

J. Insiste en toute occasion, favorable ou non: 4:2

K. Reprends, censure, exhorte, avec toute douceur et en instruisant: 4:2-4

1. Cela est nécessaire parce que le temps viendra ou les hommes ne supporteront pas la saine doctrine: 4:3

2. Ils voudront des docteurs qui leur enseignent ce qu’ils veulent entendre: 4:3

3. Ils se détourneront de la vérité: 4:4

4. Ils se tourneront vers les fables: 4:4

L. Veillez en toutes choses: 4:5

M. Supportez la souffrance: 4:5

N. Faites l’oeuvre d’un évangéliste: 4:5

O. Remplissez bien votre ministère: 4:5

VI. Conclusion: 4:6-22

A. Témoignage de Paul: 4:6-8

1. Il est prêt et fait face à la mort: 4:6

2. Il a combattu le bon combat: 4:7

3. Il achevé la course (le plan pour sa vie): 4:7

4. Il a gardé la foi: 4:7

5. Il y a une récompense qui lui est réservée: 4:8

6. Il y a une récompense réservée à tous ceux qui suivent son exemple: 4:8

B. Une demande pour la venue de Timothée: 4:9-13

1. La demande de venir: 4:9

2. La raison: 4:10-12

3. Instructions pour les choses à apporter: 4:13

VII. Les épreuves de Paul: 4:14-18

A. Le mal fait par Alexandre: 4:14-15

B. Paul devait d’abord rester seul: 4:16

C. Mais Dieu demeurra avec lui pendant toute l’épreuve: 4:17

D. Dieu restera avec lui dans les épreuves futures: 4:18

VIII. Conclusion: 4:19-22

A. Salutations à Prisca, Aquila, et la maison de Onésiphore: 4:19

B. Nouvelles par rapport aux compagnons de Paul: 4:20

C. Un dernier appel à Timothée de venir: 4:21

D. Salutations spéciales: 4:21

E. Bénédiction: 4:22

## AUTOTEST

1. Qui fut l’auteur des livres de I et II Timothée?

_____________________________________________________________

2. Enoncez le but du livre de I Timothée.

_____________________________________________________________

_____________________________________________________________

_____________________________________________________________

3. A qui fut écrit le livre de I Timothée?

_____________________________________________________________

_____________________________________________________________

4. Enoncez le principe de vie et de ministère du livre de I Timothée.

_____________________________________________________________

_____________________________________________________________

_____________________________________________________________

5. Ecrivez de mémoire le verset clé de I Timothée.

_____________________________________________________________

_____________________________________________________________

6. Enoncez le but du livre de II Timothée.

_____________________________________________________________

_____________________________________________________________

_____________________________________________________________

7. A qui fut écrit le livre de II Timothée?

_____________________________________________________________

_____________________________________________________________

8. Enoncez le principe de vie et de ministère du livre de II Timothée.

_____________________________________________________________

_____________________________________________________________

_____________________________________________________________

9. Ecrivez de mémoire le verset clé de II Timothée.

_____________________________________________________________

_____________________________________________________________

## POUR DAVANTAGE D’ETUDE

1. Etudiez l’usage du mot "charge" dans I et II Timothée. Quelles sont les choses que Paul a chargées Timothée de faire ?

2. Etudiez le mot "foi" utilisé dans ces deux livres. Que dit Paul par rapport à la foi ?

3. Ces livres contiennent beaucoup de choses au sujet du ministère d’enseignement. Etudiez tout ce que Paul a écrit par rapport aux docteurs, à l’enseignement, et à la responsabilité d’enseigner.

4. Etudiez le mot "piété" dans I et II Timothée. Résumez ce qui est enseigné par rapport à la piété.

5. Les croyants sont comparés à différentes choses dans le livre de II Timothée : un soldat (2:3), un athlète (2:5), un cultivateur (2:6), un étudiant (2:15), un vase (2:21), et un serviteur (2:24).

6. Lisez le résumé et l’évaluation que Paul fait de son propre ministère: II Timothée 4:6-8

7. Etudiez les qualifications pour les anciens et les diacres données dans I Timothée 3:1-13.

8. Etudiez la vie de Timothée. En plus des informations sur Timothée dans les livres de I et II Timothée, étudez les passages suivants :

- Actes 13:5; 14:19-20; 16:1-3; 17:14; 19:22; 20:4

- I Corinthiens 4:17; 9:20; 16:10

- II Corinthiens 1:1,19

- I Thessaloniciens 3:2,6

- Philippiens 1:1; 2:19-23

- Colossiens 1:1

- Philémon 1:1

- Hébreux 13:23

## Notes

(Les réponses aux autotests sont fournies à la conclusion du dernier chapitre de ce manuel.)$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('78fc4fee-7aa6-5d2c-8174-6131c3aff328:18', '78fc4fee-7aa6-5d2c-8174-6131c3aff328', 18, $bl$CHAPITRE QUATORZE — TITE$bl$, $bl$## OBJECTIFS:

Au terme de ce chapitre, vous serez à mesure de:

- Nommer l’auteur du livre de Tite.

- Identifier à qui fut écrit le livre de Tite.

- Enoncer le but du livre de Tite.

- Ecrire de mémoire le verset clé du livre de Tite.

- Enoncer le principe de vie et de ministère pour ce livre.

## INTRODUCTION

AUTEUR: Paul

A QUI: Tite, un Grec converti et compagnon d’œuvre de Paul.

BUT: Corriger les problèmes et établir un ordre correct dans les Eglises locales sur l’île de Crête.

VERSET CLE: 1:5

PRINCIPE DE VIE ET DE MINISTERE: Fonder une bonne œuvre n’est pas suffisant. Cette œuvre doit être établie et organisée selon les principes de la Parole de Dieu.

PERSONNAGES PRINCIPAUX: Paul et Tite. D’autres personnes mentionnées sont Artemas, Tychique, Zenas, et Apollos.

## PLAN

I. Introduction: 1:1-4

A. De Paul: 1:1-3

1. Serviteur de Dieu: 1:1

2. Apôtre de Jésus-Christ: 1:1-2

3. Ministre désigné: 1:3

B. A Tite: 1:4

II. But: "Je t’ai laissé en Crète pour": 1:5

A. Mettre les choses en ordre.

B. Etablir la structure de l’Eglise sous la direction de Paul.

III. Les leaders dans l’Eglise: 1:6-16

A. Leurs qualifications: 1:6-9:

1. Irréprochable: 1:6-7

2. Mari d’une seule femme: 1:6

3. Au contrôle de sa maison avec des enfants fidèles, obéissants: 1:6

4. Un bon dispensateur: 1:7

5. Pas colérique: 1:7

6. Pas adonné au vin: 1:7

7. Pas Arrogant: 1:7

8. Pas violent: 1:7

9. Pas porté à un gain déshonnête (de l’argent gagné par des moyens ou méthodes déshonêtes): 1:7

10. Hospitalier: 1:8

11. Ami des gens de bien: 1:8

12. Sobre: 1:8

13. Juste: 1:8

14. Saint: 1:8

15. Tempéré: 1:8

16. Attaché à la vraie doctrine: 1:9

17. Homme de la Parole: 1:9

B. La nécessité pour leurs qualifications: 1:9-16

1. Afin d'être capable de réfuter les contradicteurs par la sainte doctrine: 1:9,13

2. Description des croyants contradicteurs: 1:10-16

a. Rebelles: 1:10

b. Vains discoureurs: 1:10

c. Trompeurs: 1:10

d. boulversent des familles entières: 1:11

e. Enseignent pour de l’argent: 1:11

f. Menteurs: 1:12

g. Méchantes bêtes: 1:12

h. Ventres paresseux: 1:12

i. Pas solide doctrinallement: 1:13

j. Prêtent attention aux commandement des hommes qui détournent de la vérité: 1:14

k. Souillés dans leur intelligence et leur conscience: 1:15

l. Incrédules: 1:15

m. Font profession de connaître Dieu, mais Le renient par leurs oeuvres: 1:16

n. Abominables: 1:16

o. Désobéissants: 1:16

p. Incapables d'aucune bonne oeuvre: 1:16

IV. Différentes dans l’Eglise: 2:1-3:2 Ceci est l’enseignement qui devrait leur être donné (2:1,15)

A. Les vieillards doivent être: 2:2

1. Sobres.

2. Honnêtes.

3. Tempérés.

4. Sains dans la foi.

5. Charitables.

6. Patients.

B. Les femmes âgées doivent être: 2:3-4

1. "Pareilles": Elles doivent avoir les même qualités que à celles énumérées pour les vieillards: 2:3

2. Un comportement saint: 2:3

3. Pas de fausses accusatrices: 2:3

4. Pas adonnées au vin: 2:3

5. Instructrices de bonnes choses: 2:3

6. Instructrices des jeunes femmes: 2:4

C. Les jeunes femmes doivent: 2:4-8

1. Être sobres: 2:4

2. Aimer leurs maris: 2:4

3. Aimer lers enfants: 2:4

4. Discrêtes: 2:5

5. Chastes: 2:5

6. Gardiennes dévouées de la maison: 2:5

7. Bonnes: 2:5

8. Soumises à leurs maris, afin que la parole de Dieu ne soit pas blasphémée: 2:5

D. Les jeunes gens: 2:6

1. "Pareils": Ils doivent dévélopper des qualités similaires à celles des jenes femmes: 2:6

2. Pondérés: 2:6

E. Toutes les classes de croyants: 2:7-8

1. Un modèle de bonnes oeuvres: 2:7

2. Un enseignement pur: 2:7

3. Honnête: 2:7

4. Sincère: 2:7

5. Une parole saine, qui ne peut être condamnée: 2:8

6. Irréprochale: 2:8

F. Ceux qui servent des maîtres: 2:9-10

1. Obéissants: 2:9

2. Plaire à leurs maîtres: 2:9

3. Ne les contredisant pas: 2:9

4. Ne dérobant rien: 2:10

5. Montrant une parfaite fidélité: 2:10

6. Example de la sainte doctrine: 2:10

G. Tous les croyants: 2:11-3:2

1. Rejetez l’impiété et les convoitises mondaines: 2:12

2. Vivez de manière sobre: 2:12

3. Vivez dans la justice: 2:12

4. Vivez dans la piété: 2:12

5. Attendez l’avènement du Seigneur Jésus: 2:13

6. Vivez une vie de rachetés: 2:14

7. Vivez une vie sainte: 2:14

8. Alignez-vous avec le peuple de Dieu: 2:14

9. Ayez du zèle pour les bonnes oeuvres: 2:14

10. Soumis aux autorités: 3:1

11. Prêts à toute bonne oeuvre: 3:1

12. Ne médisez personne: 3:2

13. Pacifiques: 3:2

14. Modérés: 3:2

15. Doux: 3:2

V. Instructions additionnelles pour l’ordre dans l’Eglise: 3:3-11

A. Traitez les membres sur la base de comment Dieu vous traite: 3:3-7

1. Autrefois vous étiez: 3:3

a. Insensés.

b. Désobéissants.

c. Egarés.

d. Asservis à toute espèce de convoitises et de voluptés.

e. Vivant dans la méchanceté et dans l'envie.

f. Dignes d'être haïs.

g. Vous haïssant les uns les autres.

2. Mais Dieu vous a aimé malgré cela et: 3:4-7

a. Vous avez été sauvés par Sa miséricorde: 3:5

b. Vous avez été purifiés: 3:5

c. Vous avez été regénérés: 3:5

d. Vous avez été renouvélés du Saint-Esprit: 3:5-6

e. Vous avez été justifiés par Sa grâce: 3:7

f. Vous avez été rendus héritiers de la vie éternelle: 3:7

B. Maintenez les œuvres bonnes, profitables, et nécessaires qui produisent des fruits: 3:8,14

C. Evitez ces choses parce qu’elles sont vaines et sans profit: 3:9

1. Les discussions foles.

2. Les généalogies.

3. Les querelles.

4. Les disputes relatives à la loi.

D. Après le premier et le second avertissement d’un hérétique: 3:10-11

1. Rejète-le: 3:10

2. Sache qu’il est perverti: 3:11

3. Reconnais son péché: 3:11

4. Sache qu’il se condamne lui-même: 3:11

VI. Conclusion: Instructions et salutations personnelles: 3:12-15

## AUTOTEST

1. Qui fut l’auteur du livre de Tite?

_____________________________________________________________

2. Enoncez le but du livre de Tite.

_____________________________________________________________

_____________________________________________________________

_____________________________________________________________

3. A qui fut écrit le livre de Tite?

_____________________________________________________________

_____________________________________________________________

4. Enoncez le principe de vie et de ministère du livre de Tite.

_____________________________________________________________

_____________________________________________________________

_____________________________________________________________

5. Ecrivez de mémoire le verset clé de Tite.

_____________________________________________________________

_____________________________________________________________

## POUR DAVANTAGE D’ETUDE

1. Le sujet des bonnes œuvres intervient fréquemment dans le livre de Tite. Lisez les versets suivants. Enregistrez dans un tableau ce qui est enseigné à propos du croyant et les bonnes œuvres:

## Versets Résumé

2:7

2:14

3:1

3:4

3:5

3:8

3:14

2. Etudiez les qualifications pour le leadership de l’Eglise qui sont données dans le livre de Tite.

3. Notez les trois temps de salut dans Tite 2:11-13:

- Passé: Source de salut.

- Présent: Nous enseigne.

- Futur: Attendant la bienheureuse espérance.

4. Pour les origines géographiques de la Crète, voir I Samuel 30:14, Ezéchiel 25:16, Actes 2:11 et 27:17.

5. Notez la relation entre I et II Timothée et Tite :

I Timothée: Protège l’Evangile.

II Timothée: Proclame l’Evangile.

Tite: Pratique l’Evangile.

## Notes

(Les réponses aux autotests sont fournies à la conclusion du dernier chapitre de ce manuel.)$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('78fc4fee-7aa6-5d2c-8174-6131c3aff328:19', '78fc4fee-7aa6-5d2c-8174-6131c3aff328', 19, $bl$CHAPITRE QUINZE — PHILEMON$bl$, $bl$## OBJECTIFS:

Au terme de ce chapitre, vous serez à mesure de:

- Nommer l’auteur du livre de Philémon.

- Identifier à qui fut écrit le livre de Philémon.

- Enoncer le but du livre de Philémon.

- Ecrire de mémoire le verset clé du livre de Philémon.

- Enoncer le principe de vie et de ministère pour ce livre.

## INTRODUCTION

AUTEUR: Paul

A QUI: Philémon, un chrétien qui vivait à Colosse.

BUT: Intercéder pour Onésimus, l’esclave fugitif de Philémon qui était devenu croyant. Le livre sert aussi comme un exemple pratique des principes chrétiens appliqués aux rapports sociaux. Il illustre également le principe du pardon, et le ministère d’intercession.

VERSET CLE: 1:10

PRINCIPE DE VIE ET DE MINISTERE: Les principes chrétiens doivent être appliqués aux rapports sociaux.

PERSONNAGES PRINCIPAUX: Paul, Onésime, Philémon. Il y a aussi des petits personnages mentionnés que sont Apphia, Archippe, Epaphras, Marc, Demas, Luc, Aristarchus

## PLAN

I. Introduction: 1:1-7

A. Salutations de grâce et de paix: 1:1-3

1. De Paul et Timothée: 1:1

B. A: 1:1-2

l. Philémon: 1:1

2. Apphia: 1:2

3. Archippe: 1:2

4. L’Eglise dans la maison de Philémon: 1:2

C. Action de grâce pour: 1:4-7

1. L’amour: 1:5

2. La foi: 1:5

3. La communication de la foi: 1:6

4. La tranquilité des saints: 1:7

II. La demande: 1:8-21

A. L’intérêt personnel de Paul dans Onésime: 1:8-14

1. Il était un serviteur peut rentable: 1:11

2. Il est maintenant un serviteur utile (rentable): 1:11,13

B. Plaidoyer de Paul pour Onésime: 1:15-18

1. Pardonne-lui à cause de toi: 1:15

2. Pardonne-lui à cause de lui: 1:16

3. Pardonne-lui à cause de moi: 1:17-18

C. La base de sa demande: 1:19-20

D. Confiance en une réponse: 1:21

III. Conclusion: 1:22-25

A. Visite proposée de Paul: 1:22

B. Salutations: 1:23-25

## AUTOTEST

1. Qui fut l’auteur du livre de Philémon?

_____________________________________________________________

2. Enoncez le but du livre de Philémon.

_____________________________________________________________

_____________________________________________________________

_____________________________________________________________

3. A qui fut écrit le livre de Philémon?

_____________________________________________________________

_____________________________________________________________

4. Enoncez le principe de vie et de ministère du livre de Philémon.

_____________________________________________________________

_____________________________________________________________

_____________________________________________________________

5. Ecrivez de mémoire le verset clé de Philémon.

_____________________________________________________________

_____________________________________________________________

## POUR DAVANTAGE D’ETUDE

1. Plusieurs choses au sujet de l’homme Philémon sont révélées dans ce petit livre. Etudiez le résumé suivant:

- Philémon était un ami:

A Paul à Rome: 1:2 Aux Chrétiens à Colosse: 1:5,7

- Il était un homme fortuné dans la mesure où il avait des serviteurs (1:15-16) et des chambres supplémentaires pour les invités (l:22).

- Il devait à Paul sa vie: 1:19

- Il avait une Eglise dans sa maison: 1:2

- Il était un compagnon d’œuvre de Paul: 1:1

- Il avait des qualités chrétiennes positives démontrées par :

Son amour: 1:5 Sa foi: 1:5 La communication de sa foi: 1:6 La consolation des saints: 1:7 L’obéissance: 1:21 La ferveur dans la prière: 1:22

- Il a apparemment visité ceux qui étaient en prison, comme Paul lui a demandé de saluer Epaphras, compagnon de captivité de Paul, enchaîné dans sa ville: 1:23

2. Plusieurs choses sont apprises au sujet de Paul:

- Il fut prisonnier: 1:1

- Il était un homme de prière: 1:4

- Il avait la joie au milieu des circonstances mauvaises: 1:7

- Il ne tirait pas parti (avantage) d’une relation bien qu’il aurait pu le faire:

1:8-9, 13-14,19

- Il se reproduisait spirituellement même en prison: 1:10

- Il n’était pas égoïste: 1:13-14

- Il était un homme de charité: 1:18-19

- Il était un homme de foi: 1:22

- Il était un homme qui chérissait ses relations : Onésimus, Philémon, et d’autres personnes qu’il a saluées dans le chapitre.

3. Faites une liste des choses que vous apprenez au sujet d’Onésimus à partir de ce chapitre.

## Notes

(Les réponses aux autotests sont fournies à la conclusion du dernier chapitre de ce manuel.)$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('78fc4fee-7aa6-5d2c-8174-6131c3aff328:20', '78fc4fee-7aa6-5d2c-8174-6131c3aff328', 20, $bl$CHAPITRE SEIZE — HEBREUX$bl$, $bl$## OBJECTIFS:

Au terme de ce chapitre, vous serez à mesure de:

- Nommer l’auteur du livre de Hébreux.

- Identifier à qui fut écrit le livre de Hébreux.

- Enoncer le but du livre de Hébreux.

- Ecrire de mémoire le verset clé du livre de Hébreux.

- Enoncer le principe de vie et de ministère pour ce livre.

## INTRODUCTION

AUTEUR: Paul

A QUI: Les croyants Juifs (Hébreux)

BUT: Présenter Jésus-Christ comme supérieur à tous.

VERSET CLE: 8:6

PRINCIPE DE VIE ET DE MINISTERE: Jésus est le médiateur d’une meilleure alliance établie sur de meilleures promesses.

PERSONNAGES PRINCIPAUX: Paul, Abraham, Moïse, Aaron, Melchisédech. Voir aussi la liste de noms dans Hébreux chapitre 11.

## PLAN

I. L’interprète supérieur: Jésus est supérieur aux prophètes: 1:1-4

A. La révélation de Dieu aux pères par les prophètes: 1:1

1. A des périodes variées.

2. De diverses manières.

B. La révélation de Dieu par Son Fils: 1:2-4

1. Dieu maintenant a parlé par Christ: 1:2

2. L’autorité universelle a été donnée au Fils: 1:2

3. L’œuvre rédemptrice de Christ est accomplie: 1:3-4

II. Un médiateur supérieur: 1:3-2:18

A. Jésus est supérieur aux anges: 1:3-4

1. Par héritage.

2. Par le nom.

B. La supériorité de Christ sur les anges est évidente dans l’Ancien Testament: 1:5-14

1. Les anges: 1:5-7

2. Le Fils, Jésus-Christ: 1:8-12

3. Les anges: 1:13-14

C. (Premier) Passage d’avertissement: 2:1-4

1. Exhortation: 2:1

2. Exemple de l’Ancien Testament: 2:2

3. L’obligation présente au vue de cet avertissement: 2:3-4

D. La supériorité de Christ sur les anges n’est pas contredite par Sa nature humaine: 2:5-8

1. Les anges: 2:5

2. Le Fils: 2:6-8

E. La supériorité de Christ sur les anges n’est pas contredite par Sa souffrance: 2:9-18

1. La souffrance était nécessaire pour achever son identification à l’humanité: 2:9-13

2. La souffrance jusqu’à la mort était nécessaire pour détruire le diable: 2:14

3. La souffrance était nécessaire pour délivrer les hommes croyants: 2:15-16

4. La souffrance était nécessaire pour qualifier Jésus comme un souverain sacrificateur miséricordieux: 2:17-18

III. Un fondateur supérieur: Christ est supérieur à Moïse: 3:1-4:13

A. Christ et Moïse: Une comparaison: 3:1-6

1. Christ et Moïse furent tous deux fidèles à Dieu: 3:1-2

2. Christ est le bâtisseur de la maison. Moïse faisait partie de la maison: 3:3-4

3. Christ est le Fils sur la maison. Moïse était seulement un serviteur dans la maison: 3:5-6

B. (Deuxième) Passage d’avertissement: 3:7-4:13

1. Exhortation: 3:7-8

2. L’expérience d’Isräel dans le désert: 3:8-11

a. L’attitude d’Israël: 3:8-9

b. La réponse de Dieu: 3:10-11

3. Avertissement contre l’incrédulité: 3:12-19

a. L’avertissement: 3:12

b. La réponse du croyant au vue de l’avertissement: 3:13

c. La motivation de la réponse: 3:14

d. L’exemple d’Israël: 3:15-19

4. Avertissement à ne pas manquer le repos de Dieu: 4:1-13

a. L’avertissement: 4:1-2

b. Repos: 4:3-5

c. Troubles: 4:6-8

d. Le repos de Dieu: 4:9-11

e. La confirmation de l’avertissement par la Parole de Dieu et la connaissance: 4:12-13

IV. Un sacerdoce supérieur: Jésus est supérieur à Aaron: 4:14-7:28

A. Jésus est le Grand Souverain Sacrificateur: 4:14-16

B. Le sacerdoce d’Aaron: 5:1-4

C. Le sacerdoce de Jésus: 5:5-10

D. (Troisième) Passage d’avertissement: 5:11-6:20

1. Réprimande pour l’immaturité spirituelle: 5:11-14

2. Encouragement toward spiritual maturity: 6:1-3

a. Progresser au-delà des principes fondamentaux: 6:1-2

(1) Renoncer aux œuvres mortes: 6:1

(2) La foi en Dieu: 6:1

(3) La doctrine des baptêmes: 6:2

(4) L’imposition des mains: 6:2

(5) La résurrection des morts: 6:2

(6) Le jugement éternel: 6:2

b. Tendez à la perfection: 6:1,3

3. Avertissement contre les conséquences de l’apostasie: 6:4-8

a. Explication de l’apostasie: 6:4-6

b. Les conséquences de l’apostasie: 6:4,6

c. Les raisons des conséquences: 6:6

d. Une illustration à partir de la nature: 6:7-8

4. Rappel de la certitude des promesses de Dieu: 6:9-20

a. La persuasion: 6:9

b. La fidélité à Dieu: 6:10

c. La réponse des croyants: 6:11-12

d. Un exemple de la certitude des promesses de Dieu: 6:13-20

(l) Abraham: 6:13-15

(2) Le serment: 6:16-17

(3) Assurance de la fidélité de Dieu à Sa parole: 6:18-20

E. Le sacerdoce de Melchisédek: 7:1-28

1. Description générale: 7:1-3

2. Melchisédek et Abraham: 7:4-10

3. Le sacerdoce Lévitique: 7:11-13

4. Le nouveau sacerdoce: 7:14-17

5. Le sacerdoce sous la loi: 7:18-21

6. Le sacerdoce sous la nouvelle alliance: 7:22-27

7. Résumé de l’enseignement: 7:28

V. Un ministère supérieur: Les deux alliances: 8:1-10:18

A. Introduction: 8:1-6

1. Résumé de l’enseignement précédent: 8:1-2

2. Ministère du grand prêtre (souverain sacrificateur): 8:3-5

3. Un ministère plus excellent: 8:6

B. Les deux alliances: 8:7-13

1. La première (ancienne) alliance: 8:7-8

2. La seconde (nouvelle) alliance: 8:8-12

a. Le faiseur: 8:8

b. L’alliance: 8:9-12

3. Contraste entre la nouvelle et l’ancienne alliance: 8:13

C. Opération de la première alliance: 9:1-10

1. Le tabernacle: 9:1-5

2. Le ministère du souverain sacrificateur: 9:6-10

D. Operation de la nouvelle alliance: 9:11-10:18

1. Description générale: 9:11-12

a. Le tabernacle: 9:11

b. Le ministère du souverain sacrificateur: 9:11-28

(l) Dans l’expiation des péchés: 9:12-22

(2) Dans les Cieux: 9:23-28

2. Contrastes entre l’ancienne et la nouvelle alliance: 10:1-18

VI. Des ressources suppérieures pour la foi: Exhortation pratique:

10:19-13:17

A. Utiliser le nouvel accès à Dieu: 10:19-31

1. Approchons-nous dans la foi: 10:19-22

a. Avec hardiesse: 10:19

b. Par la route nouvelle et vivante: 10:20

c. Par le Souverain Sacrificateur (Jésus): 10:20-21

d. Avec un cœur sincère: 10:22

e. Dans la plénitude de la plénitude de la foi: 10:22

f. Avec nos cœurs purifiés d’une mauvaise conscience: 10:22

g. Avec nos corps lavée d’une eau pure: 10:22

2. Retenons fermement la profession de la foi: 10:23

3. Encourageons-nous les uns les autres dans la foi: 10:24-25

a. Excitons-nous à la charité et aux bonnes oeuvres: 10:24

b. N'abandonnons pas notre assemblée: 10:25

c. Exhortons-nous réciproquement: 10:25

B. (Quatrième) Passage d’avertissement: 10:26-31

1. L’avertissement: 10:26-27

2. L’exemple de l’Ancien Testament: 10:28

3. La situation actuelle: 10:29-31

C. Souvenez-vous des expériences passées: 10:32-34

D. N’abandonnez-pas votre assurance: 10:35

E. Soyez patients: 10:36-37

F. Vivez par la foi: 10:38-11:40

1. Le commandement de vivre par la foi: 10:38-39

2. La définition de la foi: 11:1

3. La fonction de la foi: 11:2-3

4. Exemples de foi: 11:4-38

a. Abel: 11:4

b. Enoch: 11:5-6

c. Noé: 11:7

d. Abraham et Sara: 11:8-19

e. Isaac: 11:20

f. Jacob: 11:21

g. Joseph: 11:22

h. Moïse: 11:23-29

i. Josué (Jéricho): 11:30

j. Rahab: 11:31

k. Autres exemples de foi: 11:32-38

5. Les destinataires de la promesse de foi en Jésus- Christ: 11:39-40

G. Supportez la souffrance et le châtiment: 12:1-29

1. Exemples de souffrance: 12:1-3

a. Une multitude de ceux qui nous ont devancé: (témoins): 12:1

b. Jésus: 12:2-3

2. L’explication de la souffrance: 12:4-11

a. Résistance accrue contre le péché: 12:4

b. Dieu aime ceux qu’il châtie et les traite comme des fils: 12:5-7

c. Seuls ceux qui ne sont pas des fils ne sont pas châtiés: 12:8

d. La comparaison à l’exemple des pères sur la terre: 12:9-10

e. Les résultats du châtiment: 12:11

(1) Dans l’immédiat, le châtiment n’est pas plaisant.

(2) Plus tard il aboutit au fruit paisible de justice.

3. La réponse du croyant à la souffrance: 12:12-17

a. Fortifiez donc vos mains languissantes et vos genoux affaiblis: 12:12

b. Suivez avec vos pieds des voies droites: 12:13

c. Que ceux qui souffrent soient guéris: 12:14

d. Recherchez la paix avec tous les hommes: 12:14

e. Recherchez la paix avec tous: 12:14

f. Veillez à ce que nul ne se prive de la grâce de Dieu: 12:15

g. Veillez à ce qu'aucune racine d'amertume ne produise du trouble, et vous souillent: 12:15

h. Veillez à ce qu’il n’y ait ni impudique, ni profane: 12:16-17

H. (Cinquième) Passage d’avertissement: 12:18-29

1. La position d’Israël au Mt. Sinaï: 12:18-21

2. La position du croyant à la montagne de Sion: 12:22-24

3. La réponse conséquente des croyants: 12:25-29

I. Une exhrtation à assumer les responsabilités chrétienne: 13:1-17

1. Les devoirs sociaux: 13:1-6

a. Les rapports: Persévérez dans l'amour fraternel: 13:1

b. L’hospitalité: 3:2

c. Souvenez-vous des prisonniers et de ceux qui souffrent: 13:3

d. Le mariage: Il est honorable, mais Dieu jugera les impudiques et les adultères: 13:4

e. Les conversations: Ne parlez pas avec convoitise (avidité): 13:5

f. Les possessions: Contentezvous de ce que vous avez: 13:5

g. Rappelez-vous que Dieu est toujours avec vous pour vous secourir: 13:5-6

2. Les devoirs religieux: 13:7-17

a. Souvenez-vous de vos dirigeants: 13:7

b. Rappelez-vous que Jésus ne change jamais: 13:8

c. Ne vous laissez pas entraîner par des doctrines diverses et étrangères: 13:9

d. Ne vous laissez pas emmêler dans les doctrines légalistiques: 13:9-12

e. Portez le repproche de l’Evangile: 13:13

f. Cherchez la ville qui est à venir: 13:14

g. Offrez continuellement le sacrifice de la louange: 13:15

h. Pratiquez le bien et la libéralité: 13:16

i. Obéissez à vos dirigeants et ayez pour eux de la déférence: 13:17

VII. Instructions personnelles: 13:18-25

A. Une demande de prière: 13:18-19

1. Pour une bonne conscience: 13:18

2. La volonté de vivre honnêtement: 13:18

3. Pour être libéré tôt: 13:19

B. Une prière pour les lecteurs: 13:20-21

l. Celui à qui est adressée la prière: 13:20

2. La demande: 13:21

C. Une exhortation à tenir compte des épîtres: 13:22

D. La visite proposée de Timothée: 13:23

E. Salutations finales: 13:24

l. A: Ceux qui vous dirigent et tous les saints.

2. De: Ceux d’Italie.

F. Bénédiction: 13:25

## AUTOTEST

1. Qui fut l’auteur du livre de Hébreux?

_____________________________________________________________

2. Enoncez le but du livre de Hébreux.

_____________________________________________________________

_____________________________________________________________

_____________________________________________________________

3. A qui fut écrit le livre de Hébreux?

_____________________________________________________________

_____________________________________________________________

4. Enoncez le principe de vie et de ministère du livre de Hébreux.

_____________________________________________________________

_____________________________________________________________

_____________________________________________________________

5. Ecrivez de mémoire le verset clé de Hébreux.

_____________________________________________________________

_____________________________________________________________

## POUR DAVANTAGE D’ETUDE

1. Le livre de Hébreux est parfois appelé le cinquième Evangile. Matthieu, Marc, Luc et Jean se focalisent sur l’œuvre de Jésus pendant Son ministère terrestre, Sa mort et Sa résurrection. Hébreux décrit Son œuvre présente dans les Cieux.

2. Des mots clés à étudier dans Hébreux: Mieux, parfait, éternel, toujours, participants, Cieux, prêtre, Grand Prêtre.

3. Hébreux fournit l’enregistrement le plus étendu des conversations entre le Père et le Fils, Jésus-Christ. (Voir 1:5-13; 2:12-13; 10:5-9.)

4. Hébreux chapitres 7-10 explique le but du tabernacle de l’Ancien Testament.

5. Hébreux chapitre 11 est le plus grand chapitre sur la foi qui existe dans la Bible.

6. Lisez Hébreux 4:12. Ceci est l’une des plus belles descriptions de la Parole de Dieu contenues dans la Bible.

7. Etudiez les versets suivants qui prouvent la supériorité du Messie (Jésus) aux anges : Psaumes 2:7; 104:4; 45:7-8; 102:26-28; 110:1; II Samuel 7:14; Deutéronome 32:43

8. Etudiez Hébreux 4:14-7:28. Contrastez les sacerdoces de Jésus et d’Aaron.

9. Etudiez les deux alliances décrites dans Hébreux 8:1-10:18. Faites une liste des contrastes entre l’ancienne alliance et la nouvelle alliance.

10. Il y a cinq passages d’avertissement inclus dans le plan utilisé dans ce chapitre. Etudiez ces sections d’avertissement. Enumérez le sujet et le contenu de chacun.

11. Etudiez le contraste entre la position d’Israël au Mt Sinaï et la position du croyant à la montagne de Sion: Hébreux 12:18-29

## Notes

(Les réponses aux autotests sont fournies à la conclusion du dernier chapitre de ce manuel.)$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('78fc4fee-7aa6-5d2c-8174-6131c3aff328:21', '78fc4fee-7aa6-5d2c-8174-6131c3aff328', 21, $bl$CHAPITRE DIX-SEPT — JACQUES$bl$, $bl$## OBJECTIFS:

Au terme de ce chapitre, vous serez à mesure de:

- Nommer l’auteur du livre de Jacques.

- Identifier à qui fut écrit le livre de Jacques.

- Enoncer le but du livre de Jacques.

- Ecrire de mémoire le verset clé du livre de Jacques.

- Enoncer le principe de vie et de ministère pour le livre de Jacques.

## INTRODUCTION

AUTEUR: Jacques

A QUI: Les croyants parmi les douze tribus d’Israël.

BUT: Réconforter les croyants qui subissent des épreuve à cause de leur foi.

VERSET CLE: 2:26

PRINCIPE DE VIE ET DE MINISTERE: La foi est le fondement des oeuvres.

PERSONNAGES PRINCIPAUX: Jacques, Abraham, Isaac, Rahab, Job, Elie

## PLAN

I. Introduction: 1:1

A. De: Jacques, serviteur de Dieu et du Seigneur Jésus-Christ: 1:1

B. A: Les douze tribus dispersées à l’étrenger: 1:1

II. La foi dans la souffrance: 1:1-18

A. Réponse à la souffrance: La joie: 1:2

B. Les avantages de la souffrance: 1:3-4

1. La patience: 1:3

2. La perfection: 1:4

3. L’accomplissement (état complet): 1:4

C. La bonne réponse à la souffrance: 1:5

1. La sagesse venant de Dieu: 1:5

a. La source de la sagesse: Dieu.

b. La disponibilité de la sagesse: A travers la prière avec foi.

c. Le besoin de la foi: Par tous les hommes.

2. La foi stable: 1:6-7

a. Celui qui doute est semblable au flot de la mer: 1:6

b. Un tel homme ne recevra rien de Dieu: 1:7

3. La constance (ne pas être indécis): 1:8

4. La bon réponse qu’on soit élevé ou rabaissé: 1:9-11

a. Le frère de condition humble doit se réjouir de son élevation: 1:9

b. Le frère de haute condition doit se réjouir de son humiliation (le fait d’être rabaissé): 1:10

c. De tels niveaux de vie sont temporaires. Elles sont comme l’herbe et les fleurs qui se dressent, mais se flétrissent lorsque le soleil se lève: 1:10-11

D. La bénédiction de la souffrance: 1:12

1. Si nous supportons patiemment la tentation et les épreuves, nous recevrons la couronne de vie, que le Seigneur a promise à ceux qui l'aiment.

E. La source de la tentation: 1:13-18

1. Pas Dieu: 1:13

a. Dieu ne peut être tenté par le mal: 1:13

b. Dieu ne tente pas l’homme avec le mal: 1:13

2. Nous sommes tentés lorsque: 1:14-15

a. Nous sommes attirés et amorcés par nos propres convoitises: 1:14

b. La convoitise, lorsqu'elle a conçu, enfante le péché: 1:15

c. Le péché, étant consommé, produit la mort: 1:15

3. Nous devons comprendre que: 1:16-18

a. Dieu envoie uniquement des grâces excellentes et des dons parfaits: 1:17

b. Dieu: 1:17-18

(1) Est le Père des lumières: 1:17

(2) En qui il n’y a aucune variation: 1:17

(3) En qui il n’y a aucun changement: 1:17

(4) Est celui qui nous a engendrés par la Parole de vérité: 1:18

(5) Désire que nous soyons en quelque sorte les prémices de Ses créatures: 1:18

III. La foi à l’oeuvre: 1:19-4:12

A. La foi produit le changement: 1:19-21

1. Ce que nous devons être: 1:19-20

a. Prompts à écouter: 1:19

b. Lents à parler: 1:19

c. Lents à la colère: 1:19-20

2. Ce que nous devons rejeter: 1:21

a. La souillure.

b. L’excès de malice.

3. Ce que nous devons incorporer à nos vies: La Parole: 1:21

B. La foi est dans les faits, pas seuelement dans l’écoute: 1:22-25

1. Nous nous trompons nous-mêmes si sommes uniquement des auditeurs: 1:22

2. L’exemple d’un homme regardant dans un mirroir: 1:23-25

a. L’auditeur écoute et ne fait rien au sujet de ce qu’il écoute: 1:23-24

b. La personne dynamique (qui agit) répond à la Parole: 1:25

C. La foi est mise en évidence dans le contrôle de la langue: 1:26-27

1. Même si nous semblons être religieux, si nous ne controlons pas notre langue, nous nous trompons nous-mêmes et notre religion est vaine: 1:26

2. La religion pure devant Dieu consiste à: 1:27

a. Visiter les orphelins.

b. Visiter la veuve.

c. Se préserver des souillures du monde.

D. La foi ne montre pas d’acception de personnes: 2:1-13

1. Le respect à montrer à la fois au riche et au pauvre de manière équitable: 2:1-4

2. Dieu choisie les pauvres du monde, les riches dans la foi, comme héritiers du Royaume: 2:5

3. L’acception de personnes est un pauvre témoignage devant le monde: 2:6-7

4. La loi royale: Tu aimeras ton prochain comme toi-même: 2:8

5. L’acception de personnes dans le péché: 2:9

6. Le péché et la loi: 2:10-13

E. La foi qui sauve: 2:14-26

1. La foi, sans les œuvres, est morte: 2:14-17

2. La relation de la foi et les oeuvres: 2:18

3. Exemples de foi et d’œuvres: 2:20-25

a. Abraham: 2:21-24

b. Rahab: 2:25

4. Comme le corps sans âme est mort, de même la foi sans les oeuvres est morte: 2:26

F. La foi contrôle la langue: 3:1-13

1. La langue est la chose la plus difficile à contrôler: 3:1-2

2. Exemples de contrôle naturel: 3:3-4

a. Les mors dans la bouche des chevaux: 3:3

b. Les gouvernails dans les navires: 3:4

3. La force de la langue: 3:5-12

a. Bien que petite, la langue a une grande force: 3:5

b. La langue est comme un feu qui embrase et souille tout notre corps: 3:6

c. Tout animal est dompté par le genre humain, mais la langue ne peut être domptée par l’homme: 5:7-8

d. La langue peut être utilisée pour maudir ou pour bénir: 3:9

e. La malédiction et la bénédiction ne doivent pas sortir de la même bouche: 5:10-12

f. Le contrôle de la langue et une évidence de la foi et des bonnes oeuvres: 3:13

G. La foi et les factions parmi les croyants: 3:14-4:12

1. La division parmi les croyant n’est pas de Dieu: 3:14

2. La sagesse du monde: 3:15-16

a. Sa description: 3:15

(1) Terrestre.

(2) Sensuelle.

(3) Diabolique.

b. Ses résultats: 3:16

(1) L’envie.

(2) Les querelles.

(3) La confusion.

(4) Toutes sortes de mauvaises actions.

3. la sagesse qui vient de Dieu est: 3:17

a. Pure.

b. Pacifique.

c. Modérée.

d. Conciliante.

e. Pleine de miséricorde.

f. Pleine de bons fruits.

g. Exempte de duplicité.

h. Exempte d’hypocrisie.

4. La foi apporte la justice et la paix: 3:18

5. Les divisions viennent la convoitise (les passions mauvaises): 4:1-6

a. Cette convoitise entrave à la prière: 4:2-3

b. Il empêche la relation avec Dieu: 4:5-6

6. Corrigeant les divisions: 4:7-12

a. Soumettez-vous à Dieu: 4:7

b. Résistez au Diable: 4:7

c. Approchez-vous de Dieu: 4:8

d. Nettoyez vos mains, purifiez vos: 4:8

e. Reflétez la vraie tristesse et la vraie repentance: 4:9

f. Humiliez-vous: 4:10

g. Ne parlez point mal des autres: 4:11

h. Ne jugez pas les autres: 4:11-12

IV. La foi et le futur: 4:13-5:12

A. Nous ne pouvons pas être assurés du futur: 4:13-14

B. Seul Dieu connaît le futur: 4:15

C. Lorsque nous nous glorifions (vantons) dans le futur, c’est chose mauvaise: 4:16-17

D. Le futur des riches: 5:1-6

1. Ils connaitrons la misère: 5:1

2. Leurs richesses pourriront: 5:1-3

3. Leur fraude est notée par Dieu: 5:4

4. Ils ont vécu dans le mal: 5:5-6

a. Dans le lux et les plaisirs: 5:5

b. Selon le désir de leur coeur: 5:5

c. Condamnant et tuant le juste: 5:6

E. La préparation du croyant pour le futur: 5:7-12

1. Attendez patiemment l’avènement du seigneur: 5:7-8

2. Affermissez vos cœurs: 5:8

3. Ne vous plaignez pas les uns des autres: 5:9

4. Voyez les prophètes comme un exemple de la souffrance que allez expérimenter: 5:10

5. Supportez avec joie, comme le fit Job: 5:11

6. Ne jurez point, mais pensez ce que vous dites: 5:12

V. La foi et les rapports chrétiens: 5:13-20

A. Réponse à l’affligé: 5:13

B. Réponse à celui qui est dans la joie: 5:13

C. Réponse au malade: 5:14-15

1. Qu’il appelle les anciens de l’Eglise: 5:14

2. Qu’ils oignent et prient sur les malades: 5:14

3. La prière de foi sauvera le malade: 5:15

4. Le Seigneur le relèvera: 5:15

5. S’il avait commis des péchés, ils lui seront pardonnés: 5:15

D. Réponse aux fautes des autres: 5:16-18

1. Confessez donc vos péchés les uns aux autres: 5:16

2. Priez les uns pour les autres, afin que vous soyez guéris: 5:16

3. Elie comme un exemple d’une telle prière efficace: 5:16-18

E. Réponse à l’égaré: 5:19-20

1. Convertissez-le: 5:19

2. Sauvez son âme de la mort: 5:20

3. Couvrez une multitude de péchés: 5:21

## AUTOTEST

1. Qui fut l’auteur du livre de Jacques?

_____________________________________________________________

2. Enoncez le but du livre de Jacques.

_____________________________________________________________

_____________________________________________________________

_____________________________________________________________

3. A qui fut écrit le livre de Jacques?

_____________________________________________________________

_____________________________________________________________

4. Enoncez le principe de vie et de ministère du livre de Jacques.

_____________________________________________________________

_____________________________________________________________

_____________________________________________________________

5. Ecrivez de mémoire le verset clé de Jacques.

_____________________________________________________________

_____________________________________________________________

## POUR DAVANTAGE D’ETUDE

1. Jacques est le seul livre du Nouvea Testament adressé aux douze tribus d’Israël: 1:1

2. Jacques utilise plusieurs personnages de l’Ancien Testament pour illustrer son message:

- Abraham: 2:21 Rahab: 2:25 Elie: 5:17

- Isaac: 2:21 Job: 5:11

3. Jacques utilise plusieurs exemples naturels pour illustrer son message:

- Le flot agité de la mer: 1:6

- La fleur de l’herbe se flétrissant: 1:10-11

- Le feu: 3:5

- La source d’eau: 3:11

- Les figues et les olives: 3:12

- Le semis et la moisson: 3:18

- Les pluies de la première et de l'arrière-saison: 5:7

- La sécheresse: 5:17

4. Notez les répétitions: "la foi sans les œuvres est morte" dans 2:17, 20, 26. Lorsque l’âme est séparée du corps, le corps pourrit. D’une façon similaire, la foi sans les œuvres est morte. La foi justifie l’homme. Les œuvres justifient la foi.

5. Des 108 versets au total dans le livre de Jacques, 60 sont des recommandations pour une vie chrétienne pratique. Marquez et étudiez ces recommandations.

6. Etudiez la vie de Jacques, le demi-frère de Jésus, qui fut l’auteur de cette lettre. Voir les références suivantes:

-Matthieu 12:46-50

-Jean 2:12; 7:1-9

-Actes 1:14; 12:17; 15:13; 21:18-26

-I Corinthiens 15:7

-Galates 1:18-19; 2:1, 9-10

7. Les enseignements dans le livre de Jacques sont similaires au contenu du Sermon sur la montagne donné par Jésus. Complétez le tableau suivant:

## Sermon sur la montagne Jacques Résumé de l’enseignement commun

Matthieu 5:48 1:4

Matthieu 7:7 1:5

Marc 11:23 1:6

Matthieu 7:24,26 1:22

Jean 13:17 1:25

Luc 6:20 2:5

Luc 6:24-25 5:1

Matthieu 7:1 4:11-12

Matthieu 5:34-37 5:12

Matthieu 7:16-20 3:12

8. Comparez les deux genres de sagesse discutés dans Jacques 3:13-18:

## La sagesse qui vient d’en haut La sagesse qui ne vient pas d’en haut

## Notes

(Les réponses aux autotests sont fournies à la conclusion du dernier chapitre de ce manuel.)$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('78fc4fee-7aa6-5d2c-8174-6131c3aff328:22', '78fc4fee-7aa6-5d2c-8174-6131c3aff328', 22, $bl$CHAPITRE DIX-HUIT — I ET II PIERRE$bl$, $bl$## I ET II PIERRE OBJECTIFS:

Au terme de ce chapitre, vous serez à mesure de:

- Nommer l’auteur des livres de I et II Pierre.

- Identifier à qui furent écrits les livres de I et II Pierre.

- Enoncer le but des livres de I et II Pierre.

- Ecrire de mémoire les versets clés de chaque livre.

- Enoncer le principe de vie et de ministère pour chaque livre.

## I PIERRE INTRODUCTION

AUTEUR: Pierre

A QUI: Les exilés en train d’être persécutés pour leur foi chrétienne.

BUT: Avertir du danger de la persécution venant de ceux qui sont hors de l’Eglise.

VERSETS CLES: I Pierre 4:12-13

PRINCIPE DE VIE ET DE MINISTERE: La réplique à la persécution devrait être basée sur les principes Scripturaux.

PERSONNAGES PRINCIPAUX: Pierre, Silvain, Marc

## PLAN

I. Salutation: 1:1-2

A. De Pierre, apôtre de Jésus-Christ: 1:1

B. Aux élus dispersés à travers: 1:1

1. Le Pont.

2. La Galatie.

3. La Cappadoce.

4. L’Asia.

5. La Bithynie.

II. Consolation et réconfort dans la souffrance: 1:3-25

A. Réconfort dans les faits de l’Evangile: 1:3-12

1. La source du salut: 1:3

a. Elus par Dieu le Père.

b. Rachetés par le Seigneur Jésus-Christ.

c. Sanctifiés par l’Esprit.

2. La description du salut: 1:3-5

a. Une espérance vivante: 1:3

b. Un héritage incorruptible: 1:4

c. Qui ne peut être souillée: 1:4

d. Ni se flétrir (éternel): 1:4

e. Réservé dans les cieux pour ceux sont gardés par la puissance de Dieu par la foi pour le salut: 1:5

B. Réconfort basé sur les avantages de la souffrance: 1:6-12

1. La joie malgré les tentations: 1:6

2. Louange, honneur et gloire: 1:7

3. La joie basée sur le rapport avec Jésus, pas sur les circonstances extérieures de la vie: 1:8

4. L’assurance de la foi: Le salut de l’âme: 1:9-12

a. Recherché par les prophètes: 1:9-10

b. Leur source: Christ: 1:11

c. Leur résumé: 1:11-12

(1) Ils ont prédit son premier avènement et sa souffrance: 1:11

(2) Ils ont prédit Son second avènement et la gloire qui en suivra: 1:11

d. Recherché par les anges: 1:12

C. Réconfort basé sur une réponse convenable à la souffrance: 1:14-17

1. Ceignez les reins de votre entendement: 1:13

2. Soyez sobres: 1:13

3. Ayez une entière espérance dans la grâce qui vous sera apportée, lorsque Jésus Christ apparaîtra: 1:13

4. Répondez comme des enfants obéissants: 1:14

5. Ne vous conformez pas aux convoitises que vous aviez autrefois: 1:14

6. Soyez saints, comme Celui qui vous a appelé est Saint: 1:15-16

7. Sans acception de personnes, conduisez-vous avec crainte pendant le temps de votre pèlerinage: 1:17

D. Réconfort basé sur la rédemption: 1:18-25

1. Nous n’avont pas été rachetés par des choses périssables: 1:18

2. Nous avons été rachetés par le sang précieux de Christ: 1:19-20

3. L’assurance dans les temps de souffrance est basée sur notre rapport de rachetés avec Lui: 1:21-23

4. Cette assurance de la rédemption est basée sur Sa Parole, qui dure à toujours, et est la base de l’Evangile: 1:24-25

III. La réponse chrétienne à la souffrance: 2:1-3:13

A. Réponse au péché: 2:1

B. Réponse à la Parole de Dieu: 2:2

C. Réponse au Fils de Dieu: 2:3-10

D. Réponse en nous-même: 2:11

E. Réponse aux non sauvés: 2:12

F. Réponse aux autorités civiles: 2:13-17

G. Réponse aux employeurs: 2:18-20

H. Réponse basée sur l’exemple de Christ: 2:21-25

I. Réponse à la famille: 3:1-12

1. La femme: 3:1-6

2. Le mari: 3:7

3. Toute la famille: 3:8-12

IV. La discipline de la souffrance: 3:13-4:19.

A. La souffrance pour la justice apporte la joie et une bonne conscience: 3:13-17

B. La souffrance justifie le pécheur: 3:18-22

C. La souffrance vous conforme avec l’exemple de Jésus: 4:1-6

D. La souffrance anticipe le second avènement de Jésus: 4:7

E. La souffrance développe les qualités spirituelles: 4:8-11

1. L’amour: 4:8

2. Le pardon pour le péché: 4:8

3. L’hospitalité: 4:9

4. La bonne dispensation des dons et ministères: 4:10-11

F. La souffrance multiplie les récompenses futures: 4:12-13

G. La souffrance glorifie le Seigneur: 4:14-16

H. La souffrance purifie les saints: 4:17-19.

V. Déclaration sommaire de l’attitude du croyant envers la souffrance:

4:19.

VI. Continuez à servir, malgré la souffrance: 5:1-9

A. Servir comme bergers: Les anciens de l’eglise: 5:1-4

1. Paître le troupeau de Dieu: 5:2

2. Non par contrainte, mais volontairement: 5:2

3. Ne servez pas juste pour un gain financier: 5:2

4. Soyez dévoués: 5:2

5. Soyez des exemples, pas des dominateurs sur le troupeau: 5:3

6. Les récompenses du Souverain Berger: 5:4

B. Servir comme serviteurs: A la fois jeunes et vieux: 5:5-7

1. Que les jeunes se soumettent aux anciens: 5:5

2. Qu’ils soient soumis les uns aux autres: 5:5

3. Qu’ils soient humbles: 5:5-6

a. Dieu résiste aux orgueilleux et fait grâce aux humbles: 5:5

b. Si nous sommes humbles, nous seront élevés: 5:6

4. Déchargez-vous sur lui de tous vos soucis, car luimême prend soin de vous: 5:7

C. Servir comme un soldat: 5:8-9

1. L’ennemi: Le Diable, The Devil, comme un lion rugissant, qui cherche à dévorer: 5:8

2. L’attitude du soldat: 5:8

a. Nous devons être sobres: 5:8

b. Nous devons être vigilants: 5:8

3. La stratégie contre l’ennemi: 5:9

a. Nous devons résister dans la foi: 5:9

b. Savoir que nous ne sommes pas seuls: Les mêmes afflictions sont communes parmi nos frères dans le monde: 5:9

VII. Conclusion: 5:10-14

A. Bénédiction: 5:10-11

1. Les avantages de la souffrance en Jésus. Vous serez: 5:10

a. Perfectionnés.

b. Affermis.

c. Fortifiés.

d. Inébranlables.

2. A Dieu soient la gloire et la puissance pour toujours: 5:11

B. Salutations personnelles: 5:12-14

1. Silvain: 5:12

2. L’Eglise à Babylone: 5:13

3. Marc, mon fils: 5:13

4. Saluez-vous les uns les autres par un baiser d'affection: 5:14

5. Une dernière bénédiction de paix à ceux qui sont en Jésus: 5:14

## II PIERRE INTRODUCTION

AUTEUR: Pierre

A QUI: Les chrétiens exilés, probablement le même groupe mentionné dans I Pierre.

BUT: Avertir du danger venant de l’intérieur de l’Eglise: l’Apostasie et les faux enseignements.

VERSETS CLES: 3:1-2

PRINCIPE DE VIE ET DE MINISTERE: Les deux plus grands dangers venant de l’intérieur de l’Eglise sont l’apostatie et les faux docteurs.

PERSONNAGES PRINCIPAUX: Pierre, Paul

## PLAN

I. Introduction: 1:1-2

A. De Pierre, serviteur et apôtre de Jésus-Christ: 1:1

B. A ceux qui ont reçu en partage une foi du même prix: 1:1

C. Que la grâce et la paix vous soient multipliées par la connaissance de Dieu et de Jésus notre Seigneur: 1:2

II. Proclamation de la puissance de Dieu à la face de l’apostasie et des faux docteurs: 1:3

III. TLes promesses de Dieu: 1:4

A. La vie.

B. La piété.

C. La connaissance.

D. La gloire.

E. La vertu.

IV. Les principes de Dieu: 1:5-9

A. A dévélopper avec zèle: 1:5

B. Les principes énumérés: 1:5-7

1. La foi: 1:5

2. La vertu: 1:5

3. La connaissance: 1:5

4. La tempérance: 1:6

5. La patience: 1:6

6. La piété: 1:6

7. L’amour fraternel: 1:7

8. La charité: 1:7

C. La valeur de ces principes : Ils vous feront: 1:8

1. Abonder (croître) spirituellement.

2. Porter beaucoup de fruits dans la connaissance du seigneur Jésus.

D. Les problèmes qu’il y a sans la présence de ces principes: 1:9

1. Pas de vision spirituelle.

2. Pas de souvenir spirituel.

V. L’appel de Dieu: 1:10-12

A. Appliquez-vous à affermir votre vocation (l’appel de Dieu): 1:10

B. Si vous faites cela, vous ne tomberez jamais dans le mal: 1:10

C. L'entrée dans le Royaume éternel de notre Seigneur et Sauveur Jésus Christ vous sera pleinement accordée: 1:11

D. Vous serez affermis dans la vérité: 1:12

VI. La révélation à l’Apôtre de Dieu: Il devait bientôt quitter ce "tarbernacle terrestre": 1:13-15

VII. La Parole de Dieu: 1:16-21

A. Pas basée sur des fables, mais sur des récits (comptes rendus) de témoins occulaires: 1:16

B. Basée sur la divinité de Christ: 1:17

C. Basée une Parole sure de prophétie: 1:19.

D. Pas basée sur des interprétations individuelles: 1:20

E. Basée sur l’inspiration du Saint-Esprit: 1:21

VIII. Avertissement contre les faux docteurs: La déviation hors de ces principes (les points II à VII ci-dessus) par les ennemis de Dieu: 2:1-3:4

A. L’identité des ennemis: 2:1-9

1. Au siècle présent: Des faux docteurs: 2:1-3

2. Aux siècles passés: 2:1-9

a. Des faux prophètes: 2:1

b. Les anges déchus (méchants): 2:4

c. Ceux qui vivaient au temps de Noé: 2:5

d. Ceux qui ont vécu au temps de Lot: 2:6-9

B. Description des ennemis de Dieu (les faux docteurs): 2:1-3,10-19.

1. Introduisent des sectes pernicieuses (des hérésies): 2:1

2. Renient le Seigneur: 2:1

3. Ont des voies pernicieuses: 2:2

4. Causent la calomnie contre la voie de la vérité: 2:2

5. Cupides: 2:3

6. Disent des paroles trompeuses: 2:3

7. Font du peuple de Dieu une marchandise: 2:3

8. Marchent après la chair dans un désir d'impureté: 2:10

9. Méprisent l'autorité: 2:10

10. Présomptueux: 2:10

11. Audacieux: 2:10

12. Profanent des paroles injurieuses contre les êtres glorieux du ciel: 2:10-13

a. Ils ignorent le fait que même les anges ne font pas cela: 2:11

b. Ils parlent d'une manière injurieuse de ce qu'ils ignorent: 2:12

c. Pour cela, ils périront dans leur propre corruption et recevront le salaire de leur iniquité: 2:12-13

13. Tarés et souillés: 2:13

14. Membres trompeurs de la communauté: 2:13

15. Les yeux pleins d’adultère: 2:14

16. Insatiables de péché: 2:14

17. Amorcent les âmes mal affermies: 2:14

18. Cupides: 2:14

19. Enfants de malédiction: 2:14

20. Ont abandonné le droit chemin pour s’égarer en suivant l’erreur de Balaam: 2:15-16

21. Des fontaines sans eau: 2:17

22. Des nuées que chassent un tourbillon: 2:17

23. L'obscurité des ténèbres leur est réservée: 2:17

24. Disent des discours enflés de vanité: 2:18

25. La cible de leur convoitise et leur dissolution, ce sont ceux qui ont été lavés de l’erreur: 2:18

26. Promettent la liberté quoiqu’ils soient eux-mêmes esclaves de la corruption: 2:19.

C. La destinée des ennemis: 2:20-22

1. Leur dernière condition est pire que la première: 2:20

2. Il aurait mieux valu pour eux n'avoir pas connu la voie de la justice, que de s’en détourner, après l'avoir connue: 2:21

3. Ils sont comme des chiens qui sont retournés à leurs vomissures et une truie lavée qui s'est vautrée dans le bourbier: 2:22

IX. Avertissement contre l’apostasie: 3:1-18

A. La définition de l’apostasie: 3:1-4

1. Prédite par les prophètes: 3:1-2

2. L’apostasie, c’est se moquer de la promesse de l’avènement de Jésus: 3:4

B. Une réponse à l’apostasie: Les rapports (relations) de Dieu avec les mondes passé, présent et futur: 3:5-13

1. La condamnation de l’ancien monde (le monde d’alors) est venu à passer en dépit des moqueurs: 3:5-6

2. L’anéantissement futur du monde présent viendra à passer: 3:7-8,10

3. Dieu a Son propre chronogramme pour accomplir Son plan: 3:8

4. Le facteur le plus important dans le plan de Dieu est le salut des âmes égarées, pas la chronologie des évènements futurs: 3:9

5. Le "jour du Seigneur" en lequel Il accomplit Son plan viendra de manière inopinée (inatendue): 5:10

6. Son plan culimera avec une nouvelle création: 3:13

C. La réponse des croyants à la face de l’apostasie: 3:14-18

1. Soyez trouvés en paix en Lui: 3:14

2. Sans tache: 3:14

3. Irrépréhensibles: 3:14

4. Sachez que le retard dans l’accomplissement du plan de Dieu est dû à Sa pitié pour les non sauvés: 15-16

5. Mettez-vous sur vos gardes, de peur qu'entraînés par l'égarement des impies, vous ne veniez à déchoir de votre: 3:17

6. Croissez dans la grâce: 3:18

7. Croissez dans la connaissance du Seigneur: 3:18

X. Conclusion: 3:18

## AUTOTEST

1. Qui fut l’auteur des livres de I et II Pierre?

_____________________________________________________________

2. Enoncez le but du livre de I Pierre.

_____________________________________________________________

_____________________________________________________________

_____________________________________________________________

3. A qui fut écrit le livre de I Pierre?

_____________________________________________________________

_____________________________________________________________

4. Enoncez le principe de vie et de ministère du livre de I Pierre.

_____________________________________________________________

_____________________________________________________________

_____________________________________________________________

5. Ecrivez de mémoire le verset clé de I Pierre.

_____________________________________________________________

_____________________________________________________________

6. Enoncez le but du livre de II Pierre.

_____________________________________________________________

_____________________________________________________________

_____________________________________________________________

7. A qui fut écrit le livre de II Pierre?

_____________________________________________________________

_____________________________________________________________

8. Enoncez le principe de vie et de ministère du livre de II Pierre.

_____________________________________________________________

_____________________________________________________________

_____________________________________________________________

9. Ecrivez de mémoire le verset clé de II Pierre.

_____________________________________________________________

_____________________________________________________________

## POUR DAVANTAGE D’ETUDE

1. Etudiez I et II Pierre et faites une liste de tout ce à quoi il est fait référence comme étant précieux.

2. Lisez I Pierre et soulignez chaque usage des mots "souffrance" et "grâce". Ce sont des mots clés.

3. Dans I Pierre, il y a un certain nombre de titres qui décrivent les croyants. Lisez les versets suivants et énumérez les titres: 1:14; 2:2; 2:5; 2:9 (quatre différents titres); 2:11; 4:16; 4:18; 1:2; 2:10; 4:11; 5:2

4. Etudiez la vie de Pierre dans les évangiles et le livre des Actes.

5. Notez les réalités vivantes de la vie de Christ:

- L’espérance vivante 1:3 - La Parole vivante 1:23

- La pierre vivante 2:4

6. Plusieurs citations de l’Ancien Testament sont utilisées dans I Pierre. Comparez ce qui suit:

## Source dans l’Ancien Testament Citation de Pierre

Esaïe 28:16 I Pierre 1:6 Psaumes 118:22 I Pierre 1:7 Esaïe 8:14 I Pierre 1:8

7. Etudiez I Pierre 2:9-10. Comparez les vies des croyants avant et après le salut:

## Avant le Salut Après le Salut

Appelés des_________________ A________________________

N’étaient pas________________ Sont maintenant____________

N’avaient pas________________ Maintenant________________

8. A partir de II Pierre, dressez une liste des caractéristiques des hommes impies ou faux docteurs. Enregistrez cette liste pour la comparer à celles énumérées dans le livre de Jude.

9. A partir de II Pierre 1:5-10, énumérez les qualités que les croyants doivent joindre à leurs vie.

10. Comparez le jour du Seigneur (II Pierre 3:10) au jour du jugement (II Pierre 3:7).

## Notes

(Les réponses aux autotests sont fournies à la conclusion du dernier chapitre de ce manuel.)$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('78fc4fee-7aa6-5d2c-8174-6131c3aff328:23', '78fc4fee-7aa6-5d2c-8174-6131c3aff328', 23, $bl$CHAPITRE DIX-NEUF — I, II, ET III JEAN$bl$, $bl$## OBJECTIFS:

Au terme de ce chapitre, vous serez à mesure de:

- Nommer l’auteur des livres de I, II et III Jean.

- Identifier à qui furent écrits les livres de I, II et III Jean.

- Enoncer le but de chaque livre.

- Ecrire de mémoire les versets clés de chaque livre.

- Enoncer le principe de vie et de ministère pour chaque livre.

## VUE GENERALE

Dans ce chapitre, vous étudierez trois livres : I, II et III Jean. Tous ces livres furent écrits par Jean, le fils de Zébédée (Matthieu 4 : 21) qui était un Apôtre de Jésus (Matthieu 10 : 2). Jean a écrit l’Evangile de Jean et le livre de Révélation. Vous avez déjà étudié l’Evangile de Jean. Le livre de Révélation sera l’étude finale dans ce cours. Les livres écrits par Jean s’ajustent dans un plan en (voie de) développement d’une révélation croissante.

## LES LIVRES ECRITS PAR JEAN Evangile de Jean

- Parle du salut

- Traite du passé

- Présente Jésus comme le Prophète

- Concerne la croix dans la vie des croyants.

## Epîtres de Jean (I, II, III Jean)

- Parlent de la sanctification

- Traitent du présent

- Présentent Jésus comme notre Prêtre

- Concerne la fraternité des croyants.

## Révélation

- Parle de la glorification

- Traite du futur

- Présente Jésus comme le Roi

- Concerne la couronne en attente des croyants.

Note : Les livres de II et III Jean ne sont pas divisés en chapitres dans la Bible. Par conséquent, seuls les versets sont énumérés.

## I JEAN

## INTRODUCTION

AUTEUR : Jean

A QUI : Les chrétiens qui tombaient dans la tromperie satanique qui brisait leur relation (camaraderie) avec Dieu et les autres croyants.

BUT: Expliquer les normes de vraie camaraderie (fraternité) en Jésus- Christ.

VERSETS CLÉS: I Jean 1:8-9

PRINCIPE DE VIE ET DE MINISTERE : La vraie camaraderie avec Dieu et les frères croyants est basée sur les normes de la Parole de Dieu et maintenue par le principe de la confession des péchés.

PERSONNAGES PRINCIPAUX : L’auteur, Jean. Personne d’autre n’est mentionné de nom.

## PLAN

I. Introduction : 1 : 1-4

A. Jean écrit sur ce qu’il a vu de ses yeux, ce qu’il a contemplé, et que ses mains ont touché concernant la Parole de vie. Il écrit à partir d’une première expérience.

B. La camaraderie (fraternité) au sujet de laquelle il écrit est la vraie fraternité des croyants avec Dieu et avec les uns et les autres : 1:2-3

C. Son but en écrivant sur ce sujet est que leur joie soit complète en étant établis dans cette camaraderie : 1 : 4

II. Les conditions pour la vraie fraternité en Jésus : 1 : 5-10

A. La conformité à la norme (modèle) de la Parole de Dieu : 1 : 5-7

B. La confession des péchés : 1 : 8-10

III. La conduite correcte de ceux qui sont dans la vraie fraternité des croyants : 2 : 1-29

A. La conduite correcte est l’imitation de l’exemple spirituel établi par Jésus : 2 : 1-11 1- Le principe de l’imitation : 2 : 1-2 2- Le modèle pour l’imitation : 2 : 3-6 3- La preuve de la bonne imitation : 2 : 7-11

B. Le commandement sur lequel est basée la conduite est la séparation: 2 : 12-17 1- Les croyants à qui le commandement est adressé incluent tous les niveaux de maturité spirituelle : 2 : 12-14 2- Le commandement, c’est la séparation de la mondanité: 2:15-17

C. Le credo pour notre conduite : 2 : 18-29 1- La nécessité d’un credo : 2 : 18-21 2- La nature du credo : 2 : 22-29

IV. Les caractéristiques de la vraie fraternité chrétienne : 3 : 1-24

A. La pureté : 3 : 1-3

B. La justice et l’amour : 3 : 4-18

C. La confiance : 3 : 19-21

D. L’obéissance : 3 : 22-24

V. Les ennemis de la vraie fraternité des croyants : 4 : 1-21

A. Les faux prophètes : 4 : 1-6 1- Comment les reconnaître : 4 : 2-3 2- Comment les vaincre : 4 : 4 3- Ils sont du monde : 4 : 5 4- Nous sommes de Dieu : 4 : 6

B. La fausse profession d’un esprit aimant (d’amour) : 4 : 7-21 1- Description de l’amour parfait : 4 : 7-17 2- L’amour parfait contrasté avec une fausse profession d’un esprit aimant (d’amour) : 4 : 18-21

VI. Les raisons de maintenir la vraie fraternité : 5 : 1-21

A. La foi en Jésus est prouvée par la conduite que nous affichons : 5:1-5

B. La foi en Jésus est prouvée par les références que nous affichons : 5 : 6-12 1- L’évidence des références: 5 : 6-8 2- Les effets des références: 5 : 9-12

C. La foi en Jésus est prouvée par la confiance que nous affichons : 5:13-15

D. La foi en Jésus est prouvée par la victoire sur le péché (vaincre le péché) : 5 : 16-21

## II JEAN

## INTRODUCTION

AUTEUR : Jean

A QUI : "La femme élue et ses enfants", qui signifie l’Eglise et ses membres. (L’Eglise est toujours personnifiée au genre féminin parce qu’elle est appelée l’épouse du Christ).

BUT: Exhorter les croyants à être fidèle à la vraie doctrine et avertir contre les faux docteurs.

VERSET CLÉ: II Jean 1 : 9

PRINCIPE DE VIE ET DE MINISTERE : Nous devons nous garder des faux docteurs qui nous font perdre les qualités spirituelles que nous avons développées et font de nous des complices de leur mal (mauvais acte)

PERSONNAGE PRINCIPAL : Jean.

## PLAN

I. Introduction : Salutation : 1-3

A. De : L’ancien, Jean : 1

B. A : La femme élue (Elect lady) et des enfants que Jean aime dans la vérité : 1-2

C. Il envoie de la part de Dieu le Père et le Fils Jésus-Christ : 3 1- La grâce 2- La miséricorde 3- La paix

II. Exhortation à l’amour : 4-6

A. Marcher dans la vérité : 4

B. Marcher dans l’amour : 5

C. Marcher dans ses commandements : 6

III. Avertissement contre la fausse doctrine et les faux docteurs : 7-11

A. La confession des faux docteurs : 7

B. Les conséquences de croire les faux docteurs : 8-9 1- Perdre les choses spirituelles précédemment accomplies dans leurs vies : 8 2- Transgression par le fait de ne pas demeurer dans la doctrine de Jésus: 9 3- Devenir un complice de leurs mauvaises actions : 10-11

IV. Conclusion : 12-13

A. Jean a beaucoup à leur écrire mais, au lieu de cela, il espère venir les visiter : 12

B. Jean envoie des salutations de la part d’une Eglise sœur : 13

## III JEAN

## INTRODUCTION

AUTEUR : Jean

A QUI : Le livre est adressé à un homme nommé Gaius. Il est écrit à la fois à lui et à l’Eglise dont il était membre. Il n’y a aucune manière d’identifier qui cet homme était, comme la Bible ne donne aucune autre information sur lui. Les vérités des lettres sont applicables à tous les croyants.

BUT: Louer Gaïus et Démétrius pour leur témoignage Chrétien et réprimander Diotrephe pour son comportement peu Chrétien.

VERSET CLÉ: III Jean 1 : 11

PRINCIPE DE VIE ET DE MINISTERE : Nos vies sont des exemples bons ou mauvais pour les autres autour de nous.

PERSONNAGES PRINCIPAUX : Jean, Gaïus, Diotrephe, Démétrius

## PLAN

I. Introduction : 1-2

A. De : L’ancien, Jean : 1

B. A : Le bien-aimé Gaius : 1

C. Le vœu de Jean pour lui : Qu’il prospère à tous égards et soit en bonne santé, comme prospère l’état de son âme: 2

II. Le rapport du croyant à la vérité: 3-4

A. Elle doit être en eux: 3

B. Ils doivent marcher dans la vérité: 3

C. Lorsque nous marchons dans la vérité, cela apporte de la joie à nos leaders spirituels: 4

III. La relation du croyant avec d’autres frères chrétiens: 5-8

A. Ils doivent servir les frères et les étrangers: 5

B. Ils doivent être connus de l’Eglise pour leur charité: 6

C. Ils doivent être co-ouvriers pour la vérité: 8

IV. Le rapport du croyant au bien et mal: 9-12

A. Diotrephe comme exemple du mal: 9

l. A essayé d’occuper la place de leader (la première place).

2. A refusé de recevoir Jean, leader désigné de Dieu.

3. A calomnié les apôtres (leadership).

4. Mécontent.

5. A exclus d’autres frères (cliques).

6. A tenté d’excommunier des croyants qui ne voulaient pas accepter le leadership établit dans l’Eglise par Dieu.

B. La bonne réponse à un tel mal: 11

1. N’imite pas le mal, parce que celui qui fait le mal n'a point vu Dieu: 11

2. Poursuivez ce qui est bien, parce que celui qui fait le bien est de Dieu: 11

C. Démétrius: Un exemple de bien: 12

1. Recevait un bon témoignage de tous les hommes.

2. Etait aligné avec la vérité de la Parole de Dieu.

3. Avait une bonne réputation avec le leadership établit par Dieu.

V. Conclusion: 13-14

A. Jean avait plusieurs choses à écrire, mais il espérait plutôt venir en visite: 13-14

B. Il encvoie: 14

1. La paix.

2. Des salutations de la part de ses amis à Gaïus et à l’Eglise.

C. Il demande à Gaïus de saluer ses amis par leurs noms: 14

## AUTOTEST

1. Qui fut l’auteur des livres de I, II et III Jean?

_____________________________________________________________

2. Enoncez le but du livre de I Jean.

_____________________________________________________________

_____________________________________________________________

_____________________________________________________________

3. A qui fut écrit le livre de I Jean?

_____________________________________________________________

_____________________________________________________________

4. Enoncez le principe de vie et de ministère du livre de I Jean.

_____________________________________________________________

_____________________________________________________________

_____________________________________________________________

5. Ecrivez de mémoire le verset clé de I Jean.

_____________________________________________________________

_____________________________________________________________

6. Enoncez le but du livre de II Jean.

_____________________________________________________________

_____________________________________________________________

_____________________________________________________________

7. A qui fut écrit le livre de II Jean?

_____________________________________________________________

_____________________________________________________________

8. Enoncez le principe de vie et de ministère du livre de II Jean.

_____________________________________________________________

_____________________________________________________________

_____________________________________________________________

9. Ecrivez de mémoire le verset clé de II Jean.

_____________________________________________________________

_____________________________________________________________

10. Enoncez le but du livre de III Jean.

_____________________________________________________________ _____________________________________________________________

_____________________________________________________________

11. A qui fut écrit le livre de III Jean?

_____________________________________________________________

_____________________________________________________________

12. Enoncez le principe de vie et de ministère du livre de III Jean.

_____________________________________________________________

_____________________________________________________________

_____________________________________________________________

13. Ecrivez de mémoire le verset clé de III Jean.

_____________________________________________________________

_____________________________________________________________

## POUR DAVANTAGE D’ETUDE

1. Etudiez toutes les choses que nous devrions CONNAÎTRE selon I Jean. Pour faire cette étude, lisez d’abord tout le livre de I Jean et soulignez le mot "connaître" ou "connu" chaque fois qu’il est employé. Puis retournez en arrière et à partir de ce que vous avez souligné, faites une liste de choses que nous devrions connaître.

2. Dans I Jean 2:12-14, énumérez les choses écrites aux:

- Enfants:

- Pères:

- Jeunes gens:

(Ce sont les niveaux de la maturité spirituelle.)

3. Lisez tout le livre de I Jean et marquez chaque usage des mots amour et vérité. Résumez ce qui est enseigné sur ces deux sujets.

4. Enumérez les caractéristiques mauvaises de Diotrèphe données dans III Jean 9-10.

5. Etudiez les traits du croyant né-de-nouveau : I Jean 2:29; 3:9; 4:7; 5:1,4,18

6. Etudiez les sept tests de l’expérience chrétienne authentique: I Jean 1:6,8,10; 2:4,6,9; 4:20

7. Un plan simple pour le livre de I Jean:

- Chapitres 1-2: Dieu est lumière

- Chapitres 3-4: Dieu est amour

- Chapitre 5: Dieu est vie

8. Etudiez les contrastes suivants dans I Jean:

- La lumière contre les ténèbres: 1:5-2:11

- Le Père contre le monde: 2:12-17

- Le Christ contre l’antéchrist: 2:18-28

- Les bonnes œuvres contre le mal: 2:29-3:24

- Le Saint-Esprit contre l’erreur: 4:1-6

- L’amour contre la prétention: 4:7-21

- Les Nés-de-Dieu contre les autres: 5:1-21

## Notes

(Les réponses aux autotests sont fournies à la conclusion du dernier chapitre de ce manuel.)$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('78fc4fee-7aa6-5d2c-8174-6131c3aff328:24', '78fc4fee-7aa6-5d2c-8174-6131c3aff328', 24, $bl$CHAPITRE VINGT — JUDE$bl$, $bl$## OBJECTIFS:

Au terme de ce chapitre, vous serez à mesure de:

- Nommer l’auteur du livre de Jude.

- Identifier à qui fut écrit le livre de Jude.

- Enoncer le but du livre de Jude.

- Ecrire de mémoire le verset clé du livre de Jude.

- Enoncer le principe de vie et de ministère pour le livre de Jude.

## INTRODUCTION

AUTEUR: Jude (le frère de Jésus)

A QUI: Tous les chrétiens, bien que le public cible spécifique à ce temps était les membres des Eglises en Palestine et/ou en Asie.

BUT: Avertir contre les faux docteurs

VERSET CLE: Jude 1:3

PRINCIPE DE VIE ET DE MINISTERE: Nous devons être vigilants des faux docteurs qui se glissent dans l’Eglise à l’improviste et détournent les croyants de la vérité de la Parole de Dieu.

PERSONNAGES PRINCIPAUX: Jude, l’Archange Michel, Caën, Balaam, Coré, Enoch

## PLAN

Note: Le livre de Jude n’est pas divisé en chapitres dans la Bible. Par conséquent, seulement les versets seront énumérés.

I. Introduction: Salutation: 1-2

A. De: Jude: 1

1. Frère de Jacques.

2. Serviteur de Jésus-Christ.

B. A ceux: 1

1. Qui sont sanctifiés par Dieu.

2. Préservés en Christ.

3. Appelés.

II. But: 3

A. But d’origine: Le salut commun.

III. Les caractéristiques de "certains hommes" (les faux docteurs): 4

A. Se sont glissés à l’improviste.

B. Destinés à la condamnation.

C. Des impies.

D. Changeant la grâce de Dieu en dissolution.

E. Reniant le Seigneur Jésus-Christ.

IV. Trois enregistrements historiques: 5-7

A. Israël: Une fois sauvée, plus tard détruite: 5 (Nombres 13-14 et I Corinthiens 10:5-10)

B. Les anges: Qui ont abandonné leur première demeure, enchaînés pour l’éternité: 6 (II Pierre 2:4)

C. Sodome and Gomorrhe: La convoitise et l’impudicité ont abouti au châtiment par le feu: 7 (Genèse 18-19)

V. Description des faux docteurs: 8-10 (suite de la description du verset 4)

A. Sales rêveurs: 8

B. Souillent la chair: 8

C. Méprisent l’autorité: 8

D. Injurient les êtres glorieux du ciel: 8-10

1. L’Archange Michel n’osa pas prononcer des propos injurieux contre le diable: 9

2. Ces hommes parlent d’une manière injurieuse de ce qu’ils ignorent: 10

E. Se corrompent les choses naturelles: 10

VI. Description de ces hommes mauvais par des exemples: 11

A. Ont suivi: La voie de Caïn: Ont rejeté le sang comme nécessaire pour la remission des péchés: (Genèse 4)

B. Se sont jetés: Dans l’égarement de Balaam: Le ministère pour des gains financiers: (Nombres 22-24)

C. Se sont perdus (ont péri): Dans la révolte de Coré: Rejetant le leadership (l’autorité) désigné par Dieu: (Nombres 16)

VII. Description de ces hommes mauvais par des métaphores (comparaison à des exemples naturels): 12-13

A. Des écueils: Signifie réellement "des pierres" dans vos agapes (festins): 12

B. Des nuées sans eau: Promettant beaucoup mais ne donnant rien; facilement menés çà et là: 12

C. Des arbres morts: Sans fruit, aucune racine ou stabilité, deux fois morts: D’abord dans le péché et ensuite dans l’hypocrisie: 12

D. Des vagues furieuses: Bruyants, tapageurs, mais n’accomplissant rien: 13

E. Des astres errants: Semblent lumineux (éclatant), mais réservés à l’obsurité des ténèbres: 13

VIII. Le jugement futur: 14-15 (Genèse 5:18-24)

A. Le messager: Enoch: 14

B. Le message: 15

l. Jugés par le Seigneur, avec 10.000 saints: 14

a. Pour tous les actes d’impiété qu’ils ont commis: 15

b. Pour toutes les paroles injurieuses qu’ils ont profanées contre Lui: 15

IX. Suite de la description des hommes du mal: 16

A. Des gens qui murmurent.

B. Qui se plaignent.

C. Qui marchent selon leurs convoitises.

D. Qui ont à la bouche des paroles hautaines (des vantards).

E. Qui admirent les personnes par motif d'intérêt.

X. Souvenez-vous: Le Seigneur Jésus a averti contre ces hommes: 17-19

A. Des moqueurs qui viendraient dans les derniers temps: 18

B. Ils marcheraient selon leurs convoitises impies: 18

C. Ils se sépareraient (des groupes, des cliques): 19

D. Ils seraient sensuels: 19

E. Ils n’auraient pas l’Esprit de Dieu: 19

XI. Un plan portant sur quatre points pour éviter la tromperie de ces hommes du mal: 20-21

A. Edifiez-vous dans la foi: 20

B. Priez par le Saint-Esprit: 20

C. Maintenez-vous dans l’amour de Dieu: 21

D. Attendez le retour du Seigneur Jésus-Christ: 21

XII. Notre réplique à ces hommes du mal: 22-23

A. Ayez de la pitié pour certains: 22

1. Faites une différence entre ceux qui sont faibles et ceux qui sont volontairement mauvais (Voir le verset 23).

B. Sauvez-en d’autres avec crainte: 23

1. Arrachez-les du feu du péché/de l’enfer ; Arrachezles, ne les rejoignez pas dans leur péché.

2. Haïssez même les vêtements souillés par la chair.

XIV. Bénédiction finale: 24-25

A. Ce qu’Il fait pour nous maintenant: Il est capable de nous préserver de toute chute: 24

B. Ce qu’il fera plus tard: Nous faire paraître irrépréhensibles:

1. Devant Sa gloire.

2. Dans l’allégresse.

C. A Dieu, le seul sage, notre Sauveur, maintenant et pour toujours, soient: 25

1. La gloire.

2. La majesté.

3. L’autorité (la force).

4. La puissance.

## AUTOTEST

1. Qui fut l’auteur du livre de Jude?

_____________________________________________________________

2. Enoncez le but du livre de Jude.

_____________________________________________________________

_____________________________________________________________

_____________________________________________________________

3. A qui fut écrit le livre de Jude?

_____________________________________________________________

_____________________________________________________________

4. Enoncez le principe de vie et de ministère du livre de Jude.

_____________________________________________________________

_____________________________________________________________

_____________________________________________________________

5. Ecrivez de mémoire le verset clé de Jude.

_____________________________________________________________

_____________________________________________________________

## POUR DAVANTAGE D’ETUDE

1. Faites une liste des caractéristiques des faux docteurs identifiées dans le livre de Jude.

2. Etudiez les exemples de l’Ancien Testament donnés dans Jude:

- Le peuple (Israël) sauvé d’Egypte mais plus tard détruit: Nombres 13-14; I Corinthiens 10:5-10; Hébreux 3:17

- Les anges qui n’ont pas gardé leur première demeure: II Pierre 2:4

- Sodom et Gomorrhe: Genèse 18:1-19:24

- Caën: Genèse 4

- Balaam: Nombres 22-24

- Coré: Nombres 16

- Enoch (Le septième descendant d’Adam): Genèse 5:18

3. Etudiez Jude 20-23. Enumérez les clés données pour vous protéger contre les faux docteurs telles que décrites dans le livre de Jude.

4. Etudiez les recommandations dans Judes:

Combattez pour la foi: 3 Souvenez-vous des paroles des apôtres: 17 Edifiez-vous dans la foi: 20 Priez par le Saint-Esprit: 20 Attendant la miséricorde de Jésus: 21 Maintenez-vous dans l'amour de Dieu: 21 Faites une différence: 22 Ayez pitié de ceux qui hésitent: 22 Sauvez-en d’autres avec crainte: 23 Arrachez-les du feu: 23 Haïssez même les vêtements souillés par la chair: 23

5. L’un des mots clé dans Jude est "impie". Il emploie ce mot pour décrire les convoitises des hommes, les actions commises, les pécheurs, les discours.

6. Notez la relation entre Jude et II Pierre:

## Jude II Pierre

4 2:1-3 6 2:4 7-10 2:6-12 11 2:15 12-13 2:13-17 16 2:18 17-18 3:1-3

## Notes

B. But révisé: Exhortation à combattre pour la foi qui a été transmise aux saints une fois pour toutes, à cause du type de personnes qui se glissent dans l’Eglise. (Les réponses aux autotests sont fournies à la conclusion du dernier chapitre de ce manuel.)

## INTRODUCTION

AU$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('78fc4fee-7aa6-5d2c-8174-6131c3aff328:25', '78fc4fee-7aa6-5d2c-8174-6131c3aff328', 25, $bl$LIVRE DE PROPHETIE · CHAPITRE VINGT-UN — REVELATION$bl$, $bl$Révélation est le seul livre prophétique dans le Nouveau Testament. Il fournit un aperçu dans le plan futur de Dieu, incluant la fin des temps comme nous la connaissons maintenant, la création des nouveaux cieux et de la nouvelle terre, le jugement, et le commencement de l’éternité. Pour vous aider à identifier quand les évènements dans Révélations ont lieu, utilisez les symboles suivants. Dessinez-les dans la marge de votre Bible:

⌂ Placez ce symbole à côté des versets se rapportant au ravissement (enlèvement) de l’Eglise.

C Placez ce symbole à côté des versets traitant des situations actuelles du monde.

❤ Placez un cœur à côté des versets traitant du festin des noces de l’Agneau.

T Placez ce symbole à côté des versets concernant la tribulation.

J Placez ce symbole à côté des versets se rapportant au jugement de l’homme, de Satan, et ses anges.

M Placez ce symbole à côté des versets concernant la période du Millénium de 1000 ans.

❂ Dessinez un sceau à côté des versets au sujet des sept sceaux de jugement.

̐ Dessinez une coupe à côté des versets relatifs au jugement des septs coupes de la colère de Dieu.

Dessinez un symbole de musique à côté des versets traitant des sept trompettes.

NC Utilisez ces symboles pour marquer les versets décrivant les nouveaux NT cieux (NC) et la nouvelle terre (NT).

## CHAPITRE VINGT-UN — REVELATION

## OBJECTIFS

Au terme de ce chapitre, vous serez à mesure de :

Nommer l’auteur du livre de Révélation.

Identifier à qui fut écrit le livre de Révélation.

Enoncer le but pour le livre de Révélation.

Ecrire de mémoire les versets clé du livre de Révélation.

Enoncer le principe de vie et de ministère pour le livre de Révélation.

## INTRODUCTION

AUTEUR : Jean

A QUI : Sept Eglises en Asie et les croyants en général.

BUT: Révéler le plan de Dieu pour les hommes.

VERSET CLÉ: 1:19

PRINCIPE DE VIE ET DE MINISTERE : A la fin, le bien est toujours victorieux sur le mal. Dieu accomplit toujours Son plan et Ses buts qu’il a établis.

PERSONNAGES PRINCIPAUX : Jean, l’antéchrist, le faux prophète, Jésus-Christ.

## PLAN Première partie: Le passé: "Les choses que tu a vues"

I. Introduction : 1 : 1-13

II. Salutation : 1 : 4-6

III. Le thème de la Révélation : 1 : 7-8

IV. Auteur : Jean : 1 : 9-10

V. Vision de Jean du Seigneur : 1 : 10-18

A. Sa personne: L’Alpha et l’Oméga : 1 : 11

B. Sa position: Au milieu des Eglises (chandeliers): 1:12-13

C. Ses caractéristiques : 1 : 13-16

D. Son message : 1 : 17-20

## Deuxième partie: Le présent: “Les choses qui sont”

I. Messages aux Eglises : 2:1-3:22

A. Ephèse : 2:1-7

B. Smyrne: 2:8-11

C. Pergame: 2:12-17

D. Thyatire: 2:18-29

E. Sardes: 3:1-6

F. Philadelphie: 3:7-13

G. Laodicée: 3:14-22

## Troisième partie: Le futur: “Les choses qui viendront après”

I. Le contrôle des évènements dans les derniers temps: 4:1-5:14

A. Le Trône de Dieu: 4:1-11

B. Le Livre: 5:1-5

C. L’Agneau: 5:6-14

II. La colère de l’Agneau: 6:1-19:21

A. Le jugement des sept sceaux: 6:1-11:19

1. Le premier sceau: 6:1-2

2. Le second sceau: 6:3-4

3. Le troisième sceau: 6:5-6

4. Le quatrième sceau: 6:7-8

5. Le cinquième sceau: 6:9-11

6. Le sixième sceau: 6:12-17

7. Interlude: 7:1-17

a. Sur la terre: le marquage des serviteurs de Dieu avec le sceau: 7:1-8

b. Dans le ciel : le chants des serviteurs de Dieu: 7:9-17

8. Le septième sceau: 8:1-11:19. Ce sceau consiste en sept trompettes:

a. La première trompette: 8:7

b. La seconde trompette: 8:8-9

c. La troisième trompette: 8:10-11

d. La quatrième trompette: 8:12-13

e. La cinquième trompette: 9:1-12

f. La sixième trompette: 9:13-21

g. Interlude: 10:1-11:14.

Sept évènements ont lieu entre la sixième et la septième trompette.

h. La septième trompette: 11:15-19

III. Le règne de Satan sur la terre: 12:1-13:18

A. Satan et Israël: 12:1-17

B. Satan et le monde: 13:1-18

IV. Le jugement des sept coupes de la colère de Dieu: 14:1-16:21

A. Les évènements précédant le jugement des sept coupes de la colère de Dieu: 14:1-15:8

B. Les sept coupes de la colère de Dieu: 16:1-21

l. La première coupe: 16:2

2. La seconde coupe: 16:3

3. La troisième coupe: 16:4-7

4. La quatrième coupe: 16:8-9

5. La cinquième coupe: 16:10-11

6. La sixième coupe: 16:12-16

7. La septième coupe: 16:17-21

V. Destruction des systèmes religieux du monde: 17:1-18

A. L’histoire: 17:1-6

B. Le futur: 17:7-18

VI. Destruction des systèmes politiques et économiques du monde: 18:1-24

VII. Défaite des ennemis de Dieu à Armagedon: 19:1-21

A. La célébration dans les cieux: 19:1-10

B. La confrontation sur terre: 19:11-21

VIII. Le jugement du genre humain: 20:4-15

A. Pour la vie: 20:4-10

B. Pour la mort: 20:11-15

IX. Les nouveaux Cieux et la nouvelle terre : 21:1-22:5

A. Aperçu d’introduction: 21:1-8

B. La Nouvelle Jérusalem en détail: 21:9-22:5

X. Exhortations finales: 22:6-21

## AUTOTEST

1. Qui fut l’auteur du livre de Révélation?

_____________________________________________________________

2. Enoncez le but du livre de Révélation.

_____________________________________________________________

_____________________________________________________________

_____________________________________________________________

3. A qui fut écrit le livre de Révélation?

_____________________________________________________________

_____________________________________________________________

4. Enoncez le principe de vie et de ministère du livre de Révélation.

_____________________________________________________________

_____________________________________________________________

_____________________________________________________________

5. Ecrivez de mémoire le verset clé de Révélation.

_____________________________________________________________

_____________________________________________________________

## POUR DAVANTAGE D’ETUDE

1. Il y a sept bénédictions prononcées dans le livre de Révélation:

- Heureux celui qui lit et ceux qui entendent les paroles de la prophétie: 1:3

- Heureux dès à présent les morts qui meurent dans le Seigneur: 14:13

- Heureux celui qui veille (pour la venue du Seigneur): 16:15

- Heureux ceux qui sont appelés au festin des noces de l'agneau: 19:9

- Heureux et saints ceux qui ont part à la première résurrection: 20:6

- Heureux celui qui garde les paroles de la prophétie de ce livre: 22:7

- Heureux ceux qui lavent leurs robes: 22:14

2. Etudiez la description des démons faite au chapitre 9.

3. Lisez au sujet de la plus grande assemblée de prière des hommes non sauvés de l’histoire: 6:15-17

4. Les dernières paroles de Jésus à l’Eglise sont enregistrées aux chapitres 2 et 3.

1- Jean, l’auteur de Révélation, a également écrit l’Evangile de Jean, et I, II et III Jean. Etudiez ses autres écrits inspirés. Jean était un disciple de Jésus. Vous pouvez lire sa biographie dans les évangiles.

2- Référez-vous au livre de Daniel à mesure que vous étudiez Révélation.

Notez les références suivantes :

- Concernant Israël : Daniel 3 et 6 et Révélation 12

- Concernant l’Antéchrist : Daniel 3:1-7 ; 7:7,8,24,25 ; 8:9-12,23-25 ; 9:27 ; 11 : 36-45 ; Révélation 13

- Concernant la tribulation : Daniel 9 : 24-27 ; Révélation : 11 : 2 ; 12 : 6,14 ; 13 : 5

- Daniel était un livre scellé (Daniel 12 : 9). Cela signifie que toutes les choses cernant le futur ne devaient pas être révélées en ce temps-là.

- Révélation est un livre non scellé ((Révélation 22 : 10). Il fut écrit pour compléter la révélation du plan de Dieu à l’homme.

3- La Bible parle de plusieurs différentes couronnes qui doivent être données aux croyants :

- La couronne incorruptible : I Corinthiens 9 : 25

- La couronne de réjouissance : I Thessaloniciens 2 : 19-20

- La couronne de justice : II Timothée 4 : 8

- La couronne de gloire : I Pierre 5 : 2-4

- La couronne de vie : Révélation 2 : 10

4- Etudiez le message aux sept Eglises dans Révélation chapitres 2 et 3.

Faites un tableau et enregistrez-y les informations suivantes au sujet de chacune d’elles :

Nom de l’Eglise: A qui le message est adressé. Chaque Eglise est clairement nommée.

Description: Chaque message contient une description du Seigneur Jésus-Christ.

Eloge : Enumérez les bonnes qualités dont le Seigneur fait l’éloge.

Condamnation: Enumérez les fautes qui sont condamnées par le Seigneur.

Ordre : Dans chaque message, le Seigneur donne un ordre et offre un remède pour les problèmes de l’Eglise.

Promesse: Une promesse est donnée (faite) à chaque Eglise pour encourager sa reformation.

5- Révélation énumère plus de titres de Jésus-Christ que tout autre livre dans la Bible. Voici une liste de quelques uns ci-dessous. Pouvez-vous en trouver d’autres ?

- Jésus-Christ : 1 : 1

- Témoin fidèle : 1 : 5

- Premier-né des morts : 1:5

- Le Prince des rois de la terre : 1 : 5

- L’Alpha et l’Oméga : 1 : 8

- Le Premier et le Dernier : 1 : 17

- Le Fils de l’Homme : 1 : 13

- Le Fils de Dieu : 2 : 18

- Gardien des clés de David: 3:7

- Gardien des clés de la mort et du séjour des morts: 1:18

- Le lion de Juda : 5 : 5

- Le rejeton de David : 5 : 5

- L’Agneau immolé: 5:6

- L’Agneau en colère: 6:16-17

- L’Agneau affectueux: 7:17

- Notre Seigneur : 11 : 8

- Enfant de l’homme

- Roi des Saints : 15 : 3

- Fidèle et véritable: 19:11

- Le Verbe de Dieu : 19 : 13

- Le Seigneur des Seigneurs : 19 : 16

- Le Commencement et la Fin : 22 : 13

- L’Etoile Filante du matin : 22 : 16

6- Le tableau suivant vous aidera à comprendre trois guerres finales et décisives dont parle la Bible :

## La guerre A lieu Issue Références Les participants

1- La Russie et les Avant ou Dieu Ezéchiel 38 : 1 – alliés pendant la interviendra et 39 : 16 tribulation. l’armée Russe Pourrait avoir sera détruite lieu à tout moment.

2- Les armées de A la fin des sept Jésus descend Joël 3 : 9,12 toutes les ans de des cieux et Zacharie 14 : 1-4 nations contre tribulation à détruit l’ennemi Révélation 16:13- Dieu Jérusalem 16 ; 19 : 11-26

3- Satan et Dieu A la fin du Satan et ses Révélation 20 : 7- millénium alliés sont 10 projetés dans le lac de feu pour l’éternité

7- Etudiez les contrastes entre le commencement et la fin du monde :

## Le Commencement (Alpha) La Fin (Oméga)

Genèse chap. 1-3 Révélation chap. 20-22

Dieu créa le ciel et la terre 1 : 2 Et je vis un nouveau ciel et une nouvelle terre 21 : 1 Que la lumière soit 1 : 3-5 La ville n’avait aucun besoin de la lumière 21 : 23 22 : 25 Les eaux appelées mer 1 : 10 Plus de mer 21 : 1 L’arbre de la vie 2 : 8-9 L’arbre de la vie 22 : 2 Le fleuve hors d’Eden 2 : 10 Le fleuve pur de la vie 22 : 1 La mort issue d’un arbre 2 : 17 La vie issue d’un arbre 22 : 2 La malédiction instituée 3 : 17 Plus de malédiction 22 : 3 La douleur 3 : 17 Plus de douleur 21 : 4 Fermeture de l’entrée 3 : 24 Ouverture de l’entrée 21 : 25 Il marchait avec eux 3 : 8 Il demeure avec eux 21 : 3 La mort instituée 2 : 17 La mort bannie 20 : 14 Le diable trompe 3 : 4-6 Le diable ne peut pas tromper 20 : 3 Le diable libre 3 : 4 Le diable lié 20 : 2 La tristesse 3 : 17 Plus de tristesse 21 : 4 Le ciel et la terre formés 1 : 1 Le ciel et la terre s’enfuient 20 : 11 La Puissance créative 1 : 1 La force destructrice de Dieu 20 : 9 Se cacher de Dieu 3 : 8 Se tenir devant Dieu 20 : 12 Ça a commencé 1 : 1 C’est fait 21 : 6

EN CONCLUSION

La Bible révèle le plan directeur éternel de Dieu. L’Ancien Testament était la préparation pour le plan. Les Evangiles étaient la manifestation du plan, et les Actes et les Epîtres “l’appropriation” du plan. Révélation présente la conclusion du plan de Dieu.

## Notes

(Les réponses aux autotests sont fournies à la conclusion du dernier chapitre de ce manuel.)$bl$);

insert into public.manual_books (id, title, author, category, description, published, sort) values ('0ca70f80-f422-5f5b-b0a5-53c54b06c8bf', $bl$L’interprétation de la Bible dans l’Église$bl$, $bl$Commission biblique pontificale (1993)$bl$, 'course', null, true, 1340)
  on conflict (id) do update set title = excluded.title, author = excluded.author, category = excluded.category, description = excluded.description, published = excluded.published, sort = excluded.sort;
delete from public.manual_chapters where book_id = '0ca70f80-f422-5f5b-b0a5-53c54b06c8bf';
insert into public.manual_chapters (id, book_id, number, title, content) values ('0ca70f80-f422-5f5b-b0a5-53c54b06c8bf:1', '0ca70f80-f422-5f5b-b0a5-53c54b06c8bf', 1, $bl$INTRODUCTION$bl$, $bl$L'interprétation des textes bibliques continue à susciter de nos jours un vif intérêt et elle provoque d'importantes discussions. Celles-ci ont même pris ces dernières années des dimensions nouvelles. Etant donné l'importance fondamentale de la Bible pour la foi chrétienne, pour la vie de l'église et pour les rapports des chrétiens avec les fidèles des autres religions, la Commission Biblique Pontificale a été sollicitée de s'exprimer à ce sujet.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('0ca70f80-f422-5f5b-b0a5-53c54b06c8bf:2', '0ca70f80-f422-5f5b-b0a5-53c54b06c8bf', 2, $bl$A. Problématique actuelle$bl$, $bl$Le problème de l'interprétation de la Bible n'est pas une invention moderne, comme on voudrait parfois le faire croire. La Bible elle-même atteste que son interprétation présente des difficultés. A côté de textes limpides, elle comporte des passages obscurs. En lisant certains oracles de Jérémie, Daniel s'interrogeait longuement sur leur sens (Dn 9,2). Selon les Actes des Apôtres, un Ethiopien du premier siècle se trouvait dans la même situation à propos d'un passage du livre d'Isaïe (Is 53,7-8) et reconnaissait avoir besoin d'un interprète (Ac 8,30-35). La 2e lettre de Pierre déclare "qu'aucune prophétie de l'écriture n'est affaire d'interprétation privée" (2 P 1,20) et elle observe, d'autre part, que les lettres de l'apôtre Paul contiennent "des passages difficiles, dont les gens ignares et sans formation tordent le sens comme ils le font aussi des autres écritures, pour leur perdition" (2 P 3,16).

Le problème est donc ancien, mais il s'est accentué avec l'écoulement du temps: désormais, pour rejoindre les faits et dires dont parle la Bible, les lecteurs doivent se reporter presque vingt Ou trente siècles en arrière, ce qui ne manque pas de soulever des difficultés. D'autre part, les questions d'interprétation sont devenues plus complexes dans les temps modernes, du fait des progrès accomplis par les sciences humaines. Des méthodes scientifiques ont été mises au point pour l'étude des textes de l'antiquité. Dans quelle mesure ces méthodes peuvent-elles être considérées comme appropriées à l'interprétation de l'écriture Sainte? A cette question, la prudence pastorale de l'église a longtemps répondu de façon très réticente, car souvent les méthodes, malgré leurs éléments positifs, se trouvaient liées à des options opposées à la foi chrétienne. Mais une évolution positive s'est produite, marquée par toute une série de documents pontificaux, depuis l'encyclique Providentissimus Deus de Léon XII (18 nov. 1893) jusqu'à l'encyclique Divino Afflante Spiritu de Pie XII (30 sept. 1943), et elle a été confirmée par la déclaration Sancta Mater Ecclesia (21 avr. 1964) de la Commission Biblique Pontificale et surtout par la Constitution Dogmatique Dei Verbum du Concile Vatican II (18 nov. 1965).

La fécondité de cette attitude constructive s'est manifestée d'une manière indéniable. Les études bibliques ont pris un essor remarquable dans l'église catholique et leur valeur scientifique a été reconnue de plus en plus dans le monde des savants et parmi les fidèles. Le dialogue oecuménique en a été considérablement facilité. L'influence de la Bible sur la théologie s'est approfondie et a contribué au renouveau théologique. L'intérêt pour la Bible a augmenté parmi les catholiques et a favorisé le progrès de la vie chrétienne. Tous ceux qui ont acquis une formation sérieuse en ce domaine estiment désormais impossible de retourner à un stade d'interprétation précritique, qu'ils jugent, non sans raison, nettement insuffisant. Mais au moment même où la méthode scientifique la plus répandue, - la méthode "historico-critique", - est pratiquée couramment en exégèse, y compris dans l'exégèse catholique, cette méthode se trouve remise en question: d'une part, dans le monde scientifique lui-même, par l'apparition d'autres méthodes et approches, et, d'autre part, par les critiques de nombreux chrétiens, qui la jugent déficiente du point de vue de la foi. Particulièrement attentive, comme son nom l'indique, à l'évolution historique des textes ou des traditions à travers le temps - ou diachronie -, la méthode historico-critique se trouve actuellement concurrencée, dans certains milieux , par des méthodes qui insistent sur une compréhension synchronique des textes, qu'il s'agisse de leur langue, de leur composition, de leur trame narrative ou de leur effort de persuasion. Par ailleurs, au souci qu'ont les méthodes diachroniques de reconstituer le passé se substitue chez beaucoup une tendance à interroger les textes en les plaçant dans des perspectives du temps présent, d'ordre philosophique, psychanalytique, sociologique, politique, etc. Ce pluralisme de méthodes et d'approches est apprécié par les uns comme un indice de richesse, mais à d'autres donne l'impression d'une grande confusion. Réelle ou apparente, cette confusion apporte de nouveaux arguments aux adversaires de l'exégèse scientifique. Le conflit des interprétations manifeste, selon eux, qu'on ne gagne rien à soumettre les textes bibliques aux exigences des méthodes scientifiques, mais qu'au contraire, on y perd beaucoup. Ils soulignent que l'exégèse scientifique a pour résultat de provoquer la perplexité et le doute sur d'innombrables points qui, jusqu'alors, étaient admis paisiblement; qu'elle pousse certains exégètes à prendre des positions contraires à la foi de l'église sur des questions de grande importance, comme la conception virginale de Jésus et ses miracles, et même sa résurrection et sa divinité.

Même lorsqu'elle n'aboutit pas à de telles négations, l'exégèse scientifique se caractérise, selon eux, par sa stérilité en ce qui concerne le progrès de la vie chrétienne. Au lieu de permettre un accès plus facile et plus sûr aux sources vives de la Parole de Dieu, elle fait de la Bible un livre fermé, dont l'interprétation toujours problématique requiert des raffinements de technicité , qui en font un domaine réservé à quelques spécialistes. A ceux-ci, certains appliquent la phrase de l'Evangile: "Vous avez pris la clé de la connaissance; vous-mêmes n'êtes pas entrés et ceux qui entraient, vous les en avez empêchés" (Lc 11,52; cf Mt 23,13).

En conséquence, au patient labeur de l'exégèse scientifique on estime nécessaire de substituer des approches plus simples, comme telle ou telle des pratiques de lecture synchronique, que l'on considère comme suffisante, ou même, renonçant à toute étude, on préconise une lecture de la Bible dite "spirituelle", entendant par là une lecture uniquement guidée par l'inspiration personnelle subjective et destinée à nourrir cette inspiration. Certains cherchent surtout dans la Bible le Christ de leur vision personnelle et la satisfaction de leur religiosité spontanée. D'autres prétendent y trouver des réponses directes à toutes sortes de questions, personnelles ou collectives. Nombreuses sont les sectes qui proposent comme seule vraie une interprétation dont elles affirment avoir eu la révélation.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('0ca70f80-f422-5f5b-b0a5-53c54b06c8bf:3', '0ca70f80-f422-5f5b-b0a5-53c54b06c8bf', 3, $bl$B. Le but de ce document$bl$, $bl$Il y a donc lieu de considérer sérieusement les divers aspects de la situation actuelle en matière d'interprétation biblique, d'être attentif aux critiques, aux plaintes et aux aspirations qui s'expriment à ce propos, d'apprécier les possibilités ouvertes par les nouvelles méthodes et approches et de chercher enfin à préciser l'orientation qui correspond le mieux à la mission de l'exégèse dans l'église catholique.

Tel est le but de ce document. La Commission Biblique Pontificale désire indiquer les chemins qu'il convient de prendre pour arriver à une interprétation de la Bible qui soit aussi fidèle que possible à son caractère à la fois humain et divin. Elle ne prétend pas prendre ici position sur toutes les questions qui se posent à propos de la Bible, comme, par exemple, la théologie de l'inspiration. Ce qu'elle veut, c'est examiner les méthodes susceptibles de contribuer efficacement à mettre en valeur toutes les richesses contenues dans les textes bibliques, afin que la Parole de Dieu puisse devenir toujours davantage la nourriture spirituelle des membres de son peuple, la source, pour eux, d'une vie de foi, d'espérance et d'amour, ainsi qu'une lumière pour toute l'humanité (cf Dei Verbum, 21).

Pour atteindre ce but, le présent document:

1. fera une brève description des diverses méthodes et approches1 en indiquant leurs possibilités et leurs limites;

2. examinera quelques questions d'herméneutique,

3. proposera une réflexion sur les dimensions caractéristiques de l'interprétation catholique de la Bible et sur ses rapports avec les autres disciplines théologiques;

4. considérera enfin la place que tient l'interprétation de la Bible dans la vie de l'église.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('0ca70f80-f422-5f5b-b0a5-53c54b06c8bf:4', '0ca70f80-f422-5f5b-b0a5-53c54b06c8bf', 4, $bl$I. MÉTHODES ET APPROCHES POUR L’INTERPRÉTATION A. Méthode historico-critique$bl$, $bl$La méthode historico-critique est la méthode indispensable pour l'étude scientifique du sens des textes anciens. Puisque l'écriture Sainte, en tant que "Parole de Dieu en langage d'homme", a été composée par des auteurs humains en toutes ses parties et toutes ses sources, sa juste compréhension non seulement admet comme légitime, mais requiert l'utilisation de cette méthode.

## 1. Histoire de la méthode

Pour apprécier correctement cette méthode dans son état actuel, à convient de jeter un regard sur son histoire. Certains éléments de cette méthode d'interprétation sont très anciens. Ils ont été utilisés dans l'antiquité par des commentateurs grecs de la littérature classique et, plus tard, au cours de la période patristique, par des auteurs comme Origène, Jérôme et Augustin. La méthode était alors moins élaborée. Ses formes modernes sont le résultat de perfectionnements, apportés surtout depuis les humanistes de la Renaissance et leur recursus adfontes. Alors que la critique textuelle du Nouveau Testament n'a pu se développer comme discipline scientifique qu'à partir de 1800, après qu'on se fut détaché du Textus receptus, les débuts de la critique littéraire remontent au 17e siècle, avec l'oeuvre de Richard Simon, qui attira l'attention sur les doublets, les divergences dans le contenu et les différences de style observables dans le Pentateuque, constatations difficilement conciliables avec l'attribution de tout le texte à un auteur unique, Moïse. Au 18e siècle, Jean Astruc se contenta encore de donner comme explication que Moïse s'était servi de plusieurs sources (surtout de deux sources principales) pour composer le Livre de la Genèse, mais, par la suite, la critique contesta de plus en plus résolument l'attribution à Moïse même de la composition du Pentateuque. La critique littéraire s'identifia longtemps avec un effort pour discerner dans les textes diverses sources. C'est ainsi que se développa, au 19e siècle, l'hypothèse des "documents" qui cherche à rendre compte de la rédaction du Pentateuque. Quatre documents, en partie parallèles entre eux, mais provenant d'époques différentes, auraient été - fusionnés: le yahviste (J), l'élohiste (E), le deutéronomiste (D) et le sacerdotal (P: document des Prêtres); c'est de ce dernier que le rédacteur final se serait servi pour structurer l'ensemble. De manière analogue, pour expliquer à la fois les convergences et les divergences constatées entre les trois évangiles synoptiques, on eut recours à l'hypothèse des "deux sources" selon laquelle les évangiles de Matthieu et de Luc auraient été composés à partir de deux sources principales: l'évangile de Marc, d'une part, et, d'autre part, un recueil de paroles de Jésus (nommé Q, de l'allemand "Quelle", "source"). Pour l'essentiel, ces deux hypothèses ont encore cours actuellement dans l'exégèse scientifique, mais elles y font l'objet de contestations.

Dans le désir d'établir la chronologie des textes bibliques, ce genre de critique littéraire se limitait à un travail de découpage et de décomposition pour distinguer les diverses sources et n'accordait pas une attention suffisante à la structure finale du texte biblique et au message qu'il exprime dans son état actuel (on montrait peu d'estime pour l'oeuvre des rédacteurs). De ce fait, l'exégèse historico-critique pouvait apparaître comme dissolvante et destructrice, d'autant plus que certains exégètes, sous l'influence de l'histoire comparée des religions, telle qu'elle se pratiquait alors, ou en partant de conceptions philosophiques, émettaient contre la Bible des jugements négatifs.

Hermann Gunkel fit sortir la méthode du ghetto de la critique littéraire comprise de cette façon. Bien qu'il continuât à considérer les livres du Pentateuque comme des compilations, à appliqua son attention à la texture particulière des différents morceaux. Il chercha à définir le genre de chacun (par ex. "légende" ou "hymne") et leur milieu d'origine ou "Sitz im Leben" (par ex. situation juridique, liturgie, etc.). A cette recherche des genres littéraires s'apparente l'étude critique des formes ("Formgeschichte") inaugurée dans l'exégèse des synoptiques par Martin Dibelius et Rudolf Bultmann. Ce dernier mêla aux études de "Formgeschichte" une herméneutique biblique inspirée de la philosophie existentialiste de Martin Heidegger. Il s'ensuivit que la Formgeschichte a souvent suscité de sérieuses réserves. Mais cette méthode, en elle-même, a eu comme résultat de manifester plus clairement que la tradition néotestamentaire a eu son origine et a pris sa forme dans la communauté chrétienne, ou église primitive, passant de la prédication de jésus lui-même à la prédication qui proclame que Jésus est le Christ. A la "Formgeschichte" s'est ajoutée la "Redaktionsgeschichte", "étude critique de la rédaction". Celleci cherche à mettre en lumière la contribution personnelle de chaque évangéliste et les orientations théologiques qui ont guidé son travail de rédaction. Avec l'utilisation de cette dernière méthode la série des différentes étapes de la méthode historico-critique est devenue plus complète: de la critique textuelle on passe à une critique littéraire qui décompose (recherche des sources), puis à une étude critique des formes, enfin à une analyse de la rédaction, qui est attentive au texte dans sa composition. C'est ainsi qu'est devenue possible une compréhension plus nette de l'intention des auteurs et rédacteurs de la Bible, ainsi que du message qu'ils ont adressé aux premiers destinataires. La méthode historicocritique a acquis par là une importance de premier plan.

## 2. Principes

Les principes fondamentaux de la méthode historico-critique dans sa forme classiques ont les suivants:

C'est une méthode historique, non seulement parce qu'elle s'applique à des textes anciens, - en l'occurrence ceux de la Bible, et en étudie la portée historique, mais aussi et surtout parce qu'elle cherche à élucider les processus historiques de production des textes bibliques, processus diachroniques parfois compliqués et de longue durée. Aux différentes étapes de leur production, les textes de la Bible s'adressent à diverses catégories d'auditeurs ou de lecteurs, qui se trouvaient en des situations spatiotemporelles différentes.

C'est une méthode critique, parce qu'elle opère à l'aide de critères scientifiques aussi objectifs que possible en chacune de ses démarches (de la critique textuelle à l'étude critique de la rédaction), de façon à rendre accessible au lecteur moderne le sens des textes bibliques, souvent difficile à saisir.

Méthode analytique, elle étudie le texte biblique de la même façon que tout autre texte de l'antiquité et le commente en tant que langage humain. Cependant, elle permet à l'exégète, surtout dans l'étude critique de la rédaction des textes, de mieux saisir le contenu de la révélation divine.

## 3. Description

Au stade actuel de son développement, la méthode historico-critique parcourt les étapes suivantes: La critique textuelle, pratiquée depuis plus longtemps, ouvre la série des opérations scientifiques. Se basant sur le témoignage des manuscrits les plus anciens et les meilleurs, ainsi que sur ceux des papyrus, des traductions anciennes et de la patristique, elle cherche, selon des règles déterminées, à établir un texte biblique qui soit aussi proche que possible du texte original.

Le texte est ensuite soumis à une analyse linguistique (morphologie et syntaxe) et sémantique, qui utilise les connaissances obtenues grâce aux études de philologie historique. La critique littéraire s'efforce alors de discerner le début et la fin des unités textuelles, grandes et petites, et de vérifier la cohérence interne des textes. L'existence de doublets, de divergences inconciliables et d'autres indices manifeste le caractère composite de certains textes, qu'on divise alors en petites unités, dont on étudie l'appartenance possible à diverses sources. La critique des genres cherche à déterminer les genres littéraires, leur milieu d'origine, leurs traits spécifiques et leur évolution. La critique des traditions situe les textes dans les courants de tradition, dont elle cherche à préciser l'évolution au cours de l'histoire. Enfin, la critique de la rédaction étudie les modifications que les textes ont subies avant d'être fixés dans leur état final; elle analyse cet état final, en s'efforçant de discerner les orientations qui lui sont propres. Alors que les étapes précédentes ont cherché à expliquer le texte par sa genèse, dans une perspective diachronique, cette dernière étape se termine par une étude synchronique: on y explique le texte en lui-même, grâce aux relations mutuelles de ses divers éléments et en le considérant sous son aspect de message communiqué par l'auteur à ses contemporains. La fonction pragmatique du texte peut alors être prise en considération.

Lorsque les textes étudiés appartiennent à un genre littéraire historique ou sont en rapport avec des événements de l'histoire, la critique historique complète la critique littéraire, pour préciser leur portée historique, au sens moderne de l'expression.

C'est de cette façon que sont mises en lumière les différentes étapes du déroulement concret de la révélation biblique.

## 4. Evaluation

Quelle valeur accorder à la méthode historico-critique, en particulier au stade actuel de son évolution?

C'est une méthode qui, utilisée de façon objective, n'implique de soi aucun a priori. Si son usage s'accompagne de tels a priori, cela n'est pas dû à la méthode elle-même, mais à des options herméneutiques qui orientent l'interprétation et peuvent être tendancieuses.

Orientée, à ses débuts, dans le sens de la critique des sources et de l'histoire des religions, la méthode a eu comme résultat d'ouvrir un nouvel accès à la Bible, en montrant qu'elle est une collection d'écrits qui, le plus souvent, surtout Pour l'Ancien Testament, ne sont pas la création d'un auteur unique, mais ont eu une longue préhistoire, inextricablement fiée à l'histoire d'Israël ou à celle de L'Eglise primitive. Auparavant, l'interprétation juive ou chrétienne de la Bible n'avait pas une conscience claire des conditions historiques concrètes et diverses dans lesquelles la Parole de Dieu s'est enracinée. Elle en avait une connaissance globale et lointaine. La confrontation de l'exégèse traditionnelle avec une approche scientifique qui, dans ses débuts, faisait consciemment abstraction de la foi et parfois même s'y opposait, fut assurément douloureuse; elle se révéla cependant, par après, salutaire: une fois que la méthode eut été libérée des préjugés extrinsèques, elle conduisit à une compréhension plus exacte de la vérité de l'écriture Sainte (cf. Dei Verbum, 12). Selon Divino Afflante Spiritu, la recherche du sens littéral de l'Ecriture est une tâche essentielle de l'exégèse et, pour remplir cette tâche, il est nécessaire de déterminer le genre littéraire des textes (cf Ench. Bibl. 560), ce qui s'effectue à l'aide de la méthode historico-critique.

Assurément, l'usage classique de la méthode historico-critique manifeste des limites, car il se restreint à la recherche du sens du texte biblique dans les circonstances historiques de sa production et ne s'intéresse pas aux autres potentialités de sens qui se sont manifestées au cours des époques postérieures de la révélation biblique et de l'histoire de l'église. Toutefois, cette méthode a contribué à la production d'ouvrages d'exégèse et de théologie biblique de grande valeur.

On a renoncé depuis longtemps à un amalgame de la méthode avec un système philosophique. Récemment, une tendance exégétique a infléchi la méthode dans le sens d'une insistance prédominante sur la forme du texte avec moindre attention à son contenu, mais cette tendance a été corrigée grâce à l'apport d'une sémantique différenciée (sémantique des mots, des phrases, du texte) et à l'étude de l'aspect pragmatique des textes.

Au sujet de l'inclusion, dans la méthode, d'une analyse synchronique des textes, on doit reconnaître qu'il s'agit d'une opération légitime, car c'est le texte dans son état final, et non pas une rédaction antérieure, qui est expression de la Parole de Dieu. Mais l'étude diachronique demeure indispensable pour faire saisir le dynamisme historique qui anime l'écriture Sainte et pour manifester sa riche complexité: par exemple, le code de l'Alliance (Ex 21-23) reflète un état politique, social et religieux de la société israélite différent de celui que reflètent les autres législations conservées dans le Deutéronome (Dt 12-26) et le Lévitique (code de sainteté, Lv 17- 26). A la tendance historicisante qu'on a pu reprocher à l'ancienne exégèse historico-critique, il ne faudrait pas que succède l'excès inverse, celui d'un oubli de l'histoire, de la part d'une exégèse exclusivement synchronique.

En définitive, le but de la méthode historico-critique est de mettre en lumière, de façon surtout diachronique, le sens exprimé par les auteurs et rédacteurs. Avec l'aide d'autres méthodes et approches, elle ouvre au lecteur moderne l'accès à la signification du texte de la Bible, tel que nous l'avons.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('0ca70f80-f422-5f5b-b0a5-53c54b06c8bf:5', '0ca70f80-f422-5f5b-b0a5-53c54b06c8bf', 5, $bl$B. Nouvelles méthodes d'analyse littéraire$bl$, $bl$Aucune méthode scientifique pour l'étude de la Bible n'est en mesure de correspondre à toute la richesse des textes bibliques. Quelle que soit sa validité, la méthode historico-critique ne peut prétendre suffire à tout. Elle laisse forcément dans l'ombre de nombreux aspects des écrits qu'elle étudie. On ne s'étonnera donc pas de constater qu'actuellement, d'autres méthodes et approches sont proposées, pour approfondir tel ou tel aspect digne d'attention.

Dans ce paragraphe B, nous présenterons quelques méthodes d'analyse littéraire qui se sont développées récemment. Dans les paragraphes suivants (C, D, E), nous examinerons brièvement diverses approches, dont les unes sont en rapport avec l'étude de la tradition, d'autres, avec des "sciences humaines", d'autres encore avec des situations contemporaines particulières. Nous considérerons enfin (F) la lecture fondamentaliste de la Bible, qui refuse tout effort méthodique d'interprétation.

Mettant à profit les progrès réalisés à notre époque par les études linguistiques et littéraires, l'exégèse biblique en plus des méthodes nouvelles d'analyse littéraire utilise de plus en particulier l'analyse rhétorique, l'analyse narrative et l'analyse sémiotique.

## 1. Analyse rhétorique

A vrai dire, l'analyse rhétorique n'est pas en elle-même une méthode nouvelle. Ce qui est nouveau, c'est, d'une part, son utilisation systématique pour l'interprétation de la Bible et, d'autre part, la naissance et le développement d'une "nouvelle rhétorique".

La rhétorique est l'art de composer des discours persuasifs. Du fait que tous les textes bibliques sont à quelque degré des textes persuasifs, une certaine connaissance de la rhétorique fait partie de l'équipement normal des exégètes. L'analyse rhétorique doit être menée de façon critique, car l'exégèse scientifique est une entreprise qui se soumet nécessairement aux exigences de l'esprit critique.

Beaucoup d'études bibliques récentes ont accordé grande attention à la présence de la rhétorique dans l'écriture. On peut distinguer trois approches différentes. La première se base sur la rhétorique classique gréco-latine; la deuxième est attentive aux procédés sémitiques de composition; la troisième s'inspire des recherches modernes qu'on appelle "nouvelle rhétorique".

Toute situation de discours comporte la présence de trois éléments: l'orateur (ou l'auteur), le discours (ou le texte) et l'auditoire (ou les destinataires). La rhétorique classique distingue, en conséquence, trois facteurs de persuasion qui contribuent à la qualité d'un discours: l'autorité de l'orateur, l'argumentation du discours et les émotions qu'il suscite dans l'auditoire. La diversité des situations et des auditoires influe grandement sur la façon de parler. La rhétorique classique, depuis Aristote, admet la distinction de trois genres d'éloquence: le genre judiciaire (devant les tribunaux), le délibératif (dans les assemblées politiques), le démonstratif (dans les célébrations).

Constatant l'énorme influence de la rhétorique dans la culture hellénistique, un nombre croissant d'exégètes utilise les traités de rhétorique classique pour mieux analyser certains aspects des écrits bibliques, surtout de ceux du Nouveau Testament.

D'autres exégètes concentrent leur attention sur les traits spécifiques de la tradition littéraire biblique. Enracinée dans la culture sémitique, celle-ci manifeste un goût prononcé pour les compositions symétriques, grâce auxquelles des rapports sont établis entre les divers éléments du texte. L'étude des multiples formes de parallélisme et d'autres procédés sémitiques de composition doit permettre de mieux discerner la structure littéraire des textes et d'aboutir ainsi à une meilleure compréhension de leur message.

Prenant un point de vue plus général, la "nouvelle rhétorique" veut être autre chose qu'un inventaire des figures de style, des artifices oratoires et des espèces de discours. Elle recherche pourquoi tel usage spécifique du langage est efficace et arrive à communiquer une conviction. Elle se veut "réaliste", refusant de se limiter à la simple analyse formelle. Elle donne à la situation du débat l'attention qui lui est due. Elle étudie le style et la composition en tant que moyens d'exercer une action sur l'auditoire. A cette fin, elle met à profit les apports récents de disciplines comme la linguistique, la sémiotique, l'anthropologie et la sociologie.

Appliquée à la Bible la "nouvelle rhétorique " veut pénétrer au coeur du langage de la révélation en tant que langage religieux persuasif et mesurer son impact dans le contexte social de la communication.

Parce qu'elles apportent un enrichissement à l'étude critique des textes, les analyses rhétoriques méritent beaucoup d'estime, surtout dans leurs approfondissements récents. Elle réparent une négligence qui a duré longtemps et font découvrir ou mettent en meilleure lumière des perspectives originales.

La "nouvelle rhétorique" a raison d'attirer l'attention sur la capacité persuasive et convaincante du langage. La Bible n'est pas simplement énonciation de vérités. C'est un message doté d'une fonction de communication dans un certain contexte, un message qui comporte un dynamisme d'argumentation et une stratégie rhétorique.

Les analyses rhétoriques ont cependant leurs limites. Lorsqu'elles se contentent d'être descriptives leurs résultats n'ont souvent qu'un intérêt stylistique. Fondamentalement synchroniques, elles ne peuvent prétendre constituer une méthode indépendante qui se suffirait à elle-même. Leur application aux textes bibliques soulève plus d'une question: les auteurs de ces textes appartenaient-ils aux milieux les plus cultivés? Jusqu'à quel point ont-ils suivi les règles de la rhétorique pour composer leurs écrits? Quelle rhétorique est plus pertinente pour l'analyse de tel écrit déterminé: la gréco-latine ou la sémitique? Ne risque-t-on pas d'attribuer à certains textes bibliques une structure rhétorique trop élaborée? Ces questions et d'autres pas ne doivent pas dissuader d'employer ce genre d'analyse; elles invitent seulement à ne pas y recourir sans discernement.

## 2. Analyse narrative

L'exégèse narrative propose une méthode de compréhension et de communication du message biblique forme de récit et de témoignages, modalité fondamentale de la communication entre personnes humaines, caractéristique aussi de l'écriture Sainte. L'Ancien Testament, en effet, présente une histoire du salut dont le récit efficace devient substance de la profession de foi, de la liturgie et de la catéchèse (cf. Ps 78,3-4; Ex 12,24-27; Dt 6,20-25;26,5-10). De son côté, la proclamation du kérygme chrétien comprend la séquence narrative de la vie, de la mort et de la résurrection de Jésus Christ, événements dont les évangiles nous offrent le récit détaillé. La catéchèse se présente, elle aussi, sous forme narrative (cf. 1 Co 11,23-25).

Au sujet de l'approche narrative, il convient de distinguer méthodes d'analyse et réflexion théologique.

De nombreuses méthodes d'analyse sont actuellement proposées. Certaines partent de l'étude des modèles narratifs anciens. D'autres se basent sur telle ou telle "narratologie" actuelle, qui peut avoir des points communs avec la sémiotique. Particulièrement attentive aux éléments du texte qui concernent l'intrigue, les personnages et le point de vue pris par le narrateur, l'analyse narrative étudie la façon dont une histoire est racontée de manière à engager le lecteur dans "le monde du récit" et son système de valeurs.

Plusieurs méthodes introduisent une distinction entre "auteur réel" et "auteur implicite" , "lecteur réel" et "lecteur implicite". L'"auteur réel" est la personne qui a composé le récit. Par "auteur implicite" on désigne l'image d'auteur que le texte engendre progressivement au cours de la lecture (avec sa culture, son tempérament, ses tendances, sa foi, etc.). On appelle "lecteur réel" toute personne qui a accès au texte, depuis les premiers destinataires qui l'ont lu ou entendu lire jusqu'aux lecteurs ou auditeurs d'aujourd'hui. Par "lecteur implicite" on entend celui que le texte présuppose et produit, celui qui est capable d'effectuer les opérations mentales et affectives requises pour entrer dans le monde du récit et y répondre de la façon visée par l'auteur réel à travers l'auteur implicite.

Un texte continue à exercer son influence dans la mesure où les lecteurs réels (par exemple, nous-mêmes à la fin du 20e siècle) peuvent s'identifier au lecteur implicite. Une des tâches majeures de l'exégèse est de faciliter cette identification.

A l'analyse narrative se rattache une façon nouvelle d'apprécier la portée des textes. Alors que la méthode historico-critique considère plutôt le texte comme une "fenêtre", qui permet de se livrer à des observations sur telle ou telle époque (non seulement sur les faits racontés, mais aussi sur la situation de la communauté pour laquelle ils ont été racontés), on souligne que le texte fonctionne également comme un "miroir", en ce sens qu'il met en place une certaine image de monde - le "monde du récit", - qui exerce son influence sur les façons de voir du lecteur et porte celui-ci à adopter certaines valeurs plutôt que d'autres.

A ce genre d'étude, typiquement littéraire, la réflexion théologique s'est associée, en considérant les conséquences que comporte, pour l'adhésion de foi, la nature du récit - et donc de témoignage

- de l'écriture Sainte et en déduisant de là une herméneutique de type pratique et pastoral. On réagit de cette manière contre la réduction du texte inspiré à une série de thèses théologiques, formulées souvent selon des catégories et un langage non-scripturaires. On demande à l'exégèse narrative de réhabiliter, en des contextes historiques nouveaux, les modes de communication et de signification propres au récit biblique, afin de mieux ouvrir la voie à son efficacité pour le salut. On insiste sur la nécessité de "raconter le salut" (aspect "informatif" du récit) et de "raconter en vue du salut" (aspect "performatif"). Le récit biblique, en effet, contient, - explicitement ou implicitement selon les cas -, un appel existentiel adressé au lecteur.

Pour l'exégèse de la Bible, l'analyse narrative Présente une utilité évidente car elle correspond à la nature narrative d'un très grand nombre de textes bibliques. Elle Peut contribuer à faciliter le passage, souvent malaisé, entre le sens du texte dans son contexte historique, - tel que la méthode historicocritique cherche à le définir, - et la portée du texte pour le lecteur d'aujourd'hui. En contrepartie, la distinction entre "auteur réel" et "auteur implicite" augmente la complexité des problèmes d'interprétation.

En s'appliquant aux textes de la Bible, l'analyse narrative ne peut se contenter de plaquer sur ceux-ci des modèles préétablis. Elle doit bien plutôt s'efforcer de correspondre à leur spécificité. Son approche synchronique des textes demande à être complétée par des études diachroniques. Elle doit, d'autre part, se garder d'une possible tendance à exclure toute élaboration doctrinale des données que contiennent les récits de la Bible. Elle se trouverait alors en désaccord avec la tradition biblique elle-même, qui pratique ce genre d'élaboration, et avec la tradition ecclésiale, qui a continué dans cette voie. Il convient enfin de noter qu'on ne peut pas considérer l'efficacité existentielle subjective de la Parole de Dieu transmise narrativement comme un critère suffisant de la vérité de sa compréhension.

## 3. Analyse sémiotique

Parmi les méthodes dites synchroniques, c'est-à-dire qui se concentrent sur l'étude du texte biblique tel qu'il se donne à lire dans son état final, se place l'analyse sémiotique, qui, depuis une vingtaine d'années, s'est grandement développée dans certains milieux. D'abord appelée du terme général de "structuralisme", cette méthode peut réclamer comme ancêtre le linguiste suisse Ferdinand de Saussure qui, au début de ce siècle, a élaboré la théorie selon laquelle toute langue est un système de relations qui obéit à des règles déterminées. Plusieurs linguistes et littéraires ont eu une influence marquante dans l'évolution de la méthode. La plupart des biblistes qui utilisent la sémiotique pour l'étude de la Bible se réclament de Algirdas J. Greimas et de l'école de Paris dont il est le fondateur. Des approches ou méthodes analogues, fondées sur la linguistique moderne, se développent ailleurs. C'est la méthode de Greimas que nous allons présenter et analyser brièvement.

La sémiotique repose sur trois principes ou présupposés principaux:

Principe d'immanence: chaque texte forme un tout de signification; l'analyse considère tout le texte, mais seulement le texte; elle ne fait Pas appel à des données "extérieures", tels que l'auteur, les destinataires, les événements racontés, l'histoire de la rédaction.

Principe de structure du sens: il n'y a de sens que par et dans la relation, spécialement la relation de différence; l'analyse d'un texte consiste donc à établir le réseau de relations (d'opposition, d'homologation... ) entre les éléments, à partir duquel le sens du texte se construit. Principe de la grammaire du texte: chaque texte respecte une grammaire, c'est-à-dire un certain nombre de règles ou structures; dans un ensemble de phrases appelé discours, il y a différents niveaux ayant chacun leur grammaire.

Le contenu global d'un texte peut être analysé sur trois niveaux différents:

Le niveau narratif: On étudie, dans le récit, les transformations qui font passer de l'état initial à l'état terminal. A l'intérieur d'un parcours narratif, l'analyse cherche à retracer les diverses phases, logiquement fiées entre elles, qui marquent la transformation d'un état en un autre. Dans chacune de ces phases, on précise les rapports entre les "rôles" remplis par des "actants" qui déterminent les états et produisent les transformations.

Le niveau discursif: L'analyse consiste en trois opérations:

(a) le repérage et le classement des figures, c'est-à-dire des éléments de signification d'un texte (acteurs, temps et lieux); (b) l'établissement des parcours de chaque figure dans un texte pour déterminer la manière dont ce texte l'utilise (c) la recherche des valeurs thématiques des figures. Cette dernière opération consiste à cerner "au nom de quoi" (= valeur) les figures suivent, dans ce texte déterminé, tel parcours.

Le niveau logico-sémantique: C'est le niveau dit profond. Il est aussi le plus abstrait. Il procède du postulat que des formes logiques et signifiantes sont sous-jacentes aux organisations narratives et discursives de tout discours. L'analyse à ce niveau consiste à préciser la logique qui gère les articulations fondamentales des parcours narratifs et figuratifs d'un texte. Pour ce faire, un instrument est souvent employé, appelé le "carré sémiotique", figure utilisant les rapports entre deux termes "contraires" et deux termes "contradictoires" (par ex. blanc et noir; blanc et non-blanc, noir et non-noir).

Les théoriciens de la méthode sémiotique ne cessent d'y apporter des développements nouveaux. Les recherches présentes portent notamment sur l'énonciation et sur l'intertextualité. Appliquée d'abord aux textes narratifs de l'écriture, qui s'y prêtent plus facilement, la méthode est de plus en plus utilisée pour d'autres types de discours bibliques.

La description donnée de la sémiotique et surtout l'énoncé de ses présupposés laissent déjà percevoir les apports et les limites de cette méthode. En rendant plus attentif au fait que chaque texte biblique est un tout cohérent, qui obéit à des mécanismes linguistiques précis, la sémiotique contribue à notre compréhension de la Bible, Parole de Dieu exprimée en langage humain.

La sémiotique ne peut être utilisée pour l'étude de la Bible que si on sépare cette méthode d'analyse de certains présupposés développés dans la philosophie structuraliste, c'est-à-dire la négation des sujets et de la référence extra-textuelle. La Bible est une Parole sur le réel, que Dieu a prononcée dans une histoire, et qu'il nous adresse aujourd'hui par l'intermédiaire d'auteurs humains. L'approche sémiotique doit être ouverte à l'histoire: celle des acteurs des textes d'abord; celle de leurs auteur et de leurs lecteurs ensuite. Le risque est grand, chez les utilisateurs de l'analyse sémiotique, d'en rester à une étude formelle du contenu et de ne pas dégager le message des textes.

Si elle ne se perd pas dans les arcanes d'un langage compliqué et est enseignée en termes simples dans ses éléments principaux, l'analyse sémiotique peut donner aux chrétiens le goût d'étudier le texte biblique et de découvrir certaines de ses dimensions de sens sans posséder toutes les connaissances historiques se rapportant à la production du texte et à son monde socioculturel. Elle peut ainsi s'avérer utile dans la pastorale elle-même, pour une certaine appropriation de l'écriture en des milieux nonspécialisés.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('0ca70f80-f422-5f5b-b0a5-53c54b06c8bf:6', '0ca70f80-f422-5f5b-b0a5-53c54b06c8bf', 6, $bl$C. Approches basées sur la Tradition$bl$, $bl$Bien qu'elles se différencient de la méthode historico-critique par une plus grande attention à l'unité interne des textes étudiés, les méthodes littéraires que nous venons de présenter demeurent insuffisantes Pour l'interprétation de la Bible, car elles considèrent chaque écrit isolément. Or la Bible ne se présente pas comme un assemblage de textes dépourvus de relations entre eux, mais comme un ensemble de témoignages d'une même grande Tradition. Pour correspondre pleinement à l'objet de son étude, l'exégèse biblique doit tenir compte de ce fait. Telle est la perspective adoptée par plusieurs approches qui développent actuellement.

## 1. Approche canonique

Constatant que la méthode historico-critique éprouve parfois des difficultés à atteindre, dans ses conclusions, le niveau théologique, l'approche "canonique", née aux états-Unis il y a une vingtaine d'années, entend mener à bien une tâche théologique d'interprétation, en partant du cadre explicite de la foi: la Bible dans son ensemble.

Pour ce faire, elle interprète chaque texte biblique à la lumière du Canon des écritures, c'est-àdire de la Bible en tant que reçue comme norme de foi par une communauté de croyants. Elle cherche à situer chaque texte à l'intérieur de l'unique dessein de Dieu, dans le but d'aboutir à une actualisation de l'écriture pour notre temps. Elle ne prétend pas se substituer à la méthode historico-critique, mais elle souhaite la compléter.

Deux points de vue différents ont été proposés:

Brevard S. Childs centre son intérêt sur la forme canonique finale du texte (livre ou collection), forme acceptée par la communauté comme faisant autorité pour exprimer sa foi et diriger sa vie.

Plus que sur la forme finale et stabilisée du texte, James A. Sanders porte son attention sur le "processus canonique" ou développement progressif des écritures auxquelles la communauté croyante a reconnu une autorité normative. L'étude critique de ce processus examine comment les anciennes traditions ont été réutilisées dans de nouveaux contextes, avant de constituer un tout à la fois stable et adaptable, cohérent et unissant des données divergentes, dans lequel la communauté de foi puise son identité. Des procédés herméneutiques ont été mis en oeuvre au cours de ce processus et le sont encore après la fixation du canon; ils sont souvent de genre midrashique, servant à actualiser le texte biblique. Elles favorisent une constante interaction entre la communauté et ses écritures, faisant appel à une interprétation qui vise à rendre contemporaine la tradition.

L'approche canonique réagit avec raison contre la valorisation exagérée de ce qui est supposé être originel et primitif, comme si cela seul était authentique. L'écriture inspirée est bien l'écriture telle que l'église l'a reconnue comme règle de sa foi. On peut insister, à ce propos, soit sur la forme finale dans laquelle se trouve actuellement chacun des livres, soit sur l'ensemble qu'ils constituent comme Canon. Un livre ne devient biblique qu'à la lumière du Canon tout entier. La communauté croyante est effectivement le contexte adéquat pour l'interprétation des textes canoniques. La foi et l'Esprit Saint y enrichissent l'exégèse; l'autorité ecclésiale, qui s'exerce au service de la communauté, doit veiller ce que l'interprétation reste fidèle à la grande Tradition qui a produit les textes (cf. Dei Verbum, 10).

L'approche canonique se trouve aux prises avec plus d'un problème, surtout lorsqu'elle cherche à définir le "processus canonique". A partir de quand peut-on dire qu'un texte est canonique? Il semble admissible de le dire dès que la communauté attribue à un texte une autorité normative, même avant la fixation définitive de ce texte. On peut parler d'une herméneutique "canonique" dès lors que la répétition des traditions, qui s'effectue en tenant compte des aspects nouveaux de la situation (religieuse, culturelle, théologique), maintient l'identité du message. Mais une question se pose: le processus d'interprétation qui a conduit à la formation du Canon doit-il être reconnu comme règle d'interprétation de l'écriture jusqu'à nos jours?

D'autre part, les rapports complexes entre le Canon juif des écritures et le Canon chrétien suscitent de nombreux problèmes pour l'interprétation. L'Eglise chrétienne a reçu comme "Ancien Testament" les écrits qui avaient autorité dans la communauté juive hellénistique, mais certains de ceux-ci sont absents de la Bible hébraïque ou s'y présentent sous une forme différente. Le corpus est donc différent. De ce fait, l'interprétation canonique ne peut être identique, puisque chaque texte doit se lire en relation avec l'ensemble du corpus. Mais, surtout, l'église fit l'Ancien Testament à la lumière de l'événement pascal, - mort et résurrection du Christ Jésus, - qui apporte une radicale nouveauté et donne, avec une autorité souveraine, un sens décisif et définitif aux écritures (cf. Dei Verbum, 4). Cette nouvelle détermination de sens fait partie intégrante de la foi chrétienne. Elle ne doit pourtant pas ôter toute consistance à l'interprétation canonique antérieure, celle qui a précédé la Pâque chrétienne, car il faut respecter chaque étape de l'histoire du salut. Vider de sa substance l'Ancien Testament serait priver le Nouveau Testament de son enracinement dans l'histoire.

## 2. Approche par le recours aux traditions juives d'interprétation

L'Ancien Testament a pris sa forme finale dans le Judaïsme des quatre ou cinq derniers siècles qui ont précédé l'ère chrétienne. Ce judaïsme a aussi été le milieu d'origine du Nouveau Testament et de l'église naissante. De nombreuses études d'histoire juive ancienne et notamment les recherches suscitées par les découvertes de Qumran ont mis en relief la complexité du monde juif, en terre d'Israël et dans la diaspora, tout au long de cette période.

C'est dans ce monde qu'a commencé l'interprétation de l'écriture. Un des plus anciens témoins de l'interprétation juive de la Bible 'est la traduction grecque des Septante. Les Targoumirn araméens constituent un autre témoignage du même effort, qui s'est poursuivi jusqu'à nos jours, accumulant une somme prodigieuse de procédés savants pour la conservation du texte de l'Ancien Testament et pour l'explication du sens des textes bibliques. De tout temps, les meilleurs exégètes chrétiens, depuis Origène et S. Jérôme, ont cherché à tirer profit de l'érudition biblique juive pour une meilleure intelligence de l'écriture. De nombreux exégètes modernes suivent cet exemple.

Les traditions juives anciennes permettent, en particulier, de mieux connaître la Septante, Bible juive, devenue ensuite la première partie de la Bible chrétienne pendant au moins les quatre premiers siècles de l'église et en Orient jusqu'à nos jours. La littérature juive extra-canonique, appelée apocryphe ou intertestamentaire, abondante et diversifiée, est une source importante pour l'interprétation du Nouveau Testament. Les procédés variés d'exégèse pratiqués par le judaïsme des différentes tendances se retrouvent dans l'Ancien Testament lui-même, par ex. dans les Chroniques par rapport aux Livres des Rois, et dans le Nouveau Testament, par ex. dans certains raisonnements scripturaires de S. Paul. La diversité des formes (paraboles, allégories, anthologies et centons, relectures, Presher rapprochements entre textes éloignés, psaumes et hymnes, visions, révélations et songes, compositions sapientiales) est commune à l'Ancien et au Nouveau Testament ainsi qu'à la littérature de tous les milieux juifs avant et après le temps de Jésus. Les Targournim et les Midrashim représentent l'homilétique et l'interprétation biblique de larges secteurs du judaïsme des premiers siècles.

De nombreux exégètes de l'Ancien Testament demandent en outre aux commentateurs, grammairiens et lexicographes juifs médiévaux et plus récents des lumières pour l'intelligence de passages obscurs ou de mots rares et uniques. Plus souvent qu'autrefois apparaissent aujourd'hui des références à ces ouvrages juifs dans la discussion exégétique.

La richesse de l'érudition juive mise au service de la Bible, depuis ses origines dans l'antiquité jusqu'à nos jours, est une aide de première valeur pour l'exégèse des deux Testaments, à condition toutefois de l'employer à bon escient. Le Judaïsme ancien était d'une grande diversité. La forme pharisienne, qui a prévalu ensuite dans le rabbinisme, n'était pas la seule. Les textes juifs antiques s'échelonnent sur plusieurs siècles; il est important de les situer chronologiquement avant de procéder à des comparaisons. Surtout, le cadre d'ensemble des communautés juives et chrétiennes est fondamentalement différent: du côté juif selon des formes très variées, il s'agit d'une religion qui définit un peuple et une pratique de vie à partir d'un écrit révélé et d'une tradition orale, tandis que du côté chrétien, c'est la foi au Seigneur Jésus, mort, ressuscité et désormais vivant, Messie et Fils de Dieu, qui rassemble une communauté. Ces deux points de départ créent, pour l'interprétation des écritures, deux contextes qui, malgré beaucoup de contacts et de similitudes, sont radicalement différents.

## 3. Approche par l'histoire des effets du texte

Cette approche repose sur deux principes: a) un texte ne devient une oeuvre littéraire que s'il rencontre des lecteurs qui lui donnent vie en se l'appropriant; b) cette appropriation du texte, qui peut s'effectuer de façon individuelle ou communautaire et prendre forme en différents domaines (littéraire, artistique, théologique, ascétique et mystique), contribue à faire mieux comprendre le texte lui-même.

Sans être tout à fait inconnue de l'antiquité, cette approche s'est développée entre 1960 et 1970 dans les études littéraires, lorsque la critique s'est intéressée aux rapports entre le texte et ses lecteurs. L'exégèse biblique ne pouvait que tirer bénéfice de cette recherche, d'autant plus que l'herméneutique philosophique affirmait de son côté la nécessaire distance entre l'oeuvre et son auteur, ainsi qu'entre l'oeuvre et ses lecteurs. Dans cette perspective, on a commencé à faire entrer dans le travail d'interprétation l'histoire de l'effet provoqué par un livre ou un passage de l'écriture ("Wirkungsgeschichte"). On s'efforce de mesurer l'évolution de l'interprétation au cours du temps en fonction des préoccupations des lecteurs et d'évaluer l'importance du rôle de la tradition pour éclairer le sens des textes bibliques.

La mise en présence du texte et de ses lecteurs suscite une dynamique, car le texte exerce un rayonnement et provoque des réactions. Il fait retentir un appel, qui est entendu par les lecteurs individuellement ou en groupes. Le lecteur n'est d'ailleurs jamais un sujet isolé. Il appartient à un espace social et se situe dans une tradition. Il vient au texte avec ses questions, opère une sélection, propose une interprétation et, finalement, il peut créer une autre oeuvre ou prendre des initiatives qui s'inspirent directement de sa lecture de l'écriture.

Les exemples d'une telle approche sont déjà nombreux. L'histoire de la lecture du Cantique des Cantiques en offre un excellent témoignage; elle montre comment ce livre a été reçu à l'époque des Pères de l'église, dans le milieu monastique latin au Moyen Age ou encore chez un mystique comme St Jean de la Croix; elle permet ainsi de mieux découvrir toutes les dimensions de sens de cet écrit. De même dans le Nouveau Testament, il est possible et utile d'éclairer le sens d'une péricope (par ex., celle du jeune homme riche en Mt 19,16-26) en montrant sa fécondité au cours de l'histoire de l'église.

Mais l'histoire atteste aussi l'existence de courants d'interprétations tendancieuses et fausses, aux effets néfastes, poussant, par exemple, à l'antisémitisme ou à d'autres discriminations raciales ou encore à des illusions millénaristes. On voit par là que cette approche ne peut pas être une discipline autonome. Un discernement est nécessaire. On doit se garder de privilégier tel ou tel moment de l'histoire des effets d'un texte pour en faire l'unique règle de son interprétation.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('0ca70f80-f422-5f5b-b0a5-53c54b06c8bf:7', '0ca70f80-f422-5f5b-b0a5-53c54b06c8bf', 7, $bl$D. Approches par les sciences humaines$bl$, $bl$Pour se communiquer, la Parole de Dieu a pris racine dans la vie de groupes humains (cf. Si 24,12) et elle s'est frayé un chemin à travers les conditionnements psychologiques des diverses personnes qui ont composé les écrits bibliques. Il s'ensuit que les sciences humaines - en particulier, la sociologie, l'anthropologie et la psychologie -peuvent contribuer à une meilleure compréhension de certains aspects des textes. Il convient, cependant, de remarquer que plusieurs écoles existent, avec des divergences notables sur la nature même de ces sciences. Cela dit, un bon nombre d'exégètes ont tirés récemment profit de ce genre de recherches

## 1. Approche sociologique

Les textes religieux sont liés par un rapport de relation réciproque aux sociétés dans lesquelles ils prennent naissance. Cette constatation vaut évidemment pour les textes bibliques. En conséquence, l'étude critique de la Bible nécessite une connaissance aussi exacte que possible des comportements sociaux qui caractérisaient les divers milieux dans lesquelles les traditions bibliques se sont formées. Ce genre d'information socio-historique doit être complété par une explication sociologique correcte, qui interprète scientifiquement, dans chaque cas, la portée des conditions sociales d'existence.

Dans l'histoire de l'exégèse, le point de vue sociologique a trouvé place depuis longtemps. L'attention que la "Formgeschichte" a accordée au milieu d'origine des textes ("Sitz im Leben") en est un témoignage: on reconnaît que les traditions bibliques portent la marque des milieux socioculturels qui les ont transmises. Dans le premier tiers du 20e siècle l'école de Chicago a étudié la situation socio-historique de la chrétienté primitive, donnant ainsi à la critique historique une impulsion appréciable dans cette direction. Au cours des vingt dernières années (1970-1990), l'approche sociologique des textes bibliques est devenue partie intégrante de l'exégèse.

Nombreuses sont les questions qui se posent en ce domaine pour l'exégèse de l'Ancien Testament. On doit se demander, par exemple, quelles sont les diverses formes d'organisation sociale et religieuse qu'Israël a connues au cours de son histoire. Pour la période antérieure à la formation d'un état, est-ce que le modèle ethnologique d'une société acéphale segmentaire fournit une base de départ satisfaisante? Comment est-on passé d'une figue de tribus, sans grande cohésion, à un état organisé en monarchie et, de là, à une communauté basée simplement sur des liens religieux et généalogiques? Quelles transformations économiques, militaires et autres furent provoquées dans la structure de la société par le mouvement de centralisation politique et religieuse qui conduisit à la monarchie? L'étude des normes de comportement dans l'Ancien Orient et en Israël ne contribue-t-elle pas plus efficacement à l'intelligence du Décalogue que les tentatives purement littéraires de reconstruction d'un texte primitif?

Pour l'exégèse du Nouveau Testament, les questions sont évidemment différentes. Citons-en quelquesunes: pour expliquer le genre de vie adopté avant Pâques par Jésus et ses disciples, quelle valeur peut-on accorder à la théorie d'un mouvement de charismatiques itinérants, vivant sans domicile, ni famille, ni biens? Une relation de continuité, basée sur l'appel de Jésus à marcher à sa suite, s'est-elle maintenue entre l'attitude de détachement radical, adoptée par Jésus, et celle du mouvement chrétien après Pâques, dans les milieux les plus divers de la chrétienté primitive? Que savons-nous de la structure sociale des communautés pauliniennes, compte tenu, en chaque cas, de la culture urbaine correspondante?

En général, l'approche sociologique donne une plus grande ouverture au travail exégétique et comporte beaucoup d'aspects positifs. La connaissance des données sociologiques qui contribuent à faire comprendre le fonctionnement économique, culturel et religieux du monde biblique est indispensable à la critique historique. La tâche, qui incombe à l'exégèse, de bien entendre le témoignage de foi de l'église apostolique ne peut être menée à bien de façon rigoureuse sans une recherche scientifique qui étudie les étroits rapports des textes du Nouveau Testament avec le "vécu" social de l'église primitive. L'utilisation des modèles fournis par la science sociologique assure aux recherches des historiens sur les époques bibliques une remarquable capacité de renouvellement, mais il faut, naturellement, que les modèles soient modifiés en fonction de la réalité étudiée.

Il y a lieu de signaler quelques risques que l'approche sociologique fait courir à l'exégèse. En effet, si le travail de la sociologie consiste à étudier des sociétés vivantes, il faut s'attendre à des difficultés lorsqu'on veut appliquer ses méthodes à des milieux historiques qui appartiennent à un lointain passé. Les textes bibliques et extrabibliques ne fournissent pas forcément une documentation suffisante pour donner une vue d'ensemble de la société de l'époque. Par ailleurs, la méthode sociologique tend à accorder aux aspects économiques et institutionnels de l'existence humaine plus d'attention qu'à ses dimensions personnelles et religieuses.

## 2. Approche par l'anthropologie culturelle

L'approche des textes bibliques qui utilise les recherches d'anthropologie culturelle est en rapport étroit avec l'approche sociologique. La distinction de ces deux approches se situe à la fois au niveau de la sensibilité, à celui de la méthode et à celui des aspects de la réalité qui retiennent l'attention. Tandis que l'approche sociologique - nous venons de le dire - étudie surtout les aspects économiques et institutionnels, l'approche anthropologique s'intéresse à un vaste ensemble d'autres aspects qui se reflètent dans le langage, l'art, la religion, mais aussi dans les vêtements, les ornements, les fêtes, les danses, les mythes, les légendes et tout ce qui concerne l'ethnographie.

En général, l'anthropologie culturelle cherche à définir les caractéristiques des différents types d'hommes dans leur milieu social, - comme, par exemple, l'homme méditerranéen, - avec tout ce que cela implique d'étude du milieu rural ou urbain et d'attention aux valeurs reconnues par la société (honneur et déshonneur, secret, fidélité, tradition, genre d'éducation et d'écoles), à la façon dont s'exerce le contrôle social, aux idées qu'on a de la famille, de la maison, de la parenté, à la situation de la femme, aux binômes institutionnels (patron - client, propriétaire -locataire, bienfaiteur - bénéficiaire, homme libre - esclave), sans oublier la conception du sacré et du profane, les tabous, le rituel de passage d'une situation à une autre, la magie, l'origine des ressources, du pouvoir, de l'information, etc.

Sur la base de ces divers éléments, on constitue des typologies et des "modèles", communs à plusieurs cultures.

Ce genre d'études peut évidemment être utile pour l'interprétation des textes bibliques et il est effectivement utilisé dans les conceptions de la parenté dans l'Ancien Testament, la position de la femme dans la société israélite l'influence des rites agraires, etc. Dans les textes qui rapportent l'enseignement de jésus, par exemple les paraboles, beaucoup de détails peuvent être éclairés grâce à cette approche. Il en est de même pour des conceptions fondamentales, comme celle du règne de Dieu, ou pour la façon de concevoir le temps dans l'histoire du salut, ainsi que pour les processus d'agglutination des communautés primitives. Cette approche permet de mieux distinguer les éléments permanents du message biblique qui ont leur fondement dans la nature humaine, et les déterminations contingentes, dues à des cultures particulières. Toutefois, pas plus que d'autres approches particulières, cette approche n'est en mesure, par elle-même de rendre compte des apports spécifiques de la Révélation. Il convient d'en être conscient au moment d'apprécier la portée de ses résultats.

## 3. Approches psychologiques et psychanalytiques

Psychologie et théologie n'ont jamais cessé d'être en dialogue l'une avec l'autre. L'extension moderne des recherches psychologiques à l'étude des structures dynamiques de l'inconscient a suscité de nouvelles tentatives d'interprétation des textes anciens, et donc aussi de la Bible. Des ouvrages entiers ont été consacrés l'interprétation Psychanalytique de textes bibliques. De vives discussions s'en sont suivies: dans quelle mesure et à quelles conditions des recherches psychologiques et psychanalytiques peuvent-elles contribuer à une compréhension plus profonde de l'écriture Sainte? Les études de psychologie et de psychanalyse apportent à l'exégèse biblique un enrichissement, car, grâce à elles, les textes de la Bible peuvent être mieux compris en tant qu'expériences de vie et règles de comportement. La religion, on le sait, est toujours dans une situation de débat avec l'inconscient. Elle participe, dans une très large mesure, à la correcte orientation des pulsions humaines. Les étapes que la critique historique parcourt méthodiquement ont besoin d'être complétées par une étude des divers niveaux de la réalité exprimée dans les textes. La psychologie et la psychanalyse s'efforcent d'avancer dans cette direction. Elles ouvrent la voie à une compréhension pluridimensionnelle de l'écriture, et elles aident à décoder le langage humain de la Révélation.

La psychologie et, d'une autre façon, la psychanalyse ont apporté, en particulier, une nouvelle compréhension du symbole. Le langage symbolique permet d'exprimer des zones de l'expérience religieuse qui ne sont pas accessibles au raisonnement purement conceptuel, mais ont une valeur pour la question de la vérité. C'est pourquoi une étude interdisciplinaire menée en commun par des exégètes et des psychologues ou des psychanalystes présente des avantages certains, fondés objectivement et confirmés dans la pastorale.

De nombreux exemples peuvent être cités, qui montrent la nécessité d'un effort commun des exégètes et des psychologues: pour éclairer le sens des rites du culte, des sacrifices, des interdits, pour expliquer le langage imagé de la Bible, la portée métaphorique des récits de miracles, les ressorts dramatiques des visions et auditions apocalyptiques. Il ne s'agit pas simplement de décrire le langage symbolique de la Bible, mais de saisir sa fonction de révélation et d'interpellation: la réalité "numineuse" de Dieu y entre en contact avec l'homme.

Le dialogue entre exégèse et psychologie ou psychanalyse en vue d'une meilleure compréhension de la Bible doit évidemment être critique et respecter les frontières de chaque discipline. En tout état de cause, une psychologie ou une psychanalyse qui serait athée se mettrait dans l'incapacité de rendre compte des données de la foi. Utiles pour préciser l'étendue de la responsabilité humaine, psychologie et psychanalyse ne doivent pas éliminer la réalité du péché et du salut. On doit, par ailleurs, se garder de confondre religiosité spontanée et révélation biblique ou de porter atteinte au caractère historique du message de la Bible, lequel lui assure une valeur d'événement unique.

Remarquons, en outre, qu'on ne peut pas parler de "l'exégèse psychanalytique" comme s'il n'y en avait qu'une seule. Il existe, en réalité, provenant des divers domaines de la psychologie et des diverses écoles, une multitude de connaissances susceptibles d'apporter des lumières utiles à l'interprétation humaine et théologique de la Bible. Absolutiser telle ou telle position de l'une des écoles ne favorise pas la fécondité de l'effort commun, mais lui est plutôt nuisible.

Les sciences humaines ne se réduisent pas à la sociologie, à l'anthropologie culturelle et à la psychologie. D'autres disciplines peuvent aussi avoir leur utilité pour l'interprétation de la Bible. Dans tous ces domaines, il faut respecter les compétences et reconnaître qu'il est peu fréquent qu'une même personne soit à la fois qualifiée en exégèse et en l'une ou l'autre des sciences humaines.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('0ca70f80-f422-5f5b-b0a5-53c54b06c8bf:8', '0ca70f80-f422-5f5b-b0a5-53c54b06c8bf', 8, $bl$E. Approches contextuelles$bl$, $bl$L'interprétation d'un texte est toujours dépendante de la mentalité et des préoccupations de ses lecteurs. Ceux-ci accordent une attention privilégiée à certains aspects et, sans même y penser, en négligent d'autres. Il est donc inévitable que des exégètes adoptent, dans leurs travaux, des points de vue nouveaux correspondant à des courants de pensée contemporains qui n'ont pas, jusqu'ici, obtenu une place suffisante. Il convient qu'ils le fassent avec discernement critique. Actuellement, les mouvements de libération et le féminisme retiennent particulièrement l'attention.

## 1 . Approche libérationiste

La théologie de la libération est un phénomène complexe qu'il ne faut pas simplifier indûment. Comme mouvement théologique, il se consolide au début des années '70. Son point de départ, en plus des circonstances économiques, sociales et politiques des pays d'Amérique Latine, se trouve en deux grands événements ecclésiaux: le 2e Concile du Vatican, avec sa volonté déclarée d'aggiornamentoet d'orientation du travail pastoral de l'église vers les besoins du monde actuel, et la 2e Conférence Générale de l'épiscopat d'Amérique Latine à Medellin en 1968, qui a appliqué les enseignements du Concile aux besoins de l'Amérique Latine. Le mouvement s'est propagé aussi en d'autres parties du monde (Afrique, Asie, population noire des états-Unis).

Il est difficile de discerner s'il existe "une" théologie de la libération et d'en définir la méthode. Il l'est tout autant de déterminer adéquatement sa façon de lire la Bible pour en indiquer ensuite les apports et les limites. On peut dire qu'elle n'adopte pas une méthode spéciale. Mais, partant de points de vue socioculturels et politiques propres, elle pratique une lecture biblique orientée en fonction des besoins du peuple, qui cherche dans la Bible la nourriture de sa foi et de sa vie.

Au lieu de se contenter d'une interprétation objectivante, qui se concentre sur ce que dit le texte situé dans son contexte d'origine, on cherche une lecture qui naisse de la situation vécue par le peuple. Si celui-ci vit en des circonstances d'oppression, à faut recourir à la Bible pour y chercher la nourriture capable de le soutenir dans ses luttes et ses espérances. La réalité présente ne doit pas être ignorée, mais au contraire affrontée, en vue de l'éclairer à la lumière de la Parole. De cette lumière proviendra la praxis chrétienne authentique, tendant à la transformation de la société au moyen de la justice et de l'amour. Dans la foi, l'écriture se transforme en facteur de dynamisme de libération intégrale.

Les principes sont les suivants:

Dieu est présent dans l'histoire de son peuple pour le sauver. Il est le Dieu des pauvres, qui ne peut tolérer l'oppression ni l'injustice.

C'est pourquoi l'exégèse ne peut pas être neutre mais doit prendre partie, à la suite de Dieu, pour les pauvres et s'engager dans le combat pour la libération des opprimés.

La participation à ce combat permet précisément de faire apparaître des sens qui ne se découvrent que lorsque les textes bibliques sont lus dans un contexte de solidarité effective avec les opprimés.

Puisque la libération des opprimés est un processus collectif, la communauté des pauvres est le meilleur destinataire pour recevoir la Bible comme parole de libération. En Outre, les textes bibliques ayant été écrits pour des communautés, c'est à des communautés que la lecture de la Bible est confiée en premier lieu. La Parole de Dieu est pleinement actuelle grâce surtout à la capacité que possèdent des "événements fondateurs'' (la sortie d'égypte, la passion et la résurrection de Jésus) de susciter de nouvelles réalisations au cours de l'histoire.

La théologie de la libération comprend des éléments dont la valeur est indubitable: le sens profond de la Présence de Dieu qui sauve; l'insistance sur la dimension communautaire de la foi; l'urgence d'une praxis libératrice enracinée dans la justice et dans l'amour; une relecture de la Bible qui cherche à faire de la Parole de Dieu la lumière et la nourriture du Peuple de Dieu au milieu de ses luttes et de ses espérances. Ainsi est soulignée la pleine actualité du texte inspiré.

Mais une lecture aussi engagée de la Bible comporte des risques. Comme elle est liée à un mouvement en pleine évolution, les remarques qui suivent ne peuvent être que provisoires.

Cette lecture se concentre sur des textes narratifs et Prophétiques qui éclairent des situations d'oppression et qui inspirent une praxis tendant à un changement social; ici ou là elle a pu être partiale, ne donnant pas autant d'attention à d'autres textes de la Bible. Il est exact que l'exégèse ne peut pas être neutre, mais elle doit aussi se garder d'être unilatérale. Par ailleurs, l'engagement social et politique n'est pas la tâche directe de l'exégète.

En voulant insérer le message biblique dans le contexte socio-politique, des théologiens et des exégètes ont été amenés à recourir à des instruments d'analyse de la réalité sociale. Dans cette perspective, certains courants de la théologie de la libération ont fait une analyse inspirée de doctrines matérialistes et c'est dans ce cadre qu'ils ont aussi lu la Bible, ce qui n'a pas manqué de faire question, notamment en ce qui concerne le principe marxiste de la lutte des classes.

Sous la pression d'énormes problèmes sociaux, l'accent a été mis davantage sur une eschatologie terrestre, parfois au détriment de la dimension eschatologique transcendante de l'écriture.

Les changements sociaux et politiques conduisent cette approche à se poser de nouvelles questions et à chercher de nouvelles orientations. Pour son développement ultérieur et sa fécondité dans l'église, un facteur décisif sera la mise au clair de ses présupposés herméneutiques, de ses méthodes et de sa cohérence avec la foi et la Tradition de l'ensemble de l'église.

## 2. Approche féministe

L'herméneutique biblique féministe a pris naissance vers la fin du 19e siècle aux états-Unis, dans le contexte socio-culturel de la lutte pour les droits de la femme, avec le comité de révision de la Bible. Celui-ci produisit "The Woman's Bible" en deux volumes (New York 1885, 1898). Ce courant s'est manifesté avec une vigueur nouvelle et a eu un énorme développement à partir des années 70, en liaison avec le mouvement de la libération de la femme, surtout en Amérique du Nord. A proprement parler, on doit distinguer plusieurs herméneutiques bibliques féministes, car les approches utilisées sont très diverses. Leur unité provient de leur thème commun, la femme, et du but poursuivi: la libération de la femme et la conquête de droits égaux à ceux de l'homme.

Il y a lieu de mentionner ici trois formes principales de l'herméneutique biblique féministe: la forme radicale, la forme néo-orthodoxe et la forme critique.

La forme radicale refuse complètement l'autorité de la Bible, en disant qu'elle a été produite par des hommes en vue d'assurer la domination de l'homme sur la femme (androcentrisme).

La forme néo-orthodoxe accepte la Bible comme prophétique et susceptible de servir, dans la mesure où elle prend parti pour les faibles et donc aussi pour la femme; cette orientation est adoptée comme "canon dans le canon", pour mettre en lumière tout ce qui est en faveur de la libération de la femme et de ses droits.

La forme critique utilise une méthodologie subtile et cherche à redécouvrir la position et le rôle de la femme chrétienne dans le mouvement de Jésus et dans les églises pauliniennes. A cette époque, on aurait adopté l'égalitarisme. Mais cette situation aurait été masquée, en majeure partie, dans les écrits du Nouveau Testament et davantage encore par la suite, le patriarcalisme et l'androcentrisme ayant progressivement prévalu.

L'herméneutique féministe n'a pas élaboré une méthode nouvelle. Elle se sert des méthodes courantes d'exégèse, spécialement de la méthode historico-critique. Mais elle ajoute deux critères d'investigation. Le premier est le critère féministe, emprunté au mouvement de libération de la femme, dans la ligne du mouvement plus général de la théologie de la libération. Il utilise une herméneutique du soupçon: l'histoire étant régulièrement écrite par les vainqueurs, il y a lieu, pour rejoindre la vérité, de ne pas se fier aux textes, mais d'y chercher des indices qui révèlent autre chose.

Le second critère est sociologique; il se base sur l'étude des sociétés des temps bibliques, de leur stratification sociale et de la position qu'y occupait la femme.

Pour ce qui concerne les écrits néotestamentaires, l'objet de l'étude, en définitive, n'est pas la conception de la femme exprimée dans le Nouveau Testament, mais la reconstruction historique de deux situations différentes de la femme au premier siècle, celle qui était habituelle dans la société juive et gréco-romaine et celle, innovatrice, instituée dans le mouvement de Jésus et les églises pauliniennes, où on aurait formé "une communauté de disciples de Jésus, tous égaux". Un des appuis invoqués pour fonder cette vision des choses est le texte de Ga 3,28. L'objectif est de redécouvrir pour le présent l'histoire oubliée du rôle de la femme dans l'église des origines.

Nombreux sont les apports positifs qui proviennent de l'exégèse féministe. Les femmes ont ainsi pris une part plus active à la recherche exégétique. Elles ont réussi, souvent mieux que les hommes, à percevoir la présence, la signification et le rôle de la femme dans la Bible, dans l'histoire des origines chrétiennes et dans l'église. L'horizon culturel moderne, grâce à sa plus grande attention à la dignité de la femme et au rôle de celle-ci dans la société et dans l'église fait qu'on adresse au texte biblique des interrogations nouvelles, occasions de nouvelles découvertes. La sensibilité féminine porte à déceler et à corriger certaines interprétations courantes, qui étaient tendancieuses et visaient à justifier la domination de l'homme sur la femme.

En ce qui concerne l'Ancien Testament, plusieurs études se sont efforcées d'arriver à une meilleure compréhension de l'image de Dieu. Le Dieu de la Bible n'est pas la projection d'une mentalité patriarcale. Il est Père, mais il est aussi Dieu de tendresse et d'amour maternels.

Dans la mesure où l'exégèse féministe se fonde sur un parti pris, elle s'expose à interpréter les textes bibliques de façon tendancieuse et donc contestable. Pour prouver ses thèses, elle doit souvent, faute de mieux, recourir à des arguments ex silentio. Ceux-ci, on le sait, sont en général sujets à caution; ils ne peuvent jamais suffire à établir solidement une conclusion. D'autre part, la tentative faite pour reconstituer, grâce à des indices fugitifs discernés dans les textes, une situation historique que ces mêmes textes sont censés vouloir cacher, ne correspond plus à un travail d'exégèse proprement dit, Puisqu'elle conduit à rejeter le contenu des textes inspirés Pour leur préférer une. construction hypothétique différente.

L'exégèse féministe soulève souvent les questions de pouvoir l'église, qui sont, on le sait, objet de discussions et même affrontements. En ce domaine, l'exégèse féministe ne pourra être utile à l'église que dans la mesure où elle ne tombera pas dans les pièges qu'elle dénonce et où elle ne perdra pas de vue l'enseignement adressé par Jésus à tous ses disciples, hommes et femmes2.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('0ca70f80-f422-5f5b-b0a5-53c54b06c8bf:9', '0ca70f80-f422-5f5b-b0a5-53c54b06c8bf', 9, $bl$F. Lecture fondamentaliste$bl$, $bl$La lecture fondamentaliste part du principe que la Bible, étant de Dieu inspirée et exempte d'erreur, doit être lue et interprétée littéralement en tous ses détails. Mais par interprétation littérale" elle entend une interprétation primaire, c'est-à-dire excluant tout effort de compréhension de la Bible qui tienne compte de sa croissance historique et de son développement. Elle s'oppose donc à l'utilisation de la méthode historico-critique, comme de toute autre méthode scientifique d'interprétation de l'écriture.

La lecture fondamentaliste a eu son origine dans une préoccupation de fidélité au sens littéral de tire. Après le siècle des Lumières, elle s'est présentée, dans le protestantisme, comme une sauvegarde contre l'exégèse libérale. Le terme "fondamentaliste" se rattache directement au Congrès Biblique Américain qui s'est tenu à Niagara, dans l'Etat de New York, en 1895. Les exégètes protestants conservateurs y définirent "cinq points de fondamentalisme": l'inerrance verbale de l'écriture, la divinité du Christ, sa naissance virginale, la doctrine de l'expiation vicaire et la résurrection corporelle lors de la seconde venue du Christ. Lorsque la lecture fondamentaliste de la Bible se propagea en d'autres parties du monde, elle donna naissance à d'autres espèces de lectures, également "littéralistes", en Europe, Asie, Afrique et Amérique du sud. Ce genre de lecture trouve de plus en plus d'adhérents, au cours de la dernière partie du 20e siècle, dans des groupes religieux et des sectes ainsi que parmi les catholiques.

Bien que le fondamentalisme ait raison d'insister sur l'inspiration divine de la Bible, l'inerrance de la Parole de Dieu et les autres vérités bibliques incluses dans les cinq points fondamentaux, sa façon de présenter ces vérités s'enracine dans une idéologie qui n'est pas biblique, quoi qu'en disent ses représentants. Car elle exige une adhésion sans défaillance à des attitudes doctrinaires rigides et impose, comme source unique d'enseignement au sujet de la vie chrétienne et du salut, une lecture de la Bible qui refuse tout questionnement et toute recherche critique. Le problème de base de cette lecture fondamentaliste est que, refusant de tenir compte du caractère historique de la révélation biblique, elle se rend incapable d'accepter pleinement la vérité de l'Incarnation elle-même. Le fondamentalisme fuit l'étroite relation du divin et de l'humain dans les rapports avec Dieu. Il refuse d'admettre que la Parole de Dieu inspirée a été exprimée en langage humain et qu'elle a été rédigée, sous l'inspiration divine, par des auteurs humains dont les capacités et les ressources étaient limitées. Pour cette raison, il tend à traiter le texte biblique comme s'il avait été dicté mot à mot par l'Esprit et n'arrive pas à reconnaître que la Parole de Dieu a été formulée. dans un langage et une phraséologie conditionnés par telle ou telle époque. Il n'accorde aucune attention aux formes littéraires et aux façons humaines de penser présentes dans les textes bibliques, dont beaucoup sont le fruit d'une élaboration qui s'est étendue sur de longues périodes de temps et porte la marque de situations historiques fort diverses.

Le fondamentalisme insiste aussi d'une manière indue sur l'inerrance des détails dans les textes bibliques, spécialement en matière de faits historiques ou de prétendues vérités scientifiques. Souvent il historicise ce qui n'avait pas de prétention à l'historicité, car à considère comme historique tout ce qui est rapporté ou raconté avec des verbes à un temps passé, sans la nécessaire attention à la possibilité d'un sens symbolique ou figuratif.

Le fondamentalisme a souvent tendance à ignorer ou à nier les problèmes que le texte biblique comporte dans sa formulation hébraïque, araméenne ou grecque. Il est souvent étroitement fié à une traduction déterminée, ancienne ou moderne. Il omet également de considérer les "relectures" de certains passages à l'intérieur même de la Bible.

En ce qui concerne les évangiles, le fondamentalisme ne tient pas compte de la croissance de la tradition évangélique, mais confond naïvement le stade final de cette tradition (ce que les évangélistes ont écrit) avec le stade initial (les actions et les paroles du Jésus de l'histoire). Il néglige du même coup une donnée importante: la façon dont les premières communautés chrétiennes elles-mêmes ont compris l'impact produit par Jésus de Nazareth et son message. Or c'est là un témoignage de l'origine apostolique de la foi chrétienne et son expression directe. Le fondamentalisme dénature ainsi l'appel lancé par l'évangile lui-même.

Le fondamentalisme a également tendance à une grande étroitesse de vues, car à tient pour conforme à la réalité une cosmologie ancienne périmée, parce qu'on la trouve exprimée dans la Bible; cela empêche le dialogue avec une conception plus large des rapports entre la culture et la foi. Il se base sur une lecture non-critique de certains textes de la Bible Pour confirmer des idées politiques et des attitudes sociales marquées par des préjugés, racistes par exemple, tout simplement contraires à l'évangile chrétien.

Enfin, dans son attachement au principe du "sola Scriptura", le fondamentalisme sépare l'interprétation de la Bible de la Tradition guidée par l'Esprit, qui se développe authentiquement en liaison avec l'écriture au sein de la communauté de foi. Il lui manque de réaliser que le Nouveau Testament a pris forme à l'intérieur de l'église chrétienne et qu'il est Sainte écriture de cette église, dont l'existence a précédé la composition de ses textes. Le fondamentalisme, de ce fait, est souvent anti-ecclésial; à tient pour négligeables les credo, les dogmes et les pratiques liturgiques qui sont devenus part de la tradition ecclésiastique, comme aussi la fonction d'enseignement de l'église elle-même. Il se présente comme une forme d'interprétation privée, - qui ne reconnaît pas que l'église est fondée sur -la Bible et puise sa vie et son inspiration dans les écritures.

L'approche fondamentaliste est dangereuse, car elle est attirante pour les personnes qui cherchent des réponses bibliques à leurs problèmes de vie. Elle peut les duper en leur offrant des interprétations pieuses mais illusoires, au lieu de leur dire que la Bible ne contient pas nécessairement une réponse immédiate à chacun de ces problèmes. Le fondamentalisme invite, sans le dire, à une forme de suicide de la pensée. Il met dans la vie une fausse certitude, car il confond inconsciemment les limitations humaines du message biblique avec la substance divine de ce message.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('0ca70f80-f422-5f5b-b0a5-53c54b06c8bf:10', '0ca70f80-f422-5f5b-b0a5-53c54b06c8bf', 10, $bl$II. QUESTIONS D'HERMÉNEUTIQUE A. Herméneutiques philosophiques$bl$, $bl$La démarche de l'exégèse est appelée à être repensée en tenant compte de l'herméneutique philosophique contemporaine, qui a mis en évidence l'implication de la subjectivité dans la connaissance, spécialement dans la connaissance historique. La réflexion herméneutique a pris un essor nouveau avec la publication des travaux de Friedrich Schleiermacher, Wilhelm Dilthey et, surtout, Martin Heidegger. Dans le sillon de ces philosophes, mais aussi en s'en écartant, divers auteurs ont approfondi la théorie herméneutique contemporaine et ses applications à l'écriture. Parmi eux, nous mentionnerons spécialement Rudolf Bultmann, Hans Georg Gadamer et Paul Ricoeur. On ne peut ici résumer leur pensée. Il suffira d'indiquer quelques idées centrales de leur philosophie qui ont une incidence sur l'interprétation des textes bibliques3.

## 1. Perspectives modernes

Constatant la distance culturelle entre le monde du premier siècle et celui du vingtième, et soucieux d'obtenir que la réalité dont traite l'écriture parle à l'homme contemporain, Bultmann a insisté sur la précompréhension nécessaire à toute compréhension et a élaboré la théorie de l'interprétation existentiale des écrits du Nouveau Testament. S'appuyant sur la pensée de Heidegger, il affirme que l'exégèse d'un texte biblique n'est pas possible sans des présupposés qui dirigent la compréhension. La précompréhension ("Vorverständnis") est fondée sur un rapport vital ("Lebensverhältnis") de l'interprète à la chose dont parle le texte. Pour éviter le subjectivisme, il faut toutefois que la précompréhension se laisse approfondir et enrichir, voir même modifier et corriger, par ce dont parle le texte.

S'interrogeant sur la conceptualité juste qui. définirait le questionnement à partir duquel les textes de l'écriture pourront être compris par l'homme d'aujourd'hui, Bultmann prétend trouver la réponse dans l'analytique existentiale de Heidegger. Les existentiaux heideggériens auraient une portée universelle et offriraient les structures et les concepts les plus appropriés pour la compréhension de l'existence humaine révélée dans le message du Nouveau Testament. Gadamer souligne également la distance historique entre le texte et son interprète. Il reprend et développe la théorie du cercle herméneutique. Les anticipations et les préconceptions qui marquent notre compréhension proviennent de la tradition qui nous porte. Celle-ci consiste en un ensemble de données historiques et culturelles, qui constituent notre contexte vital, notre horizon de compréhension. L'interprète se doit d'entrer en dialogue avec la réalité dont il est question dans le texte. La compréhension s'opère dans la fusion des horizons différents du texte et de son lecteur ("Horizontverschmelzung"). Elle n'est possible que s'il y a une appartenance ("Zugehörigkeit"), c'est-à-dire une affinité fondamentale entre l'interprète et son objet. L'herméneutique est un processus dialectique: la compréhension d'un texte est toujours une compréhension plus large de soi.

De la pensée herméneutique de Ricoeur, on retiendra d'abord la mise en relief de la fonction de distanciation comme préalable nécessaire à une juste appropriation du texte. Une première distance existe entre le texte et son auteur, car, une fois produit, le texte prend une certaine autonomie par rapport à son auteur; il commence une carrière de sens. Une autre distance existe entre le texte et ses lecteurs successifs; ceux-ci doivent respecter le monde du texte dans son altérité. Les méthodes d'analyse littéraire et historique sont donc nécessaires à l'interprétation. Toutefois, le sens d'un texte ne peut être donné pleinement que s'il est actualisé dans le vécu de lecteurs qui se l'approprient. A partir de leur situation, ceux-ci sont appelés à dégager des significations nouvelles, dans la ligne du sens fondamental indiqué par le texte. La connaissance biblique ne doit pas s'arrêter au langage; elle cherche à atteindre la réalité dont parle le texte. Le langage religieux de la Bible est un langage symbolique qui "donne à penser", un langage dont on ne cesse de découvrir les richesses de sens, un langage qui vise une réalité transcendante et qui, en même temps, éveille la personne humaine à la dimension profonde de son être.

## 2. Utilité pour l'exégèse

Que dire de ces théories contemporaines de l'interprétation des textes? La Bible est Parole de Dieu pour toutes les époques qui se succèdent. En conséquence, on ne saurait se dispenser d'une théorie herméneutique qui permette d'incorporer les méthodes de critique littéraire et historique dans un modèle d'interprétation plus large. Il s'agit de franchir la distance entre le temps des auteurs et premiers destinataires des textes bibliques et notre époque contemporaine, de façon à actualiser correctement le message des textes pour nourrir la vie de foi des chrétiens. Toute exégèse des textes est appelée à être complétée par une "herméneutique", au sens récent du terme.

La nécessité d'une herméneutique, c'est-à-dire d'une interprétation dans l'aujourd'hui de notre monde, trouve un fondement dans la Bible elle-même et dans l'histoire de son interprétation. L'ensemble des écrits de l'Ancien et du Nouveau Testament se présente comme le produit d'un long processus de réinterprétation des événements fondateurs, en lien avec la vie des communautés de croyants. Dans la tradition ecclésiale, les premiers interprètes de l'écriture, les Pères de l'église, considéraient que leur exégèse des textes n'était complète que lorsqu'ils en dégageaient le sens pour les chrétiens de leur temps dans leur situation. On n'est fidèle à l'intentionalité des textes bibliques que dans la mesure où on essaie de retrouver, au coeur de leur formulation, la réalité de foi qu'ils expriment et qu'on relie celle-ci à l'expérience croyante de notre monde.

L'herméneutique contemporaine est une saine réaction au positivisme historique et à la tentation d'appliquer à l'étude de la Bible les critères d'objectivité utilisés dans les sciences naturelles. D'une part, les événements rapportés dans la Bible sont des événements interprétés. D'autre part, toute exégèse des récits de ces événements implique nécessairement la subjectivité de l'exégète. La connaissance juste du texte biblique n'est accessible qu'à celui qui a une affinité vécue avec ce dont parle le texte. La question qui se pose à tout interprète est la suivante: quelle théorie herméneutique rend possibles la juste saisie de la réalité profonde dont parle l'écriture et son expression signifiante pour l'homme d'aujourd'hui?

Il faut reconnaître, en effet, que certaines théories herméneutiques sont inadéquates pour interpréter l'écriture. Par exemple, l'interprétation existentiale de Bultmann conduit à enfermer le message chrétien dans le carcan d'une philosophie particulière. De plus, en vertu des présupposés qui commandent cette herméneutique, le message religieux de la Bible est vidé en grande partie de sa réalité objective (par suite d'une excessive "démythologisation") et tend à se subordonner à un message anthropologique. La philosophie devient norme d'interprétation plutôt qu'instrument de compréhension de ce qui est l'objet central de toute interprétation: la personne de Jésus Christ et les événements de salut accomplis dans notre histoire. Une authentique interprétation de l'écriture est donc d'abord accueil d'un sens donné dans des événements et, de façon suprême, dans la personne de Jésus Christ.

Ce sens est exprimé dans les textes. Pour éviter le subjectivisme, une bonne actualisation se doit donc d'être fondée sur l'étude du texte et les présupposés de lecture doivent être constamment soumis à la vérification par le texte.

L'herméneutique biblique, si elle est du ressort de l'herméneutique générale de tout texte littéraire et historique, est en même temps un cas unique de cette herméneutique. Ses caractères spécifiques lui viennent de son objet. Les événements de salut et leur accomplissement en la personne de Jésus Christ donnent sens à toute l'histoire humaine. Les interprétations historiques nouvelles ne pourront être que le dévoilement ou le déploiement de ces richesses de sens. Le récit biblique de ces événements ne peut être pleinement compris par la seule raison. Des présupposés particuliers commandent son interprétation, tels la foi vécue en communauté ecclésiale et la lumière de l'Esprit. Avec la croissance de la vie dans l'Esprit grandit, chez le lecteur, la compréhension des réalités dont parle le texte biblique.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('0ca70f80-f422-5f5b-b0a5-53c54b06c8bf:11', '0ca70f80-f422-5f5b-b0a5-53c54b06c8bf', 11, $bl$B. Sens de l'écriture inspirée$bl$, $bl$L'apport moderne des herméneutiques philosophiques et les développements récents de l'étude scientifique -des littératures permettent à l'exégèse biblique d'approfondir la compréhension de sa tâche, dont la complexité est devenue plus évidente. L'exégèse ancienne, qui ne pouvait évidemment pas prendre en considération les exigences scientifiques modernes, attribuait à tout texte de l'écriture plusieurs niveaux de sens La distinction la plus courante se faisait entre sens littéral et sens spirituel. L'exégèse médiévale distingua dans le sens spirituel trois aspects différents, qui se rapportent, respectivement, à la vérité révélée, à la conduite à tenir et à l'accomplissement final. De là le célèbre distique d'Augustin de Danemark (13e siècle):

"Littera gesta docet, quid credas allegoria, moralis quid agas, quid speres anagogia".

En réaction contre cette multiplicité de sens, l'exégèse historico-critique a adopté, plus ou moins ouvertement, la thèse de l'unicité de sens, selon laquelle un texte ne peut pas avoir simultanément plusieurs significations. Tout l'effort de l'exégèse historico-critique est de définir "le" sens précis de tel ou tel texte biblique dans les circonstances de sa production.

Mais cette thèse se heurte maintenant aux conclusions des sciences du langage et des herméneutiques philosophiques, qui affirment la polysémie des textes écrits.

Le problème n'est pas simple et il ne se pose pas de la même façon pour tous les genres de textes: récits historiques, paraboles, oracles, lois, proverbes, prières, hymnes, etc. On peut cependant donner quelques principes généraux, tout en tenant compte de la diversité des opinions.

## 1. Sens littéral

Il est non seulement légitime, mais indispensable de chercher à définir le sens précis des textes tels qu'ils ont été produits par leurs auteurs, sens qu'on appelle "littéral". Déjà S. Thomas d'Aquin en affirmait l'importance fondamentale (S. Tb. I, q. 1, a. 10, ad 1).

Le sens littéral n'est pas à confondre avec le sens "littéraliste" auquel s'attachent les fondamentalistes. Il ne suffit pas de traduire un texte mot à mot pour obtenir son sens littéral. Il faut le comprendre selon les conventions littéraires du temps. Quand un texte est métaphorique, son sens littéral n'est pas celui qui résulte immédiatement du mot à mot (par ex.: "Ayez la ceinture aux reins", Lc 12,35), mais celui qui correspond à l'emploi métaphorique des termes ("Ayez une attitude de disponibilité"). Quand il s'agit d'un récit, le sens littéral ne comporte pas nécessairement l'affirmation que les faits racontés se sont effectivement produits, car un récit peut ne pas appartenir au genre historique, mais être une oeuvre d'imagination.

Le sens littéral de l'écriture est celui qui a été exprimé directement par les auteurs humains inspirés. étant le fruit de l'inspiration, ce sens est aussi voulu par Dieu, auteur principal. On le discerne grâce à une analyse précise du texte, situé dans son contexte littéraire et historique. La tâche principale de l'exégèse est de mener à bien cette analyse, en utilisant toutes les possibilités des recherches littéraires et historiques, en vue de définir le sens littéral des textes bibliques avec la plus grande exactitude possible (cf Divino Afflante Spititu, EB 550). A cette fin, l'étude des genres littéraires anciens est particulièrement nécessaire (ibid 560).

Le sens littéral d'un texte est-il unique? En général, oui; mais il ne s'agit pas là d'un principe absolu, et cela pour deux raisons. D'une part, un auteur humain peut vouloir se référer en même temps à plusieurs niveaux de réalité. Le cas est courant en poésie. L'inspiration biblique ne dédaigne pas cette possibilité de la psychologie et du langage humains; le 4e évangile en fournit de nombreux exemples. D'autre part, même lorsqu'une expression humaine semble n'avoir qu'une seule signification, l'inspiration divine peut guider l'expression de façon à produire une ambivalence. Tel est le cas de la parole de Caïphe en Jn 11,50. Elle exprime à la fois un calcul politique immoral et une révélation divine. Ces deux aspects appartiennent l'un et l'autre au sens littéral, car ils sont tous deux mis en évidence par le contexte. Bien qu'il soit extrême, ce cas reste significatif; à doit mettre en garde contre une conception trop étroite du sens littéral des textes inspirés.

Il convient, en particulier, d'être attentif à l'aspect dynamique de beaucoup de textes. Le sens des psaumes royaux, par exemple, ne doit pas être limité étroitement aux circonstances historiques de leur production. En parlant du roi, le psalmiste évoquait à la fois une institution réelle et une vision idéale de la royauté, conforme au dessein de Dieu, de sorte que son texte dépassait l'institution royale telle qu'elle s'était manifestée dans l'histoire. L'exégèse historico-critique a eu trop souvent tendance à arrêter le sens des textes, en l'attachant exclusivement à des circonstances historiques précises. Elle doit plutôt chercher à préciser la direction de pensée exprimée par le texte, direction qui, au lieu d'inviter l'exégète à arrêter le sens, lui suggère au contraire d'en percevoir les prolongements plus ou moins prévisibles.

Un courant de l'herméneutique moderne a souligné la différence de statut qui affecte la parole humaine lorsqu'elle est mise par écrit. Un texte écrit a la capacité d'être placé dans de nouvelles circonstances, qui l'éclairent de façons différentes, ajoutant à son sens des déterminations nouvelles. Cette capacité du texte écrit est spécialement effective dans le cas des textes bibliques, reconnus comme Parole de Dieu. En effet, ce qui a porté la communauté croyante à les conserver, c'est la conviction qu'ils continueraient à être porteurs de lumière et de vie pour les générations à venir. Le sens littéral est, dès le début, ouvert à des développements ultérieurs, qui se produisent grâce à des "relectures" en des contextes nouveaux.

Il ne s'ensuit pas qu'on puisse attribuer à un texte biblique n'importe quel sens, en l'interprétant de façon subjective. Il faut, au contraire, rejeter comme inauthentique toute interprétation qui serait hétérogène au sens exprimé par les auteurs humains dans leur texte écrit. Admettre des sens hétérogènes équivaudrait à couper le message biblique de sa racine, qui est la Parole de Dieu communiquée historiquement, et à ouvrir la porte à un subjectivisme incontrôlable.

## 2. Sens spirituel

Il y a lieu, cependant, de ne pas prendre "hétérogène" en un sens étroit, contraire à toute possibilité d'accomplissement supérieur. L'événement pascal, mort et résurrection de Jésus, a mis en place un contexte historique radicalement nouveau, qui éclaire de façon nouvelle les textes anciens et leur fait subir une mutation de sens. En particulier, certains textes qui, dans les circonstances anciennes, devaient être considérés comme des hyperboles (par ex. l'oracle où Dieu, parlant d'un fils de David, promettait d'affermir "pour toujours son trône, 2 S 7,12-13; 1 Ch 17,11-14), ces textes doivent désormais être pris à la lettre parce que " le Christ, étant ressuscité des morts, ne meurt plus " (Rm 6,9). Les exégètes qui ont une notion étroite, "historiciste", du sens littéral estimeront qu'il y a ici hétérogénéité. Ceux qui sont ouverts à l'aspect dynamique des textes reconnaîtront une continuité profonde en même temps qu'un passage à un niveau différent: le Christ règne pour toujours, mais non sur le trône terrestre de David (cf aussi Ps 2,7-8;110,1.4).

Dans les cas de ce genre, on parle de "sens spirituel". En règle générale, on peut définir le sens spirituel, compris selon la foi chrétienne, comme le sens exprimé par les textes bibliques, lorsqu'on les fit sous l'influence de l'Esprit Saint dans le contexte du mystère pascal du Christ et de la vie nouvelle qui en résulte. Ce contexte existe effectivement. Le Nouveau Testament y reconnaît l'accomplissement des écritures. Il est donc normal de relire les écritures à la lumière de ce nouveau contexte, qui est celui de la vie dans l'Esprit.

De la définition donnée on peut tirer plusieurs précisions utiles entre sens spirituel et sens littéral:

Contrairement à une opinion courante, il n'y a pas nécessairement distinction entre ces deux sens. Lorsqu'un texte biblique se rapporte directement au mystère pascal du Christ ou à la vie nouvelle qui en résulte, son sens littéral est un sens spirituel. Tel est le cas habituel dans le Nouveau Testament. Il s'ensuit que c'est à propos de l'Ancien Testament que l'exégèse chrétienne parle le plus souvent de sens spirituel. Mais déjà dans l'Ancien Testament, les textes ont en bien des cas comme sens littéral un sens religieux et spirituel. La foi chrétienne y reconnaît un rapport anticipé avec la vie nouvelle apportée par le Christ.

Lorsqu'il y a distinction, le sens spirituel ne peut jamais être privé de rapports avec le sens littéral. Celuici reste la base indispensable. Autrement, on ne Pourrait pas parler d'accomplissement" de l'écriture. Pour qu'il y ait accomplissement, en effet, un rapport de continuité et de conformité est essentiel. Mais à faut aussi qu'il y ait passage à un niveau supérieur de réalité.

Le sens spirituel n'est pas à confondre avec les interprétations subjectives dictées par l'imagination ou la spéculation intellectuelle. Il résulte de la mise en rapport du texte avec des données réelles qui ne lui sont pas étrangères, l'événement pascal et sa fécondité inépuisable, qui constituent le sommet de l'intervention divine dans l'histoire d'Israël, au profit de l'humanité entière.

La lecture spirituelle, faite en communauté ou individuellement, ne découvre un sens spirituel authentique que si elle se maintient dans ces perspectives. Il y a alors mise en rapport de trois niveaux de réalité: le texte biblique, le mystère pascal et les circonstances présentes de vie dans l'Esprit.

Persuadée que le mystère du Christ donne la dé d'interprétation de toutes les écritures, l'exégèse ancienne s'est efforcée de trouver un sens spirituel dans les moindres détails des textes bibliques,

- par ex., dans chaque prescription des lois rituelles, en se servant de méthodes rabbiniques ou en s'inspirant de l'allégorisme hellénistique. L'exégèse moderne ne peut accorder une vraie valeur d'interprétation à ce genre de tentatives, quelle qu'ait pu être, dans le passé, leur utilité pastorale (cf Divino Afflante Spiritu, EB 553).

Un des aspects possibles du sens spirituel est l'aspect typologique, dont on dit habituellement qu'il appartient non pas à l'écriture elle-même, mais aux réalités exprimées par l'écriture: Adam figure du Christ (cf Rm 5,14), le déluge figure du baptême (1 P 3,20-21), etc. En fait, le rapport de typologie est ordinairement basé sur la façon dont l'écriture décrit la réalité ancienne (cf la voix d'Abel: Gn 4,10; He 11,4;12,24) et non pas simplement sur cette réalité, En conséquence, il s'agit bien alors d'un sens de l'écriture.

## 3. Sens plénier

Relativement récente, l'appellation de "sens plénier" suscite des discussions. On définit le sens plénier comme un sens plus profond du texte, voulu par Dieu, mais non clairement exprimé par l'auteur humain. On en découvre l'existence dans un texte biblique, lorsqu'on étudie celui-ci à la lumière d'autres textes bibliques qui l'utilisent ou dans son rapport avec le développement interne de la révélation.

Il s'agit donc ou bien de la signification qu'un auteur biblique attribue à un texte biblique qui lui est antérieur, lorsqu'il le reprend dans un contexte qui lui confère un sens littéral nouveau, ou bien de la signification qu'une tradition doctrinale authentique ou une définition conciliaire donne à un texte de la Bible. Par exemple, le contexte de Mt 1,23 donne un sens plénier à l'oracle d'Is 7,14 sur la almah qui concevra, en utilisant la traduction de la Septante (parthenos): "La vierge concevra". L'enseignement patristique et conciliaire sur la Trinité exprime le sens plénier de l'enseignement du Nouveau Testament sur Dieu le Père, le Fils et l'Esprit. La définition du péché originel par le Concile de Trente fournit le sens plénier de l'enseignement de Paul en Rm 5,12-21 au sujet des conséquences du péché d'Adam pour l'humanité. Mais lorsque manque un contrôle de ce genre - par un texte biblique explicite ou par une tradition doctrinale authentique, - le recours à un prétendu sens plénier pourrait conduire à des interprétations subjectives dépourvues de toute validité.

En définitive, on pourrait considérer le "sens plénier" comme une autre façon de désigner le sens spirituel d'un texte biblique, dans le cas où le sens spirituel se distingue du sens littéral. Son fondement est le fait que l'Esprit Saint, auteur principal de la Bible, peut guider l'auteur humain dans le choix de ses expressions de telle façon que celles-ci expriment une vérité dont il ne perçoit pas toute la profondeur. Celle-ci est plus complètement révélée dans la suite des temps, grâce, d'une part, à des réalisations divines ultérieures qui manifestent mieux la portée des textes et grâce aussi, d'autre part, à l'insertion des textes dans le canon des écritures. Ainsi est constitué un nouveau contexte, qui fait apparaître des potentialités de sens que le contexte primitif laissait dans l'obscurité.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('0ca70f80-f422-5f5b-b0a5-53c54b06c8bf:12', '0ca70f80-f422-5f5b-b0a5-53c54b06c8bf', 12, $bl$III. Dimensions caractéristiques de l'interprétation catholique$bl$, $bl$L'exégèse catholique ne cherche pas à se distinguer par une méthode scientifique particulière. Elle reconnaît qu'un des aspects des textes bibliques est d'être l'oeuvre d'auteurs humains, qui se sont servis de leurs propres capacités d'expression et des moyens que leur époque et leur milieu mettaient à leur disposition. En conséquence, elle utilise sans arrière-pensée toutes les méthodes et approches scientifiques qui permettent de mieux saisir le sens des textes dans leur contexte linguistique, littéraire, socioculturel, religieux et historique, en les éclairant aussi par l'étude de leurs sources et en tenant compte de la personnalité de chaque auteur (cf Divino Afflante Spiritu, EB 557). Elle contribue activement au développement des méthodes et au progrès de la recherche.

Ce qui la caractérise, c'est qu'elle se situe consciemment dans la tradition vivante de l'église, dont le premier souci est la fidélité à la révélation attestée par la Bible. Les herméneutiques modernes ont mis en lumière, nous l'avons rappelé, l'impossibilité d'interpréter un texte sans partir d'une "précompréhension" d'un genre ou d'un autre. L'exégète catholique aborde les écrits bibliques avec une précompréhension qui unit étroitement la culture moderne scientifique et la tradition religieuse provenant d'Israël et de la communauté chrétienne primitive. Son interprétation se trouve par là en continuité avec le dynamisme d'interprétation qui se manifeste à l'intérieur même de la Bible et qui se prolonge ensuite dans la vie de l'église. Elle correspond à l'exigence d'affinité vitale entre l'interprète et son objet, affinité qui constitue une des conditions de possibilité de l'entreprise exégétique.

Toute précompréhension comporte cependant. ses dangers. Dans le cas de l'exégèse catholique, le risque existe d'attribuer à des textes bibliques un sens qu'ils n'expriment pas, mais qui est le fruit d'un développement ultérieur de la tradition. L'exégète doit se garder de ce danger.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('0ca70f80-f422-5f5b-b0a5-53c54b06c8bf:13', '0ca70f80-f422-5f5b-b0a5-53c54b06c8bf', 13, $bl$A. L'interprétation dans la Tradition biblique$bl$, $bl$Les textes de la Bible sont l'expression de traditions religieuses qui existaient avant eux. La façon dont ils se rattachent à ces traditions est différente selon les cas, la créativité des auteurs se manifestant à des degrés divers. Dans la suite des temps, de multiples traditions ont conflué peu à peu pour former une grande tradition commune. La Bible est une manifestation privilégiée de ce processus, qu'elle a contribué à réaliser et dont elle continue à être régulatrice.

"L'interprétation dans la Tradition biblique" comporte une grande variété d'aspects. On peut entendre par cette expression la façon dont la Bible interprète les expériences humaines fondamentales ou les événements particuliers de l'histoire d'Israël, ou encore la manière dont les textes bibliques utilisent des sources, écrites ou orales, - dont certaines peuvent provenir d'autres religions ou cultures, - en les réinterprétant. Mais notre sujet étant l'interprétation de la Bible, nous ne voulons pas traiter ici de ces vastes questions, mais simplement proposer quelques observations sur l'interprétation des textes bibliques à l'intérieur de la Bible elle-même.

## 1. Relectures

Ce qui contribue à donner à la Bible son unité interne, unique en son genre, c'est le fait que les écrits bibliques postérieurs s'appuient souvent sur les écrits antérieurs. Ils y font allusion, en proposent des relectures" qui développent de nouveaux aspects de sens, parfois très différents du sens primitif, ou encore ils s'y réfèrent explicitement, soit pour en approfondir la signification, soit pour en affirmer l'accomplissement.

C'est ainsi que l'héritage d'une terre, promis par Dieu à Abraham pour sa descendance (Gn 15,7.18), devient l'entrée dans le sanctuaire de Dieu (Ex 15,17), une participation au repos de Dieu (Ps 132,7-8) réservée aux vrais croyants (Ps 95,8-11; He 3,7-4,11) et, finalement, l'entrée dans le sanctuaire céleste (He 6,12.18-20), "héritage éternel" (He 9,15).

L'oracle du prophète Natan, qui promet à David une "maison", c'est-à-dire une succession dynastique, "stable pour toujours" (2 S 7,12-16), est rappelé à de nombreuses reprises (2 S 23,5; 1 R 2,4;3,6; 1 Ch 17,11-14), spécialement dans les temps de détresse (Ps 89,20-38), non sans variations significatives, et il est prolongé par d'autres oracles (Ps 2,7-8;110,1.4; Am 9,11; Is 7,13-14; Jr 23,5-6; etc.), dont certains annoncent le retour du règne de David lui-même (Os 3,5; Jr 30,9; Ez 34,24;37,24-25; cf Mc 11,10). Le règne promis devient universel (Ps 2,8; Dn 2,35.44;7,14; cf Mt 28,18). Il réalise en plénitude la vocation de l'homme (Gn 1,28; Ps 8,6-9; Sg 9,2-3;10,2).

L'oracle de Jérémie sur les 70 années de châtiment méritées par Jérusalem et Juda (Jr 25,11- 12;29,10) est rappelé en 2 Ch 25,20-23, qui en constate la réalisation, mais il est cependant remédité, bien longtemps après, par l'auteur de Daniel, dans la conviction que cette parole de Dieu recèle encore un sens caché, qui doit jeter sa lumière sur la situation présente (Dn 9,24-27).

L'affirmation fondamentale de la justice rétributive de Dieu, qui récompense les bons et punit les méchants (Ps 1,1-6;112,1-10; Lc 26,3-33; etc.), se heurte à l'expérience immédiate, qui souvent n'y correspond pas. L'écriture laisse alors s'exprimer avec vigueur la protestation et la contestation (Ps 44; Jb 10,1-7;13,3-28;23-24) et approfondit progressivement le mystère (Ps 37; Jb 38-42; Is 53; Sg 3-5).

## 2. Rapports entre Ancien Testament et Nouveau Testament

Les rapports intertextuels prennent une densité extrême dans les écrits du Nouveau Testament, tout pétris d'allusions à l'Ancien Testament et de citations explicites. Les auteurs du Nouveau Testament reconnaissent à l'Ancien Testament valeur de révélation divine. Ils proclament que cette révélation a trouvé son accomplissement dans la vie, l'enseignement et surtout la mort et la résurrection de Jésus, source de pardon et de vie éternelle. "Le Christ est mort pour nos péchés selon les écritures et a été enseveli; il est ressuscité le troisième jour selon les écritures et il est apparu..." (1 Co 15,3-5): tel est le noyau central de la prédication apostolique (1 Co 15,11).

Comme toujours, entre les écritures et les événements qui les accomplissent, les rapports ne sont pas de simple correspondance matérielle, mais d'illumination réciproque et de progrès dialectique: on constate à la fois que les écritures révèlent le sens des événements et que les événements révèlent le sens des écritures, c'est-à-dire qu'ils obligent à renoncer à certains aspects de l'interprétation reçue, pour adopter une interprétation nouvelle.

Dès le temps de son ministère public, Jésus avait pris une position personnelle originale, différente de l'interprétation reçue à son époque, qui était celle "des scribes et des pharisiens" (Mt 5,20). Nombreux en sont les témoignages: les antithèses du Sermon sur la montagne (Mt 5,21- 48), la liberté souveraine de Jésus dans l'observance du sabbat (Mc 2,27-28 et par.), sa façon de relativiser les préceptes de pureté rituelle (Mc 7,1-23 et par.), son exigence radicale, au contraire, en d'autres domaines (Mt 10,2-12 et par.; 10,17-27 et par.) et surtout son attitude d'accueil envers "les publicains et les pécheurs" (Mc 2,15-17 et par.). Ce n'était pas de sa part caprice de contestataire, mais, au contraire, fidélité plus profonde à la volonté de Dieu exprimée dans l'écriture (cf Mt 5,17;9,13; Mc 7,8-13 et par.; 10,5-9 et par.).

La mort et la résurrection de Jésus ont poussé à l'extrême l'évolution commencée, en provoquant, sur certains points, une rupture complète, en même temps qu'une ouverture inattendue. La mort du Messie, "roi des Juifs" (Mc 15,26 et par.), a provoqué une transformation de l'interprétation terrestre des psaumes royaux et des oracles messianiques. Sa résurrection et sa glorification céleste comme Fils de Dieu ont donné à ces mêmes textes une plénitude de sens inconcevable auparavant. Des expressions qui semblaient hyperboliques doivent désormais être prises à la lettre. Elles apparaissent comme préparées par Dieu pour exprimer la gloire du Christ Jésus, car Jésus est vraiment "Seigneur" (Ps 110,1) au sens le plus fort du terme (Ac 2,36; Ph 2,10-11; He 1,10-12); il est le Fils de Dieu (Ps 2,7; Mc 14,62; Rm 1,3-4), Dieu avec Dieu (Ps 45,7; He 1,8; Jn 1,1;20,28); "son règne n'aura pas de fin" (Lc 1,32-33; cf 1 Ch 17,11-14; Ps 45,7; He 1,8) et il est en même temps "Prêtre pour l'éternité" (Ps 110,4; He 5,6-10;7,23-24).

C'est à la lumière des événements de Pâques que les auteurs du Nouveau Testament ont relu l'Ancien Testament. L'Esprit Saint envoyé par le Christ glorifié (cf Jn 15,26;16,7) leur en a fait découvrir le sens spirituel. Ils ont été ainsi conduits à affirmer plus que jamais la valeur prophétique de l'Ancien Testament, mais aussi à relativiser fortement sa valeur d'institution salvifique. Ce second point de vue, qui apparaît déjà dans les évangiles (cf Mt 11,11-13 et par.; 12,41-42 et par.; Jn 4,12-14;5,37;6,32), éclate avec vigueur dans certaines lettres pauliniennes ainsi que dans l'épître aux Hébreux. Paul et l'auteur de l'épître aux Hébreux démontrent que la Torah, en tant que révélation, annonce elle-même sa propre fin comme système législatif (cf Ga 2,15-5,1; Rm 3,20-21;6,14; He 7,11-19;10,8-9). Il s'ensuit que les païens qui adhèrent à la foi au Christ n'ont pas à être soumis à tous les préceptes de la législation biblique, désormais réduite, dans son ensemble, au statut d'institution légale d'un peuple particulier. Mais ils ont à se nourrir de l'Ancien Testament comme Parole de Dieu, qui leur permet de mieux découvrir toutes les dimensions du mystère pascal dont ils vivent (cf Lc 24,25-27.44-45; Rm 1,1-2).

A l'intérieur de la Bible chrétienne, les rapports entre Nouveau Testament et Ancien Testament ne manquent donc pas de complexité. Quand il s'agit de l'utilisation de textes particuliers, les auteurs du Nouveau Testament ont naturellement recours aux connaissances et aux procédés d'interprétation de leur époque. Exiger d'eux qu'il se soient conformés aux méthodes scientifiques modernes serait un anachronisme. L'exégète doit bien plutôt acquérir la connaissance des procédés anciens, pour pouvoir interpréter correctement l'usage qui en est fait. Il est vrai, d'autre part, qu'il n'a pas à accorder une valeur absolue à ce qui est connaissance humaine limitée.

Il convient enfin d'ajouter qu'à l'intérieur du Nouveau Testament, comme déjà à l'intérieur de l'Ancien Testament, on observe la juxtaposition de perspectives différentes et parfois en tension les unes avec les autres, par exemple sur la situation de Jésus (Jn 8,29;16,32 et Mc 15,34) ou sur la valeur de la Loi mosaïque (Mt 5,17-19 et Rm 6,14) ou sur la nécessité des oeuvres pour être justifié (Jc 2,24 et Rm 3,28; Ep 2,8-9). Une des caractéristiques de la Bible est précisément l'absence d'esprit de système et la présence, au contraire, de tensions dynamisantes. La Bible a accueilli plusieurs façons d'interpréter les mêmes événements ou de penser les mêmes problèmes. Elle invite ainsi à refuser le simplisme et l'étroitesse d'esprit.

## 3. Quelques conclusions

De ce qui vient d'être dit, on peut conclure que la Bible contient de nombreuses indications et suggestions sur l'art de l'interpréter. La Bible est en effet, dès le début, elle-même interprétation. Ses textes ont été reconnus par les communautés de l'Ancienne Alliance et du temps apostolique comme expression valable de leur foi. C'est selon l'interprétation des communautés et en liaison avec celle-ci qu'ils ont été reconnus comme écriture Sainte (ainsi, par ex., le Cantique des Cantiques a été reconnu comme écriture Sainte en tant qu'appliqué à la relation entre Dieu et Israël). Au cours de la formation de la Bible, les écrits qui la composent ont été, en bien des cas, retravaillés et réinterprétés, pour répondre à des situations nouvelles, inconnues auparavant.

La façon d'interpréter les textes qui se manifeste dans l'écriture Sainte suggère les observations suivantes:

Étant donné que l'écriture Sainte est venue à l'existence sur la base d'un consensus de communautés croyantes qui ont reconnu dans son texte l'expression de la foi révélée, son interprétation elle-même doit être, pour la foi vivante des communautés ecclésiales, source de consensus sur les points essentiels.

Étant donné que l'expression de la foi, telle qu'on la trouvait dans l'écriture Sainte reconnue de tous, a dû se renouveler continuellement pour faire face à des situations nouvelles, - ce qui explique les "relectures" de beaucoup de textes bibliques, - l'interprétation de la Bible doit également avoir un aspect de créativité et affronter les questions nouvelles, pour y répondre en partant de la Bible.

Étant donné que les textes de l'écriture Sainte ont parfois des rapports de tension entre eux, l'interprétation doit nécessairement être plurielle. Aucune interprétation particulière ne peut épuiser le sens de l'ensemble, qui est une symphonie à plusieurs voix. L'interprétation d'un texte particulier doit donc éviter d'être exclusiviste.

L'Écriture Sainte est en dialogue avec les communautés croyantes: elle est issue de leurs traditions de foi. Ses textes se sont développés en rapport avec ces traditions et ont contribué, réciproquement, à leur développement. Il s'ensuit que l'interprétation de l'écriture se fait au sein de l'église dans sa pluralité et son unité et dans sa tradition de foi.

Les traditions de foi formaient le milieu vital dans lequel s'est insérée l'activité littéraire des auteurs de l'écriture Sainte. Cette insertion comprenait aussi la participation à la vie liturgique et à l'activité extérieure des communautés, à leur monde spirituel, à leur culture et aux péripéties de leur destinée historique. L'interprétation de l'écriture Sainte exige donc, de manière semblable, la participation des exégètes à toute la vie et à toute la foi de la communauté croyante de leur temps.

Le dialogue avec l'écriture Sainte dans son ensemble, et donc avec la compréhension de la foi propre à des époques antérieures, s'accompagne nécessairement d'un dialogue avec la génération présente. Cela entraîne l'établissement d'un rapport de continuité, mais aussi la constatation de différences. Il s'ensuit que l'interprétation de l'écriture comporte un travail de vérification et de tri; elle reste en continuité avec les traditions exégétiques antérieures, dont elle conserve et prend à son compte beaucoup d'éléments, mais sur d'autres points, elle s'en détache, pour pouvoir progresser.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('0ca70f80-f422-5f5b-b0a5-53c54b06c8bf:14', '0ca70f80-f422-5f5b-b0a5-53c54b06c8bf', 14, $bl$B. L'interprétation dans la Tradition de l'église$bl$, $bl$L'église, peuple de Dieu, a conscience d'être aidée par l'Esprit Saint dans sa compréhension et son interprétation des écritures. Les premiers disciples de Jésus savaient qu'ils n'étaient pas en mesure de comprendre immédiatement en tous ses aspects la plénitude qu'ils avaient reçue. Ils faisaient l'expérience, dans leur vie de communauté menée avec persévérance, d'un approfondissement et d'une explicitation progressive de la révélation reçue. Ils reconnaissaient en cela l'influence et l'action de "l'Esprit de la vérité", que le Christ leur avait promis pour les guider vers la plénitude de la vérité (Jn 16,12-13). C'est ainsi également que l'église va son chemin, soutenue par la promesse du Christ: " Le Paraclet, l'Esprit Saint que le Père enverra en mon nom, vous enseignera toutes choses et vous fera ressouvenir de tout ce que je vous ai dit " (Jn 14,26).

## 1. Formation du Canon

Guidée par le Saint Esprit et à la lumière de la Tradition vivante qu'elle a reçue l'église a discerné les écrits qui doivent être regardés comme Ecriture Sainte en ce sens que, " ayant été écrits sous l'inspiration du Saint Esprit, ils ont Dieu pour auteur, ont été transmis comme tels à l'église " (Dei Verbum, 11) et contiennent " la vérité que Dieu pour notre salut a voulu voir consignée dans les Lettres sacrées " (ibid.).

Le discernement d'un "canon" des Saintes écritures a été l'aboutissement d'un long processus. Les communautés de l'Ancienne Alliance (depuis des groupes particuliers, comme les cercles prophétiques ou le milieu sacerdotal, jusqu'à l'ensemble du peuple) ont reconnu dans un certain nombre de textes la Parole de Dieu qui suscitait leur foi et les guidait dans la vie; elles ont reçu ces textes comme un patrimoine à garder et à transmettre. Ainsi ces textes ont cessé d'être simplement l'expression de l'inspiration d'auteurs particuliers; ils sont devenus propriété commune du peuple de Dieu. Le Nouveau Testament atteste sa vénération pour ces textes sacrés, qu'il reçoit comme un précieux héritage transmis par le peuple juif. Il les regarde comme les "écritures Saintes" (Rm 1,2), "inspirées" par l'Esprit de Dieu (2 Tm 3,16; cf 2 P 1,20-21), qui "ne peuvent être abolies'' (Jn 10,35).

A ces textes qui forment "l'Ancien Testament" (cf 2 Co 3,14), l'église a uni étroitement les écrits où elle a reconnu, d'une part, le témoignage authentique, provenant des apôtres (cf Lc 1,2; 1 Jn 1,1-3) et garanti par l'Esprit Saint (cf 1 P 1,12), sur "tout ce que Jésus s'était mis à faire et à enseigner" (Ac 1,1) et, d'autre part, les instructions données par les apôtres eux-mêmes et d'autres disciples pour constituer la communauté des croyants. Cette double série d'écrits a reçu, par la suite, le nom de "Nouveau Testament".

Dans ce processus, de nombreux facteurs ont joué un rôle: la certitude que Jésus - et les apôtres avec lui - avait reconnu l'Ancien Testament comme écriture inspirée et que son mystère pascal en constituait l'accomplissement; la conviction que les écrits du Nouveau Testament proviennent authentiquement de la prédication apostolique (ce qui n'implique pas qu'ils aient tous été composés par les apôtres eux-mêmes); la constatation de leur conformité avec la règle de la foi et celle de leur usage dans la liturgie chrétienne; l'expérience, enfin, de leur accord avec la vie ecclésiale des communautés et de leur capacité de nourrir cette vie.

En discernant le canon des écritures, l'église discernait aussi et définissait sa propre identité, de sorte que les écritures sont désormais un miroir dans lequel l'église peut constamment redécouvrir son identité et vérifier, siècle après siècle, la façon dont elle répond sans cesse à l'évangile et dont elle se dispose elle-même à en être le moyen de transmission (cf Dei Verbum, 7). Cela confère aux écrits canoniques une valeur salvifique et théologique complètement différente de celle d'autres textes anciens. Si ces derniers peuvent jeter beaucoup de lumière sur les origines de la foi, ils ne peuvent jamais se substituer à l'autorité des écrits considérés comme canoniques et donc fondamentaux pour l'intelligence de la foi chrétienne.

## 2. Exégèse patristique

Dès les premiers temps, on a compris que le même Esprit Saint, qui a poussé les auteurs du Nouveau Testament à mettre par écrit le message du salut (Dei Verbum, 7; Dei Verbum, 18), apporte également à l'église une assistance continuelle pour l'interprétation de ses écrits inspirés (cf Irénée, Adv. Haer. 3.24. 1; cf 3. 1. 1; 4.33.8; Origène, De Princ., 2.7.2; Tertullien, De Praescr., 22).

Les Pères de l'église, qui ont eu un rôle particulier dans le processus de formation du canon, ont semblablement un rôle fondateur par rapport à la tradition vivante qui sans cesse accompagne et guide la lecture et l'interprétation que l'église fait des écritures (cf Providentissimus EB 110 -111; Divino Afflante Spititu, 2 8 -3 0, EB 554; Dei Verbum, 23; PCB, Instr. de Evang. histor., 1). Dans le courant de la grande Tradition, la contribution particulière de l'exégèse patristique consiste en ceci: elle a tiré de l'ensemble de l'écriture les orientations de base qui ont donné forme à la tradition doctrinale de l'église et elle a fourni un riche enseignement théologique pour l'instruction et la nourriture spirituelle des fidèles.

Chez les Pères de l'église, la lecture de l'écriture et son interprétation occupent une place considérable. En témoignent d'abord les oeuvres directement liées à l'intelligence des écritures, à savoir les homélies et les commentaires, mais aussi les oeuvres de controverse et de théologie, où l'appel à l'écriture sert d'argument principal.

Le lieu habituel de la lecture biblique est l'église, au cours de la liturgie. C'est pourquoi l'interprétation proposée est toujours de nature théologique, pastorale et théologale, au service des communautés et des croyants individuels.

Les Pères considèrent la Bible avant tout comme le Livre de Dieu, ouvrage unique d'un unique auteur. Ils ne réduisent pas pour autant les auteurs humains à n'être que des instruments passifs et ils savent assigner à tel ou tel livre, individuellement pris, un but singulier. Mais leur type d'approche n'accorde qu'une faible attention au développement historique de la révélation. De nombreux Pères de l'église présentent le Logos, Verbe de Dieu, comme auteur de l'Ancien Testament et affirment ainsi que toute l'écriture a une portée christologique.

Sauf certains exégètes de l'école d'Antioche (Théodore de Mopsueste tout particulièrement), les Pères se sentent autorisés à prendre une phrase en dehors de son contexte pour y reconnaître une vérité révélée par Dieu. Dans l'apologétique face aux Juifs ou dans la controverse dogmatique avec d'autres théologiens, ils n'hésitent pas à s'appuyer sur des interprétations de ce genre.

Préoccupés avant tout par le souci de vivre de la Bible en communion avec leurs frères, les Pères se contentent souvent d'utiliser le texte biblique courant dans leur milieu. En s'intéressant méthodiquement à la Bible hébraïque, Origène est surtout animé par le souci d'argumenter face aux juifs à partir de textes acceptables à ces derniers. En exaltant l'hebraica veritas, S. Jérôme fait figure de marginal.

Les Pères pratiquent de façon plus ou moins fréquente la méthode allégorique, afin de dissiper le scandale que pourraient ressentir certains chrétiens et les adversaires païens du christianisme devant tel ou tel passage de la Bible. Mais la littéralité et l'historicité des textes sont très rarement évacuées. Le recours des Pères à l'allégorie dépasse généralement le phénomène d'une adaptation à la méthode allégorique des auteurs païens.

Le recours à l'allégorie dérive aussi de la conviction que la Bible, livre de Dieu, a été donnée par lui à son peuple, l'église. Rien ne doit être, en principe, laissé de côté comme désuet ou définitivement caduc. Dieu adresse un message toujours d'actualité à son peuple chrétien. Dans leurs explications de la Bible, les Pères mélangent et entrecroisent les interprétations typologiques et allégoriques d'une manière à peu près inextricable, toujours dans un but pastoral et pédagogique. Tout ce qui est écrit l'a été pour notre instruction (cf 1 Co 10,11).

Persuadés qu'il s'agit du livre de Dieu, donc inépuisable, les Pères croient pouvoir interpréter tel passage selon tel schème allégorique, mais ils estiment que chacun reste fibre de proposer autre chose, pourvu qu'il respecte l'analogie de la foi.

L'interprétation allégorique des écritures qui caractérise l'exégèse patristique risque de dépayser l'homme moderne, mais l'expérience d'église que cette exégèse exprime offre un apport toujours utile (cf Divino Afflante Spiritu, 31-32; Dei Verbum, 23). Les Pères enseignent à lire théologiquement la Bible au sein d'une Tradition vivante avec un authentique esprit chrétien.

## 3. Rôle des divers members de l’Église dans l’interprétation

En tant que données à l'église, les écritures sont le trésor commun du corps complet des croyants: " La Sainte Tradition et la Sainte écriture constituent un unique dépôt sacré de la Parole de Dieu, confié à l'église. En s'attachant à lui, le peuple saint tout entier uni à ses pasteurs reste assidûment fidèle à l'enseignement des apôtres... " (Dei Verbum, 10; cf aussi 21). Il est vrai que la familiarité avec le texte des écritures a été, parmi les fidèles, plus remarquable à certaines époques de l'histoire de l'église qu'à d'autres. Mais les écritures ont occupé une position de premier plan à tous les moments importants de renouveau dans la vie de l'église, depuis le mouvement monastique des premiers siècles jusqu'à l'époque récente du Deuxième Concile du Vatican.

Ce même Concile enseigne que tous les baptisés, lorsqu'ils prennent part, dans la foi au Christ, à la célébration de l'Eucharistie, reconnaissent la présence du Christ aussi dans sa parole, " car c'est lui-même qui parle lorsque les Saintes écritures sont lues à l'église " (Sacrosanctum Concilium, 7). A cette écoute de la parole ils apportent " le sens de la foi (sensus fidei) qui caractérise le Peuple (de Dieu) tout entier (...) Grâce à ce sens de la foi qui est éveillé et soutenu par l'Esprit de vérité, le Peuple de Dieu, sous la conduite du magistère sacré, qu'il suit fidèlement, reçoit, non pas une parole humaine, mais vraiment la Parole de Dieu (cf 1 Th 2,13). Il s'attache indéfectiblement à la foi transmise aux saints une fois pour toutes, il l'approfondit correctement et l'applique à sa vie de manière plus complète (Lumen gentium, 12).

Ainsi donc tous les membres de l'église ont un rôle dans l'interprétation des écritures. Dans l'exercice de leur ministère pastoral, les évêques, en tant que successeurs des apôtres, sont les premiers témoins et garants de la tradition vivante dans laquelle les écritures sont interprétées à chaque époque. "éclairés par l'Esprit de vérité, ils ont à garder fidèlement la Parole de Dieu, à l'expliquer et à la répandre par leur prédication" (Dei verbum, 9; cf Lumen gentium, 25). En tant que collaborateurs des évêques, les prêtres ont comme premier devoir la proclamation de la Parole (Presbyterorum Ordinis, 4). Ils sont dotés d'un charisme particulier pour l'interprétation de l'écriture lorsque, transmettant, non leurs idées personnelles, mais la Parole de Dieu, ils appliquent la vérité éternelle de l'évangile aux circonstances concrètes de la vie (ibid.). Il appartient aux prêtres et aux diacres, surtout lorsqu'ils administrent les sacrements, de mettre en lumière l'unité que Parole et Sacrement forment dans le ministère de l'église.

En tant que présidents de la communauté eucharistique et éducateurs de la foi, les ministres de la Parole ont pour tâche principale, non pas simplement de donner un enseignement, mais d'aider les fidèles à entendre et discerner ce que la Parole de Dieu leur dit au coeur lorsqu'ils écoutent et méditent les écritures. C'est ainsi que l'ensemble de l'église locale, selon le modèle d'Israël, peuple de Dieu (Ex 19,56), devient une communauté qui sait que Dieu lui parle (cf. Jn 6,45) et qui s'empresse de l'écouter avec foi, amour et docilité envers la Parole (Dt 6,4-6). De telles communautés, qui écoutent vraiment, deviennent dans leur milieu, à condition de rester toujours unies dans la foi et l'amour avec l'ensemble de l'église, de vigoureux foyers d'évangélisation et de dialogue, ainsi que des agents de transformation sociale (Evangelii Nuntiandi, 57-58; CDF, Instruction sur la liberté chrétienne et la libération, 69-70).

L'Esprit est aussi donné, bien sûr, aux chrétiens individuellement, de sorte que leurs coeurs puissent devenir "brûlants en eux" (cf. Lc 24,32), lorsqu'ils prient et font une étude priante des écritures dans le contexte de leur vie personnelle. C'est pourquoi le Concile Vatican II a demandé avec insistance que l'accès aux écritures soit facilité de toutes les façons possibles (Dei Verbum, 22; Dei Verbum, 25). Ce genre de lecture, il faut le noter, n'est jamais complètement privé, car le croyant lit et interprète toujours l'écriture dans la foi de l'église et à apporte ensuite à la communauté le fruit de sa lecture, pour enrichir la foi commune.

Toute la tradition biblique et, d'une manière plus notable, l'enseignement de Jésus dans les évangiles indiquent comme auditeurs privilégiés de la Parole de Dieu ceux que le monde considère comme gens d'humble condition. Jésus a reconnu que des choses cachées aux savants et aux sages ont été révélées aux simples (Mt 11,25; Lc 10,21) et que le Royaume de Dieu appartient à ceux qui ressemblent aux enfants (Mc 10,14 et par.).

Dans la même ligne, Jésus a proclamé: "Heureux, vous les pauvres, parce que le Royaume de Dieu est à vous" (Lc 6,20; cf. Mt 5,3). Parmi les signes des temps messianiques se trouve la proclamation de la bonne nouvelle aux pauvres (Lc 4,18;7,22; Mt 11,5; cf. CDF, Instruction sur la liberté chrétienne et la libération, 47-48). Ceux qui, dans leur impuissance et leur privation de ressources humaines, se trouvent poussés à placer leur unique espoir en Dieu et sa justice ont une capacité d'écouter et d'interpréter la Parole de Dieu, qui doit être prise en compte par l'ensemble de l'église et demande aussi une réponse au niveau social.

Reconnaissant la diversité des dons et des fonctions que l'Esprit met au service de la communauté, en particulier le don d'enseigner (1 Co 12,28-30; Rm 12,6-7; Ep 4,11-16), l'église accorde son estime à ceux qui manifestent une capacité particulière de contribuer à la construction du Corps du Christ par leur compétence dans l'interprétation de l'écriture (Divino Afflante Spiritu, 46-48, EB 564-565; Dei Verbum, 23; PCB, Instruction sur l'historicité des évangiles, Introd.). Bien que leurs travaux n'aient pas toujours obtenu les encouragements qu'on leur donne maintenant, les exégètes qui mettent leur savoir au service de l'église se trouvent situés dans, une riche tradition qui s'étend depuis les premiers siècles, avec Origène et Jérôme, jusqu'aux temps plus récents, avec le Père Lagrange et d'autres, et se prolonge jusqu'à nos jours. En particulier, la recherche du sens littéral de l'écriture, sur lequel on insiste tant désormais, requiert les efforts conjugués de ceux qui ont des compétences en matière de langues anciennes, d'histoire et de culture, de critique textuelle et d'analyse des formes littéraires, et qui savent utiliser les méthodes de la critique scientifique. En plus de cette attention au texte dans son contexte historique originel, l'église compte sur des exégètes animés par le même Esprit qui a inspiré l'écriture, pour assurer "qu'un aussi grand nombre que possible de serviteurs de la Parole de Dieu soient en mesure de procurer effectivement au peuple de Dieu l'aliment des écritures" (Divino Afflante Spiritu, 24; 53-55; EB 551,567; Dei Verbum, 23; Paul VI, Sedula Cura 19711). Un sujet de satisfaction est fourni à, notre époque par le nombre croissant de femmes exégètes, qui apportent plus d'une fois, dans l'interprétation de l'écriture, des vues pénétrantes nouvelles et remettent en lumière des aspects qui étaient tombés dans l'oubli.

Si les écritures, comme on l'a rappelé ci-dessus, sont le bien de l'église entière et font partie de "l'héritage de la foi", que tous, pasteurs et fidèles, "conservent, professent et mettent en pratique d'un commun effort", il reste vrai cependant que "la charge d'interpréter de façon authentique la Parole de Dieu, transmise par l'écriture ou par la Tradition, a été confiée au seul Magistère vivant de l'église, dont l'autorité s'exerce au nom de Jésus Christ" (Dei Verbum, 10). Ainsi donc, en dernier recours c'est le Magistère qui a la charge de garantir l'authenticité d'interprétation et d'indiquer, le cas échéant, que telle ou telle interprétation particulière est incompatible avec l'authentique évangile. Il s'acquitte de cette charge à l'intérieur de la koïnônia du Corps, exprimant officiellement la foi de l'église pour servir l'église; il consulte à cet effet des théologiens, des exégètes et d'autres experts, dont il reconnaît la légitime liberté et avec qui il reste lié par une relation réciproque dans le but commun de " garder le peuple de Dieu dans la vérité qui rend fibre " (CDF, Instruction sur la vocation ecclésiale du théologien, 21).$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('0ca70f80-f422-5f5b-b0a5-53c54b06c8bf:15', '0ca70f80-f422-5f5b-b0a5-53c54b06c8bf', 15, $bl$C. La tâche de l'exégète$bl$, $bl$La tâche des exégètes catholiques comporte plusieurs aspects. C'est une tâche d'Eglise car elle consiste à étudier et expliquer l'écriture Sainte de façon à en mettre toutes les richesses à la disposition des pasteurs et des fidèles. Mais c'est en même temps une tâche scientifique, qui met l'exégète catholique en rapport avec ses collègues non catholiques et avec plusieurs secteurs de la recherche scientifique. D'autre part, cette tâche comprend à la fois le travail de recherche et celui d'enseignement. L'un comme l'autre aboutissent normalement à des publications.

## 1 . Orientations principales

En s'appliquant à leur tâche, les exégètes catholiques ont à prendre en sérieuse considération le caractère historique de la révélation biblique. Car les deux Testaments expriment en paroles humaines, qui portent la marque de leur temps, la révélation historique que Dieu a faite, par divers moyens, de luimême et de son dessein de salut. En conséquence, les exégètes ont à se servir de la méthode historicocritique. Ils ne peuvent, toutefois, lui attribuer l'exclusivité. Toutes les méthodes pertinentes d'interprétation des textes sont habilitées à apporter leur contribution à l'exégèse de la Bible.

Dans leur travail d'interprétation, les exégètes catholiques ne doivent jamais oublier que ce qu'ils interprètent est la Parole de Dieu. Leur tâche commune n'est pas terminée lorsqu'ils ont distingué les sources, défini les formes ou expliqué les procédés littéraires. Le but de leur travail n'est atteint que lorsqu'ils ont éclairé le sens du texte biblique comme parole actuelle de Dieu. A cet effet, ils doivent prendre en considération les diverses perspectives herméneutiques qui aident à percevoir l'actualité du message biblique et lui permettent de répondre aux besoins des lecteurs modernes des écritures.

Les exégètes ont aussi à expliquer la portée christologique, canonique et ecclésiale des écrits bibliques.

La portée christologique des textes bibliques n'est pas toujours évidente; elle est à mettre en lumière chaque fois que c'est possible. Bien que le Christ ait établi la Nouvelle Alliance en son sang, les livres de la Première Alliance n'ont pas perdu leur valeur. Assumés dans la proclamation de l'évangile, ils acquièrent et manifestent leur pleine signification dans le "mystère du Christ" (Ep 3,4), dont ils éclairent les multiples aspects, tout en étant éclairés par lui. Ces livres, en effet, préparaient le peuple de Dieu à sa venue (cf. Dei Verbum, 14-16).

Bien que chaque livre de la Bible ait été écrit dans un but distinct et qu'il ait sa signification spécifique, il se manifeste porteur d'un sens ultérieur lorsqu'il devient une partie de l'ensemble canonique. La tâche des exégètes inclut donc l'explication de l'affirmation augustinienne: "Novum Testamentum in Vetere latet, et in Novo Vetus patet" (cf. S. Augustin, Quaest. in Hept., 2, 73, CSEL 28, HI, 3, p, 141).

Les exégètes doivent aussi expliquer la relation qui existe entre la Bible et l'église. La Bible est venue à l'existence dans des communautés croyantes. Elle exprime la foi d'Israël, puis celle des communautés chrétiennes primitives. Unie à la Tradition vivante, qui l'a précédée, l'accompagne et s'en nourrit (cf. Dei Verbum, 21), elle est le moyen privilégié dont Dieu se sert pour guider, maintenant encore, la construction et la croissance de l'église en tant que Peuple de Dieu. Inséparable de la dimension ecclésiale est l'ouverture oecuménique.

Du fait que la Bible exprime une offre de salut présentée par Dieu à tous les hommes, la tâche des exégètes comporte une dimension universelle, qui requiert une attention aux autres religions et aux attentes du monde actuel.

## 2. Recherche

La tâche exégétique est trop vaste pour pouvoir être menée bien tout entière par un seul individu. Une division du travail s'impose, spécialement pour la recherche, qui requiert des spécialiste en différents domaines. Les inconvénients possibles de la spécialisation seront évités grâce à des efforts interdisciplinaires.

Il est très important pour le bien de l'église entière et pour son rayonnement dans le monde moderne qu'un nombre suffisant de personnes bien formées soient consacrées à la recherche dans le différents secteurs de la science exégétique. Préoccupés par les besoins plus immédiats du ministère, les évêques et les supérieurs religieux sont souvent tentés de ne pas prendre assez au sérieux la responsabilité qui leur incombe de pourvoir à cette nécessité fondamentale. Mais une carence sur ce point expose l'église à de graves inconvénients, car pasteurs et fidèles risquent alors de tomber à la merci d'une science exégétique étrangère à l'église et privée de rapports avec la vie de la foi. En déclarant que " l'étude de la Sainte écriture " doit être " comme l'âme de la Théologie " (Dei Verbum, 24), le 2ème Concile du Vatican a montré toute l'importance de la recherche exégétique. Du même coup, il a aussi rappelé implicitement aux exégètes catholiques que leurs recherches ont avec la théologie un rapport essentiel, dont ils doivent se montrer conscients.

## 3. Enseignement

La déclaration du Concile fait également comprendre le rôle fondamental qui revient à l'enseignement de l'exégèse dans les Facultés de Théologie, les Séminaires et les Scolasticats. Il va de soi que le niveau des études ne sera pas uniforme dans ces différents cas. Il est souhaitable que l'enseignement de l'exégèse soit donné par des hommes et par des femmes. Plus technique dans les Facultés, cet enseignement aura une orientation plus directement pastorale dans les Séminaires. Mais il ne pourra jamais manquer d'une dimension intellectuelle sérieuse. Procéder autrement serait manquer de respect envers la Parole de Dieu.

Les professeurs d'exégèse doivent communiquer aux étudiants une profonde estime pour l'écriture Sainte, en montrant combien elle mérite une étude attentive et objective, qui permette de mieux apprécier sa valeur littéraire, historique, sociale et théologique. Ils ne peuvent pas se contenter de transmettre une série de connaissances à enregistrer passivement mais doivent donner une initiation aux méthodes exégétiques, en en expliquant les principales opérations pour rendre les étudiants capables de jugement personnel. Vu le temps limité dont on dispose, il convient d'utiliser alternativement deux façons d'enseigner: d'une part, au moyen d'exposés synthétiques, qui introduisent à l'étude de livres bibliques entiers et ne laissent de côté aucun secteur important de l'Ancien Testament ni du Nouveau; d'autre part, au moyen d'analyses approfondies de quelques textes bien choisis, qui soient en même temps une initiation à la pratique de l'exégèse. Dans l'un et l'autre cas, il faut veiller à ne pas être unilatéral, c'està-dire à ne se limiter ni à un commentaire spirituel dépourvu de base historico-critique, ni à un commentaire historico-critique dépourvu de contenu doctrinal et spirituel (cf. Divino Afflante Spititu, EB 551-552; PCB, De Sacra Scriptura recte docenda, EB 598). L'enseignement doit montrer à la fois l'enracinement historique des écrits. bibliques, leur aspect de parole personnelle du Père céleste qui s'adresse avec amour à ses enfants (cf. Dei Verbum, 21) et leur rôle indispensable dans le ministère pastoral (cf. 2 Tm 3,16).

## 4. Publications

Comme fruit de la recherche et complément de l'enseignement, les publications ont une fonction de grande importance pour le progrès et la diffusion de l'exégèse. De nos jours, la publication ne se réalise plus seulement par les textes imprimés, mais aussi par d'autres moyens, plus rapides et plus puissants (radio, télévision, techniques électroniques), dont il convient d'apprendre à se servir.

Les publications de haut niveau scientifique sont l'instrument principal de dialogue, de discussion et de coopération entre les chercheurs. Grâce à elles, l'exégèse catholique peut se maintenir en relation réciproque avec les autres milieux de la recherche exégétique ainsi qu'avec le monde savant en général.

A brève échéance, ce sont les autres publications qui rendent les plus grands services en s'adaptant à diverses catégories de lecteurs, depuis le public cultivé jusqu'aux enfants des catéchismes, en passant par les groupes bibliques, les mouvements apostoliques et les congrégations religieuses. Les exégètes doués pour la vulgarisation font une oeuvre extrêmement utile et féconde, indispensable pour assurer aux études exégétiques le rayonnement qu'elles doivent avoir. Dans ce secteur, la nécessité de l'actualisation du message biblique se fait sentir de façon plus pressante. Cela implique que les exégètes prennent en considération les légitimes exigences des personnes instruites et cultivées de notre temps et distinguent clairement, à leur intention, ce qui doit être regardé comme détail secondaire conditionné par l'époque, ce qu'il faut interpréter comme langage mythique et ce qu'il faut apprécier comme sens propre, historique et inspiré. Les écrits bibliques n'ont pas été, composés en langage moderne, ni en style du 20e siècle. Les formes d'expression et les genres littéraires qu'ils utilisent dans leur texte hébreu, araméen ou grec, doivent être rendus intelligibles aux hommes et femmes d'aujourd'hui, qui, autrement, seraient tentés, soit de se désintéresser de la Bible, soit de l'interpréter de manière simpliste: littéraliste ou fantaisiste.

Dans toute la diversité de ses tâches, l'exégète catholique n'a pas d'autre but que le service de la Parole de Dieu. Son ambition n'est pas de substituer aux textes bibliques les résultats de son travail, qu'il s'agisse de la reconstitution de documents anciens utilisés par les auteurs inspirés ou d'une présentation moderne des dernières conclusions de la science exégétique. Son ambition est, au contraire, de mettre en plus grande lumière les textes bibliques eux-mêmes, en aidant à mieux les apprécier et à les comprendre avec toujours plus d'exactitude historique et de profondeur spirituelle.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('0ca70f80-f422-5f5b-b0a5-53c54b06c8bf:16', '0ca70f80-f422-5f5b-b0a5-53c54b06c8bf', 16, $bl$D. Les rapports avec les autres disciplines théologiques$bl$, $bl$Étant elle-même une discipline théologique, "fides quaerens intellectum", l'exégèse entretient avec les autres disciplines de la théologie des relations étroites et complexes. D'une part, en effet, la théologie systématique a une influence sur la précompréhension avec laquelle les exégètes abordent les textes bibliques. Mais, d'autre part, l'exégèse fournit aux autres disciplines théologiques des données qui sont fondamentales pour celles-ci. Des rapports de dialogue s'établissent donc entre l'exégèse et les autres disciplines théologiques, dans le respect mutuel de leur spécificité.

## 1 . Théologie et précompréhension des textes bibliques

Lorsqu'ils abordent les écrits bibliques, les exégètes ont nécessairement une précompréhension. Dans le cas de l'exégèse catholique, il s'agit d'une précompréhension basée sur des certitudes de foi: la Bible est un texte inspiré par Dieu et confié à l'église pour susciter la foi et guider la vie chrétienne. Ces certitudes de foi n'arrivent pas aux exégètes à l'état brut, mais après avoir été élaborées dans la communauté ecclésiale par la réflexion' théologique. Les exégètes sont donc orientés dans leur recherche par la réflexion des dogmaticiens sur l'inspiration de l'écriture et sur la fonction de celle-ci dans la vie ecclésiale.

Mais réciproquement, le travail des exégètes sur les textes inspirés leur apporte une expérience dont les dogmaticiens doivent tenir compte pour mieux élucider la théologie de l'inspiration scripturaire et de l'interprétation ecclésiale de la Bible. L'exégèse suscite, en particulier, une conscience plus vive et plus précise du caractère historique de l'inspiration biblique. Elle montre que le processus de l'inspiration est historique, non seulement parce qu'il a pris place au cours de l'histoire d'Israël et de l'église primitive, mais aussi parce qu'il s'est réalisé par la médiation de personnes humaines marquées chacune par son époque et qui, sous la conduite de l'Esprit, ont joué un rôle actif dans la vie du peuple de Dieu.

Par ailleurs, l'affirmation théologique du rapport étroit entre écriture inspirée et Tradition de l'église s'est trouvée confirmée et précisée grâce au développement des études exégétiques, qui a porté les exégètes à accorder une attention croissante à l'influence, sur les textes, du milieu vital où ils se sont formés ("Sitz im Leben").

## 2. Exégèse et théologie dogmatique

Sans être leur unique locus theologicus, l'écriture Sainte constitue la base privilégiée des études théologiques. Pour interpréter l'écriture avec exactitude scientifique et précision, les théologiens ont besoin du travail des exégètes. De leur côté, les exégètes doivent orienter leurs recherches de telle façon que "l'étude de l'écriture Sainte" puisse effectivement être "comme l'âme de la Théologie" (Dei Verbum, 24). A cet effet, il leur faut accorder une attention particulière au contenu religieux des écrits bibliques.

Les exégètes peuvent aider les dogmaticiens à éviter deux extrêmes: d'un côté, le dualisme, qui sépare complètement une vérité doctrinale de son expression linguistique, considérée comme vérité n'ayant pas d'importance; de l'autre côté, le fondamentalisme, qui, confondant l'humain et le divin, considère comme vérité révélée même les aspects contingents des expressions humaines.

Pour éviter ces deux extrêmes, il faut distinguer sans séparer, et donc accepter une tension persistante. La Parole de Dieu s'est exprimée dans l'oeuvre d'auteurs humains. Pensée et mots sont en même temps de Dieu et de l'homme, de sorte que tout dans la Bible vient à la fois de Dieu et de l'auteur inspiré. Il ne s'ensuit pas, toutefois, que Dieu ait donné une valeur absolue au conditionnement historique de son message. Celui-ci est susceptible d'être interprété et actualisé, c'est-à-dire d'être détaché, au moins partiellement, de son conditionnement historique passé pour être transplanté dans le conditionnement historique présent. L'exégète établit les bases de cette opération, que le dogmaticien continue, en prenant en considération les autres loci tbeologici qui contribuent au développement du dogme.

## 3. Exégèse et théologie morale

Des observations analogues peuvent être faites sur les rapports entre exégèse et théologie morale. Aux récits concernant l'histoire du salut, la Bible unit étroitement de multiples instructions sur la conduite à tenir: commandements, interdits, prescriptions juridiques, exhortations et invectives prophétiques, conseils des sages. Une des tâches de l'exégèse consiste à préciser la portée de cet abondant matériau et à préparer ainsi le travail des moralistes.

Cette tâche n'est pas simple, car souvent les textes bibliques ne se soucient pas de distinguer préceptes moraux universels, prescriptions de pureté rituelle et ordonnances juridiques particulières. Tout est mis ensemble. D'autre part, la Bible reflète une évolution morale considérable, qui trouve son achèvement dans le Nouveau Testament. Il ne suffit donc pas qu'une certaine position en matière de morale soit attestée dans l'Ancien Testament (par ex. la pratique de l'esclavage ou du divorce, ou celle des exterminations en cas de guerre), pour que cette position continue à être valable. Un discernement doit être effectué, qui fasse entrer en ligne de compte le nécessaire progrès de la conscience morale. Les écrits de l'Ancien Testament contiennent des éléments "imparfaits et caducs" (Dei Verbum, 15), que la pédagogie divine ne pouvait pas éliminer d'emblée. Le Nouveau Testament lui-même n'est pas facile à interpréter dans le domaine de la morale, car il s'exprime souvent de façon imagée, ou paradoxale, ou même provocatrice, et le rapport des chrétiens avec la Loi -juive y fait l'objet d'âpres controverses.

Les moralistes sont donc fondés à poser aux exégètes beaucoup de questions importantes, qui stimuleront leurs recherches. En plus d'un cas, la réponse pourra être qu'aucun texte biblique ne traite explicitement le problème envisagé. Mais même alors, le témoignage de la Bible, compris dans son vigoureux dynamisme d'ensemble, ne peut manquer d'aider à définir une orientation féconde. Sur les points les plus importants la morale du Décalogue reste fondamentale. L'Ancien Testament contient déjà les principes et les valeurs qui commandent un agir pleinement conforme à la dignité de la personne humaine, créée "à l'image de Dieu" (Gn 1,27). Le Nouveau Testament met ces principes et ces valeurs en plus grande lumière, grâce à la révélation de l'amour de Dieu dans le Christ.

## 4. Points de vue différents et interaction nécessaire

Dans son document de 1988 sur l'interprétation des dogmes, la Commission Théologique Internationale a rappelé que, dans les temps modernes, un conflit a éclaté entre exégèse et théologie dogmatique; elle observe ensuite les apports positifs de l'exégèse moderne à la théologie systématique (L'interprétation des dogmes, 1988, C.I,2). Pour plus de précision, il est utile d'ajouter que le conflit a été provoqué par l'exégèse libérale. Entre l'exégèse catholique et la théologie dogmatique, il n'y a pas eu conflit généralisé, mais seulement des moments de forte tension. Il est vrai, toutefois, que la tension peut dégénérer en conflit, si, de part et d'autre, on durcit de légitimes différences de points de vue, jusqu'à les transformer en oppositions irréductibles.

Les points de vue, en effet, sont différents et doivent l'être. La tâche première de l'exégèse est de discerner avec précision le sens des textes bibliques dans leur contexte propre, c'est-à-dire d'abord dans leur contexte littéraire et historique particulier et ensuite dans le contexte du canon des écritures. En accomplissant cette tâche, l'exégète met en lumière le sens théologique des textes, lorsque ceux-ci ont une portée de cette nature. Une relation de continuité est ainsi rendue possible entre l'exégèse et la réflexion théologique ultérieure. Mais le point de vue n'est pas le même, car la tâche de l'exégète est fondamentalement historique et descriptive et elle se limite à l'interprétation de la Bible.

Le dogmaticien, lui accomplit une oeuvre plus spéculative et plus systématique. Pour cette raison, il ne s'intéresse vraiment qu'à certains textes et à certains aspects de la Bible et, par ailleurs, il prend en considération beaucoup d'autres données qui ne sont pas bibliques, -écrits patristiques, définitions conciliaires, autres documents du magistère, liturgie, - ainsi que des systèmes philosophiques et la situation culturelle, sociale et politique contemporaine. Sa tâche n'est pas simplement d'interpréter la Bible, mais de viser à une compréhension pleinement réfléchie de la foi chrétienne dans toutes ses dimensions et spécialement dans son rapport décisif avec l'existence humaine.

A cause de son orientation spéculative et systématique, la théologie a souvent cédé à la tentation de considérer la Bible comme un réservoir de dicta probantia destinés à confirmer des thèses doctrinales. De nos jours, les dogmaticiens ont acquis une plus vive conscience de l'importance du contexte littéraire et historique pour l'interprétation correcte des textes anciens et ils recourent davantage à la collaboration des exégètes.

En tant que Parole de Dieu mise par écrit, la Bible a une richesse de signification qui ne peut être complètement captée ni emprisonnée dans aucune théologie systématique. Une des fonctions principales de la Bible est celle de lancer de sérieux défis aux systèmes théologiques et de rappeler continuellement l'existence d'importants aspects de la révélation divine et de la réalité humaine qui ont parfois été oubliés ou négligés dans les efforts de réflexion systématique. Le renouvellement de la méthodologie exégétique peut contribuer à cette prise de conscience.

Réciproquement, l'exégèse doit se laisser éclairer par la recherche théologique. Celle-ci la stimulera à poser aux textes des questions importantes et à mieux découvrir toute leur portée a leur fécondité. L'étude scientifique de la Bible ne peut pas s'isoler de la recherche théologique, ni de l'expérience spirituelle et du discernement de l'église. L'exégèse produit ses meilleurs fruits lorsqu'elle s'effectue dans le contexte de la foi vivante de la communauté chrétienne, qui est orientée vers le salut du monde entier.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('0ca70f80-f422-5f5b-b0a5-53c54b06c8bf:17', '0ca70f80-f422-5f5b-b0a5-53c54b06c8bf', 17, $bl$IV. INTERPRÉTATION DE LA BIBLE DANS L'ÉGLISE$bl$, $bl$Tâche particulière des exégètes, l'interprétation de la Bible ne leur appartient pas pour autant en monopole, car elle comporte, dans l'Eglise, des aspects qui vont au-delà de l'analyse scientifique des textes. L'église, en effet, ne considère pas la Bible simplement comme un ensemble de documents historiques concernant ses origines; elle l'accueille comme Parole de Dieu qui s'adresse à elle, et au monde entier, dans le temps présent.

Cette conviction de foi a pour conséquence la pratique de l'actualisation et de l'inculturation du message biblique, ainsi que les divers modes d'utilisation des textes inspirés, dans la liturgie, la "Lectio divina", le ministère pastoral et le mouvement Oecuménique.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('0ca70f80-f422-5f5b-b0a5-53c54b06c8bf:18', '0ca70f80-f422-5f5b-b0a5-53c54b06c8bf', 18, $bl$A. Actualisation$bl$, $bl$Déjà à l'intérieur de la Bible elle-même, - nous l'avons noté dans le chapitre précédent, - on peut constater la pratique de l'actualisation: des textes plus anciens ont été relus à la lumière de circonstances nouvelles et appliqués à la situation présente du Peuple de Dieu. Basée sur les mêmes convictions, l'actualisation continue nécessairement à être pratiquée dans les communautés croyantes.

## 1. Principes

Les principes qui fondent la pratique de l'actualisation sont les suivants:

L'actualisation est possible, car la plénitude de sens du texte biblique lui donne valeur pour toutes les époques et toutes les cultures (cf Is 40,8;66,18-21; Mt 28,19-20). Le message biblique

-peut à la fois relativiser et féconder les systèmes de valeurs et les normes de comportement de chaque génération.

L'actualisation est nécessaire, car, bien que leur message ait une valeur durable, les textes de la Bible ont été rédigés en fonction de circonstances passées et dans un langage conditionné par diverses époques. Pour manifester la portée qu'ils ont pour les hommes et les femmes d'aujourd'hui, il est nécessaire d'appliquer leur message aux circonstances présentes et de l'exprimer dans un langage adapté à l'époque actuelle. Cela présuppose un effort herméneutique qui vise à discerner à travers le conditionnement historique les points essentiels du message.

L'actualisation doit constamment tenir compte des rapports complexes qui existent, dans la Bible chrétienne, entre le Nouveau Testament et l'Ancien, du fait que le Nouveau se présente à la fois comme accomplissement et dépassement de l'Ancien. L'actualisation s'effectue en conformité avec l'unité dynamique ainsi constituée.

L'actualisation se réalise grâce au dynamisme de la tradition vivante de la communauté de foi. Celle-ci se situe explicitement dans le prolongement des communautés où l'écriture a pris naissance et a été conservée et transmise. Dans l'actualisation, la tradition remplit un double rôle: elle procure, d'une part, une protection contre les interprétations aberrantes; elle assure, d'autre part, la transmission du dynamisme originel.

Actualisation ne signifie donc pas manipulation des textes. Il ne s'agit pas de projeter sur les écrits bibliques des opinions ou des idéologies nouvelles, mais de rechercher sincèrement la lumière qu'ils contiennent pour le temps présent. Le texte de la Bible a autorité en tous temps sur l'église chrétienne et, bien que des siècles se soient écoulés depuis les temps de sa composition, il garde son rôle de guide privilégié qu'on ne peut manipuler. Le magistère de l'église " n'est pas audessus de la Parole de Dieu, mais il la sert, n'enseignant que ce qui fut transmis; par mandat de Dieu, avec l'assistance de l'Esprit Saint, il l'écoute avec amour, la garde saintement et l'explique avec fidélité " (Dei Verbum, 10).

## 2. Méthodes

En partant de ces principes, on peut utiliser diverses méthodes d'actualisation.

L'actualisation, pratiquée déjà à l'intérieur de la Bible, a été poursuivie ensuite dans la Tradition juive au moyen de procédés qu'on peut observer dans les Targournim. et les Midrashim: recherche de passages parallèles (gezérah shawab), modification dans la lecture du texte (al tiqrey) adoption d'un second sens (tartey Mishmà), etc.

De leur côté, les Pères de l'église se sont servis de la typologie et de l'allégorie pour actualiser les textes bibliques d'une manière adaptée à la situation des chrétiens de leur temps. A notre époque, l'actualisation doit tenir compte de l'évolution des mentalités et du progrès des méthodes d'interprétation.

L'actualisation présuppose une exégèse correcte du texte, qui en détermine le sens littéral. Si la personne qui actualise n'a pas elle-même une formation exégétique, elle doit recourir à de bons guides de lecture, qui permettent de bien orienter l'interprétation.

Pour mener à bien l'actualisation, l'interprétation de l'écriture par l'écriture est la méthode la plus sûre et la plus féconde, spécialement dans le cas des textes d'Ancien Testament qui ont été relus dans l'Ancien Testament lui-même (par ex. la manne d'Ex 16 en Sg 16,20-29) et/ou dans le Nouveau Testament (Jn 6). L'actualisation d'un texte biblique dans l'existence chrétienne ne peut se faire correctement sans une mise en rapport avec le mystère du Christ et de l'église. Il ne serait pas normal, par exemple, de proposer à des chrétiens, comme modèles pour une lutte de libération, uniquement des épisodes d'Ancien Testament (Exode 1-2; Maccabées).

Inspirée des philosophies herméneutiques, l'opération herméneutique comporte ensuite trois étapes: 1) écouter la Parole à partir de la situation présente; 2) Discerner les aspects de la situation présente que le texte biblique éclaire ou met en question; 3) Tirer de la plénitude de sens du texte biblique les éléments susceptibles de faire évoluer la situation présente d'une manière féconde, conforme à la volonté salvifique de Dieu dans le Christ.

Grâce à l'actualisation, la Bible vient éclairer de multiples problèmes actuels, par exemple: la question des ministères, la dimension communautaire de l'église, l'option préférentielle pour les pauvres, la théologie de la libération, la condition de la femme. L'actualisation peut aussi être attentive à des valeurs de plus en plus reconnues par la conscience moderne comme les droits de la personne, la protection de la vie humaine, la préservation de la nature, l'aspiration à la paix universelle.

## 3. Limites

Pour rester en accord avec la vérité salvifique exprimée dans la Bible, l'actualisation doit respecter certaines limites et se garder de possibles déviations. Bien que toute lecture de la Bible soit forcément sélective, les lectures tendancieuses sont à écarter, c'est-à-dire celles qui, au lieu d'être dociles au texte, ne font qu'utiliser celui-ci à des fins étroites (comme c'est le cas dans l'actualisation faite par des sectes, celle des Témoins de Jéhovah, par exemple).

L'actualisation perd toute validité, si elle se base sur des principes théoriques qui sont en désaccord avec les orientations fondamentales du texte de la Bible, comme, par exemple, le rationalisme opposé à la foi ou le matérialisme athée.

Il faut proscrire aussi, évidemment, toute actualisation orientée dans un sens contraire à la justice et à la charité évangéliques, celles, par exemple, qui voudraient baser sur des textes bibliques la ségrégation raciale, l'antisémitisme ou le sexisme, masculin ou féminin. Une attention spéciale est nécessaire, selon l'esprit du Concile Vatican II (Nostra Aetate, 4), pour éviter absolument d'actualiser certains textes du Nouveau Testament dans un sens qui pourrait provoquer ou renforcer des attitudes défavorables envers les juifs. Les événements tragiques du passé doivent pousser, au contraire, à rappeler sans cesse que, selon le Nouveau Testament, les juifs restent "aimés" de Dieu, " car les dons et l'appel de Dieu sont sans repentance" (Rm 11,28-29).

Les déviations seront évitées, si l'actualisation part d'une correcte interprétation du texte et s'effectue dans le courant de la Tradition vivante, sous la conduite du Magistère ecclésial.

De toute façon, les risques de déviation ne peuvent pas constituer une objection valable contre l'accomplissement d'une tâche nécessaire, celle de faire parvenir le message de la Bible jusqu'aux oreilles et au coeur de notre génération.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('0ca70f80-f422-5f5b-b0a5-53c54b06c8bf:19', '0ca70f80-f422-5f5b-b0a5-53c54b06c8bf', 19, $bl$B. Inculturation$bl$, $bl$À l'effort d'actualisation, qui permet à la Bible de rester féconde à travers la diversité des temps, correspond, pour la diversité des lieux, l'effort d'inculturation, qui assure l'enracinement du message biblique dans les terrains les plus divers. Cette diversité n'est d'ailleurs jamais totale. Toute culture authentique, en effet, est porteuse, à sa manière, de valeurs universelles fondées par Dieu.

Le fondement théologique de l'inculturation est la conviction de foi que la Parole de Dieu transcende les Cultures dans lesquelles elle a été exprimée et a la capacité de se propager dans les autres cultures, de façon à atteindre toutes les personnes humaines dans le contexte culturel où elles vivent. Cette conviction découle de la Bible elle-même, qui, dès le livre de la Genèse, prend une orientation universelle (Gn 1,27-28), la maintient ensuite dans la bénédiction promise à tous les peuples grâce à Abraham et à sa descendance (Gn 12,3;18,18) et la confirme définitivement en étendant à "toutes les nations" l'évangélisation chrétienne (Mt 28,18-20; Rm 4,16-17; Ep 3,6).

La première étape de l'inculturation consiste à traduire en une autre langue l'écriture inspirée. Cette étape a été franchie dès le temps de l'Ancien Testament, lorsqu'on a traduit le texte hébreu de la Bible oralement en araméen (Ne 8,8.12) et, plus tard, par écrit en grec. Une traduction, en effet, est toujours plus qu'une simple transcription du texte original. Le passage d'une langue à une autre comporte nécessairement un changement de contexte culturel: les concepts ne sont pas identiques et la portée des symboles est différente, car ils mettent en rapport avec d'autres traditions de pensée et d'autres façons de vivre.

Écrit en grec, le Nouveau Testament est marqué tout entier par un dynamisme d'inculturation, car à transpose dans la culture judéo-hellénistique le message palestinien de Jésus, manifestant par là-même une claire volonté de dépasser les limites d'un milieu culturel unique.

Étape fondamentale, la traduction des textes bibliques ne peut cependant pas suffire à assurer une véritable inculturation. Celle-ci doit se continuer grâce à une interprétation qui mette le message biblique en rapport plus explicite avec les façons de sentir, de penser, de vivre et de s'exprimer propres à la culture locale. De l'interprétation, on passe ensuite à d'autres étapes de l'inculturation, qui aboutissent à la formation d'une culture locale chrétienne, s'étendant à toutes les dimensions de l'existence (prière, travail, vie sociale, coutumes, législation, sciences et arts, réflexion philosophique et théologique). La Parole de Dieu est en effet une semence, qui tire de la terre où elle se trouve les éléments utiles à sa croissance et à sa fécondité (cf Ad Gentes, 22). En conséquence, les chrétiens doivent chercher à discerner "quelles richesses Dieu, dans sa générosité, a dispensées aux nations; ils doivent en même temps s'efforcer d'éclairer ces richesses de la lumière évangélique, de les libérer, de les ramener sous l'autorité du Dieu Sauveur" (Ad Gentes, 11).

Il ne s'agit pas, on le voit, d'un processus à sens unique, mais d'une "mutuelle fécondation". D'une part, les richesses contenues dans les diverses cultures permettent à la Parole de Dieu de produire de nouveaux fruits et, d'autre part, la lumière de la Parole de Dieu permet d'opérer un tri dans ce qu'apportent les cultures, pour rejeter les éléments nuisibles et favoriser le développement des éléments valables. L'entière fidélité à la personne du Christ, au dynamisme de son mystère pascal et à son amour pour l'église fait éviter deux solutions fausses: celle de "l'adaptation" superficielle du message et celle de la confusion syncrétiste (cf Ad Gentes, 22).

Dans l'Orient et l'Occident chrétiens, l'inculturation de la Bible s'est effectuée depuis les premiers siècles et a manifesté une grande fécondité. On ne peut, cependant, jamais la considérer comme terminée. Elle est à reprendre constamment, en rapport avec la continuelle évolution des cultures. Dans les pays d'évangélisation plus récente, le problème se pose en termes différents. Les missionnaires, en effet, apportent inévitablement la Parole de Dieu sous la forme où elle s'est inculturée dans leur pays d'origine. De gros efforts doivent être réalisés par les nouvelles églises locales pour passer de cette forme étrangère d'inculturation de la Bible à une autre forme, qui corresponde à la culture de leur propre pays.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('0ca70f80-f422-5f5b-b0a5-53c54b06c8bf:20', '0ca70f80-f422-5f5b-b0a5-53c54b06c8bf', 20, $bl$C. Usage de la Bible 1. Dans la liturgie$bl$, $bl$Dès les débuts de l'église, la lecture des écritures a fait partie intégrante de la liturgie chrétienne, héritière pour une part de la liturgie synagogale. Aujourd'hui encore, c'est surtout par la liturgie que les chrétiens entrent en contact avec les écritures, en particulier lors de la célébration eucharistique du dimanche.

En principe, la liturgie, et spécialement la liturgie sacramentelle, dont la célébration eucharistique constitue le sommet, réalise l'actualisation la plus parfaite des textes bibliques, car elle en situe la proclamation au milieu de la communauté des croyants réunie autour du Christ pour s'approcher de Dieu. Le Christ est alors "présent dans sa parole, puisque c'est lui-même qui parle lorsque les Saintes écritures sont lues à l'église" (Sacrosanctum Concilium, 7). Le texte écrit redevient ainsi parole vivante.

La réforme liturgique décidée par le 2e Concile du Vatican s'est efforcée de présenter aux catholiques une plus riche nourriture biblique. Les trois cycles de lectures des messes dominicales accordent une place privilégiée aux évangiles, de façon à bien mettre en lumière le mystère du Christ comme principe de notre salut. Mettant régulièrement un texte d'Ancien Testament en rapport avec le texte de l'évangile, ce cycle suggère souvent pour l'interprétation scripturaire les voies de la typologie. Celle-ci, on le sait, n'est pas la seule lecture possible.

L'homélie qui actualise plus explicitement la Parole de Dieu, fait partie intégrante de la liturgie. Nous en reparlerons plus loin, à propos du ministère pastoral.

Le lectionnaire, issu des directives du concile (Sacrosanctum Concilium, 35), devait permettre une lecture de la Sainte écriture "plus abondante, plus variée et plus adaptée". Dans son état actuel, il ne répond qu'en partie à cette orientation. Toutefois son existence a eu d'heureux effets oecuméniques En certains pays, il a aussi fait mesurer le manque de familiarité des catholiques avec l'Écriture.

La liturgie de la Parole, est un élément décisif dans la célébration de chacun des sacrements de l'église; elle ne consiste pas en une simple succession de lectures, car elle doit comporter également des temps de silence et de prière. Cette liturgie, en particulier la liturgie des Heures, puise dans le livre des Psaumes pour faire prier la communauté chrétienne. Hymnes et prières sont toutes imprégnées du langage biblique et de sa symbolique. C'est dire combien il est nécessaire que la participation à la liturgie soit préparée et accompagnée par une pratique de la lecture de l'écriture.

Si dans les lectures "Dieu adresse la parole à son peuple" (Missel romain, n. 33), la liturgie de la Parole exige un grand soin tant pour la proclamation des lectures que pour leur interprétation. Il est donc souhaitable que la formation des futurs présidents d'assemblées et de ceux qui les entourent tienne compte des exigences d'une liturgie de la Parole de Dieu fortement renouvelée. Ainsi, grâce aux efforts de tous, l'église poursuivra la mission qui lui a été confiée "de prendre le pain de vie sur la table de la Parole de Dieu comme sur celle du Corps du Christ pour l'offrir aux fidèles" (Dei Verbum, 21).

## 2. La Lectio divina

La Lectio divina est une lecture, individuelle ou communautaire, d'un passage plus ou moins long de l'écriture accueillie comme Parole de Dieu et se développant sous la motion de l'Esprit en méditation, prière et contemplation.

Le souci d'une lecture régulière, voire quotidienne, de l'écriture correspond à une pratique ancienne dans l'église. Comme pratique collective, elle est attestée au 3e siècle, à l'époque d'Origène; celui-ci faisait l'homélie à partir d'un texte de l'écriture lu en continu durant la semaine. Il existait alors des assemblées quotidiennes consacrées à la lecture et à l'explication de l'écriture. Cette pratique, qui fut abandonnée par la suite, ne rencontrait pas toujours un grand succès auprès des chrétiens (Origène, Hom. Gen. X, 1).

La Lectio divina comme pratique surtout individuelle est attestée en milieu monastique à haute époque. A la période contemporaine, une Instruction de la Commission Biblique approuvée par le pape Pie XII l'a recommandée à tous les clercs, tant séculiers que réguliers (De Scriptura sacra, 19.50; EB 592). L'insistance sur la Lectio divinasous son double aspect, individuel et communautaire, est donc redevenue actuelle. Le but recherché est de susciter et d'alimenter "un amour effectif et constant" de la Sainte écriture, source de vie intérieure et de fécondité apostolique (EB 591 et 567), de favoriser aussi une meilleure intelligence de la liturgie et d'assurer à la Bible une place plus importante dans les études théologiques et dans la prière.

La Constitution conciliaire Dei Verbum (n. 25) insiste également sur une lecture assidue des Écritures pour les prêtres et les religieux. En outre, - et c'est une nouveauté, - elle invite aussi "tous les fidèles du Christ" à acquérir "par une fréquente lecture des écritures divines 'l'éminente connaissance de Jésus Christ" (Ph 3,8). Divers moyens sont proposés. A côté d'une lecture individuelle, une lecture en groupe est suggérée. Le texte conciliaire souligne que la prière doit accompagner la lecture de l'écriture, car elle est la réponse à la Parole de Dieu rencontrée dans l'écriture sous l'inspiration de l'Esprit. De nombreuses initiatives pour une lecture communautaire ont été prises dans le peuple chrétien et on ne peut qu'encourager ce désir d'une meilleure connaissance de Dieu et de son dessein de salut en Jésus Christ à travers les écritures.

## 3. Dans le ministère pastoral

Recommandé par Dei Verbum (n. 24), le recours fréquent à la Bible dans le ministère pastoral prend diverses formes suivant le genre d'herméneutique dont se servent les pasteurs et que peuvent comprendre les fidèles. On peut distinguer trois situations principales: la catéchèse, la prédication et l'apostolat biblique. De nombreux facteurs interviennent, en rapport avec le niveau général de vie chrétienne.

L'explication de la Parole de Dieu dans la catéchèse, - Sacros. Conc., 35; Direct. catéch. gén., 1971, 16, - a comme première source l'écriture Sainte, qui, expliquée dans le contexte de la Tradition, fournit le point de départ, le fondement et la donne de l'enseignement catéchétique. Un des buts de la catéchèse devrait être d'introduire à une juste compréhension de la Bible et à sa lecture fructueuse, qui permette de découvrir la vérité divine qu'elle contient et qui suscite une réponse, la plus généreuse possible, au message que Dieu adresse par sa parole à l'humanité.

La catéchèse doit partir du contexte historique de la révélation divine pour présenter personnages et événements de l'Ancien Testament et du Nouveau Testament à la lumière du dessein de Dieu.

Pour passer du texte biblique à sa signification de salut pour le temps présent, on utilise des herméneutiques variées, qui inspirent divers genres de commentaires. La fécondité de la catéchèse dépend de la valeur de l'herméneutique employée. Le danger existe de se contenter d'un commentaire superficiel, qui en reste à une considération chronologique de la succession des événements et des personnages de la Bible.

La catéchèse ne peut évidemment exploiter qu'une faible partie des textes bibliques. En général, elle utilise surtout les récits, aussi bien dans le Nouveau Testament que dans l'Ancien Testament. Elle insiste sur le Décalogue. Elle doit veiller à employer également les oracles des prophètes, l'enseignement sapientiel et les grands discours évangéliques comme le Sermon sur la montagne.

La présentation des évangiles doit se faire de façon à provoquer une rencontre avec le Christ, qui donne la clé de toute la révélation biblique et transmet l'appel de Dieu, auquel chacun doit répondre. La parole des prophètes et celle des "serviteurs de la Parole" (Lc 1,2) doivent apparaître comme adressées maintenant aux chrétiens.

Des remarques analogues s'appliquent au ministère de la prédication, qui doit tirer des textes anciens une nourriture spirituelle adaptée aux besoins actuels de la communauté chrétienne.

Actuellement, ce ministère s'exerce surtout à la fin de la première partie de la célébration eucharistique, par l'homélie qui suit la proclamation de la Parole de Dieu.

L'explication qu'on donne des textes bibliques au cours de l'homélie ne peut entrer dans beaucoup de détails. Il convient donc de mettre en lumière les apports principaux de ces textes, ceux qui sont les plus éclairants pour la foi et les plus stimulants pour le progrès de la vie chrétienne, communautaire ou personnelle. En présentant ces apports, il faut faire oeuvre d'actualisation et d'inculturation, selon ce qui a été dit plus haut. A cet effet, des principes herméneutiques valables sont nécessaires. Un manque de préparation en ce domaine a pour conséquence qu'on est tenté de renoncer à approfondir les lectures bibliques et qu'on se contente de moraliser ou de parler de questions actuelles, sans les éclairer par la Parole de Dieu.

En divers pays, des publications ont été réalisées, avec l'aide d'exégètes, pour aider les responsables pastoraux à interpréter correctement les lectures bibliques de la liturgie et à les actualiser de façon valable. Il est souhaitable que de semblables efforts se généralisent.

Une insistance unilatérale sur les obligations qui s'imposent aux croyants est assurément à éviter. Le message biblique doit conserver son caractère principal de bonne nouvelle du salut offert par Dieu. La prédication fera oeuvre plus utile et plus conforme à la Bible si elle aide d'abord les fidèles à "connaître le don de Dieu" (Jn 4,10), tel qu'il est révélé dans l'écriture, et à comprendre de façon positive les exigences qui en découlent.

L'apostolat biblique a comme objectif de faire connaître la Bible comme Parole de Dieu et source de vie. En premier lieu, à favorise la traduction de la Bible dans les langues les plus diverses et la diffusion de ces traductions. Il suscite et soutient de nombreuses initiatives; formation de groupes bibliques, conférences sur la Bible, semaines bibliques, publication de revues et de livres, etc.

Une importante contribution est apportée par des associations et des mouvements ecclésiaux, qui mettent au premier plan la lecture de la Bible dans une perspective de foi et d'engagement chrétien. De nombreuses "communautés de base" centrent sur la Bible leurs réunions et se proposent un triple objectif. connaître la Bible, construire la communauté et servir le peuple. Ici aussi, l'aide des exégètes est utile pour éviter des actualisations mal fondées. Mais il y a lieu de se réjouir de voir la Bible prise en mains par d'humbles gens, des pauvres, qui peuvent apporter à son interprétation et à son actualisation une lumière plus pénétrante, du point de vue spirituel et existentiel, que celle qui vient d'une science sûre d'elle-même (cf Mt 11,25).

L'importance toujours croissante des moyens de communication de masse ("mass-media"), presse, radio, télévision, exige que l'annonce de la Parole de Dieu et la connaissance de la Bible soient propagées activement par ces moyens. Les aspects très particuliers de ceux-ci et, d'autre part, leur influence sur de vastes publics requièrent pour leur utilisation une préparation spécifique, qui permette d'éviter les improvisations pitoyables ainsi que les effets spectaculaires de mauvais aloi.

Qu'il s'agisse de catéchèse, de prédication ou d'apostolat biblique, le texte de la Bible doit toujours être présenté avec le respect qu'il mérite.

## 4. Dans l'oecuménisme

Si l'oecuménisme, en tant que mouvement spécifique et organisé, est relativement récent, l'idée de l'unité du peuple de Dieu, que ce mouvement se propose de restaurer, est profondément enracinée dans l'écriture. Un tel objectif était le souci constant du Seigneur (Jn 10,16;17,11.20- 23). Il suppose l'union des chrétiens dans la foi, l'espérance et la charité (Ep 4,2-5), dans le respect mutuel (Ph 2,1-5) et la solidarité (1 Co 12,14-27; Rm 12,4-5), mais aussi et surtout l'union organique au Christ, à la manière des sarments et de la vigne (Jn 15,4-5), des membres et de la tête (Ep 1,22-23;4,12-16). Cette union doit être parfaite, à l'image de celle du Père et du Fils (Jn 17,11.22). L'écriture en définit le fondement théologique (Ep 4,4-6; Ga 3,27-28). La première communauté apostolique en est un modèle concret et vivant (Ac 2,44;4,32).

La plupart des problèmes qu'affronte le dialogue oecuménique ont une relation avec l'interprétation de textes bibliques. Certains de ces problèmes sont d'ordre théologique: l'eschatologie, la structure de l'église, la primauté et la collégialité, le mariage et le divorce, l'attribution du sacerdoce ministériel à des femmes, etc. D'autres sont d'ordre canonique et juridictionnel; ils concernent l'administration de l'église universelle et des églises locales. D'autres enfin sont d'ordre strictement biblique: la liste des livres canoniques, certaines questions herméneutiques, etc.

Bien qu'elle ne puisse avoir la prétention de résoudre à elle seule tous ces problèmes, l'exégèse biblique est appelée à apporter à l'oecuménisme une importante contribution. Des progrès remarquables ont déjà été réalisés. Grâce à l'adoption des mêmes méthodes et de visées herméneutiques analogues, les exégètes de diverses confessions chrétiennes sont arrivés à une grande, convergence dans l'interprétation des écritures, comme le montrent le texte et les notes de plusieurs traductions oecuméniques de la Bible, ainsi que d'autres publications.

Il y a lieu, par ailleurs, de reconnaître que, sur des points particuliers, les divergences dans l'interprétation des écritures sont souvent stimulantes et peuvent se révéler complémentaires et enrichissantes. C'est le cas lorsqu'elles expriment les valeurs des traditions particulières de diverses communautés chrétiennes et traduisent ainsi les multiples aspects du Mystère du Christ.

Puisque la Bible est la base commune de la règle de foi, l'impératif oecuménique comporte, pour tous les chrétiens, un appel pressant à relire les textes inspirés, dans la docilité à l'Esprit Saint, la charité, la sincérité et l'humilité, à méditer ces textes et à en vivre, de façon à parvenir à la conversion du coeur et à la sainteté de vie, lesquelles, unies à la prière pour l'unité des chrétiens, sont l'âme de tout le mouvement oecuménique (cf. Unitatis Redintegratio, 8). Il faudrait pour cela rendre accessible au plus grand nombre possible de chrétiens l'acquisition de la Bible, encourager les traductions oecuméniques, - car un texte commun aide à une lecture et à une compréhension communes, - promouvoir des groupes de prière oecuméniques, afin de contribuer, par un témoignage authentique et vivant, à la réalisation de l'unité dans la diversité (cf Rm 12,4-5).$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('0ca70f80-f422-5f5b-b0a5-53c54b06c8bf:21', '0ca70f80-f422-5f5b-b0a5-53c54b06c8bf', 21, $bl$CONCLUSION$bl$, $bl$De ce qui a été dit au cours de ce long exposé, - resté trop bref, cependant, sur bien des points, - la première conclusion qui se dégage est que l'exégèse biblique remplit, dans l'église et dans le monde, une tâche indispensable. Vouloir se passer d'elle pour comprendre la Bible relèverait de l'illusion et manifesterait un manque de respect pour l'écriture inspirée.

Prétendant réduire les exégètes au rôle de traducteurs (ou ignorant que traduire la Bible est déjà faire oeuvre d'exégèse) et refusant de les suivre plus loin dans leurs études, les fondamentalistes ne se rendent pas compte que, par un très louable souci d'entière fidélité à la Parole de Dieu, ils s'engagent en réalité dans des voies qui les éloignent du sens exact des textes bibliques ainsi que de la pleine acceptation des conséquences de l'Incarnation. La Parole éternelle s'est incarnée à une époque précise de l'histoire, dans un environnement social et culturel bien déterminé. Qui désire l'entendre, doit humblement la chercher là où elle s'est rendue perceptible, en acceptant l'aide nécessaire du savoir humain. Pour parler aux hommes et aux femmes, dès l'époque de l'Ancien Testament, Dieu a exploité toutes les possibilités du langage humain, mais en même temps, il a dû aussi soumettre sa parole à tous les conditionnements de ce langage. Le respect véritable pour l'écriture inspirée exige que soient accomplis tous les efforts nécessaires pour qu'on puisse bien saisir son sens. Il n'est pas possible, assurément, que chaque chrétien fasse personnellement les recherches de tous genres qui permettent de mieux comprendre les textes bibliques. Cette tâche est confiée aux exégètes, responsables, en ce secteur, du bien de tous.

Une seconde conclusion est que la nature même des textes bibliques exige que, pour les interpréter, on continue à employer la méthode historico-critique, au moins dans ses opérations principales. La Bible, en effet, ne se présente pas comme une révélation directe de vérités intemporelles, mais bien comme l'attestation écrite d'une série d'interventions par lesquelles Dieu se révèle dans l'histoire humaine. A la différence de doctrines sacrées d'autres religions, le message biblique est solidement enraciné dans l'histoire. Il s'ensuit que les écrits bibliques ne peuvent être correctement compris sans un examen de leur conditionnement historique. Les recherches "diachroniques" seront toujours indispensables à l'exégèse. Quel que soit leur intérêt, les approches "synchroniques" ne sont pas en mesure de les remplacer. Pour fonctionner de manière féconde, elles doivent d'abord en accepter les conclusions, au moins dans leurs grandes lignes.

Mais, une fois remplie cette condition, les approches synchroniques (rhétorique, narrative, sémiotique et autres) sont susceptibles de renouveler en partie l'exégèse et d'apporter une contribution très utile. La méthode historico-critique, en effet, ne peut prétendre au monopole. Elle doit prendre conscience de ses limites, ainsi que des dangers qui la guettent. Les développement récents des herméneutiques philosophiques et, d'autre part, les observations que nous avons pu faire sur l'interprétation dans la Tradition Biblique et dans la Tradition de l'église ont mis en lumière plusieurs aspects du problème de l'interprétation que la méthode historicocritique avait tendance à ignorer. Préoccupée, en effet, de bien fixer le sens des textes en les situant dans leur contexte historique d'origine, cette méthode se montre parfois insuffisamment attentive à l'aspect dynamique de la signification et aux possibilités de développement du sens. Lorsqu'elle ne va pas jusqu'à l'étude de la rédaction, mais s'absorbe uniquement dans les problèmes de sources et de stratification des textes, elle ne remplit pas complètement la tâche exégétique.

Par fidélité à la grande Tradition, dont la Bible elle-même est un témoin, l'exégèse catholique doit éviter autant que possible ce genre de déformation professionnelle et maintenir son identité de discipline théologique, dont le but principal est l'approfondissement de la foi. Cela ne signifie pas un moindre engagement dans la recherche scientifique la plus rigoureuse, ni le gauchissement des méthodes par des préoccupations apologétiques. Chaque secteur de la recherche (critique textuelle, études linguistiques, analyses littéraires, etc.) a ses règles propres, qu'il faut suivre en toute autonomie. Mais aucune de ces spécialités n'est une fin en soi. Dans l'organisation d'ensemble de la tâche exégétique, l'orientation vers le but principal doit rester effective et faire éviter les déperditions d'énergie. L'exégèse catholique n'a pas le droit de ressembler à un cours d'eau qui se perd dans les sables d'une analyse hypercritique. Elle a à remplir, dans l'église et dans le monde, une fonction vitale, celle de contribuer à une transmission plus authentique du contenu de l'écriture inspirée.

C'est bien à cette fin que tendent déjà ses efforts, en liaison avec le renouveau des autres disciplines théologiques et avec le travail pastoral d'actualisation et d'inculturation de la Parole de Dieu. En examinant la problématique actuelle et en exprimant quelques réflexions à ce sujet, le présent exposé espère avoir facilité, de la part de tous, une prise de conscience plus claire du rôle des exégètes catholiques.

Rome, 15 avril 1993

## Notes

1 Par " méthode " exégétique nous entendons un ensemble de procédés scientifiques mis en oeuvre pour expliquer les textes. Nous parlons d'"approche", lorsqu'il S'agit d'une recherche orientée selon un point de vue particulier.
2 Le texte de ce dernier alinéa a été voté par 11 voix favorables sur 19 votants; 4 ont votés contre et 4 se sont abstenus. Les opposants ont demandé que le résultat du vote soit publié avec le texte. La Commission s'y est engagée.
3 L'herméneutique de la Parole développée par Gerhard Ebeling et Ernst Fuchs part d'une autre approche et relève d'un autre champ de pensée. Il s'agit d'une théologie herméneutique plus que d'une philosophie herméneutique. Ebeling s'accorde toutefois avec des auteurs tels Bultmann et Ricoeur pour affirmer que la Parole de Dieu ne trouve pleinement son sens qu'en rejoignant ceux auxquels elle s'adresse.$bl$);
