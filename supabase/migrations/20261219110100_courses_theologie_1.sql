-- Cours « Comprendre la Bible » : catégorie course, visibles uniquement dans les disciplines.

insert into public.manual_books (id, title, author, category, description, published, sort) values ('2e779e80-e8d0-5db7-a075-3734e2b6981f', $bl$Dogmatique chrétienne — Les prolégomènes$bl$, $bl$Dogmatique chrétienne (novembre 2020)$bl$, 'course', null, true, 1130)
  on conflict (id) do update set title = excluded.title, author = excluded.author, category = excluded.category, description = excluded.description, published = excluded.published, sort = excluded.sort;
delete from public.manual_chapters where book_id = '2e779e80-e8d0-5db7-a075-3734e2b6981f';
insert into public.manual_chapters (id, book_id, number, title, content) values ('2e779e80-e8d0-5db7-a075-3734e2b6981f:1', '2e779e80-e8d0-5db7-a075-3734e2b6981f', 1, $bl$Introduction · Partie 1 - Introduction à la série dogmatique$bl$, $bl$## Dogmatique chrétienne

## Episode 1 - Les prolégomènes

[[img:/courses/dogmatique-prolegomenes/p001_1.webp|Novembre 2020 Bienvenue]]

Ce document est la version écrite de la première vidéo de dogmatique proposée par la chaîne Théo Temple. Vous pouvez retrouver la vidéo en cliquant sur ce lien.

Bonne lecture!

## Partie 1 - Introduction à la série dogmatique

## Qu’est-ce que la dogmatique?

Avant toute chose il faut donner une idée de ce qu’on entend par dogmatique. Si le terme ne vous convient pas, vous pouvez utiliser celui de théologie systématique, fréquemment employé en milieu protestant.

Une dogmatique est simplement un ensemble de considérations sur un thème donné. Par exemple, il y a l’eschatologie, c’est-à-dire la théologie de la fin des temps. Dans ce cas le raisonnement dogmatique consiste à regarder toutes les données dont nous disposons, en premier lieu la Bible, pour définir une théologie de la fin des temps.

Le terme dogmatique fait peur, c’est sans doute à cause de l’utilisation moderne du mot dogme, que nous employons en général de façon péjorative. Par exemple, quand nous voulons dire qu’une personne a les idées trop arrêtées, nous disons que cette personne est dogmatique.

En fait il n’y a rien de négatif, au contraire un dogme est une vérité que nous estimons révélée de façon claire dans l’Ecriture. Par exemple, nous pouvons parler du dogme de la divinité du Christ, du dogme du salut par la foi, etc.

Le terme peut donc paraitre un peu solennel, mais ça montre que la foi est un ensemble de vérités importantes, ça invite à ne pas sombrer dans le relativisme.

C’est pour cette raison que nous avons choisi d’assumer le terme de dogmatique dans le cadre de notre série.

## La dogmatique dans l’histoire

Voici quelques brefs repères chronologiques, qui n’ont pas vocation à être exhaustifs mais à évoquer certains grands ouvrages.

Un premier ouvrage de dogmatique que nous pouvons citer est le Traité sur la Trinité de Saint Augustin. Ouvrage en 15 volumes paru au début du Ve siècle de notre ère, il a été écrit en réaction à des conceptions erronées de la Trinité.

Comme son nom l’indique, cet ouvrage d’Augustin a pour sujet la Trinité. Pour en parler Augustin appuie ses propos sur la Bible et utilise aussi des méthodes de raisonnement héritées du philosophe Platon.

Pour représenter le moyen-âge, en particulier le XIIIe siècle de notre ère, nous pouvons citer la somme de théologie de Saint Thomas d’Aquin. Alors qu’Augustin était influencé par Platon, Thomas d’Aquin profite pour sa part de la redécouverte au XIIIe siècle de l’œuvre d’Aristote.

La somme de théologie de Thomas d’Aquin a influencé le monde chrétien, aujourd’hui encore de nombreux théologiens se réclament ses héritiers, on parle du courant Thomiste. L’Eglise catholique lui a donné le nom de docteur commun, une particularité de son enseignement est que la foi n’est pas incompatible avec un exercice de la raison.

Pour la renaissance nous pouvons parler de Jean Calvin et de son Institution de la Religion Chrétienne. Calvin a produit plusieurs versions de sa somme de théologie au cours du XVIe siècle, la première étant rédigée en 1536 en latin.

Le réformateur organise son ouvrage autour de quatre grandes parties, couvrant à peu près tous les domaines de la théologie. Calvin cite abondamment ses prédécesseurs, on trouve bon nombre de citations de Pères de l’Eglise comme Augustin ou encore Chrysostome.

Evoquons les modernes, nous pouvons citer la dogmatique de Karl Barth parue au milieu du XXe siècle. On a parlé pour Karl Barth, à son époque, de « nouvelle orthodoxie », c’est dire l’influence de son œuvre. C’est un théologien par rapport auquel on se positionne, il est souvent repris dans les ouvrages de théologie moderne.

Enfin évoquons Louis Berkhof, théologien américain qui a produit dans les années 1930 une somme de théologie influente. Wayne Grudem cite le travail de Berkhof comme une de ses inspirations. Or Wayne Grudem a lui-même produit un ouvrage, théologie systématique, paru en 1994, aujourd’hui largement répandu dans le milieu universitaire évangélique.

## Le programme de note série de dogmatique

Le programme prévu sur la chaîne Théo Temple comprend huit épisodes :

Episode 1 - Les prolégomènes

Episode 2 - La théologie de Dieu

Episode 3 - Anthropologie

Episode 4 - Christologie

Episode 5 - Sotériologie (théologie du salut)

Episode 6 - Pneumatologie (théologie de l’Esprit Saint)

Episode 7 - Ecclésiologie (théologie de l’Eglise)

Episode 8 - Eschatologie (théologie de la fin des temps)$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('2e779e80-e8d0-5db7-a075-3734e2b6981f:2', '2e779e80-e8d0-5db7-a075-3734e2b6981f', 2, $bl$La théologie naturelle$bl$, $bl$## Introduction à la théologie naturelle

Nous abordons la théologie naturelle, c’est-à-dire que nous allons nous poser la question de savoir si nous pouvons, par la simple observation de la nature, sans révélation biblique, nous rendre compte de l’existence de Dieu.

Une bonne manière pour visualiser le sujet est de regarder le titre d’un ouvrage d’un auteur qui défend cette position, William Paley, un théologien britannique de la fin du XVIIIe, début du XIXe siècle.

Son ouvrage le plus célèbre porte le titre, « Théologie naturelle, ou preuves de l’existence

## et des attributs de la divinité, tirées des apparences de la nature »

Ça résume bien ce qu’est la théologie naturelle, à savoir la pensée qu’il est possible d’avoir une connaissance de Dieu à travers la nature et l’observation des phénomènes naturels.

La question que nous pouvons nous poser : est-ce réellement possible de connaître Dieu par la seule observation et la raison? La réponse à cette question n’est pas sans conséquences, si nous considérons que Dieu est parfaitement connaissable par l’observation de la nature, nous pouvons considérer pouvoir nous passer de Bible.

Commençons par donner la réponse, c’est non, l’observation de la nature ne suffit pas à vraiment connaître Dieu, il faut une révélation spéciale apportée par la Bible Parole de Dieu.

Est-ce à dire que tout ce qui concerne la théologie naturelle est obsolète? Nous allons voir que beaucoup de théologiens à travers l’histoire ont évoqué le rapport entre l’observation de la nature et les attributs divins. Nous allons voir quelques exemples de tentatives au cours de l’histoire de démonstrations de l’existence de Dieu sans passer par la Bible, uniquement par l’observation et la raison.

Ce qu’il faut retenir à ce stade, c’est que la théologie naturelle mérite d’être connue mais n’est pas suffisante, nous avons besoin de la révélation biblique.

## Platon vs Aristote

Pour aborder le lien entre l’observation de la nature et Dieu, nous pouvons commencer par évoquer les deux grandes conceptions rivales de l’antiquité, celle de Platon et celle d’Aristote. Pour Platon, il y a un royaume des idées, et donc de la vérité, en dehors de la réalité matérielle. Il illustre ce principe avec la célèbre allégorie de la caverne, qui montre que nos sens sont relatifs et nous induisent en erreur.

Pour Aristote, qui a été un élève de Platon et l’instructeur d’Alexandre le Grand, c’est l’inverse. Aristote pense que la vérité est connaissable par l’observation de la nature, nous connaissons ce que nos sens nous permettent de percevoir.

Nous voyons se dessiner deux grandes tendances, si nous rapportons ça à la connaissance de Dieu. Si nous adoptons la position platonicienne nous pouvons douter de la possibilité de connaître Dieu par la seule observation de la nature, en effet nous sommes limités par nos sens qui nous induisent en erreur. En revanche, dans une perspective aristotélicienne, il est possible de connaître Dieu, de montrer son existence, par les seules preuves fournies par la nature et nos observations.

## Preuves de l’existence de Dieu

Beaucoup de croyants ont en effet essayé, souvent à des fins apologétiques, de montrer l’existence de Dieu indépendamment de la révélation biblique.

L’histoire a retenu quatre principales preuves que nous allons passer en revue : la preuve ontologique, la preuve cosmologique, la preuve téléologique et la preuve morale.

## La preuve ontologique

Le terme ontologique vient du grec ontos, c’est-à-dire qui est relatif à l’être. Le plus célèbre tenant de cette preuve est Anselme de Canterbury, théologien du XIe siècle. Son argumentation repose sur la définition suivante de Dieu : « quelque chose dont on ne peut concevoir de plus grand »

Le raisonnement consiste à dire qu’un être qui n’existe pas ne peut pas être le plus grand de tous les êtres concevables. Dieu, qui est le plus grand, existe donc forcément. Nous trouvons des variantes à cette preuve, notamment une formulation par le philosophe René Descartes dans son Discours de la méthode paru au XVIIe siècle.

Le raisonnement est parfaitement correct, nous savons que Dieu existe, en revanche une personne rigoureuse pourra noter la circularité de l’argument, qui part d’une caractéristique de Dieu, sa perfection, pour arriver à une autre caractéristique, son existence, ou plutôt l’impossibilité de sa non existence.

## La preuve cosmologique

La deuxième preuve, la preuve cosmologique, est la plus séduisante, hélas c’est aussi la plus faible. Elle consiste à dire qu’il y a nécessairement une cause initiale à toute chose. En effet nous constatons un enchaînement logique depuis le Big Bang, il y a plus de 13 milliards d’années, mais qu’y avait-il avant le Big Bang? Nous ne pouvons pas remonter éternellement de cause en conséquence, il faut une cause initiale, que nous appelons Dieu.

Cet argument se heurte à la façon dont le consensus scientifique qualifie le Big Bang, qui selon les principes de la relativité générale est l’origine de l’espace mais aussi du temps. Pour simplifier les choses, le Big Bang est une origine, au sens propre du terme.

Il serait donc illogique de se demander ce qu’il y avait avant le Big Bang, étant donné qu’il est défini comme origine. Ce serait aussi illogique que de se demander ce qui se trouve au Nord du pole Nord. Arrivé au Pole Nord, vous êtes à l’origine, il n’y a pas plus au Nord que le pole Nord.

Ça ne veut pas dire qu’il n’y avait rien avant le Big Bang, ça veut simplement dire que dans notre espace temps, dont le Big Bang est l’origine, l’existence de ce qui était avant n’est par définition pas démontrable avec cet argument cosmologique.

Si vous êtes curieux du point de vue scientifique sur la question, vous trouverez en annexe un lien vers une vidéo de vulgarisation d’Aurélien Barrau.

## La preuve téléologique

Le terme vient du grec telos, que nous pouvons traduire par accomplissement, but ou dessein.

Gardons le terme de dessein, il est intéressant car il est conservé dans l’expression qui désigne le mouvement qui défend cette preuve téléologique : le dessein intelligent.

Ça consiste à dire que les choses sont tellement bien ordonnées dans le monde, avec les cycles des marées, l’ingénierie de l’ADN, les merveilles de la nature, que tout cela provient nécessairement d’un créateur.

C’est la preuve téléologique qui a convaincu Voltaire de l’existence de Dieu, il disait « L’univers m’embarrasse, et je ne puis songer que cette horloge existe et n’ait point d’horloger »

Nous sommes encore loin du Dieu révélé de la Bible, mais nous voyons que cette preuve est intéressante et permet de faire apprécier la nature pour ce qu’elle est, un miracle de création. Attention simplement à manipuler ce principe comme un témoignage plus que comme une preuve, en toute rigueur il s’agit d’une conviction forte et non d’une preuve.

## La preuve morale

La preuve morale consiste simplement à se rendre compte que les femmes et les hommes sont des êtres moraux. En effet, à quelques exception près, tout le monde a très tôt l’intuition qu’il faut pas tuer, qu’il ne faut pas voler ou faire du mal, et ce indépendamment de la culture ou de l’ethnie de naissance.

Selon la preuve morale, le seul moyen intelligent d’expliquer ce fait est d’accepter l’existence d’un être moralement juste, appelé Dieu.

C’est un argument très intéressant, en revanche il est excessif de le qualifier de preuve. L’argument permet de parler des attributs de Dieu, dont font partie la justice et l’amour, nous aurons l’occasion d’évoquer ces attributs divins dans le deuxième épisode de la série dogmatique.

Pour conclure sur ces preuves, on peut retenir que le terme de « preuves de l’existence de Dieu » est consacré par l’usage, c’est pourquoi nous l’utilisons dans cette série, en revanche il est plus juste de parler d’arguments en faveur de l’existence de Dieu que de preuves.

## La Bible face à la théologie naturelle

La Bible évoque le rapport entre l’observation de la nature et la connaissance de Dieu.

On peut lire dans le Nouveau Testament :

« Du haut du ciel, Dieu manifeste sa colère contre les hommes qui ne l'honorent pas et ne respectent pas sa volonté. Ils étouffent ainsi malhonnêtement la vérité. En effet, ce qu'on peut connaître de Dieu est clair pour eux, Dieu lui-même le leur ayant fait connaître. Car, depuis la création du monde, les perfections invisibles de Dieu, sa puissance éternelle et sa divinité se voient dans ses oeuvres quand on y réfléchit. Ils n'ont donc aucune excuse »

Romains 1.18-20 (Bible du Semeur)

Le réformateur Jean Calvin commente ces versets dans son Institution de la Religion

## Chrétienne :

« L’essence de Dieu est incompréhensible au point que sa majesté semblé cachée et échappe à nos sens. Mais Dieu a imprimé, en ses œuvres, certaines marques de sa gloire si claires et si évidentes que toute excuse d’ignorance est ôtée aux humains »

Institution de la Religion Chrétienne (Livre I - Chapitre V)

Il y a donc bien une révélation générale de Dieu, indépendamment de l’Ecriture. Simplement ce n’est pas une révélation qui permet de connaître le Dieu trois fois saint, mais une révélation qui rend inexcusables de ne pas le connaître, tant sa gloire resplendit dans cette création.

Nous retrouvons les considérations sur la différence entre Aristote et Platon que nous avons vu un peu plus haut, c’est manifeste quand on voit la façon dont Saint Thomas d’Aquin traite la question de la connaissabilité de Dieu à travers l’observation.

Dans la première partie de sa somme de théologie il dit :

« Par des effets disproportionnés à leur cause, on ne peut obtenir de cette cause une connaissance parfaite ; mais, comme nous l’avons dit, il suffit d’un effet quelconque pour démontrer manifestement que cette cause existe. Ainsi, en partant des œuvres de Dieu, on peut démontrer l’existence de Dieu, bien que par elles nous ne puissions pas le connaître parfaitement quant à son essence »

Somme théologique (Question 2 - Article 2)

Thomas d’Aquin ne va donc pas jusque’à dire que nous pouvons être sauvés par la seule démonstration hors révélation, mais il postule quand même une possibilité de connaissance relative de Dieu uniquement par l’observation et la logique.

Pouvons-nous dire qu’Aristote a gagné? Difficile à dire.

Poussé à l’extrême, le point de vue aristotélicien pourrait faire dire que les conceptions panthéistes du monde sont correctes, en effet si Dieu se révèle pleinement dans la nature, pourquoi ne pas dire qu’il fait partie de la nature? Nous verrons dans le deuxième épisode de la série dogmatique que cette conception panthéiste est incompatible avec la révélation biblique.

Poussé à l’extrême, le point de vue platonicien consisterait à dire qu’on ne peut rien connaître de Dieu par l’observation et la logique. Nous avons vu que bibliquement c’est faux, la gloire de Dieu est manifeste dans sa création.

La conclusion est donc qu’il faut prendre ces considérations philosophiques comme des logiciels qui permettent de raisonner, en aucun cas comme des absolus de vérité.

La révélation générale, c’est-à-dire Dieu qui se révèle à tous dans sa création, existe bel et bien. Cependant, il est nécessaire de connaître la volonté de Dieu exprimée dans sa Parole recueillie par les prophètes et apôtres.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('2e779e80-e8d0-5db7-a075-3734e2b6981f:3', '2e779e80-e8d0-5db7-a075-3734e2b6981f', 3, $bl$Partie 3 - Bibliologie$bl$, $bl$## Introduction à la bibliologie

Comme nous venons de le voir la révélation générale de Dieu dans sa création est précieuse et riche en enseignements, cependant ce n’est pas uniquement par ce biais que le Seigneur s’est fait connaître à nous.

C’est pourquoi nous étudions la Bible, c’est l’objet de cette troisième et dernière partie, nous allons parler de bibliologie, c’est-à-dire que nous allons évoquer pourquoi la Bible est ce qu’elle est, pourquoi elle est aussi importante pour nous aujourd’hui.

Tout d’abord nous allons aborder les points fondamentaux, avec une question qui peut sembler simple, mais qui nécessite une réponse : la Bible, c’est quoi? Un livre? Un ensemble de livre? Nous verrons dans cette section quand et comment la Bible a été rédigée, comment elle nous est parvenue.

La partie suivante traite de quatre grandes affirmations sur la Bible. Nous allons voir que la Bible est Parole de Dieu, nous aborderons la notion d’inerrance, nous parlerons de la clarté de la Bible, ainsi que de sa suffisance.

Enfin, Nous allons nous demander comment la Bible a été reçue au cours de l’histoire, nous aborderons notamment la question du canon biblique.

## Qu’est-ce que la Bible?

Le mot Bible vient du grec et du latin, en grec c’est un pluriel, Ta Biblia, que nous pouvons traduire par « les livres ». En latin c’est un féminin singulier, Biblia.

La Bible est un ensemble de plus de 60 livres et lettres, dont la rédaction court sur environ 13 siècles, nous avons un Ancien Testament et un Nouveau Testament.

L’Ancien Testament a été rédigé principalement en hébreux, un peu en araméen. Le Nouveau Testament a été rédigé en grec.

Concernant la rédaction de la Bible nous distinguons l’Ancien Testament du Nouveau. Le processus de rédaction de la Bible est un champ de recherche qui n’est pas figé à l’heure où ces lignes sont écrites. Nous allons ici faire état de la position évangélique conservatrice, que nous trouvons détaillée dans l’ouvrage Introduction à l’Ancien Testament de Longman et Dillard.

A la différence du Coran, la Bible ne prétend pas être « tombée du ciel » au sens propre du terme. C’est bien Dieu qui a inspiré son contenu, toutefois il y a un processus de rédaction et des caractéristiques propres à chaque auteur.

La tradition considère que Moïse a rédigé l’ensemble des cinq premiers livres de la Bible, le Pentateuque, ou Torah, à savoir Genèse, Exode, Lévitique, Nombres et Deutéronome. Il est admis, même en milieu conservateur, que si effectivement Moïse a eu un rôle dans la rédaction, il n’a pas pu tout rédiger de sa main, en effet la mort de Moïse est décrite à la fin de la Torah.

Nous ne pouvons pas balayer d’un revers de main l’activité rédactionnelle de Moïse, si nous donnons autorité aux textes, nous pouvons lire dans le Deutéronome :

« Moïse mit cette Loi par écrit et la confia aux prêtres descendants de Lévi chargés de porter le coffre de l'alliance de l'Éternel, ainsi qu'à tous les responsables d’Israël »

Deutéronome 31.9 (Bible du Semeur)

Si nous donnons autorité au texte, il faut aussi regarder des passages appelés post Mosaïca, c’est-à-dire des extraits qui semblent ne pas avoir été écrits par Moïse. On a déjà abordé la mort de Moïse en Deutéronome 34, nous pouvons aussi citer la mention de la royauté en Genèse 36 verset 31.

Nous pouvons encore parler d’extraits qui sous-entendent que la conquête de Canaan a déjà eu lieu et que l’extrait est rédigé depuis la terre promise, et non par Moïse, par exemple dans le livre des Nombres :

« Les enfants d'Israël partirent, et ils campèrent dans les plaines de Moab, au delà du Jourdain, vis-à-vis de Jéricho »

Nombres 22.1 (Bible du Semeur)

La position traditionnelle qui consiste à dire que Moïse a rédigé la Torah de A à Z est intenable. Nous pouvons en revanche raisonnablement considérer que les cinq premiers livres de la Bible ont été supervisés par Moïse, avec des ajouts ultérieurs.

Une hypothèse est apparue au XIXe siècle à propos de la rédaction du Pentateuque, l’hypothèse documentaire, qui consiste à dire que les cinq premiers livres de la Bible sont issus de quatre sources distinctes. Selon les tenants de cette théorie, nous distinguons les sources par plusieurs éléments, entre autre la façon principale dont Dieu est nommé. On parle par exemple de la source E, pour Elohim, ou encore de la source J, pour source Yahviste (les désignations viennent de l’allemand et en allemand Yahvé commence par un J).

Cette hypothèse, que nous devons au bibliste allemand Julius Wellhausen, connaît divers développements jusque’à aujourd’hui, avec des variantes comme l’hypothèse des compléments soutenue de nos jours par Thomas Römer.

Evoquons brièvement les autres textes de l’Ancien Testament. Le texte biblique lui-même n’exclue pas la participation de collaborateurs dans la rédaction des ouvrages, par exemple nous lisons dans le livre de Jérémie :

« Alors Jérémie fit appel à Baruch, fils de Nériya, et Baruch écrivit, sous la dictée de Jérémie, sur un rouleau de parchemin, tout ce que l'Éternel lui avait dit »

Jérémie 36.4 Nous avons donc, pour l’ensemble de l’Ancien Testament, une rédaction qui va de Moïse, c’est-à-dire le 13e siècle avant notre ère, jusqu’au retour d’exil au VIe siècle, voir après, en effet les généalogies du livre des Chroniques vont jusqu’au IVe siècle, ce qui semble montrer que le livre n’a pas été rédigé avant.

Plusieurs éléments permettent d’évaluer l’ancienneté d’un texte, nous savons par exemple qu’il existe un hébreu archaïque, un hébreu classique, un hébreu tardif, ça permet de donner une idée de la période retenue pour la rédaction d’un texte donné.

Pour le Nouveau Testament le temps est resserré, en effet les événements couverts se déroulent sur moins d’un siècle. Il y a des témoignages directes comme celui de l’apôtre Jean, mais aussi un processus de rédaction par collecte de renseignements a posteriori, nous lisons au début de l’évangile de Luc :

« Plusieurs personnes ont entrepris de composer un récit des événements qui se sont passés parmi nous, d'après les rapports de ceux qui en ont été les témoins oculaires depuis le début et qui sont devenus des serviteurs de la Parole de Dieu. J'ai donc décidé à mon tour de m'informer soigneusement sur tout ce qui est arrivé depuis le commencement, et de te l'exposer par écrit de manière suivie, très honorable Théophile ; ainsi, tu pourras reconnaître l'entière véracité des enseignements que tu as reçus »

Luc 1.1-4 (Bible du Semeur)

Dans un épisode spécial dédié à la bibliologie, nous développerons les différentes théories sur la rédaction des évangiles, disons simplement qu’ils ont été rédigés probablement entre l’an 60 et l’an 90 de notre ère.

L’Ancien Testament s’est transmis à travers une version en hébreu, mais aussi avec une traduction grecque, connue sous le nom de Septante. D’autres versions, en araméen ou en syriaque, complètent les témoins textuels de l’Ancien testament dont on dispose.

Le Nouveau Testament a été diffusé très tôt au moyen de papyrus, nous avons des manuscrits qui datent du IIe siècles. Il a été largement diffusé, nous disposons aujourd’hui de plus de 5000 manuscrits, un record pour un livre de l’antiquité.

## Quatre caractéristiques de la Bible La Bible est Parole de Dieu

Nous trouvons beaucoup d’auto-affirmations dans l’Ecriture, il est souvent écrit dans l’Ancien Testament « Oracle de l’Eternel », une autorité particulière est donnée aux prophètes dans l’Ancien Testament pour rapporter de manière infaillible la parole de Dieu.

L’inspiration des auteurs est affirmée aussi dans le Nouveau Testament, à la fin du premier chapitre de la deuxième lettre de Pierre, ou dans la deuxième épitre de Paul à Timothée :

« depuis ta plus tendre enfance, tu connais les Ecrits sacrés ; ils peuvent te donner la sagesse en vue du salut par la foi qui est en Jésus-Christ. Toute Ecriture est inspirée de Dieu et utile pour enseigner, pour réfuter, pour redresser, pour éduquer dans la justice, afin que l'homme de Dieu soit à la hauteur, parfaitement équipé pour toute œuvre bonne »

2 Timothée 3.15-17 (Bible du Semeur)

## La Bible est inerrante

Inerrance, littéralement, ça veut dire qui n’ère pas, qui ne se perd pas. Le terme d’inerrance est relativement récent, nous pouvons le considérer comme synonyme d’infaillibilité.

Ça découle logiquement de la première caractéristique de Parole de Dieu. Le Psaume 18 au verset 31 dit que les Paroles sont éprouvées, la volonté de Dieu certaine.

## La Bible est claire

La clarté de la Bible veut dire que c’est un livre ouvert où les choses ne sont pas cachées pour les seuls privilégiés. En revanche ça ne veut pas dire que tout est facile à comprendre, l’Ecriture n’exclue pas la nécessité de travail, nous lisons dans la deuxième lettre de Pierre :

« Considérez que la patience de notre Seigneur est votre salut, comme Paul, notre frère bienaimé, vous l'a aussi écrit selon la sagesse qui lui a été donnée. C'est ce qu'il fait dans toutes les lettres où il parle de ces sujets ; il s'y trouve des passages difficiles à comprendre, dont les gens ignorants et mal affermis tordent le sens, comme ils le font aussi avec les autres Ecritures, pour leur propre perdition »

2 Pierre 3.15-16 (Bible du Semeur)

## La Bible est suffisante

Dire que la Bible est suffisante veut dire qu’il n’y a rien à y ajouter, aucune révélation ne peut venir après. Des textes comme Galates 1 versets 8 et 9 nous invitent à ne rien ajouter au texte biblique.

La suffisance de la Bible ne veut pas dire qu’il faut se passer d’une Eglise, parfois il y a une confusion à ce niveau là. Ça veut dire que l’Eglise ou la tradition n’ont pas à prendre autorité sur l’Ecriture, mais doivent se laisser façonner par elle.

## Réception de la Bible au cours de l’histoire

Du temps de l’Ancien Testament, l’Ecriture a les caractéristiques d’un traité d’alliance entre un suzerain, Dieu, et son vassal, le peuple d’Israël. Ces caractéristiques sont : services et devoirs, rappel de l’autorité, bienfaits, sanctions, etc.

Meredith Kline, théologien américain presbytérien, a popularisé cette thèse, reprise entre autre par le français Pierre Courthial dans un article paru en 1973 dans le revue Ichtus.

L’autorité de l’Ecriture est claire pour Jésus, qui cite abondamment la Torah et les Psaumes dans son enseignement.

Plus tard, à la période des Pères de l’Eglise, l’autorité pleine de l’Ecriture est affirmée dès le IIe siècle par Justin Martyr, quelques siècle plus tard par Saint Augustin dans ses lettres à Saint Jérôme.

Il reste d’ardents défenseurs de l’autorité de la Bible au moyen-âge, Thomas d’Aquin dit dans son commentaire sur l’évangile de Jean que « seule l’Ecriture canonique est règle de foi »

La Réforme au XVIe siècle, avec Martin Luther, Jean Calvin, affirme l’autorité de l’Ecriture, Sola Scriptura.

L’autorité de la Bible est revendiquée en principe par toutes les confessions chrétiennes. La différence avec nos frères catholiques romains est que chez eux l’interprétation est soumise à la sainte tradition préservée de l’erreur par le magistère.

Nous, protestants, ne nions pas l’intérêt de la tradition, par exemple Jean Calvin cite plus de 1000 fois Saint Augustin dans son Institution de la Religion Chrétienne. Ce que nous contestons, c’est l’infaillibilité de cette tradition, que nous envisageons comme des avis théologiques soumis à l’autorité de la Parole de Dieu.

Un autre point de désaccord concerne le canon biblique, c’est-à-dire la liste des livres retenus considérés comme Ecriture inspirée. L’Eglise catholique romaine retient une liste avec des livres qui ne sont pas dans les Bibles protestantes, comme les livres des Maccabées ou encore le Siracide.

Ces livres sont intéressants à lire, c’est entre autre dans les Maccabées que vous découvrirez le contexte de la révolte juive du temps de la période hellénistique, une période qui précède la domination romaine.

D’un point de vue doctrinal du côté catholique romain les choses ont été figées au Concile de Trente à partir des années 1540, en réponse à la réforme protestante, on parle d’ailleurs de contre-réforme.

Les Bibles protestantes retiennent aujourd’hui le même nombre de livres que la Bible hébraïque. Les livres que nous n’avons pas sont appelés apocryphes, ou d’une façon plus neutre, inter-testamentaires. En effet, ces livres, comme le Siracide ou les Maccabées, ont été rédigés en grec entre la période Perse et la période Romaine, entre les IVe et Ier siècles avant notre ère.

Evoquons le canon du Nouveau Testament très rapidement, en effet il y a un consensus entre orthodoxes, catholiques romains et protestants de ce côté. Si vous êtes curieux de la façon dont il a été déterminé, vous pouvez vous référer à l’ouvrage de Sylvain Romerowski sur la question.

Que le Seigneur vous facilite dans votre étude de sa sainte Parole, pour sa gloire.

## Bibliographie et ressources complémentaires

## Bibliographie

Toutes les citations bibliques, sauf exceptions mentionnées, proviennent de la Bible du Semeur.

Jean Calvin, Institution de la Religion Chrétienne, Aix-en-Provence/Charols, Kerygma/ Excelsis, 2009 Pierre Courthial, Fondements pour l’avenir, Aix-en-Provence, Kerygma, 1981 Wayne Grudem, Théologie Systématique, Charols, Excelsis, 2010 Sylvain Romerowski, Qui a décidé du canon du Nouveau Testament?, Charols/Nogent-sur- Marne, Excelsis/Editions de l’Institut Biblique, 2013 Tremper Longman et Raymond Dillard, Introduction à l’Ancien Testament, Charols, Excelsis, Thomas Römer, Jean-Daniel Macchi, Christophe Nihan (sous la dir. de), Introduction à l’Ancien Testament, Genève, Suisse, Labor et Fides, 2009

## Ressources complémentaires

Vidéo d’Aurélien Barrau sur le Big Bang : lien Youtube Platon - La République livre VII - Allégorie de la caverne : lien vers le texte Thomas d’Aquin - Somme théologique - Article 2 sur l’existence de Dieu : lien vers le texte Pierre Courthial - L’Ecriture comme traité d’alliance - Ichtus 1973 : lien vers le texte Extrait du cours de bibliologie (FLTE) donné par Henri Blocher - Le canon : lien vers le texte$bl$);

insert into public.manual_books (id, title, author, category, description, published, sort) values ('050290e8-6db6-5d32-a6c6-664c4d829ef6', $bl$Réflexions de théologie dogmatique : filiation adoptive et vertus théologales$bl$, $bl$Ephemerides Carmeliticae 23 (1972)$bl$, 'course', null, true, 1131)
  on conflict (id) do update set title = excluded.title, author = excluded.author, category = excluded.category, description = excluded.description, published = excluded.published, sort = excluded.sort;
delete from public.manual_chapters where book_id = '050290e8-6db6-5d32-a6c6-664c4d829ef6';
insert into public.manual_chapters (id, book_id, number, title, content) values ('050290e8-6db6-5d32-a6c6-664c4d829ef6:1', '050290e8-6db6-5d32-a6c6-664c4d829ef6', 1, $bl$Introduction$bl$, $bl$## Ephemerides Carmeliticae 23 (1972/1) 3-82

## REFLEXIONS DE THEOLOGIE DOGMATIQUE

IV - FILIATION ADOPTIVE ET VERTUS THEOLOGALES

SUMMARIUM

Cet article fait suite à ceux qui ont été publiés en cette revue sous le titre commun de Réflexions de théologie dogmatique. Le premier por tait sur l’Union hypostatique (XV - 1964, pp. 37-80), le second sur la Maternité divine (XV - 1964, pp. 293-307) et le troisième sur notre Filiation adoptive (XVI - 1965, pp. 71-117). Ces pages sur les vertus théologales constituent le dernier chaînon de cette série dont l’ensemble est destiné à devenir, si Dieu le veut, un texte plus étoffé formant un seul volume.

Nous affirmons avec la doctrine traditionnelle qu’il peut y avoir une foi vraie morte ou informe et une foi vraie vivante (11-11, 4, 4), une espérance morte ou informe et une espérance vivante (II-TI, 17, 8), tandis que la charité, elle, n’est pas ou est vivante (II-II, 23, 1 et 7), mais nous voyons dans la foi et l’espérance vivantes ainsi que dans la charité des participations surnaturelles de l'intelligence et de la volonté à trois des quatre relations intra-trinitaires: Filiation, Spiration active et Spiration passivel.

de la foi est accessible à la raison humaine. - 2. L’acte de foi salutaire est le fruit de la grâce et d’un libre vouloir. - 3. Certitude et liberté: Croire et bien croire, La foi des démons, Foi vraie et morte, Foi vraie et vivante. - 4. Conclusion.

Foi et « mystiques » humaines), pp. 157-188. [Sigles respectif s: Recherche et Fol].

4 PHILIPPE DE LA TRINITÉ

III. - Surnaturalité de la foi: 1. L'examen critique d’un pseudo-conflit. -

2. Foi vraie, foi vivante: Thèse, Argumentation, Textes de saint Tho mas d'Aquin, Le Concile de Trente, En relisant l’Écriture, Thérèse d’Avila et Thérèse de Lisieux.

IV. - Trinité, vertus théologales: 1. Vertus théologales: Doctrine de la foi, Vie théologale, Vie trinitaire. 2. Réalisme ontologique de la foi vive. - 3. Espérance et charité: Spirare, spiravi, Espérance, Chanté. -

4. Doctrine de saint Jean de la Croix.

Conclusion.

I. - VUE D’ENSEMBLE

1. - Il n’est pas question de résumer à proprement parler les deux articles précités des Ephemerides Carmeliticae portant sur l’Union hypostatique et sur notre Filiation adoptive car ils sont déjà très denses. Nous voudrions seulement en dégager les traits essentiels, pour faire ressortir comment ils engagent ce qui suivra, car il s’agit d'une synthèse organique.

2. - Que la notion de personne soit primordiale dans la révé lation chrétienne, c’est l’évidence même: Dieu vit en Trois Per sonnes, le Verbe incarné est une seule Personne subsistante en deux natures, Marie est Mère de la Personne du Verbe en sa nature humaine, notre vie d'union à Dieu est une vie personnelle qui nous saisit au plus intime de nous-mêmes, c'est un com merce d'amour, de personne à personne, avec le Père, le Fils et le Saint-Esprit, et l’exercice fraternel de la charité chrétienne n’est pas une vague philantropie visant l’Homme, être abstrait qui n’existera jamais, car c’est Jésus-Christ Lui-même que nous devons aimer en la personne du plus humble de nos frères. Parmi les traités dogmatiques traditionnels on compte bien d’abord et avant tout le de Deo Uno et Trino et le de Verbo incarnato, mais la théologie spéculative scolastique a-t-elle suffi samment étudié le mystère de la grâce en fonction du mystère de l’union hypostatique et le mystère des vertus théologales en fonction de celui de la vie trinitaire? Nous ne le pensons pas. Exégète et patrologue saint Thomas est de tout point admi rable. C’est le saint Thomas des Sentences sur le beau et inson dable mystère de l’inhabitation de la Trinité en nous par la grâce2, c’est le saint Thomas des commentaires Super Epistolas

S. Pauli, c’est le saint Thomas qui se découvre ou qui affleure en tant de passages de ses oeuvres. Mais en tant que spéculatif et scolastique, saint Thomas rend-il suffisamment compte des af firmations positives de l'exégète et du patrologue en matière de grâce et de vie théologale? Nous ne le pensons pas.

Que s’est-il donc passé?

3. - Au sujet des missions divines l’Aquinate a très heureuse ment formulé le principe fondamental que voici: « Divinam Personam esse novo modo in aliquo vel ab aliquo haberi temporaliter, non est propter mutationem divinae Personae, sed propter mutationem creaturae, sicut et Deus temporaliter dicitur Dominus propter mutationem creaturae » (I, 43, 2, ad 2m). Il s’agit bien de la mission d’une Personne divine et le Docteur précise que cette mission invisible requiert le don de la grâce sancti fiante. Il y insiste en ces termes:

« Sic igitur nullus alius efïectus potest esse ratio quod divina Persona sit novo modo in rationali creatura, nisi gratia gratum faciens » (art. 3).

« In ipso dono gratiae gratum facientis Spiritus Sanctus habetur, et inhabitat hominem » (ibid).

« Per donum gratiae gratum facientis perficitur creatura rationalis ad hoc quod libéré non solum ipso dono creato utatur, sed et ipsa divina Persona fruatur » (ad lm).

« Gratia gratum faciens dfeponit animam ad habendam divinam Personam » (ad 2m).

Doctrine excellente à laquelle on ne peut que souscrire: elle commande de soi une théologie de la grâce créée conçue en fonction de la Personne divine. Mais l'on reste déçu par le défaut d’application de ce principe d’or là où il devrait pourtant jouer, et cela par deux fois, de manière essentielle. La crux de la théo logie de la grâce créée en saint Thomas est, en effet, celle-ci:

1) là où d’évidence, et en plénitude, la grâce d’union divine est une relation vivante et hypostatique (personnelle) au Verbe de Dieu dans le mystère de l’Incarnation, saint Thomas en nie l’exi stence comme grâce créée substantielle, distincte du Verbe de Dieu et de la nature assumée, et, — 2) là où d’évidence la grâce d’union divine existe comme grâce créée, saint Thomas la spé cifie non par le Verbe comme tel, mais par la nature divine com

2 Voir Robertus a S. Teresia a Iesu Infante, o. c. d., De inhabitatione SS. Tri nitatis - Doctrina S. Thomae in scripto super Sententiis, Facultas Theologica

o. c. d., Romae, 1961, XL-328.

6 PHILIPPE DE LA TRINITÉ

mune aux Trois Personnes. Nous avons traité ex-professo ces deux points dans les articles précités des Ephemerides Car meliticae.

4. - On sait que depuis des siècles les commentateurs tho mistes les plus fidèles n’ont pas réussi à se mettre d’accord sur la pensée du Docteur Angélique au sujet de la subsistence, con stitutif formel de la personnalité, et pour qui a reçu du ciel une lueur métaphysique voisine de quelque lumière le désaccord n’est pas mince car il ne s’agit pas moins que de ceci: la subsis tence est-elle de l'ordre de l’exister ou de l'ordre de l’essence? Pour qui voit d’évidence que la distinction réelle de l’essence et de l’existence s’impose en tout être créé, un abîme sépare donc ces deux courants d’interprétation.

Capréolus exprime mieux la position historique de saint Thomas, mais les disciples de Cajetan ne manquent pas de bon nes raisons pour s’orienter vers la thèse dite du mode substantiel. Nous écartons, telles que, l’une et l’autre solution, et nous esti mons que le « mode » de Cajetan doit être intégré dans la syn thèse de l’acte et de la puissance. Ce n’est pas le nier, mais le dépasser dans la ligne d’un développement homogène, en fonc-, tion des principes de base de la métaphysique de l’acte et de la puissance.

Si saint Thomas ne pouvait logiquement admettre, pensonsnous, aucune grâce substantielle créée d’union hypostatique, c’est parce qu’il identifiait adéquatement nature et essence sub stantielle (ce point ne fait de doute pour aucun commentateur). Il ne reconnaît donc pas, — et c'est pourtant notre thèse, — que le sujet créé est constitué de deux co-principes substantiels, relatifs et complémentaires, à savoir la nature, comme acte, et la subsistence (constitutif formel de la personnalité) comme puis sance, principe d'individuation substantielle. Or, cette thèse est la seule à permettre de pouvoir logiquement affirmer le réa lisme ontologique d'une grâce d’union, créée, substantielle. Pourquoi?

La raison en est que cette grâce créée d'union pourra, dès lors, sans contradiction métaphysique, être conçue comme coprincipe substantiel de la nature humaine assumée par le Verbe, — co-principe surnaturel de l’ordre de la subsistence référant cette nature au Verbe et en réalisant ainsi l'assomption3.

3 Nous l’avons écrit en 1936, au point de vue métaphysique, voici l’évidence de base: « A priori le surnaturel ontologique ne peut se dérouler que sur le Il appert d’évidence que l’identification stricte et adéquate nature-essence ne laisse logiquement place qu'à une grâce sur naturelle non essentielle ou « accidentelle » qui ne peut donc aucunement rendre compte de l’union hypostatique substantielle. Cela n’avait pas échappé à saint Thomas (III, 2, art. 6 et 10 notamment).

Là, disions-nous, où d’évidence et en plénitude, la grâce d’union divine est une relation vivante et hypostatique au Verbe de Dieu, saint Thomas en nie l’existence comme grâce créée: nous venons d’en esquisser le pourquoi. Renvoyons pour plus ample explication à Union hypostatique.

5. - Postérieurement à nos articles de 1964-1965, le P. Galot a publié un livre très suggestif intitulé La personne du Christ, recherche ontologique, Éd. Duculot-Lethielleux, 1969, pp. 123. L’auteur ne donne aucune référence à nos textes. Nous nous ren controns pour autant qu'il veut scruter le mystère de l'Incarna tion à la lumière de celui de la Trinité et de la notion de relation, mais ses excellentes intuitions manquent cependant d’une ana lyse ontologique un peu poussée.

plan de la subsistence, car l’existence réalise ce qu’on lui donne, elle ne spé cifie pas; la nature est formellement de l’ordre de l’actualité, du plan de l’abso 8 PHILIPPE DE LA TRINITÉ

Quand il écrit qu’il est nécessaire « de faire droit à l’origi nalité beaucoup plus foncière de la personne » (qui ne peut pas être seulement « un aspect de la nature ») « et d'affirmer entre elle et la nature concrète une distinction réelle profonde en même temps d'ailleurs qu’une unité très intime » (17), l’auteur parle comme un thomiste de la meilleure observance et il a plei nement raison, mais il se trouve alors, pensons-nous, en contra diction avec lui-même lorsqu’il écarte tout ensemble les expli cations classiques du double type Capréolus et Cajetan (17-26, 75). Rappelons que notre thèse est non pas la négation mais le développement de celle de Cajetan.

Logiquement, le P. Galot ne peut donc plus que choisir entre l’explication scotiste ou le renoncement à toute investiga tion ontologique.

De fait, l'À. critique fort justement la position scotiste de Galtier (15-17), et c’est fort bien, mais il ne présente ensuite aucune thèse ontologique constructive, malgré le sous-titre de son livre qui en donnait l'espérance. Telle est la carence de son effort.

Il a pleinement raison d’affirmer que « l'être relationnel di vin du Fils de Dieu personnalise une nature humaine » (77), que « son être relationnel divin ne le rend pas moins homme » (76), que « l’être relationnel divin du Fils de Dieu, en étant introduit directement dans la communauté humaine comme un de ses membres, la relie directement à Dieu » (77) et qu’ainsi « l’être relationnel divin [...] noue des relations nouvelles avec les êtres relationnels humains » (ibidem), — tout cela est, certes, excel lent, mais encore faut-il bien voir, — et pouvoir en rendre compte, — que l’être relationnel du Verbe comme tel (Filiation éternelle, — AD Patrem) est réellement distinct de l’être rela tionnel créé, substantiel, surnaturel, de la nature humaine as sumée, et que l’union hypostatique est ainsi réalisée dans et par le mystère d’une grâce d’union, créée, substantielle.

6. - La grâce créée substantielle d'union hypostatique con duit logiquement et aisément à voir en notre grâce sanctifiante, par analogie propre, une grâce de participation à la Filiation du Verbe, grâce de participation intra-trinitaire, mais si, par contre, la grâce d'union hypostatique n’est pas une réalité créée hypo statique, n’est pas une grâce créée, — et c’est la position de saint Thomas, — il est logique que notre grâce de filiation adoptive n’ait pas le privilège d’être envisagée en fonction du Verbe comme tel. Elle sera considérée « naturellement », c'est-à-dire comme une participation de la « nature » divine en tant que commune au Père, au Fils et au Saint-Esprit. Elle ne sera plus une grâce « personnelle », de par le terme qui la spécifie et c’est ce qui sera lourd de conséquences.

Saint Thomas l’affirme explicitement, Dieu se donne, certes, lui-même par le don de la grâce sanctifiante:

« [...] Alia autem dilectio est specialis secundum quam [Deus] trahit creaturam rationalem supra conditionem naturae ad participationem divini boni et [...] secundum hanc dilectionem vult Deus simpli citer creaturae bonum aeternum quod est ipse; sic igitur per hoc quod dicitur homo gratiam Dei habere, significatur quiddam supernaturale in homine a Deo proveniens » (I-II, 110, 1, C.).

« Aliquod habitúale donum a Deo animae infunditur » (art. 2, c.).

« Ipsa participado divinae bonitatis quae est gratia [...] est [...] nobilior quam natura animae, in quantum est expressio vel parti cipado divinae bonitatis » (art. 2, ad 2m).

Par la grâce sanctifiante gratum faciens « ipse homo Deo coniungitur » (q. 111. 1. c.).

Mais il n’y a dans ces textes, on le voit, aucune perspective formellement trinitaire. Nous ne sommes, en bonne logique, Filii in Filio que par appropriation. Renvoyons à Filiation adop tive.

7. - De cette conception de notre grâce sanctifiante, il ne pouvait donc rien sortir de « trinitaire » pour l’analyse spécu lative des vertus théologales et, de fait, il n’en est rien sorti.

Il est suggestif de rappeler ici l'enseignement de la I-II sur les vertus théologales.

Les vertus théologales se réfèrent à Dieu:

« Virtutes theologicae [...] habent Deum pro obiecto in quantum per eas recte ordinamur in Deum [...] » (I-II, 62, 1, c.).

« Quodammodo fit homo particeps divinae naturae » (art. cit., ad lm). « Obiectum autem theologicarum virtutum est ipse Deus qui est ultimus rerum finis prout nostrae rationis congnitionem excedit » (art. 2. c.).

Les trois vertus théologales sont fonction de l’intelligence et de la volonté:

« Quantum ad intellectum adduntur homini quaedam principia supernaturalia quae divino lumine capiuntur: et haec sunt credibilia, de quibus est fides » (art. 3, c.).

« Quantum ad appetitum duo pertinent: scilicet motus in finem, et 10 PHILIPPE DE LA TRINITÉ

conformatio ad finem per amorem; et sic oportet quod in appetitu humano duae virtutes theologicae ponantur, scilicet spes et charitas » (art. 3. ad 3m).

Dans la II-II les trois vertus théologales sont spéculative ment étudiées en fonction des attributs divins de Vérité, de Puis sance secourable (De-us auxilians) et d'Amour.

Où sont donc les Trois Personnes, si ce n’est, en bonne lo gique, que par appropriation seulement? On aura dès lors les analogies suivantes: Foi-Vérité-Verbe, Espérance-Secours-Père, Charité-Amour-Esprit-Saint. Serrant de près l’Écriture, saint Tho mas affirme souvent que l’Esprit-Saint nous est donné par la charité, mais ce qui fait question c'est une recherche d’explica tion spéculative de cette affirmation au titre du constitutif intrin sèque de la charité en tant que vertu théologale, à l'unisson de la foi et de l’espérance vives.

8. - La raison formelle de l’objet de la foi n’est autre que la Vérité première (II-II, 1, 1, c.). Au cours de cette question 1, Relative à l’objet de la foi, il est bien fait mention de la Trinité dans les articles de la foi, le premier étant celui de l’unité de la divinité, le second celui de la Trinité des Personnes divines, mais il n’est rien dit d’un rapport théologal intra-trinitaire avec la Personne du Verbe comme tel (rapport dont nous pensons qu'il constitue la richesse intrinsèque et constitutive de la foi vive).

9. - L’espérance est fondamentalement traitée dans la ques tion 17 de la II-II. Sa raison formelle est relative au secours divin:

« In quantum ergo speramus aliquid ut possible nobis per divinum auxilium, spes nostra attin-git ad ipsum Deum, cuius auxilio innititur: et ideo patet quod spes est virtus, cum faciat actum hominis bonum et debitam regulam attingentem » (art. 1, c.).

L’espérance est une vertu théologale au double point de vue de la cause efficiente et de la cause finale: Dieu en est, en effet, l’alpha (« [Deus] attingit sicut primam causam efficientem ») et l’oméga (« [...] et sicut ultimam causam hnalem »), — art. 5. Ces perspectives font donc formellement abstraction de la vie intra-trinitaire. On pourrait encore définir ainsi l’espé rance même si la Trinité ne nous avait pas été révélée.

10. - La charité est traitée à partir de la question 23. Cette vertu est plus parfaite que la foi et l’espérance:

## Notes

Plan I. - Vue d'ensemble II. - Certitude et Liberté de la foi surnaturelle: 1. La certitude objective i On peut se reporter à deux de nos articles parus dans les Etudes Carmé- litaines: La recherche de la personne, vol. d’avril 1936, pp. 125-171 (notamment les pp. 158-171) et Certitude et surnaturalité de la foi, vol. d’avril 1937 (intitulé Ce sont avant tout des difficultés de santé qui on retardé la présente ré daction, mais mieux vaut tard que jamais... Le mieux étant aussi l’ennemi du bien, je me suis décidé à publier ce texte sans avoir pu lui donner toute l’ampleur souhaitable. Du moins trouvera-t-on là l’essentiel des perspectives auxquelles je n’ai cessé de m’attacher toujours davantage depuis plus de trente-six ans, dès avant 1936. lu: poussée à l’infini, elle est encore naturelle et en tant qu’absolue elle ne sau rait sortir de soi que par une participation qui la réalise sur un plan toujours absolu et infiniment inférieur, lui aussi clos sur lui-même. Dans ses degrés li mités comme dans sa plénitude infinie, la nature est toujours un absolu, elle est toujours naturelle. La subsistence reste donc seule à pouvoir se prêter à une analogie ontologique surnaturelle, et précisément parce qu’elle est for mellement relative; comme telle elle ne dit pas potentialité ni acte terminant une potentialité. Si dans la créature elle dit en fait potentialité, c’est en raison de son rôle négatif de limitation, ce n’est pas d'elle-même, et de plus, elle de meure intentionnellement relative » (Recherche, 139). Et voici l’application théologique: « [...] La relativité de subsistence con- naturelle à l’humanité du Christ fait place à une relativité de subsistence se terminant non pas à une existence limitée mais à l’hypostase du Verbe. L’in- tentionnalité sera non plus existentielle mais bien proprement subsistentielle. Cette humanité subsiste de par la subsistence même du Verbe. Il manque à cette relation ontologiquement surnaturelle de se terminer à un acte limité d'existence pour être une personnalité créée. Il lui manque aussi d’être identique à l’acte pur pour être une personnalité divine. Mais elle a tout ce qu’il faut pour justifier l’union hypostatique d’une nature créée à la personnalité du Verbe. Faisant que la nature humaine qu’elle imprègne et qu’elle imbibe soit orientée au Verbe au point de subsister en Lui, et, précisément parce qu’elle est inten- tionnalité ontologique de la subsistence même du Verbe (tout comme analo giquement, sur le plan incréé, avec un épanouissement infini, chaque Per sonne divine est la pure intentionnalité de l’Autre), cette relation réalise l’union hypostatique, point sur lequel insiste vigoureusement le magistère ecclésiasti que » (art. cit., 150).$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('050290e8-6db6-5d32-a6c6-664c4d829ef6:2', '050290e8-6db6-5d32-a6c6-664c4d829ef6', 2, $bl$Pages 9 à 16$bl$, $bl$« Fides autem et spes attingunt quidem Deum secundum quod ex ipso provenit nobis vel cognitio veri, vel adeptio boni: sed charitas attingit ipsum Deum ut in ipso sistat, non ut ex eo aliquid nobis proveniat; et ideo charitas est excellentior fide et spe, et per consequens omnibus aliis virtutibus » (art. 6, c.).

En ces questions 23-33 qui traitent de la charité et de ses effets intérieurs et extérieurs, cette vertu est bien présentée comme la plus grande de toutes et la forme ou perfection des autres (qu. 23, art. 6 et 8), sans laquelle il n’y a pas de vraie vertu (ibid., art. 7). Mais elle n’est pas présentée comme une participation à la spiration du Saint-Esprit. Saint Thomas traite excellemment de la charité, amitié divine, mais c'est encore dans une perspective qui fait formellement abstraction de la vie trinitaire.

D'où le malaise souvent dénoncé, résultant de la distance qui sépare de l’Écriture et des mystiques la spéculation théolo gique concernant nos rapports avec les Personnes divines.

11. - Il est symptomatique de constater que pour sortir de l’impasse, un esprit aussi averti que le P. Gardeil, thomiste che vronné, se soit tourné vers les dons du Saint-Esprit et se soit cru obligé de recourir à l’usage supra-intentionnel du don de sa gesse pour rendre compte du réalisme trinitaire des mystiques 4.

La docilité aux inspirations de l’Esprit-Saint est le secret du progrès dans la voie de la sanctification et on ne saurait mini miser cette doctrine spirituelle. D’un point de vue descriptif et existentiel l’enseignement de saint Thomas sur les dons du Saint-

La structure de l’âme et l’expérience mystique, 2 vol., Gabalda, 1927. « [...] Con 12 PHILIPPE DE LA TRINITÉ

Esprit est donc d’une importance primordiale, mais, cela dit et maintenu, nous oserons avancer qu'au plan de la spéculation la théologie des dons paraît devoir demeurer longtemps encore à un stade rudimentaire et qu’elle ne peut pas nous être ici d'un grand secours pour la raison fondamentale que les dons sont au service des vertus théologales, et non pas inversement. Si les vertus théologales n'arrivent pas à franchir « le mur qui nous sépare de Dieu » (P. Gardeil, déjà cité), les dons n’y arri veront certainement pas car le don du Saint-Esprit ne doit ni ne peut être conçu comme l'analogue d’une super-vertu théologale. Saint Thomas l’a justement affirmé: les dons sont là pour nous rendre dociles aux inspirations divines. « Istae perfectiones vocantur dona, non solum quia infunduntur a Deo, sed quia secundum ea homo disponitur ut efficiatur prompte mobilis ab inspiratione divina » (I-II, 68, 1, c.)5.

Le rapport des dons aux vertus est étudié et résumé de ma nière précise dans la I-II, q. 68, art. 8. En bref, les vertus théolo gales « quibus mens humana Deo coniungitur » sont supérieu res aux dons: « sicut virtutes intellectuales praeferuntur virtutibus moralibus et régulant eas, ita virtutes theologicae praefe runtur donis Spiritus Sancti et régulant ea ». Mais les dons sont supérieurs aux vertus intellectuelles et aux vertus morales « quia dona perficiunt vires animae in comparatione ad Spiritum Sanctum moventem » {art. cit.).

Le Saint-Esprit nous est donné avec et par la charité {Rom., 5, 5) et, tous connexes, en la charité, les dons du Saint-Esprit nous sont donc donnés avec elle, « ita scilicet quod qui charitatem habet omnia dona Spiritus Sancti habet, quorum nullum sine charitate haberi potest » (I-II. 68, 5).

12. - Notre point de vue est à la fois traditionnel et nova teur: traditionnel car nous nous référons au Magistère, à l’Écri ture, aux grands mystiques et aux principes métaphysiques les plus fondamentaux de saint Thomas d'Aquin, — novateur car nous ne sommes pas sans dépasser telle ou telle des assertions du Docteur commun, au plan spéculatif, et cela, pensons-nous, in eodem sensu eademque sententia, pour une harmonie plus profonde des deux aspects complémentaires, spéculatif et po sitif, de la théologie dogmatique et spirituelle de la grâce sancti fiante et des vertus théologales, à la lumière du mystère de la Trinité qui nous a été révélé non seulement pour que nous y croyions mais encore et surtout pour que nous en vivions.

Nos perspectives sont les suivantes: foi vive, espérance vive et charité théologales nous donnent de participer, à l’obscur mais de manière très réelle, à la vie intime de Dieu, dans sa double procession de Sagesse et d’Amour. Telle est la richesse de notre héritage de frères de Jésus-Christ, Verbe de Dieu, — fils adoptifs de son Père, — dans l'unité du Saint-Esprit.

Tel est le lot de tous ceux qui vivent en grâce avec Dieu, dans la rectitude de leur conscience, fût-ce dans l'ignorance in vincible des merveilles divines auxquelles il leur est donné de participer.

II. - CERTITUDE ET LIBERTÉ DE LA FOI SURNATURELLE 6

13. - Rappelons de manière succincte comment nous croyons devoir résoudre le problème de l'analyse de l'acte de foi et cela dans le but de bien donner à entendre que les nouveautés que nous proposons n'ont rien de révolutionnaire et que notre thèse sur la foi vive ne porte aucune atteinte aux exigences du Magis

Henricus Vignon, s. j., De virtutibus et donis vitae supernaturalis, vol. I, Pars I, De virtutibus supernaturalibus in genere, — Pars II, De virtutibus theo-

Ph. Delhaye, Rencontre de Dieu et de l’Homme, vol. I, Vertus théologales en

Ph. Delhaye et J. Boulangé, Rencontre de Dieu et de l'Homme, vol. III, Espé

Henry Bars, Trois vertus-clefs: foi, espérance, charité, Fayard, coll. Je sais-Je

P. Duroux, o. p., La psychologie de la foi chez saint Thomas d’Aquin, Desclée, 14 PHILIPPE DE LA TRINITÉ

tère concernant la foi vraie. On verra aussi comment le débat classique entre thomistes et scotistes relatif au motif de l'acte de foi peut et doit se résoudre comme un pseudo-conflit qui tire justement son origine de l'affirmation d’un unique habitus de foi, tant pour la foi vraie (vera) que pour la foi vivante (viva), ce que nul ne conteste être la pensée de saint Thomas. Or, cette critique des deux camps opposés nous mènera au coeur du problème.

1. - La certitude objective de la foi EST ACCESSIBLE À LA RAISON HUMAINE

14. - Le Magistère est formel sur ce point:

« 5. Quoad has quaestiones varias ratio fidem praecedit debetque ad eam nos conducere » (D. Rahner, 1626 contre Beautain, au sujet des miracles opérés par le Christ et de sa résurrection). « 3. Rationis usus fidem praecedit et ad eam hominem ope revelationis et gratiae conducit » (D. Rahner, 1651, contre Bonnetty). « Neque solum fides et ratio inter se dissidere numquam possunt sed opem quoque sibi mutuam ferunt, cum recta ratio' fidei funda menta demonstret » ( Vatican I, Constitution dogmatique « Dei Filius » sur la foi catholique, chap. 4, Foi et raison, - D. Sch., 3019).

C’est « un lieu commun de l’enseignement patristique » que de rapprocher la foi divine de la foi humaine, c’est-à-dire du « fait indispensable de s’en rapporter à autrui sur quantité de choses qu’on ne peut vérifier soi-même » 7. « Tu ne crois pas à la ré surrection des morts, écrit saint Théophile d’Antioche, ... igno res-tu que la foi marche avant toutes choses?... Quel malade pour ra guérir, s’il ne se confie pas d’abord à un médecin? Quel art, quelle science pourra-t-on apprendre... si l’on ne croit pas à un

Juan Alfaro, s. j., Supernaturalitas fidei juxta S. Thomam, in Gregorianum

Joseph de Sainte-Marie, O. C. D., L’enseignement de saint Thomas sur la foi dans ses commentaires sur le nouveau Testament, in Doctor Communis, XXIII

(1970) 6-39 et L'acte de foi: décision, adhésion et assentiment, per. cit., XXIV

7 Dictionnaire de Théologie catholique (D. T. C.), art. Foi, par le P. Harent, maître?... Et tu ne veux pas te fier à la parole de Dieu qui t'a donné tant de gages? » 8.

Le syllogisme traditionnel que voici n’a donc rien perdu de sa force apologétique pour qui reconnaît la saine objectivité de la raison humaine:

Dieu existe et ne peut ni se tromper ni nous tromper. Or, Dieu a parlé.

Nous devons donc nous en remettre à sa parole.

Majeure: « Eadem sancta Mater Ecclesia tenet et docet, Deum rerum omnium principium et finem, naturali humanae rationis lumine e rebus creatis certo cognosci posse » (Vatican I, - D. Sch., 3004). « [...] Ecclesia crédit et confitetur, unum esse Deum verum et vivum [...] intellectu ac voluntate omnique perfectione inflnitum » (Vatican I, - D. Sch., 1782).

Mineure: Vatican I, Constitution De fide catholica, chap. 2, De revelatione, chap. 3, De fide, chap. 4, De fide et ratione, D. Sch., 3004-3020. avec les canons correspondants9.

Conclusion: « Itaque humana ratio ex splendissimis hisce aeque ac firmissimis argumentis olare aperteque cognoscens, Deum eiusdem fidei auctorem exsistere, ulterius progredi nequit, sed quavis diffi-

•cultate ac dubitatione penitus abiecta atque remota, omne eidem fidei obsequium praebeat oportet, cum pro certo habeat, a Deo tra-

8 Ibidem; cf. Rouët de Journel, Enchiridion Patristicum, n. 661, n. 2143, etc...

fidei, minuat meritum fidei.

Voir notre article Le discernement du miracle au XlIIè et au XXè siècle, in 16 PHILIPPE DE LA TRINITÉ

ditum esse, quidquid fides ipsa hominibus credendum et agendum proponit » (Pie IX, encyclique Qui pluribus, 1846, D. Sch., 2780).

« On peut conclure que l'obligation de croire est reconnais sable à la lumière de la raison naturelle, puisque le concile du Vatican la prouve par un argument purement philosophique...: l’homme dépend tout entier de Dieu comme de son créateur et1 seigneur, et la raison créée est absolument subordonnée à la vérité incréée; nous sommes donc obligés, si Dieu révèle, à lui rendre par la foi l’hommage total de notre intelligence et de notre volonté » 10.

2. - L'acte de foi salutaire EST LE FRUIT DE LA GRÂCE ET D'UN LIBRE VOULOIR

15. - Le Magistère est également formel sur ce point. Se reporter à Vatican I, D. Sch., 3010, où ceci est précisé:

« Licet autem fidei assensus nequaquam sit motus animi caecus: nemo tarnen ' evangelicae praedicationi consentire ’ potest, sicut oportet ad salutem consequendam, ’ absque illuminatione et inspiratione Spiritus Sancii, qui dat omnibus suavitatem in consentiendo et credendo veritati ’ [Conc. Araus.]. Quare fides ipsa in se, etiamsi per caritatem non operetur [cf. Gai., 5, 6], donum Dei est, et actus eius est opus ad salutem pertinens, quo homo liberam praestat ipsi Deo oboedientiam gratiae eius, cui resistere posset, consentiendo et cooperando» (D. Sch., 3010).

Cette doctrine est solennellement promulguée dans le ca non 5 de ce chapitre (D. Sch., 3035).

Le Concile d’Orange s’exprimait ainsi:

« Si quis per naturae vigorem bonum aliquid, quod ad salutem pertinet vitae aeternae, cogitare, ut expedit, aut eligere, sive salutari, id est evangelicae praedicationi consentire posse confirmât absque il luminatione et inspiratione Spiritus Sancii, qui dat omnibus suavi tatem in consentiendo et credendo veritati, haeretico fallitur spiritu, non intelligens vocem Dei in Evangelio dicentis: 'Sine me nihil potestis facere ’ [Io., 15, 5] » (D. Sch., 377).

Le I Concile du Vatican a donc repris le même enseigne ment. — C’est bien « per naturae vigorem » que les démons ad mettent les vérités de la foi (et il n'est pas exclu que leur soit assimilé là un homme révolté contre Dieu dans le péché de l’esprit), mais il ne s’agit plus, dès lors, c'est évident, d’un acte de foi salutaire.

Le II Concile du Vatican y insiste à son tour:

« Caput est ex praecipuis doctrina® eathclieae, in verbo Dei con tentura et a Patribus constanter praedicatum, hominem debere Deo voluntarle responderé credendo; invitum proinde neminem esse cogendum ad amplectandam fidem. Etenim actus fidei ipsa natura voluntarius est, cum homo, a Christo Salvatore redemptus et in adoptionem filiorum per Iesum Christum vocatus, Deo Sese revelanti adhaerere non possit, nisi Patre eum trahente rationabile liberumque Deo praestiterit fidei obsequium » (Dignitatis humanae, n. 10).

Comment harmoniser dès lors la certitude et la liberté de l'acte de foi?

3. - Certitude et liberté

Croire et bien croire

16. - Qui dit certitude dit nécessité et qui dit liberté exclut pour autant la nécessité. C'est ce qui fait problème.

On connaît le labyrinthe des solutions proposées pour ré soudre l'apparente antinomie. D’aucunes côtoient le fidéisme au détriment de la certitude, d’autres tendraient à tout réduire aux seuls facteurs intellectuels. Pour cerner de près le juste milieu, il faut nettement affirmer que la foi est nécessitée dans la ligne de Y intelligence tandis qu'elle demeure libre dans celle du vou loir salutaire, et ne pas craindre de proclamer que ces deux exi gences s’épanouissent harmonieusement. L’assentiment de foi chrétienne ne doit pas être dit libre en raison de l'insuffisance des raisons de croire, mais ces raisons de croire (motifs de cré dibilité) ne portent cependant pas la moindre atteinte à la li berté méritoire de notre assentiment.

17. - Il faut distinguer deux aspects essentiels et complémen taires de l’acte de foi: CROIRE et BIEN CROIRE (c.-à-d. dans les dispositions morales voulues).

1) CROIRE implique à son tour deux aspects complémen taires: COMMENT SAVOIR que Dieu a parlé, et s’il a parlé, POURQUOI LE CROIRE. On aura remarqué qu’il y a un com 18 PHILIPPE DE LA TRINITÉ

ment et un pourquoi, et que le premier porte sur voir, savoir (foi scientifique), — le second sur croire (foi d’autorité).

a) Ce comment exige l'examen des motifs de crédibilité inscrits dans l’histoire du salut qui culmine en Jesus-Christ, — sa Personne, son message doctrinal, ses miracles, dont sa Ré surrection et celui de son Église avec la dynastie pontificale ro maine.

b) Pourquoi dois-je croire? Parce que Dieu, verax, ne peut ni se tromper ni me tromper.

2) BIEN CROIRE, c'est croire pour l’amour de la vérité en se donnant à Dieu de tout son coeur. Pour celui qui ne croit pas encore, cette bonne disposition foncière se traduit par la recherche sincère de la vérité. Elle pourra s’exprimer dans une prière hypothétique telle que celle-ci: si vous êtes Dieu, Jésus, donnez-moi de le croire. Celui qui cherche la vérité sur le Christ, de tout son coeur, de toute son âme et de tout son pouvoir (Deut., 6, 5) a déjà rencontré le Christ de manière vivante et sa lutaire, — même s’il demeure encore dans le doute spéculatif n.

18. - Un texte de saint Thomas éclaire bien le problème: ce qui est fait avec amour peut être aussi fait sans amour.

« Opus meritorium a non meritorio non distat in quid agere, sed in qualiter agere: nihil enim est quod unus homo meritorie agat, et ex caritate, quod alius non possit absque merito agere vel velle. Et ideo hoc quod homo non potest sine gratia agere meritoria, nihil derogat perfectae libertati: quia homo dicitur esse liberi arbitrii secundum quod potest agere hoc vel illud, non secundum quod po test ¡sic vel sic agere » {De Veritate, 24, 1, ad 2m).

La foi des démons

19. - Les démons croient, mais ils croient mal:

« Quod autem voluntas moveat intellectum ad assentiendum potest contingere ex duobus: uno modo ex ordine voluntatis ad bonum, et sic credere est actus laudabilis; alio modo quia intellectus convincitur ad hoc quod iudicet esse credendum his quae dicuntur, licet non convincatur per evidentiam rei [...] Dicendum est ergo, quod in fidelibus Christi laudatur fides secundum primum modum: et secun dum hoc non est in daemonibus, sed solum secundo modo: vident

## Notes

4 Voir Recherche, 161, une longue note consacrée à l’ouvrage du P. Gardeil, cluons donc, écrivait le P. Gardeil, que les Dons du Saint-Esprit eux-mêmes, quelle que soit la pénétration qu’ils mettent au service de la foi et de la charité, ne peuvent faire tomber le mur qui nous sépare de Dieu, encore qu’ils nous donnent un vif sentiment de la présence de Celui qui se tient en quelque sorte à l’aboutissement de la foi, derrière le mur de la foi... Non! Rien ne peut pré valoir contre la loi qui exige que notre vie spirituelle soit une vie intentionnelle: peregrinamur a Domino, II Cor., 5, 6 » (op. cit., vol. II, 160-161). Aujourd’hui, comme en 1936, nous pensons que « mis de côté le concept de subsistence et les applications auxquelles il donne lieu, la position du P. Gar deil semble d’une impeccable logique (exception faite de l’usage supra-inten tionnel du don de sagesse dont il a lui-même senti la grave difficulté) » (note citée, 162). Notre vie intérieure est bien, en effet, supra-intentionnelle, en ce sens qu’elle se développe en dehors et bien au delà des notions conceptuelles, mais l'usage supra-intentionnel de l’un des dons du Saint-Esprit, fût-il celui de sagesse, n’est qu’une solution artificielle, un deux ex machina, et qui, de plus, ne rend pas raison de l’intimité trinitaire.
5 « Similiter autem donum, prout distinguitur a virtute infusa, potest dici id quod datur a Deo in ordine ad motionem ipsius, quia scilicet facit hominem bene sequentem suos instinctus » (ad 3m). « In ordine ad finem ultimum supernaturalem, ad quem ratio movet se cundum quod est aliqualiter et imperfecte informata per virtutes theologicas, non sufficit ipsa motio rationis, nisi desuper adsit instinctus et motio Spiritus Sancti » (art. 2, c.). La précision qui suit est importante: « Dona excedunt communem perfectionem virtutum, non quantum ad genus operum, eo modo quo consilia praecedunt praecepta, sed quantum ad modum operandi, secundum quod movetur homo ab altiori principio » (ad lm). & Outre l’ouvrage classique de Roger Aubert, sur le problème de l’acte de foi, que nous citerons ci-dessous, mentionnons les publications suivantes re latives aux vertus théologales, dans la ligne traditionnelle, à des niveaux dif férents: logicis in genere, — Pars III, De virtute fidei, P. U. G., Romae, 1948-1953. général, Desclée, Tournai, 1956, pp. 160. rance et vie chrétienne, Desclée, Tournai, 1958, pp. 317. crois, Paris, 1960, pp. 120 — Introduction à la foi, Beauchesne, Paris, 1963, pp.
197. — Marche de l'espérance, Cerf, Paris, 1963, pp. 175. Tournai, 1963, pp. 238.
44 [1963] fasc. 3 et 4. — Fides, spes, caritas, Adnotationes in Tractatum De Vir- tutibus Theologicis, P. U. G., Roma, ed. nova (ad usum privatum auditorum), 1964, pp. 650. J.-H. Nicolas, o. p., Les profondeurs de la grâce, Beauchesne, Paris, 1969, pp. 570. (1971) 278-324. S. J„ col. 110.
9 II va de soi que, pour saint Thomas, vivante ou morte (c’est-à-dire avec ou sans charité théologale) la foi vraie implique l’évidence de raisons de croire, à l’encontre du fidéisme: « Ea quae subsunt fidei [...] considerari possunt [...] in generali, scilicet sub communi ratione credibilis: et sic sunt visa ab eo qui credit: non enim crederet, nisi videret ea esse credenda, vel propter evidentiam signorum, vel propter aliquid huiusmodi » (II-II, 1, 4, 2m). « Ille qui credit habet sufficiens inductivum ad credendum; inducitur enim auctoritate divinae doctrinae miraculis confirmata, et, quod plus est, interiori instinctu Dei invitantis » (q. 2, 9, 3m). « Credere in Christum est per se bonum et necessarium ad salutem, sed vo luntas non fertur in hoc, nisi secundum quod a ratione proponitur; unde si a ratione proponatur ut malum, voluntas feretur in hoc ut malum; non quia illud sit malum secundum se, sed quia est malum per accidens ex apprehensione rationis » (I-II, q. 19, a. 5, c.). Voir encore question 2, l’article 10, Utrum ratio inductiva ad ea quae sunt Ephemerides Carmeliticae, XII [1961] 356-400. Les progrès de la science n’em pêchent en rien de discerner le miracle. On oublie trop souvent que saint Tho mas croyait aux démons et à la permission qu’ils peuvent avoir d’opérer des prodiges qui peuvent nous induire en erreur (cela vaut encore aujourd’hui). D’où la nécessité d’une réflexion judicieuse.
10 D. T. C., art. cit., c. 190; cf. D. Sch., 3008. w Voir notre Dieu de colère ou Dieu d’amour? Desclée de Brouwer, Paris, 1964, Préliminaires apologétiques, pp. 58-66. - « Du point de vue de la connais-$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('050290e8-6db6-5d32-a6c6-664c4d829ef6:3', '050290e8-6db6-5d32-a6c6-664c4d829ef6', 3, $bl$Pages 17 à 24$bl$, $bl$réflexions de théologie dogmatique - iv 19

enim multa manifesta indicia, ex quibus percipiunt doctrinam Ecclesiae a Deo esse; quamvis ipsi res ipsas, quas Ecclesia docet, non videant; puta Deum esse trinum et unum, et alia huiusmodi » (II-II,

q. 5, a. 2, c.)12.

La foi du démon est une foi exclusivement « scientifique » et « technique », peut-on dire, qui méconnait positivement toute soumission librement acceptée et même tout respect à l'égard de l’autorité divine. C’est la foi de l'esprit révolté qui n'a pas pour autant perdu sa lucidité.

Foi vraie et morte

20. - Le chrétien qui a perdu la grâce et la charité parce qu’il a offensé Dieu de manière subjectivement grave, mais qui n’a pas pour autant péché contre la foi et accepte encore comme un bien, avec respect, l’autorité de Dieu qui ne peut l’induire en erreur, possède encore la foi vraie, don de Dieu.

Le I Concile du Vatican est très clair sur ce point capital:

« Fides ipsa in se, etiamsi per caritatem non operetur, donum Dei est et actus edus est opus ad salutem pertinens, quo homo liberam praestat ipsi Deo obedientiam gratiae eius, cui resistere posset, consentiendo et cooperando» (D. Sch., 3010).

Telle était bien déjà la doctrine explicite de saint Thomas. On pourra se reporter à II-II, q. 6, a. 2, Utrum ficLes informis sit donum Dei. La réponse est affirmative.

« Datur aliquando homini a Deo, quod credat; non tamen datur ei charitatis donum; sicut etiam aliquibus absque charitate datur do num prophetiae, vel aliquid simile » (ibid., ad 3m).

« Fides quae est donum gratiae inclinât hominem ad credendum 20 PHILIPPE DE LA TRINITÉ

secundum aliquem affectum boni, etiamsi sit informis » (II-II, q. 5,

a. 2, ad 2m).

« Pertinet ad laudem voluntatis ipsorum quod credunt » (ibid, ad lm).

21. - On peut évidemment se poser la question de savoir si la foi morte est encore une vertu. Saint Thomas y répond de manière parfaite lorsqu’il se demande Utrum sine charitate possit esse aliqua virtus (II-II, 23, 7, c. et ad lm). A tout prendre, simpliciter, nulla vera virtus potest esse sine charitate (c.) quia deest débita ordinatio ad ultimum finem (lm), sed si accipiatur virtus, secundum quod est in ordine ad aliquem finem particularem, sic potest aliqua virtus dici sine charitate, in quantum ordinatur ad aliquod particulare bonum (c.). Tel est le cas de celui qui a encore la foi et l'espérance, mais sans la charité:

«Actus alicuius charitate carentis potest esse duplex: unus quidem secundum hoc quod charitate caret [...]; alius autem potest esse actus charitate carentis non secundum id quod charitate caret, sed secundum quod habet aliquod aliud donum Dei, vel fidem, vel spem vel etiam naturae bonum, quod non totum per peccatum tollitur [...]; et secundum hoc sine charitate potest quidem esse aliquis actus bo nus ex suo genere, non tamen perfecte bonus, quia deest débita ordinatio ad ultimum finem » (lm).

On se reportera également au De Veritate, qu. 14, art. 6, où Saint Thomas se demande Utrum fdes informis sit virtus et où il affirme: « Id quod hdes ex caritate recipit est sibi accidentale secundum genus naturae, sed essentiale prout refertur ad genus moris, et ideo per hoc ponitur in genere virtutis » (ad lm). Cette distinction, tout à la fois audacieuse et capitale, doit être évi demment retenue et nullement minimisée.

Foi vraie et vivante

22. - On doit dire du sujet qui croit, mais en état de péché mortel, qu'il met sa foi en un état violent, « contre nature », car croire c’est reconnaître l’autorité de Dieu, ce qui implique lo giquement, de toute évidence, qu’on doit l'accepter en s’y sou mettant pleinement. Croire est l’acte du sujet, de la personne, croire est un acte deux fois personnel: au titre de celui qui croit, comme au titre du Dieu (personnel, tri-personnel) auquel il croit, croire implique donc moralement le don de soi à Dieu 13.

>3 jean Mouroux a bien mis en relief la Structure personnelle de la foi. Voir l’article paru sous ce titre in Recherches de sciences religieuses, janvier-février La foi vraie et vivante, telle est la foi logique, la foi vécue de celui qui se soumet avec amour au joug de la Vérité divine, telle est la foi du sujet en état de grâce. Sa foi a valeur de mérite pour la vie éternelle. C'est l’état pacifique de celui qui vit sa foi comme elle doit l’être, à proportion de sa fidélité aux inspi rations divines.

Quelques textes de saint Thomas éclairent cette perspective.

« Aliquid potest iudicari gratuitum dupliciter: uno modo ex parte ipsius operis, quia scilicet homo ad id non obligatur; alio modo ex parte operands, quia scilicet libera volúntate hoc facit: opus autem redditur virtuosum et laudabile, et meritorium, praecipue secundum quod ex volúntate procedit; et ideo quamvis obedire sit debitum, si prompta volúntate aliquis obediat, non propter hoc minuitur eius meritum, maxime apud Deum, qui non solum exteriora opera, verum etiam interiorem voluntatem videt » (II-II, 104, 1, 3m). « Quaecumque alia virtutum opera ex hoc meritoria sunt apud Deum, quod hunt ut o’bediatur voluntad divinae; nam si quis etiam mar tyrium sustineret, vel omnia sua pauperibus erogaret, nisi haec ordinaret ad impletionem divinae voluntatis, quod directe ad obedientiam pertinet, meritoria esse non possent; sieut nec si fieret sine charitate, quae sine obedientia esse non potest » (IMI, 104, 3, c.).

Le Christ ne pouvait évidemment pas avoir la foi et à l’objec tion qui se présente ainsi: « le Christ n'a pas enseigné les vertus qu’il n’a pas eues [...], or il est « le chef de notre foi » (Hebr., 12, 2, traduction de la Bible de Jérusalem), il a donc eu la foi au maximum (maxime) », saint Thomas répond très judicieuse ment:

« Meritum fidei consistit in hoc quod homo ex obedientia Dei assentit illis quae non videt [...] Obedientiam autem ad Deum plenissime habuit Christus, secundum illud Philip. 2: Factus est obediens usque ad mortem; et sic nihil ad meritum pertinens docuit, quod ipse excellentius non impleret » (III, q. 7, a. 3, ad 2m).

Le mérite de la foi est dans l’obéissance.

23. - On peut résumer ainsi les situations de fait.

1. - 'Foi « scientifique » de l’esprit révolté qui hait Dieu: les anges déchus, — éventuellement les hommes qui commettent eux aussi le péché de l’esprit contre la vérité qu’ils reconnaissent.

1939, et Je crois en toi. Structure personnelle de la foi, Éd. du Cerf, Paris, 2è éd.

22 PHILIPPE DE LA TRINITÉ

2. - Foi vraie {in voto) mais morte de quiconque ne professant pas la foi catholique recherche sincèrement la vérité, tout en n’étant pas en état de grâce aux yeux de Dieu, car il n’agit pas conformément aux exigences de sa conscience, et cela en matière qu’il reconnaît grave.

3. - !Foi vraie (explicite) mais morte du catholique convaincu, qui est en état de péché mortel, mais qui n’a pas péché contre la foi.

4. - Foi vivante du nouveau-né baptisé qui n’en a pas conscience.

5. - Foi vraie (in voto) et vivante de quiconque est en état de grâce aux yeux de Dieu et recherche de tout coeur la vérité, sans professer la foi catholique14.

6. - Foi vraie (explicite) et vivante du catholique en état de grâce.

24. - Il n’est pas hors de propos de souligner ici la simplicité de la démarche de la foi, que trop de théologiens ont malheureu sement embrouillée comme à plaisir, pour ainsi dire. Nous souscrivons pour notre part, aux affirmations suivantes qui met tent de la clarté dans le débat: « Qu’il puisse y avoir une foi purement naturelle à la parole de Dieu, tous les théologiens l’admettent, et le bon sens le dit » (Bainvel, La foi et l’acte de foi, Lethielleux, Paris, 1921, 3è éd.,

p. 43). - « Une théorie de la foi n’est pas fragile » pour ne pas reposer sur « la distinction » à établir entre « foi naturelle et foi surnaturelle » (op. cit., p. 143).

Est-ce à dire que la surnaturalité de la foi ne soit pas à considérer? Evidemment non, mais elle ne détruit pas le fonc tionnement naturel de l’intelligence. Il importe et suffit de la bien entendre.

25. - L’analogie de la foi (Léon XIII, D. Sch., 3283, — Pie XII,

D. Sch., 3826) nous invite à ne pas cloisonner les questions théo logiques. La problématique des rapports de la nature et de la surnature est évidemment foncière et centrale. Nous en avons longuement traité à propos de la fin dernière et du péché de l’Ange1S. Pour éviter là d’inextricables confusions, il est avant tout nécessaire de saisir ce qu’ont si justement noté les Sal manticenses:

« [...] Deus clare visus, sive ut est Trinus et Unus, sive ut est Unus et prima causa, est obieetum supernaturale et superexcedens, ac improportionatum respectu creaturae intellectualis [...] » 16.

Cette évidence fondamentale nous donne de pouvoir clai rement distinguer le sur-naturel « de l'Acte pur », c.-à-d. tout ce qui ressortit à la connaissance naturelle, spéculative et morale de la sur-nature divine, infiniment au-dessus de toute nature, créée et créable, et le surnaturel « théologal », c.-à-d. tout ce qui, révélé et révélable, concerne au double point de vue spéculatifconceptuel et vital-existentiel, le mystère trinitaire et sa parti cipation de grâce 17.

Dieu, quant à nous, ne peut donc pas ne pas être sur-naturel, sa nature étant infiniment au-dessus de toute nature créée ou créable. Ainsi l'autorité divine est-elle donc toujours et par dé finition une autorité sur-naturelle. La Trinité est Dieu et ne peut donc pas avoir plus d’autorité que Dieu.

« L’autorité de Dieu, même naturellement connue, est en soi la même que si elle était surnaturellement saisie: il n’y a qu’une auto rité divine, toujours infinie de valeur [...] Dieu est vrai, Dieu est toutpuissamt et ce ’ tout ’ n’exclut rien. Qu'il me dise ce qu’il voudra, je le croirai » (Foi, 174)18.

>5 Voir Du péché de Satan et de la destinée de l’esprit d’après saint Thomas d’Aquin, in Etudes Carmélitaines, vol. Satan, mai 1948, notamment pp. 76-79, — Réflexions sur le péché de l’Ange [I], in Ephemerides Carmeliticae, 8 [1957],

dans Le Pèche de l’Ange, peccabilité, nature et surnature (en collaboration avec

divine, toujours infinie de valeur ’ » (Le problème de l’acte de foi, données tra ditionnelles et résultats des controverses récentes, Warny, Louvain, 1958, 3è éd.,

clair-obscur intellectuel, — Naturel et Surnaturel, Desclée de Brouwer, Paris, 24 PHILIPPE DE LA TRINITÉ

En bref, de même que l’homme a le désir naturel, inefficace, inexigeant, de la vision béatifique, de même lui est-il naturel de pouvoir saisir la valeur irrécusable de l'autorité sur-naturelle de Dieu qui ne peut ni se tromper ni le tromper. Dieu est l’unique auteur des ordres complémentaires de la nature et de la grâce et il n’y a pas à distinguer là l’autorité de Dieu auteur de la nature de l’autorité de Dieu auteur de la grâce: il s’agit de la seule et même autorité, qui ne peut pas ne pas être, quant à nous, « sur-naturelle ». Mais ce point essentiel étant admis et retenu, l’on n’a pas terminé, pour autant, d’analyser la surnaturalité de l'acte de foi, car celle-ci ressortit avant tout au surna turel « théologal ».

1934, chap. V, La surnaturalité de la foi, pp. 254-286.

La réaction du P. Garrigou-Lagrange à mon article de 1937 fut très négative.

III. - SURNATURALITÉ DE LA FOI

1. - L’examen critique d'un pseudo-conflit

26. - Le I Concile du Vatican définit la foi en ces termes:

« Hanc vero fidem quae humanae salutis initium est, Ecclesia catholica profitetur virtutem esse supernaturalem, qua, Dei aspirante et adiuvante gnatia, ab eo revelata vera esse oredimus, non propter intrinsecam rerum veritatem naturali rationis lumine perspectam, sed propter auctoritatem ipsius Dei revelantis, qui nec falli nec fallere potest. ' Est enim fides, testante Apostolo, sperandarum substantia rerum, argumentum non apparentium ’ [Hebr., 11 1] » (D. Sch., 3008).

Voici le canon correspondant:

« Si quis dixerit, rationem humanam ita independentem esse, ut fides ei a Deo imperari non possit: anathema sit » (D. Sch., 3032).

27. - Comme on le sait, un grand débat divise les théologiens au sujet de l'autorité de Dieu, motif proprement surnaturel de l'acte de foi théologale. D’un côté les thomistes et les suaréziens, de l’autre les scotistes et les molinistes. Nous en avons donc traité en Foi, pp. 168-179.

Pour le rappeler brièvement, les premiers affirment, les seconds nient que l’acte de foi théologale ait « un objet et un motif proprement surnaturels et, partant, essentiellement inac cessibles à la lumière de la raison et à l’énergie de la volonté aidées seulement d'une grâce actuelle » (art. cit., 168).

Que la foi vraie nous donne de connaître conceptuellement des vérités substantiellement surnaturelles et que la foi vive soit elle-même une réalité substantiellement surnaturelle, nous ne le mettons pas en doute un seul instant19. Cela dit et main-

Garrigou-Lagrange, Le sens du mystère, déjà cité, chap. IV, Deux formes très différentes du surnaturel: le miracle et la grâce, pp. 234-253.

26 PHILIPPE DE LA TRINITÉ

tenu, voici, croyons-nous, les points faibles des deux courants qui s'opposent: « Les thomistes sont portés à méconnaître les possibilités de la raison et de la grâce actuelle sur le terrain des faits; ils établissent une distinction assez artificielle, entre l'autorité di vine reconnue par la raison comme digne de toute créance et la voix du Père, vocem Patris, témoignage surnaturel que saisiraient seulement les croyants fidèles à la grâce; sur le plan psycholo gique, leurs conclusions semblent bien près de fausser l’équilibre rationnel d’un ensemble déjà complexe et délicat, sous peine d'être simplement inutiles, pour ne pas dire inexistantes » {art. cit., 175).

Voici comment s’exprimait le P. Lacordaire dans la chaire de Notre-Dame de Paris:

« Ce qui se passe en nous quand nous croyons est un phénomène de lumière intime et surhumaine. Je ne dis pas que les choses exté rieures n’agissent pas sur nous comme motifs rationnels de certi tude, mais l’acte même de cette certitude suprême dont je parle, nous affecte directement comme phénomène lumineux; je dis plus, comme un phénomène translumineux... S’il en était autrement comment voulez-vous qu’il y eût proportion entre notre adhésion, qui serait naturelle et rationnelle, et un objet qui surpasse la nature et la raison? »20.

Mais le Père Bainvel l’a écrit fort justement:

« Dire qu’il y a dans la foi surnaturelle, en tant même que foi, un élément inexplicable; faire consister cet élément en ce que dans la foi surnaturelle, il faut non seulement croire l’objet révélé, mais encore croire l’autorité qui révèle - et cela en tant qu’elle est motif de foi - recourir à je ne sais quelle vue obscure d’un Dieu parlant dans la nuée, c’est à tout le moins confondre des choses qu’il faudrait soigneusement distinguer: c’est par cette confusion rendre impos sible toute théorie psychologique de la foi; et c’est, je le crois, don ner au regard d’un incroyant et peut-être de quelques catholiques, à l’acte fondamental de notre religion, les apparences d’un faux mys ticisme... » (op. cit., '145446).

Quant aux scotistes et aux molinistes, observons ceci: « Les scotistes ne sont-ils pas amenés à nier ou à énerver le principe de la spécification par l’objet, ce qui est grave, et ne risquent-ils pas d’anéantir la surnaturalité de la foi qu'ils voudraient pour tant sauvegarder? » {Foi, 175).

20 17è Conférence de Notre-Dame, 1843, De la certitude supra-rationnelle ou mystique produite dans l’esprit par la doctrine catholique, éd. de Gigord, 1912,

t. II, p. 326.

## Notes

sance intégrale de la Vérité, il est essentiel de professer la foi catholique ro maine. Du point de vue du salut éternel personnel, il est essentiel de mourir en état de grâce, en étant ainsi au moins in voto, sinon in re, membre de l’Église, Corps mystique du Christ, sans laquelle il n’est point de salut possible » (62).
12 « Daemonum tides est quodammodo coacta ex signorum evidentia ; et ideo non pertinet ad laudem voluntatis ipsorum, quod credunt » (ibid., ad lm). « [...] Fides, quae est in daemonibus, non est donum gratiae; sed magis coguntur ad credendum ex perspicacitate naturalis intellectus » (ibid., ad 2m). « Hoc ipsum daemonibus displicet quod signa fidei sunt tam evidentia, ut per ea credere compellantur ; et ideo in nullo malitia eorum minuitur per hoc quoi credunt » (ibid., ad 3m). « Etsi aliquando aliquod bonum faciat [daemon], non tamen bene facit; sicut dum veritatem dicit ut decipiat; et dum non voluntarie credit et confitetur, sed rerum evidentia coactus » (I, 64, 2, ad 5m).
4. - Conclusion 1954, pp. 120 [1], Cette perspective est essentielle à notre thèse.
14 Les athées eux-mêmes ne doivent pas être exclus a priori de cette per spective. Se reporter à Lumen Gentium, n. 16 et à notre Dialogue avec le mar xisme? « Ecclesiam suam » et Vatican II, Éd. du Cèdre, Paris, 1966, La conscience athée, 38-42 avec renvoi à I-II, 89, 6. « Athée ou non, quiconque n’est pas débile mental du point de vue moral, sera éternellement heureux ou malheureux » (42). — Voir aussi Dieu de colère..., déjà cité, 63-64. L’athée « spéculatif » n’est pas a priori un athée « pratique ». Nos frères chrétiens séparés sont en communion de foi avec nous quant à certaines vérités, ■— qui plus, qui moins (voir Lumen gentium, n. 8; Unitatis redintegratio, nn. 3, 15, 22, 23. — etc.). notamment 69-72. Ce dernier article et les deux suivants consacrés au même sujet (Eph. Carm., 8 [1957] 315-375 et 9 [1958] 338-390 ont été reproduits in-extenso Charles Journet et Jacques Maritain), Beauchesne, Paris, 1961, p. 245.
18 Cursus theologicus, tract. II, disp. I, dub. IV, 61, Éd. Palmé, t. 3, p. 111. U Sur cette distinction capitale habituellement méconnue, voir notamment Le Péché de l’Ange, p. 64, note (1), pp. 114-117 et aussi 155, 156-158, 225-226. Elle nous paraît jouer de manière essentielle dans l’analyse de l’acte de foi pour y éviter de faux problèmes.
18 Au sujet de « l’explication proposée [par plusieurs théologiens dont le P. Garrigou-Lagrange] et qui distingue entre l’autorité de Dieu auteur de la na ture ou de l’ordre de la grâce, écrit R. Aubert, on ne peut qu’approuver le P. Philippe de la Trinité, par exemple, quand il objecte ’ il n’y a qu’UNE autorité p. 450). — Pour la thèse du P. G.-L. voir son ouvrage Le sens du mystère et le Il écrivit à mon Provincial, qui était alors le P. Louis de la Trinité (son ancien élève à l’Angelicum, le futur amiral Georges Thierry d'Argenlieu) que le jeune auteur de ces pages devrait retourner apprendre sa théologie et cesser d’écrire dans ce sens, sous peine de risquer un index représentant en l’occurrence une condamnation d’importance. Le P. Louis m’était personnellement très favorable, mais, homme d’expérience, il me tint à peu près ce langage: soyons prudents, l'index vous ferait un grand tort et vous suivrait toute votre vie; or, vous êtes jeune, écrivez donc sur d’autres thèmes et l’on verra dans quelques années... C’était sagesse. ■— La guerre éclata en 1939 et devait me donner d’autres préoc cupations. L'incident fut clos de la manière suivante. On décida d’accepter de publier une lettre adressée par le P. G.-L. au P. Bruno, directeur des Études Carméli- taines (vol. d’octobre 1937, pp. 17-18), lettre à laquelle je ne répondrais pas. On peut lire dans le mot d'introduction du P. Bruno que cette publication fut faite « d’accord avec le P. Philippe de la Trinité ». Je n’entendais pas capituler et n’aurais pas accepté cette expression si un écrivain de qualité ne nous avait donné l’assurance, au P. Bruno et à moi, que d’accord n’était pas en accord, - d’accord marquant seulement l’acceptation du fait de la publication, tandis qu’en eût marqué mon ralliement aux thèses du P. G.-L. Au cher P. G.-L. qui m’était sympathique (je l’avais rencontré à Rome avant 1931), je garde une très vive reconnaissance car il reste, en compagnie de Gilson, Le Rohellec, Marin-Sola et Maritain, l’un des auteurs de ce siècle qui ont le plus profondément marqué ma formation philosophique et theôlogique. J’avais particulièrement apprécié son ouvrage Le sens commun, la philosophie de l’être et les formules dogmatiques, (Nouvelle librairie nationale, Paris, 3è éd., 1922, pp. 391) qui fut en son temps pour moi une « révélation ».
15 Pour la distinction du surnaturel modal et du surnaturel substantiel, voir «. Par surnaturel, l’Église entend non seulement la réalisation proprement miraculeuse d’un phénomène physique ou spirituel (réalisation irréductible et supérieure à l’invention scientifique), mais encore un ordre ontologique, supra-sensible et supra-intelligible, dépassant dans son être même les forces, les exigences, les virtualités de toute créature dont l’activité n’aurait pas été mystérieusement surélevée. Perfectionnement qui n’était pas nécessaire: il au rait pu ne pas être donné » (Foi, 167).$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('050290e8-6db6-5d32-a6c6-664c4d829ef6:4', '050290e8-6db6-5d32-a6c6-664c4d829ef6', 4, $bl$Pages 25 à 32$bl$, $bl$C’est évidemment extrêmement grave, car le principe de la spécification par l’objet n'est qu’une application obvie de l’évi dence fondamentale de la métaphysique de l'acte et de la puis sance, potentia est AD actum.

28. - D'où la question: « Faut-il sacrifier les exigences de la métaphysique ou celles de la psychologie? Faut-il choisir? » (ibid.). Nous ne le pensons pas.

Il faut sauvegarder sans aucun doute le principe métaphy sique de la spécification par l’objet, mais il faut également res pecter le jeu psychologique de nos facultés, car la grâce ne détruit pas la nature: elle l’élève et l'ennoblit.

« A tout prendre la position thomiste et suarézienne pré sente un hiatus assez sensible entre les principes et la conclu sion effective. Le point de départ philosophique en est évident et nous ne songeons pas un instant à le mettre en doute, la portée du débat est exactement soulignée: c’est le réalisme on tologique de l’ordre surnaturel qui est en jeu, mais la réalisation semble bien pâle! Est-on plus avancé dans un camp que dans l’autre sur la richesse ontologique de la foi surnaturelle? [...] Le surnaturel préconisé n’est-il pas une pénombre bien mysté rieuse, un double inutile, un plaquage assez artificiel? » (art. cit., 175-176).

Il importe de le remarquer: les camps qui s'opposent ont une faiblesse commune: « Un signe caractéristique de la défi cience des camps opposés, c’est que le débat porte trop sur la seule révélation des mystères surnaturels, comme si cette pré sentation intellectuelle ne se distinguait pas du don effectif des richesses qu'elle nous dévoile, bref comme si la foi n'était qu’une vérité et non une vérité et une vie. Dieu ne se contente pas de nous révéler qu’il y a trois Personnes en Lui, que la grâce est déiforme et qu’elle a pour fruit les vertus théologales, il ne s’en tient pas là. Il nous assure que cette grâce et ces vertus nous ont été données; nous pouvons vivre en compagnie des Person nes divines et du seul point de vue de la foi, n'est-ce pas bien autre chose que d’élaborer des concepts analogiques et d’affirmer leur connexion? Si l’apologétique de l’immanence s'engage sur une voie qui l'apparente au subjectivisme et qui ne lui permet pas toujours de sauvegarder les exigences de la crédibilité, du moins souligne-t-elle heureusement qu'il ne faut pas réduire la foi à un conceptualisme surnaturel » (art. cit., 176)21.

a Sur « la prémisse de foi » dans le raisonnement théologique, on peut voir Marin-Sola, L’évolution homogène du dogme catholique, Éd. St-Paul, Fribourg, 28 PHILIPPE DE LA TRINITÉ

29. - Poussons plus avant notre critique: il s’agit d'un pseu do-conflit. « Voici la cause profonde du malentendu: tous admet tent que l’objet de la foi théologale est inclus dans le jugement lui-même (les uns affirmant, les autres niant, après examen, la surnaturalité de cet objet); or, sans aucun doute cette affirma tion n'est pas évidente par elle-même et il est aisé de démontrer positivement qu’elle n’est qu’un postulat gratuit. « Trois propositions incompatibles résument le débat: « Io La foi théologale a un objet substantiellement surnatu rel et inaccessible à la raison naturelle.

« 2° L’objet de la foi théologale est inclus dans le jugement de foi.

« 3° Le jugement de foi salutaire est accessible à la raison et à la volonté simplement aidées de la grâce actuelle » (art. cit., 176).

Il s’agit bien, en effet, de propositions incompatibles. « L’affirmation des deux premières propositions implique la négation de la troisième: dans la mesure où il inclut un objet inaccessible, le jugement n’est pas accessible. L’affirmation des deux dernières implique la négation de la première: dans la me sure où l’objet est accessible, il n'est pas substantiellement sur naturel.

« Il est clair que si l'on admet la deuxième proposition, il faut choisir entre la première et la troisième et c’est une alter native inéluctable parce que le même objet ne peut pas être à la fois substantiellement surnaturel et surnaturel d'une manière purement modale. Deux modalités pourraient être compatibles, seulement le surnaturel substantiel n'est pas une modalité. « Mais la deuxième proposition doit être rejetée car elle se trouve évincée par le simple jeu des autres qui s'imposent ri goureusement, l'une au nom du principe de la spécification par l’objet, l’autre comme un fait justifié par une analyse ration nelle » (177).

Comment dès lors résoudre le problème?

« Il faut partir de ce qu’il y a d’inattaquable et d'indépen dant dans les deux camps pour poser le problème: l’objet de la foi surnaturelle se doit d’être inaccessible à la raison naturelle; le jugement de foi surnaturelle est accessible à la raison natu-

tome I, 1924. n. 113, pp. 159-160 et n. 114, pp. 161-163. - Voir également Section V, L’évolution dogmatique par voie affective ou expérimentale, nn. 216-220, pp. 353- 372, et Section VI, Autres observations sur la voie affective, nn. 220 1-8. Ces pages font bien ressortir que la vie n’est pas d’ordre conceptuel.

relie et à la bonne volonté aidées de la grâce actuelle; en termes techniques il y a d’un côté du surnaturel substantiel, de l'autre du surnaturel modal; objet ou terme de foi théologale, jugement de foi, voilà bien deux réalités parfaitement distinctes, l’une n'est pas l’autre. Cette conclusion négative s'impose rigoureu sement. L’objet propre de la foi transcende le jugement et lui est irréductible » (177).

Chacun des deux camps défend une vérité inaliénable. Qu’on nous entende bien: il n’est question ni de minimiser ni de relativiser en un sens moderniste la valeur parfaitement objective de la visée intentionnelle des concepts analogiques qui nous permettent grâce au jugement de foi (impliquant la valeur des motifs de crédibilité, miracles inclus) d’exprimer par voie notionnelle les mystères les plus profonds, encore que ce soit de manière toujours inadéquate à la plénitude des réalités crues et visées. Il est seulement question de souligner ceci qui est l’évidence même: la richesse effective de l’inhabitation divine n’est pas de l’ordre des concepts.

« ' Quelle difficulté y a-t-il à distinguer dans le fait de la révélation un aspect extérieur accessible à la raison et un autre intime, accessible seulement à la lumière intérieure de la foi? '72. Aucune, mais il convient alors, au nom même de la logique, de rechercher le réalisme surnaturel de l’objet de la foi ailleurs que dans un jugement: le jugement contient seulement des no tions accessibles à la lumière naturelle de l'intelligence et leur connexion repose sur l’autorité de Dieu (manifestée par des signes accessibles à la simple raison). C'est du surnaturel modal et, il faut y insister, le surnaturel substantiel n’est pas une se conde modalité, c’est une réalité ontologique d'un autre ordre. On ne saurait se contenter de distinguer ici l’acte psycholo gique du terme qu'il atteint par visée intentionnelle, car l'intentionnalité est essentielle au jugement et cette distinction joue déjà dans l'ordre naturel. L’objet visé, la Trinité par exemple, est en soi substantiellement surnaturel, mais il n'est pas atteint d’une manière substantiellement surnaturelle dans le jugement à forme humaine » (177-178).

Répétons-le encore: « Toute la difficulté vient de ce qu’on a limité a priori la réalité de l’objet surnaturel aux cadres du jugement. On s’engage dans une double impasse en supposant le problème à moitié résolu. Puisqu’il est question pour les tho

22 G.-L., Le sens du mystère, p. 275.

30 PHILIPPE DE LA TRINITÉ

mistes de rechercher où se trouve l'objet de la foi dont l’exi stence leur est à bon droit certaine, pourquoi poser un postulat inévident qui enserre ce terme en des liens manifestement trop étroits et trop humains? Puisqu'il s'agit pour les scotistes de sauvegarder avant tout les exigences d'un fait, pourquoi s’interdire de recourir au principe de la spécification qui pourrait jouer sur un plan différent?» (178)23.

30. - En ce débat, les uns et les autres défendent de bonnes vérités, mais il les défendent mal. L’erreur qui leur est commune peut être ainsi formulée, nous l'avons dit: « L’objet de la foi théologale est inclus dans le jugement de foi ». Il est, certes, bien vrai que ce jugement atteint l'objet de la foi par visée in tentionnelle, mais cet objet n’est pas pour autant inclus dans ce jugement, car saint Thomas l'écrit très justement: « actus autem credentis non terminatur ad enuntiabile, sed ad rem: non enim formamus enuntiabilia, nisi ut per ea de rebus cognitionem habeamus, sicut in scientia, ita et in fide » (II-II, 1, 2, ad 2m). Dieu-Trinité n’est pas inclus dans mon jugement de foi. Ce jugement est vérité, mais vérité notionnelle, non vérité vécue, il n'est pas vie d’union divine: sans cesser d’être vraie, la foi peut être morte. « Le juste vit de foi » {Gai., 3, 11), oui, mais de foi vraie et vivante.

Le P. Bainvel avait très heureusement rappelé qu'à la suite de saint Paul et de saint Thomas, il faut voir dans l’acte de foi « une initiation à la vision béatifique » 24 et soulignait fort heu reusement qu’il fallait orienter dans ce sens la recherche de la solution. Or, la vision béatifique transcende évidemment l’ordre des concepts: « Dicere Deum per similitudinem videri est dicere divinam essentiam non videri, quod est erroneum » (I, 12, 2). Il en est de même de la foi vécue, de la foi vivante, en tant que foi. C'est là que réside l’essentiel. Il incombe donc à la théologie spéculative de valoriser la foi dans sa ligne spécifique intellec tuelle, par delà les concepts.

31. - Étant admis que l’autorité divine n'est, comme telle, ni naturelle ni surnaturelle (théologale) mais sur-naturelle, au

23 On trouvera in Foi, 178, une note critique sur les positions respectives du

P. Rousselot, s. j., du P. Gardeil, o. p., et du Cardinal Billot, s. j., note dont nous pensons encore qu’elle illustre et confirme notre point de vue. Le système de la double crédibilité du P. Gardeil nous paraît typique de ce que peut être une explication théologique artificielle.

24 La foi..., déjà cité, p. 161.

niveau de l'acte pur, il n’y a aucune difficulté particulière à re connaître que le jugement de foi soit accessible à la raison, sans pour autant infirmer le principe de la spécification par l'objet, et il n'y a plus aucune nécessité de voir dans le ju gement de foi, au nom de ce principe, un mystère spécifiquement théologal, qui relèverait alors logiquement de notre état de grâce.

Scotistes et thomistes peuvent donc conserver pacifique ment les vérités qu'ils défendent, sans avoir pour autant à se heurter: jugement de foi, accessible..., principe de la spécifica tion, intangible...

Mais le problème le plus profond de l’analyse de la foi n’est alors qu'esquivé car ce problème théologique ne concerne pas le jugement de foi (la vérité de la foi), mais la vie de la foi (la foi vivante en tant que foi vécue). La vie surnaturelle ne peut pas être l’apanage de la seule volonté: l’intelligence y a sa part, et c’est une part essentielle. C’est là que nous nous opposons aux thomistes et aux scotistes sur l’affirmation qui leur est commune (l'objet de la foi est inclus dans le jugement de foi) et qui de vrait logiquement les porter, pensons-nous, à identifier la pos session de la vérité sur la foi dans les jugements de foi avec la communion à Dieu, vivante, personnelle et intellectuelle de l’ordre théologal effectivement donné, — en bref, à bloquer la vérité et la vie de la foi, ce qui ne peut pas être. Une foi vivante, saisie de Dieu obscure et vitale, ne peut être incluse dans un jugement d’ordre notionnel: elle relève d’un autre ordre, au sens pascalien du terme.

Thèse

32. - Il faut en arriver à nier l’identité d’un seul et même habitus intellectuel pour la foi vraie et pour la foi vivante dans la ligne même de la foi vivante. Il s’agit là, certes, d’une thèse délicate à formuler car elle fait craquer certains cadres tradi tionnels et d’une thèse d’autant plus discutable qu'elle dépasse l’enseignement de saint Thomas d'Aquin et, sauf erreur, de tous les théologiens scolastiques. Nous la tenons néanmoins pour vraie et essaierons de nous en exprimer le moins mal possible en présentant d’abord notre argumentation, en discutant cer 32 PHILIPPE DE LA TRINITÉ

tains textes de saint Thomas d’Aquin, et en montrant que, si nouvelle soit-elle, cette doctrine ne contredit en rien le concile de Trente, bien au contraire. Puis nous relirons l’Écriture25. Afin d’éviter tout malentendu, précisons clairement ceci: nous ne rejetons pas la thèse de saint Thomas sur l’identité de l’habitus foi vraie — foi vive, telle qu’il la présente, au niveau de la foi vraie conceptuelle ou notionnelle (c’est-à-dire de la foi vraie qui s’exprime en notions conceptuelles): cette thèse nous la retenons positivement et intégralement, mais elle doit, pen sons-nous, être complétée de la manière suivante: la foi vive im plique, en outre, l’habitus d'une foi vive ab intrínseco, en tant que foi, dans la ligne même de l'intelligence, — habitus distinct « quoad genus naturae » de celui de la foi vraie conceptuelle, in formée ou non par la charité, habitus qui est à la lumière de gloire ce que le gland est au chêne. La foi vraie et vive recouvre donc ainsi deux habitus harmonieusement complémentaires: ce lui de la foi vraie conceptuelle, et celui de la foi vive transcen dant l’ordre des concepts. En se plaçant au point de vue du constitutif intrinsèque (genus naturae) de ces deux habitus, la charité est accidentelle par rapport au premier dont elle est séparable (comme l’enseigne saint Thomas), tandis qu’elle est essentielle au second (dont nous pensons qu’il s’impose): la charité en est, en effet, absolument inséparable, encore qu’elle en soit distincte.

Telle est la doctrine personnelle que nous voudrions ex poser.

25 Dans Le problème de l’acte de foi, déjà cité, au chapitre VI, Tour d'horizon contemporain, article V, Varia, R. AubErt expose de manière très objective pp. 637-640 notre article Foi (voir aussi pp. 86 et 450). Il voit en cet essai de jeu nesse « quelques pages originales » et le classe parmi « diverses études récentes, qui ne se rattachent, immédiatement, à aucun des courants analysés jusqu’à présent » (623). Les prudentes réserves de l'A. ne nous ont en rien découragé, bien au contraire. A ses yeux notre thèse implique une « dichotomie radicale » qui représente quant à « la solution des difficultés du problème de l’acte de foi » « une capitulation à laquelle on ne pourrait se résoudre que si aucune autre solution ne se révélait possible » (639). Or, c'est bien ce que nous pensons, sauf à faire quelque réserve sur l’expression de « dichotomie radicale », car il est impensable et impossible qu’un sujet possède la foi vivante s’il n’est pas, sinon en possession, du moins en recherche sincère de la vérité et aussi de sa mise en oeuvre dans sa vie morale (Rom., 2, 12-16). L’A. ajoute d’ailleurs: « On retien dra cependant la question, très nettement posée, de savoir si la foi morte est vraiment de même nature que la foi vive et s’il n’y aurait pas entre les deux une distinction spécifique. Il faut en effet prendre en considération l’objection formulée contre la thèse thomiste: ’ Il semble impossible que l’âme en état de péché mortel jouisse d'un don substantiellement surnaturel en relation avec la vision béatifique ’ (p. 186). Le problème mériterait un examen approfondi » (639-640).

Argumentation.

33. - De manière positive et constructive le lignes de force de notre argumentation théologique peuvent être esquissées de la manière que voici, en fonction des thèses exposées en Union hypostatique et en Filiation adoptive.

1) « Pour expliquer la vie surnaturelle de la foi par son objet, il faut dépasser le plan notionnel des concepts et de l’ac tivité du jugement, mais demeurer dans la ligne de l'intelligence car la foi est une vertu intellectuelle; il faut aller jusqu’à la saisie ontologique et immédiate de Dieu tel qu’il est en soi. Cette conclusion s’impose rigoureusement. Pour obtenir un terme sub stantiellement surnaturel il faut remonter jusqu'à la Vérité sub sistante: elle seule est infiniment transcendante en raison de l’identité réelle de l’essence et de l’existence qui la caractérise, tandis que tout objet intelligible dont la nature n’est pas l’exis tence demeure accessible à l'esprit qui lui est proportionné. Pour saisir ce terme autrement que par analogie, l’intelligence doit donc entrer en relation directe avec lui, et cette relation réalise un assentiment foncièrement surnaturel dont l’assenti ment obscur du jugement de foi n'est qu'une faible image » (Foi, 179-180).

2) Atteindre Dieu en soi, c'est atteindre Dieu Trinité.

« Dieu le Père, c’est Dieu tout entier, mais à Sa manière. Dieu le Fils, c’est encore Dieu tout entier, le même Dieu — il n’y a qu’un Dieu — ‘ mais à Sa manière. Dieu le Saint-Esprit, c’est encore Dieu tout entier, le même Dieu, mais à Sa manière. La Divinité est unique et réalisée en trois Personnes. Nec minoratur in singülis, nec augetur in tribus. Vie naturelle et vie surnaturelle ne sont pas en Dieu, du point de vue de Dieu, deux vies réellement distinctes. Il n’y a en Dieu qu’une seule vie, et c’est la vie des trois Personnes. Ce sont les Personnes qui dominent, qui priment; si l’on peut ainsi s’exprimer, elles ne sont pas pour la nature, mais la nature est bien pour Elles. Elles sont d’ailleurs l’une en l’autre au sein même de cette nature infiniment parfaite et réellement identique à chacune d’elles » (Re cherche, 146).

On se reportera là aux articles où saint Thomas se demande Utrum divinae naturae conveniat assumere (III, 3, 2) et Utrum natura possit assumere abstracta personalitate (art. 3). Cet en seignement est des plus précieux et peut être ainsi résumé: Dieu étant et vivant en Trois Personnes, nous pourrions, dans l'igno rance de ce mystère, croire que Dieu assume, comme Dieu, une 34 PHILIPPE DE LA TRINITÉ

nature humaine, mais il est impossible en réalité que ce soit Dieu qui assume « abstracta personalitate » car Dieu n’est Dieu que dans le Père et le Fils et le Saint-Esprit. Si Dieu assume une nature, c’est donc l’une des personnes divines qui le fait26. Or, cela vaut aussi de notre grâce d’adoption, participation ontologique de la Filiation du Verbe, ad Patrem. C’est toute la thèse exposée en Filiation adoptive et c’est là que nous nous séparons de saint Thomas qui affirme ici le contraire:

« Assumptio quae fit per gratiam adoptionis, terminatur ad quamdam participationem divinae naturae secundum quamdam assimilationem ad bonitatem illius [attribut divin commun aux Trois], secun dum illud 2 Petr. 1: Ut divinae consortes naturae, etc., et ideo huiusmodi assumptio communis est tribus personis ex parte principii, et ex parte termini: sed assumptio, quae est per gratiam unionis, est communis ex parte principii, non autem ex parte termini, ut dictum est » (III, 3, art. 4, ad 3m).

Nous affirmons au contraire que notre grâce d’adoption est participation de la nature divine non abstracta personalitate Filii, c.-à-d. de la nature divine prout in Filio. Nous sommes donc vraiment Filii in Filio et non appropriate comme le vou drait III, 3, 5, ad 2m.

3) Il relève donc pour nous de l’évidence que les vertus théologales vivantes doivent être des participations d’intelli gence et de volonté à la vie intra-trinitaire et cela en vertu du principe operari sequitur esse. En d’autres termes, les vertus sont fonction de la grâce. Une grâce, participation de la Fi liation du Verbe, appelle donc des vertus théologales s’épa nouissant au niveau des relations intra-trinitaires. C’est ainsi, et ainsi seulement, que notre vie d’union à Dieu relèvera d’un réalisme vital, ontologique, substantiellement surnaturel et vraiment trinitaire.

4) Si la charité théologale nous donne vraiment le Saint- Esprit, — et elle nous le donne, — la foi vivante se doit de nous donner le Verbe de Dieu, à l’obscur, mais réellement, sinon il y aurait comme un décalage inexplicable entre la vie de foi et la

26 L’on peut voir encore l’article 4, Utrum una persona possit sine alia na-

Utrum quaelibet persona divina potuerit humanam naturam assumere (la ré

## Notes

2. - Foi vraie - foi vivante turam creatam assumere (saint Thomas le dit clairement: « id quod pertinet ad rationem termini, convenit ita uni personae, quod non alii ») et l'article 5, ponse est affirmative).$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('050290e8-6db6-5d32-a6c6-664c4d829ef6:5', '050290e8-6db6-5d32-a6c6-664c4d829ef6', 5, $bl$Pages 33 à 40$bl$, $bl$vie d’amour. Au plan du surnaturel substantiel, le sujet serait en relation avec Dieu ontologiquement par la volonté, mais en serait privé dans l’intelligence, ce qui constituerait une anomalie. A l’instar de la charité par rapport au Saint-Esprit, la foi vivante est donc un don substantiellement surnaturel, de l’ordre de l’intelligence, par manière de participation à la procession de Sagesse, bien au delà de l'ordre des concepts.

5) A l’instar de la lumière de gloire, don créé, qui renforce et dynamise l’intelligence, sans être un concept, car tout con cept ferait écran entre Dieu et nous, le don ineffable de la foi substantiellement surnaturelle, relation vivante au Verbe de Dieu, se définit comme semence, comme exigence, de la lumière de gloire. C’est pourquoi, s’il meurt, le nouveau-né baptisé jouit sans délai de la plénitude de Dieu.

« D’après de nombreux Pères et Docteurs... de l’Église » la foi et la vision béatifique ont « une relation intime... une continuité esssentielle. Clément d'Alexandrie définit la foi me anticipation (TiqôXrj^iç), et comme il cite immédiatement la définition célèbre (Heb., XI), on peut conclure qu’il entend une anticipation de l’éternelle contem plation de Dieu que nous espérons... Saint Augustin citant la deu xième épître aux Corinthiens (Per jïdem enim ambulamus et non per speciem), explique ainsi le mot species: 'Cette pleine vision qui est le souverain bonheur ’ et il ajoute: ' Vous me demandiez quels sont le premier et le dernier terme, les voici: inchoari fide, perfici specie '... Saint Pierre Ghrysologue compare la foi à la fleur et la future vision au fruit; le fruit est le développement de la fleur, mais il met fin à la fleur. Saint Bernard définit la foi 'un avant-goût de la vérité non encore mise au grand jour'. Saint Thomas, employant le même mot: Fides praelibatio quaedam est illius cognitionis quae in fu.tu.ro beatos faciet » (DTC. art. cit., c. 363). Bref, « qui. pourra dire l’ineffable perfection de cette vertu?... Elle est... du même ordre que la vision béatifique» (DTC., art. cit., c. 368)21.

6) Cette foi vivante est comme le substrat ontologique de l'oraison contemplative qui, sous la motion des dons du Saint- Esprit, par delà le sentiment, n’est pas affaire de la seule vo lonté, in caritate, mais aussi, et d’abord en un sens, de l'intelli gence, in fide. Le contemplatif rencontre le tout de Dieu dans le rien des créatures. Ce sont de très nombreux passages de saint Jean de la Croix qu’il faudrait là retranscrire. Les amis du saint les connaissent bien. Ils sont relatifs à la connaissance de Dieu

n Voir Alfaro, Supernaturalitas fidei... déjà cité, pp. 776-779.

36 PHILIPPE DE LA TRINITÉ

amoureuse, générale et confuse et relatifs à la foi seule moyen d’union divine. C'est un aspect foncier de sa doctrine spirituelle28.

34. - La foi vraie demeure, comme telle, dans ses propres perspectives, une richesse surnaturelle inappréciable pour la quelle nous devons être prêts à donner notre vie.

« Multifariam multisque xnodis olim Deus loquens patribus in prophetis, novissime diebus istis locutus est nobis in iFilio, quem con stituât heredem universorum, per quem fecit et saecula » (Hebr., 1, 1). « Benedictus Deus et Pater Domini nostri Iesu Christi, qui benedixit nos in omni benedictione spirituali in coelestibus in Christo, sicut elegit nos in ipso ante mundi constitutionem, ut essemus sancti et immaculati in conspectu eius in caritate. Qui praedestinavit nos in adoptionem filiorum per Iesum Christum in ipsum, secundum propositum voluntatis suae. In laudem gloriae gratiae suae, in qua gratificavit nos in dilecto Filio suo » {Eph., 1, 3-6).

Sans la foi vraie, nous serions dans l’ignorance des richesses de la foi vivante, et c’est tout dire de sa noblesse au plan de l'in telligence, mais un abîme sépare l’une de l'autre car s’il peut y avoir foi vraie sans charité, il n'y a jamais charité sans foi vi vante: « Fides quae per caritatem operatur » (Gai., 5, 6).

« Si linguis hominum loquar et angelorum, caritatem autem non habeam, factus sum velut aes sonans, aut cymbalum tinniens. Et si habuero prophetiam, et noverim mysteria omnia et omnem scientiam; et si habuero omnem fidem, ita ut montes transferam, caritatem autem non habuero, nihii sum» (1 Cor., 13, 1-2).

La foi vraie, foi d'autorité sur-naturelle, est spécifiée tant par le motif d’autorité d'où elle procède (Deus verax) que par les vérités d’ordre substantiellement surnaturel qu’elle atteint au plan de l’intentionnalité intellectuelle. Ainsi sommes-nous certains de croire à la Trinité, par amour et par respect de l’autorité divine de Notre-Seigneur Jésus-Christ, mais la foi vraie n’est pas, en soi, comme telle, un don de vie substantiellement surnaturelle.

35. - Revenons aux objections, selon nous décisives, que nous soulevons contre la thèse classique de l’unique habitus intellectuel de foi morte ou vivante.

1) Cette thèse « inclut la curieuse anomalie d’une vertu substantiellement surnaturelle qui, infusée en même temps que la grâce sanctifiante, devrait semble-t-il disparaître avec elle et pourtant demeure sans elle, puisque seul le péché d’infidélité, et non pas tout péché mortel, nous prive de la foi vraie, de la foi intentionnelle » (Foi, 186, note 2. - Foi intentionnelle équivaut ici à foi conceptuelle).

2) « Il semble impossible que l’âme en état de péché mortel jouisse d’un don substantiellement surnaturel en relation intime avec la vision béatifique (don qu’il faudrait inversement refuser, en bonne logique, à l'infidèle en état de grâce) » (ibidem).

Il est certain que l’infidèle qui meurt en état de grâce avec une foi implicite jouira de la vision béatifique, tandis que la possession de la foi vraie explicite ne suffit pas à préserver de la damnation le théologien qui meurt en état de péché mortel. La thèse de l’unique habitus foi vraie - foi vive implique donc que la foi n'est alors jamais, comme telle, en tant que foi, un don substantiellement surnaturel29.

Textes de saint Thomas.

36. - Sans chercher à être exhaustif, passons à l'examen de quelques textes capitaux de saint Thomas d’Aquin et d’abord à l’article de la Somme où le Docteur se demande Utrum fides informis possit fieri formata vel e converso (II-II, 4, 4).

La réponse est nettement formulée:

29 Au sujet de quelques objections que l’on peut nous faire, voir Foi, 187, note 3. , Quand nous disons que « le jugement de foi surnaturelle est surnaturel dans son mode et non dans sa substance », nous n’excluons pas, bien sûr, qu’il vise objectivement des réalités substantiellement surnaturelles, mais il n’est lui-même, en soi, une réalité substantiellement surnaturelle, ni dans l’assentiment psycho logique qui le constitue (ita est, credo), ni dans les concepts qu’il utilise: Un, Trine, — Personne, Nature, etc. {art. cit., 170). Croire comme il se doit, en la Trinité, dans la ligne de la fides vera, n’est pas vivre ipso facto de la vie trimtaire.

38 PHILIPPE DE LA TRINITÉ

On ne saurait être plus clair.

Dans le corps de l'article l’Aquinate rejette à juste titre la thèse de ceux qui tiennent que la foi morte est supprimée par la foi vive car la grâce ne peut pas venir exclure un don de Dieu (à savoir la foi vraie morte, en tant que foi vraie). Il rejette aussi la thèse de la coexistence des habitus de foi vera formata et vera informis, car, et c’est fort juste, Yhabitus de la foi vera informis serait alors otiosus, il ne servirait de rien. La chose est évidente pour deux habitus intellectuels uni voques, visant la vérité révélée par le moyen des concepts (et c’est à quoi pense saint Thomas), mais c’est justement ce que nous mettons en question pour répondre par la négative, car la fides viva intellectualis ne joue pas, selons nous, au plan des concepts. Elle est supra-conceptuelle, supra-notionnelle, elle n’est ni la fides vera, ni la charitas, mais elle surélève et ennoblit l’in telligence, de manière vitale et surnaturelle, comme la grâce sanctifiante le fait analogiquement pour le sujet vivant de la vie divine, et comme la charité le fait pour la volonté. Estimant donc logiquement, de son point de vue, que l’habitus intellectuel de foi morte serait un doublet inutile, otiosus, de l’habitus de foi vivante, saint Thomas peut ainsi résumer sa position:

Majeure: « Cum autem fides sit perfectio intellectus, illud per se ad fidem pertinet quod pertinet ad intellectum: quod autem pertinet ad voluntatem, non per se pertinet ad fidem; ita quod per hoc fidei habitus possit diversificari ».

Mineure: « Distinctio autem fidei formatae et informis est secundum id quod pertinet ad voluntatem, id est secundum charitatem, non autem secundum illud quod pertinet ad intellectum ».

Conclusion: « Unde fides formata et informis non sunt diversi habi tus » (art. cit., c.).

Ad maiorem. - Cette majeure est l'évidence même. La foi se réfère essentiellement, per se, à l’intelligence, elle est per fection de l’intelligence.

Ad minorem. - C'est précisément ce que nous mettons en question. Que la foi vive soit toujours accompagnée de la charité, cela est hors de discussion, mais la question que nous posons est celle de savoir si la foi viva est intrinsèquement distincte de la foi vera, tout en étant, l'une et l’autre, « perfectio intellectus », « per se pertinens ad intellectum », Tune au plan conceptuel, l’autre au plan d'une union mystérieuse au Verbe de Dieu, obs cure, oui, mais réelle et vivante, réalisant ainsi dans la nuit ce que la lumière de gloire réalisera dans la lumière.

Nous pensons que s’impose là une réponse affirmative.

37. - Des Sentences à la Somme théologique, la pensée du Docteur n’a pas varié sur ce point capital.

« n. 244. - Si ergo actus üdei formatae et informis considerentur secundum speciem naturae, sic sunt idem specie, quia speciem naturalem habet actus ex obiecto proprio.

« Si autem considerentur secundum esse moris, tune differunt secundum completum et incompletum in eadem specie; sicut actus quo quis facit iusta non ut iustus, et qui facit iusta ut iustus.

« n. 245. - Et similiter fides formata et informis in specie naturae sunt penitus idem; sed in specie moris differunt, non quasi in diversis speciebus existentes. sed sicut perfectum et imperfectum in eadem specie, sicut dispositio et habitus virtutis » (Scriptum super lib. III Sententiarum. dist. XXXII, quaest. III, art. 1, solutio III, Ed. Lethielleux, Paris, 1933, pp. 745-746).

Saint Thomas iunior exprime donc déjà très clairement son intuition fondamentale concernant la foi: autre en est la species naturae (croire) autre en est la species moris (bien croire sous l’impulsion de l'amour de charité) et cette distinction est évidemment à retenir au plan de la foi vraie, même si l’on pense que la species naturae de la foi vive transcende celle de la foi vraie.

38. - Arrêtons-nous maintenant à la question disputée De Veritate, q. 14, art. 7, Utrum sit idem habitus fidei informis et formatae.

Au corps de l’article, saint Thomas expose d’abord, pour les écarter, les deux thèses que voici:

\) P re m iè re thèse. L’habitus de foi informe ne devient jamais formatas (foi vivante), car il disparaît à l'arrivée de la grâce sanctifiante et de l'habitus de la fides formata.

Mais saint Thomas remarque à juste titre que cela ne peut pas être pour les deux raisons suivantes:

a) Rien n’est chassé que par son contraire, si donc la fides formata chassait la fides informis, cela signifierait que le ca ractère d’informis serait essentiel à la fides informis. Celle-ci serait donc alors per essentiam suam malus habitus. Or cela ne peut pas être car même informis, la foi, comme foi, est encore 40 PHILIPPE DE LA TRINITÉ

un don de Dieu. Il n’y a donc aucune raison pour que la fides informis soit chassée par la fides formata, en tant que fides vera, — ce que nous admettons parfaitement.

b) Lorsque quelqu’un pèche mortellement, il perd la grâce de la fides formata, mais il a encore la fides informis. Or, il n’est pas probable que la perte de la fides formata puisse entraîner le don de la fides informis, car le sujet se serait alors disposé à recevoir un don de Dieu du fait même de son péché. Ce serait une inchoérence.

2) Seconde thèse. D’autres disent qu’à l’arrivée de la charité, non tollitur habitus, sed tantum actus fidei informis. Mais cela non plus ne peut pas être admis pour les trois raisons suivantes:

a) L'habitus de la fides informis demeurerait otiosus.

b) L'acte de foi informis n'est pas essentiellement contraire à l’acte de la foi formata, du point de vue de la foi. Il ne peut donc pas être empêché par lui.

c) Les deux habitus n’ont pas à coexister avec leurs actes respectifs, car la fides formata peut faire tous les actes de la fides informis.

Pour autant que fides informis et fides formata sont envi sagées toutes les deux au seul plan conceptuel, ces raisons sont évidemment convaincantes.

Voici la conclusion de saint Thomas:

« Et ideo dicendum cum aliis, quod fides informis manet adveniente caritate, et ipsamet formatur, et sic sola informitas tollitur ».

C’est très clair et c’est très vrai au sens où l’entend saint Thomas.

Suit alors une explication qui repose sur la distinction qui peut être établie entre les habitus soit du point de vue de leur objet, — et ils diffèrent alors essentiellement (la vue diffère de l’ouïe), — soit du point de vue de leur mode d'action, — et ils différent alors comme le plus parfait et le moins parfait (une vue meilleure l'emporte sur une vue moins bonne). L’applica tion qui en est faite est la suivante:

« Fides autem formata et informis non differunt in obiecto, sed solum in modo agendi. Fides autem formata perfecta volúntate as sentii primae veritati; fides autem informis imperfecta volúntate. Unde fides formata et informis non distinguuntur sicut duo diversi habitus, sed sicut habitus perfectus et imperfectus. Unde cum idem habitus qui prius fuit imperfectus, possit fieri perfectus, ipse habitus fidei informis fit formatus ».

39. - Cette distinction entre foi morte et foi vivante est évi demment valable au double plan dogmatique et moral en fonc tion de la charité théologale et il n’est pas inutile d'y insister à la lumière d’autres textes de saint Thomas en cette même ques tion De Veritate, pour bien montrer que notre thèse personnelle sur la fides viva ne porte pas la moindre atteinte à cet enseigne ment: au plan vécu, la fides vera conceptuelle n’est pas la même pour autant qu’elle est ou qu’elle n’est pas informée, c’est-à-dire animée du dedans par la charité théologale, mais en quel sens? Saint Thomas s'en exprime avec une parfaite clarté de la ma nière déjà indiquée.

Il y a dans la foi un élément de connaissance et un élément de volonté, celui-ci étant comme formel par rapport à celui-là:

« Cum igitus fides sit in intellectu secundum quod est motus et imperatus a volúntate, id quod est ex parte cognitionis est quasi materiale in ipsa; sed ex parte voluntatis accipienda est ipsius formatio. Et ideo cum caritas sit perfectio voluntatis, a caritate fides informatur » (De Veritate, qu. 14, art. 5. c.).

La charité n'entre pas dans l’essence de la foi mais elle donne à la foi sa perfection:

« Non dicitur esse forma fidei caritas per modum quo forma est pars essentiae, sic enim contra fidem dividi non pos set; sed in quantum aliquam perfectionem fides a caritate consequitur » (ibid., ad lm). « Id quod est perfectionis in fide a caritate deducitur; ita quod caritas habeat illud essentialiter, fides vero et ceterae virtutes, participative » {ibid.., ad 3m).

Cette perfection atteint non seulement l’acte mais l’habitus de foi:

« Cum caritas est in volúntate, eius perfectio aliquo modo redundat in intellectum: et sic caritas non solum actum fidei, sed ipsam fidem informât » (ibid., ad 9m).

Il s’agit donc d’une véritable information: la foi n’est vertu vera et perfecta que par la charité. Cette information anime la foi du dedans, si l’on peut ainsi exprimer. Saint Thomas écrit donc:

« Id quod ex caritate in fide relinquitur, est fidei intrinsecum, et 42 PHILIPPE DE LA TRINITÉ

hoc quomodo est fidei accidentale vel substantiale, infra dicetur » (ibid., ad 4m).

Voici la précision annoncée qui recouvre la distinction déjà citée (qu. 14, art. 7, in fine) entre l’objet et le modus agendi:

« Id quod fides ex caritate recipit, est sibi accidentale secundum genus naturae, sed essentiale prout refertur ad genus moris; et ideo per hoc ponitur in genere virtutis » {ibid., art. 6, ad lm)..

On se rappellera aussi ce que saint Thomas avait écrit pré cédemment dans le même sens:

« Fides non est in intellectu nisi secundum quod imperatur av olún tate, ut ex dictis patet. Unde, quamvis illud quod est ex parte voluntatis possit dici accidentale intellectui, est tamen essentiale fidei » (ibid., art. 3, ad 10m).

La Somme théologique ne dira pas autre chose:

« Fides formata et informis non différant specie, sicut in diversis speciebus existentes: différant autem sicut perfectum et imperfectum in eadem specie; unde fides informis cum sit imperfecta, non pertingit ad perfectam rationem virtutis » (II-II, 4, 5, ad 3m).

Saint Thomas professe donc bien l’identité de l’habitus in tellectuel de la foi vraie vivante ou morte, et nous en demeurons parfaitement d’accord au plan de la fides vera conceptuelle, mais il ne connaît aucun habitus spécifique de fides viva, d’ordre in tellectuel, à la fois distinct et inséparable de la charité, et c’est notre pierre d’achoppement.

40. - Répétons-le pour éviter toute confusion: telle que nous la présentons, la fides viva ne porte aucune atteinte à la fides viva d’ordre moral, telle que l’analyse saint Thomas: elle est d’un ordre qui la transcende, mais demeure avec elle en par faite harmonie.

Autre chose est pour le sujet qui croit d’assentir à des énon cés de foi, au nom de l’autorité divine, sans charité théologale, — autre chose est d’y assentir avec charité théologale et alors de participer en outre, dans la ligne même de l’intelligence, de manière obscure et vitale, à la seconde relation intratrinitaire, le « generari » du Verbe, Splendeur du Père. Cette foi vive ne diffère pas seulement par la charité de la foi conceptuelle: elle la transcende infiniment car elle dérive de la grâce sanctifiante

## Notes

28 Citons parmi les derniers ouvrages sanjuanistes Federico Ruiz-Salvador, o. c. d., Introducción a San Juan de la Cruz, B. A. C., Madrid, 1968', pp. 684. « Fides formata et informis non sunt diversi habitus » {art. cit., c.). « Ld quod facit fidem esse formatami vel vivam non est de essentia fidei » (ad 2m). « Per hoc quod fides formata fit informis, non mutatur ipsa fides, sed mutatur subiectum fidei quod est anima; quod quandoque qui- dem habet fidem sine charitate, quandoque autem cum charitate » (ad 4m).$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('050290e8-6db6-5d32-a6c6-664c4d829ef6:6', '050290e8-6db6-5d32-a6c6-664c4d829ef6', 6, $bl$Pages 41 à 48$bl$, $bl$in ipso intellectu, et ne peut dériver que d’elle. Elle est insépa rable de la charité, mais elle n'est pas la charité.

41. - Les grâces de lumière qui leur sont nécessaires ne sont, certes, jamais refusées à ceux que Dieu veut efficacement con duire à l’aperception des convergences d’indices probants qui font voir qu'il faut croire en Jésus-Christ et à son Église (que ce soit ou non de manière miraculeuse, — se reporter à l’hi stoire des grands convertis) et des grâces de bonne volonté aimante sont toujours données à ceux qui posent un acte de foi salutaire (fût-ce sans être adéquatement membres in re de l’Église du Christ, car nul ne sera condamné pour son ignorance invincible).

Mais la lumière requise pour la profession de foi catholique, peut demeurer sans la charité. « Il y a une illumination du Saint- Esprit affirmée par le concile d'Orange (D. R., 180, - D. Sch., 377) et le concile du Vatican (D. R., 1791, - D. Sch., 3010) et se peut-il que cette illumination reste sans effet formel dans l’intelligence du fidèle? » (G.L., Le sens du mystère, 268). Évidemment non, car cette illumination donne bien de voir qu’il faut croire, et bien croire. Mais elle n’est pas pour autant ni lumière de gloire, ni foi vivante (lumière obscure de contemplation).

Le Concile de Trente

42. - Le Concile de Trente oppose la richesse ontologique de la vie surnaturelle au courant de pensée nominaliste et luthérien. Rappelons quelques textes des chapitres 7, 8 et 15 du Décret sur la justification, du point de vue qui est ici le nôtre.

« [lustificatio] non est sola peecatorum remissio, sed et sanctificatio et renovatio interioris hominis per voluntariam susceptionem gratiae et donorum, unde homo ex iniusto fit iustus et ex inimico amicus, ut sit 'heres secundum spem vitae aeternae ’ (Tit., 3, 7)» (D. Sch., 1528). « Quamquam enim nemo posssit esse iustus, nisi cui merita passionis Domini nostri Iesu Christi communicantur, id tamen in hac impii iustificatione fit, dum eiusdem sanctissimae passionis merito ’ per Spiritum Sanctum caritas Dei diffunditur in cordibus ’ {Rom., 5, 5) eorum qui iustificantur, atque ipsis inhaeret (can. 11). Unde in ipsa iustificatione cum remissione peecatorum haec omnia simul infusa accipit per Iesum Christum, cui inseritur: fidem, spem et caritatem » (D. Sch., 1530).

Le texte dit explicitement, on l’aura remarqué, que, par la 44 PHILIPPE DE LA TRINITÉ

grâce, nous sommes insérés en Jésus-Christ. Or, Jésus est le Verbe fait chair: telle est donc bien notre grâce de fils adoptifs du Père en son Fils, en son Verbe.

Mais ici les horizons s'entr'ouvrent plus largement encore:

« Nam fides, nisi ad eam spes accédai et caritas, ñeque unit perfecte cum Christo, neque conporis eius vivum membrum efficit. Qua ratione verissime dicitur ' fidem sine operibus mortuam ' (lac., 2, 17 sqq.) et otiosam esse (can. 19) et ’in Christo Jesu neque circumcisionem aliquid valere, neque praeputium, sed fidem quae per caritatem operatur ’ (Gai., 5, 6; 6 ,15)» (D. Sch., 1531 )30.

Il convient de le souligner: c’est le terme de foi qui remplit la fonction de sujet des verbes unit et efficit: c'est la foi (vi vante) qui nous unit parfaitement au Christ et nous rend mem bres vivants de son Corps mystique:

« Hanc fidem ante baptismi sacramentum ex Apostolorum traditione catechumeni ab Ecclesia petunt, cum petunt fidem vitam aeternam praestantem (Rit. Rom., Ordo baptismi, n. 1 sq.), quam sine spe

30 Les textes suivants concernant la justification par la foi sont extraits de Concilium Tridentinum, Societas Goerresiana, Tomus XII, Herder, Friburgi Brisgoviae, 1930. Les théologiens cités y soulignent à leur manière, la distinction foi vraie — foi vivante.

« Non enfin fides pro adhesione tantum rebus credendis nos iustificare potest, quia mortua esse potest et obicem propter peccatum habet ad gratiam, sed cum homo peccatorum displicentiam habet credendo cum hac mysteriis ut supra. Hec fides secundum Augustinum [...] amorem includit et bonitatem, qua iustificamur. Aliud est autem fides propria et gratia, ut Augustinus habet [...] Prima pertinet ad intellectum, secunda ad affectum; prima vero fides, qua iustificamur, utrumque complectitur (92. Christoforus Patavinus, De iustificatione, III, vol. cit., p. 606, lignes 15-22).

« Dico quod hominem iustificari per fidem aliud non est quam fide impetrare charitatem, qua iuste vivat » (94. Hieronymi Seripandi, De iustificatione meditata commentatio, Pars sexta, Questio V, vol. cit., p. 630, lignes 25-26).

« ïustificatio fidei nunquam est nec esse potest sine iustificatione charitatis » (du même auteur, questio VI, ibidem, lignes 30-31).

« 15. Qui dixerit, fidem re esse idem cum caritate vel saltem sine ea esse non posse, anathema sit » (100. Doctrina iustificationis conscripta ad Alfonso

« Quamvis concurrant fides, spes, caritas, debes tamen ilia per se distinguere, et mox constabit, caritatem esse, quae iustificat etiam sine fide in Christo viatore et beatis, non autem fidem quae in daemonibus et sceleratis christianis inveniri potest. Ergo Deus magis respicit caritatem, quae inter tria est maior » (117. Alphonsus Salmeron, Ex epistola B. Pauli Apostoli ad Romanos [...] I, n. 2,

p. 729, lignes 11-14).

« Ilia fides (sine caritate) non potest dici neque viva nec mortua proprie; viva non est, quia caritate caret [...] Est tamen semianimata vel semiviva, quia procedit ex auxilio speciali Dei et aliqualis dilectionis motu, estque ut embryon vivens vitam sensitivam et aptum recipere vitam realem, quam infundit Deus [...] » (du même auteur, ibidem, n. 5, p. 730, lignes 43-49). et caritate Mes praestare non potest » (D. Sch., 1531).

«[...] Per fidem ideo iustificari dicamur, quia 'Mes est humanae salutis initium’ {S. Fulgentius, De fide, ad Petrum, n. 1), fundamentum et radix omnis iustificationis, ’ sine qua impossibile est placere Deo’ (He.br., 11, 6 et ad filiorum eius consortium pervenire» (D. Sch., 1532).

Mais il faut bien distinguer la vérité de la vie de la foi. A preuve, ce qui suivra:

Cap. 15. « Quolibet peccato mortali amitti gratiam sed non fidem ». « [... ] Asserendum est, non modo infidelitate (can. 27), per quam et ipsa Mes amittitur, sed etiam quocumque alio mortali peccato, quamvis non amittatur fides (can. 28), acceptam iustificationis gra tiam amitti» (D. Sch., 1544).

On remarquera la précision du canon 28:

« Si quis dixerit amissa per peccatum gratia simul et fidem semper amitti, aut fidem quae remanet, non esse veram fidem, licet non sit viva, aut eum, qui fidem sine caritate habet, non esse Christianum:

A. S. » (D. Sch., 1578).

Le Concile distingue donc clairement et certainement la vérité et la vie de la foi, — la foi vraie non vivante et la foi vraie vivante. Faisant évidemment abstraction de notre thèse affirmant un habitus de foi viva ab intrinseco, dans la ligne même de l’intel ligence, le texte conciliaire ne dit rien pourtant qui s'y oppose, et il y a plus: tel qu’il est rédigé, le texte s'entend mieux, à la lettre, dans notre perspective, que dans celle classique, que nous dépas sons, car, nous l'avons déjà souligné, c’est la foi vivante qui nous unit parfaitement au Christ et qui nous rend membres vivants de son Corps mystique. Nous l’entendons ainsi au sens le plus fort: la foi, en tant que foi, dès lors qu'elle est viva. La foi vive n’est jamais donnée sans la charité, mais, accompagnée de la charité, c’est bien la foi viva, en tant que foi, qui, par et dans l'intelli gence, nous vivifie en Jésus-Christ. Cette lecture possible du Concile de Trente donne le maximum de poids à ses affirmations littérales concernant la foi, sans porter pour autant préjudice à la charité. Et, inversement, nous ne pouvons nous empêcher de penser que le texte du Concile en est réduit à une significa tion par trop minime si, à la lettre, la foi qui unit au Christ et rend membres vivants de son Corps mystique est la même, en tant que foi, quoad genus naturae, qu’on soit ou non en état de grâce. En bonne logique, ce serait alors, à tout prendre, la seule charité (et non pas aussi la foi) qui nous vivifierait surnaturel- 46 PHILIPPE DE LA TRINITÉ

lement. Or, le Concile dit plus. Telle qu’elle est formulée, sa doctrine dépasse de beaucoup, pensons-nous, très objectivement, l'enseignement commun des théologiens d’alors et d’aujourd'hui. Il ne s’agit pas de prôner une foi qui vivifierait sans la charité, mais de retenir que le sujet surnaturellement vivifié vit aussi de foi en son intelligence et non pas seulement de charité en sa volonté.

Cette valorisation de la foi ne va en rien dans le sens de la fides fiducialis rejetée par le magistère de l’Église, mais elle met justement en relief le rôle essentiel et spécifique de la vertu théologale de l’intelligence dans l'oeuvre de notre justification.

Dans le Concile Vatican II on relèvera notamment les textes que voici:

« Nam labores apostolici ad id ordinantur ut omnes, per fidem et Baptismum filii Dei facti, in unum conveniant, in medio Ecclesiae Deum laudent, Sacrificium participent et cenam dominicain manducent » (Sacrosanctum Concilium, n. 10) « Unusquisque vero secundum propria dona et munera per viam fidei vivae, quae spem excitât et per caritatem operatur, incunctanter incedere debet» (Lumen gentium, n. 41).

En relisant l’Écriture.

43. - La méditation de l'Écriture nous confirme dans cette interprétation du concile de Trente. La foi n’y est certes pas minimisée: elle y est vérité, bien sûr, mais elle y est vie aussi et plus encore. La thèse d’une foi vive transcendant la foi vraie conceptuelle et morte, non seulement au double titre de l'espé rance vive et de la charité qui l’animent et l'informent, mais aussi en tant que foi, dans la ligne même de l’intelligence, permet donc de reconnaître au texte sacré un sens obvie, plus profond, littéralement exact.

Ayant pu tirer profit d’études exégétiques récentes et sans avoir, par ailleurs, la moindre préoccupation de justifier aucune thèse de théologie spéculative, le P. André de Bovis l’a très justement noté dans l’article Foi du Dictionnaire de Spiritualité: « Croire ce n’est pas seulement aborder Jésus de Nazareth et discerner le Fils de Dieu, c’est aussi entrer en communion avec lui. Sans doute, les écrivains sacrés qui le disent pensent à la foi animée par la charité, quae per caritatem operatur (Gai. 5, 6), mais il est remarquable qu’ils aient nommé la foi comme le moyen ou comme l'acte de l’union, puisque, en même temps, ils savent fort bien distinguer la foi et la charité. C’est ainsi que saint Jean écrit: ’ Qui confesse le Fils, possède aussi le Père’ (1 Jean, 2, 23)» (art. cit., col. 546).

44. - Saint Jean s’exprime ainsi:

« Qui crédit in Filium habet vitam aeternam)» (Jo., 3, 36).

« Si quis sitit, veniat ad me ( ngos /je) et bibat. Qui crédit in me ( êlç èuk ), sicut dicit Scriptura, flumina de ventre eius fluent aquae vivae. Hoc autem dixit de Spiritu, quem accepturi erant credentes in eum » (Jo., 7, 37-39).

Peut-on parler plus clairement de la relativité ( ttggç, eiç) de la grâce et de la foi à leur terme ( pe ), la Personne du Verbe, c’est-à-dire de notre insertion par la foi dans la vie trinitaire, insertion couronnée par le don du Saint-Esprit dans la charité?

Saint Jean écrit encore:

« Quod vidimus et audivimus annuntiamus vobis, ut et vos societatem habeatis nobiscum et societas nostra sit cum Pâtre et cum Filio eius Jesu Christo » (1 Jo., 1, 3).

La Bible de Jérusalem traduit ainsi: « Quant à notre com munion, elle est avec le Père et avec son Fils Jésus-Christ ». Or, se peut-il vraiment qu’une telle communion vivante, surnaturelle soit effectivement réalisée au plan de nos facultés par notre seule volonté et non aussi et d'abord en un sens par notre intelligence dans l'obscurité de la foi?

45. - Présentant la foi comme démarche unitive, le P. de Bovis se réfère à saint Paul mais surtout à saint Jean et il écrit dans l’article déjà cité:

« 1°. La foi est une démarche unitive, - Paul en a conscience et il affirme que la foi est une voie d’accès à Dieu (Rom., 5, 1; cf. Eph., 3, 11-12).

« Davantage, la foi fait du Christ l'habitant de l’âme chrétienne (Eph., 3, 16-17). Par lui-même, le langage du quatrième Evangile, ’demeurer dans ma parole ’, ’ me recevoir ’. ’ venir vers moi ’ (Jean, 1, 12, 40; 6, 37, 44-45; 5, 43), suggère une rencontre intime avec le Christ de la foi. En outre, dans la première épître, le verbe ’ connaître ’ prend chez Jean le sens d’une connaissance pénétrante, personnelle, unissante. Elle contient un moment mystique (1 Jean, 2, 20, 27; 4, 7; 5,20; of. iM.-E. Boismard, La connaissance de Dieu dans l'alliance nouvelle d'après la le lettre de saint Jean, dans Revue Biblique, t. 56, 1949,

p. 365-391. Un exemple suffira: ’Celui qui confesse que Jésus est le Fils de Dieu, Dieu demeure en lui et lui en Dieu’ (1 Jean, 4, 15; of. 2, 23).

48 PHILIPPE DE LA TRINITÉ

« Or, il est frappant que les termes employés ici pour désigner l’union par la foi sont ceux-là mêmes que le Christ prend dans l'Evangile pour désigner l’union eucharistique et que Jean utilise à son tour pour désigner l’union par la charité (Jean, 6, 56; 1 Jean, 4, 12-16). De plu-s, l’épître se clôt en affirmant de nouveau l'union au Fils de Dieu par la foi, -reprenant ainsi le thème amorcé dès le début (1 Jean, 5, 20; cf. 1, 3). Croire, c'est donc selon -saint Jean, donner un a-ssentiti-m-ent par lequel s’établit une véritable communion avec Dieu » (art. cit., col. 546-547).

46. - Nombreux sont les textes de saint Paul qui revêtent un sens littéralement plus vrai, plus réaliste, si l’on reconnaît quoad genus naturae à la foi vive, vertu théologale de l'intelli gence, une dignité intrinsèque analogue à celle de la charité, vertu théologale de la volonté.

47. - Objectera-t-on a limine: c’est impossible, car l’Apôtre le dit lui-même: « Nunc autem manent fides, spes, caritas, tria haec, maior autem horum est caritas » (1 Cor., 13, 13)? La ré ponse est obvie:

a) Les vertus théologales sont destinées à croître jusqu’à ce que chacun de nous arrive à sa propre plénitude « secundum mensuram donationis Christi » (Eph., 4, 7), « in virum perfectum, in mensuram aetatis plenitudinis Christi » (ibid., 13). Or, si la charité est la seule à conserver au ciel, encore et pour tou jours, son beau nom de charité, c'est qu’elle n’implique comme telle, en elle-même, aucune imperfection, demeurant don de de soi, tandis que la foi et l’espérance cesseront d’être saisie obscure et mouvement vers... pour devenir lumière de gloire et repos en Dieu.

b) Le « maior autem est caritas » se vérifie aussi ici-bas du fait que sans la charité aucune vertu n’est jamais telle simpliciter, de manière parfaite, car, sans la charité, aucune vertu n’a de valeur méritoire pour la vie éternelle.

Or, dans notre thèse ces vérités traditionnelles sont pleine ment sauvegardées: l'habitus de foi vive que nous préconisons ne peut jamais être donné sans la charité. Valoriser la foi par rapport à l'enseignement scolaire traditionnel n'est donc en rien l’égaler à la charité de manière univoque. Celle-ci demeure mo ralement la mesure de notre mérite et dogmatiquement la seule vertu théologale qui ne changera pas essentiellement. Il faut relire ici 1 Cor., 13, 1-13. « Cum autem venerit quod perfectum est, evacuabitur quod ex parte est » (v. 10). Ces paroles ne pas seront pas.

48. - Relisons saint Paul dans les perspectives d’une foi vive vivifiant comme telle notre intelligence, de manière surnatu relle, un contact obscur mais réel, vital, avec le Verbe de Dieu. Saint Paul ne prend-il pas alors un relief plus saisissant?

49. - Textes de l'épître aux Romains:

« Iustitia en im Dei in eo revelatur ex fide in fidem, sicut scriptum est: ’ Iustus autem ex fide vivit » {Rom., 1, 17).

On lisait déjà dans l'Ancien Testament:

« Sponsabo te mihi in fide » {Osée, 2, 20).

« Iustus autem in fide sua vivet » (Hab., 2, 4).

Saint Paul écrit encore:

« Arbitramur enfin iustificari hominem per fidem sine operibus le gis » {Rom., 3, 28).

« Ei vero qui non operatur, credenti autem in eum qui iustificat impium, reputatur fides eius ad iustitiam secundum propositum gratiae Dei » {Rom., 4, 5). , « Iustificati ergo ex fide, pacem habeamus ad Deum per Dominum nostrum Iesum Christum, per quem et habemus accessum per fidem in gratiam istam, in qua stamus et gloriamur in spe gloriae filiorum Dei » {Rom., 5, 1-2).

La foi vive est certes inséparable de la confiance et de l’amour, mais en tant que foi vive, elle présente elle aussi une dimension substantiellement surnaturelle qui en fait une vertu théologale intrinsèquement justifiante.

50. - Textes de l’épître aux Galates:

« Scientes autem quod non iustificatur homo ex operibus legis, nisi per fidem Iesu Christi, et nos in Cristo Iesu credimus, ut iustificemur ex fide Christi, et non ex operibus legis, propter quod ex operibus legis non iustificabitur omnis caro » {Gai., 2, 16).

« Vivo autem, iam non ego: vivit vero in me Christus. Quod autem nunc vivo in carne, in fide vivo Filii Dei, qui dilexit me, et tradidit semetipsum pro me » (Gal., 2, 20).

« Cognoscite ergo quia qui ex fide sunt, ii sunt filii Abrahae. Providens autem Scriptura quia ex fide iustificat gentes Deus, praenuntiavit Abrahae: Quia benedicentur in te omnes gentes. Igitur qui ex fide sunt, benedicentur cum fideli Abraham » {Gal., 3, 7-9).

« Quoniam autem in lege nemo iustificatur apud Deum, manifestum est, quia iustus ex fide vivit» (Gal., 3, 11).

« Itaque lex paedagogus nos ter fuit in Christo, ut ex fide iustificemur.

50 PHILIPPE DE LA TRINITÉ

At ubi venit fides, iam non sumus sub paedagogo. Omnes enim filii Dei estis per fidem, quae est in Christo lesu » (Gai., 3, 24-26). « Nam in Christo lesu neque circumcisio aliquid valet neque praeputium, sed fides, quae per caritatem operatur» (Gai, 5, 6).

Ce dernier texte affirme directement que c’est la foi qui agit par la charité. Ne le serre-t-on pas de plus près, ne le respecte-t-on pas davantage en reconnaissant que la foi, comme telle, est, elle aussi, justifiante lorsqu’elle agit par la charité, — et comment la foi pourrait-elle agir par la charité si elle ne justifiait pas? Elles doivent être du même ordre.

51. - Textes de l’épître aux Ephésiens:

« Gratia enim estis salvati per fidem, et hoc non ex vobis: Dei enim donum est » (Eph., 2, 8).

« Christum habitare per fidem in cordibus vestris in cantate radicati et fundati » (Eph., 3, 17).

Bien qu'elle soit vertu de l’intelligence, la foi vivifiante n'est pas sans rapport avec le coeur, avec la volonté, avec la charité et cela à double titre: a) la foi vraie conceptuelle ne cesse d’être morte que lorsqu’elle est animée et informée par la charité, —

b) telle que nous l'entendons, la foi vive ab intrinseco est insé parable de la charité.

Tout se tient harmonieusement et l'état de grâce ennoblit et surélève de manière complémentaire l’une et l’autre de nos facultés spirituelles. La théologie communément reçue a le grand tort de ne voir dans la foi vive que la foi vraie vivifiée par la charité dont elle est séparable sans considérer en outre sa ri chesse substantiellement surnaturelle, intrinsèque, vitale, propre et spécifique, dans la ligne même de l’intelligence.

52. - Épître aux Hébreux:

« Iustus autem meus ex fide vivit » (Hebr., 10, 38). « Est autem fides sperandarum substantia rerum, argumentum non apparentium » (Heb., 11, 1).

La Bible de Jérusalem traduit ainsi: « Or la foi est la ga rantie des biens que l’on espère, la preuve des réalités qu'on ne voit pas », et on lit là en note:

«Var.: ’la foi assurance des choses espérées (le ciel), conviction des choses non désirées (l’enfer) '.

## Notes

Salmerone, II, p. 661, lignes 23-24).$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('050290e8-6db6-5d32-a6c6-664c4d829ef6:7', '050290e8-6db6-5d32-a6c6-664c4d829ef6', 7, $bl$Pages 49 à 56$bl$, $bl$« Aux Hébreux, découragés par les persécutions, l’auteur souligne que la foi est tout orientée vers l'avenir et ne s’attache qu’à l’invisible. Ce v. est devenu une définition théologique de la foi, possession an ticipée et assurée des réalités célestes [...].

Quel sens donner à substantia dans cette définition de la foi? « Le mot grec vjiôoraocç a trois sens bien établis, écrit le

P. Prat: fondement, conviction ferme, réalité. Abstraction faite du contexte, chacun de ces trois sens peut entrer fort bien dans la définition de la foi ». — « [La foi] est la réalité des choses que nous espérons, en tant qu'elle est une prise de possession anti cipée des biens à venir [...] ». L’auteur conclut: « Le dernier sens — celui de réalité nous paraît préférable [...] La foi est donc non seulement un gage mais aussi un acompte des biens espérés » 31.

« En résumé, écrit le P. Spicq, la foi est d’abord une garantie des réalités célestes que l’on espère; non seulement elle nous les rend indubitables, mais elle les envisage comme dues de plein droit; elle est en elle-même, une assurance objective de leur jouissance défini tive. Par suite, la foi « prise de possession anticipée de ces biens célestes (cf. Prat), est un commencement réel de la vie divine avec garantie de durée, de pérennité [...] On rejoint ici les théologies johannique, sur la vie éternelle déjà commencée ici-bas ,et paulinienne sur les arrhes et les prémices de la résurrection et du salut (II Cor., 1, 22, - 5, 5; Eph., 1, 14) » (L'Épître aux Hébreux, commentaire, vol. II, Gabalda, Paris, 1953, p. 338).

31 La théologie de saint Paul, par F. Prat, présentée par Jean Daniélou, vol. I, Beauchesne, Paris, 1961, pp. 461462.

« Quand l’objet de la foi est indiqué, écrit le P. Prat, — à part certaines locutions exceptionnelles comme ’ foi en l’Évangile, foi en la vérité ’ — c’est tou jours Dieu ou le Christ [...] L’ensemble des théologiens et des exégètes, tant protestants que catholiques [...] continuent à voir dans ’ la foi du Christ ' la foi dont le Christ est l’objet de la part des fidèles. Il n’y a pas d'expression plus adéquate de la foi justifiante de Paul » (op. cit., vol. II, Beauchesne, Paris, lOème éd., 1925, p. 286).

Le P. Prat écrit encore: « En parcourant les lettres de saint Paul, avant toute analyse de détail, on est frappé de ce fait qu’il associe constam ment à l’acte de foi la justice et la justification de l’homme » et il cite là Rom., 3, 22; 9, 30; Philip., 3, 9; Rom. 4, 11-13; 3, 28; 3, 30; Gai., 2, 16; 3, 8; 3, 24; 3, 26; 4, 5, puis il ajoute: «Si nous examinons de près ces formules, nous verrons que la foi n’est pas une simple condition essentielle, dont la pré sence est requise on ne sait trop pourquoi, mais qu’elle exerce une véritable causalité de l’ordre moral. A parler exactement, ce n’est pas la foi qui justifie, c'est Dieu qui justifie par la foi; car la foi n’est ni cause efficiente principale, ni cause formelle, mais seulement cause instrumentale de notre justification » (op. cit., pp. 295-296).

Oui, la foi vivante n’est pas qu’une simple condition essentielle car elle exerce un véritable rôle d’instrument, et celui-ci est plus que d’ordre moral: il est aussi d’ordre ontologique.

52 PHILIPPE DE LA TRINITÉ

Cette possession anticipée des réalités célestes, c’est-à-dire de Dieu, caractérise bien, en effet, la richesse de la foi vivante. La réalité, objet de la foi, est le Christ en personne, le Verbe de Dieu, et la foi vive nous donne de le posséder intellectuellement. En définissant la foi substantia, argumentum, — réalité (posses sion), preuve, — l’auteur inspiré en exprime clairement les deux aspects fondamentaux, ceux de vie et de vérité. Nous traduisons: foi vive ab intrinseco, foi vraie conceptuelle.

53. - Dans l’article déjà cité, se référant surtout à saint Paul, le P. de Bovis présente aussi la foi comme une démarche trans formante:

« Saint Paul, écrit-il, explique et exprime le -fait -dans le langage de la justification. Par la foi, l’homme est rendu juste de la justice qui vient de Dieu et que lui dispense l’Esprit {Gai., 3, 15; 3, 24-27; Rom., 5, 1-2; 8, 1-13). L’épître aux Hébreux, en définissant la foi comme 'la substance des choses que nous espérons ’, la présente comme la ga rantie-anticipation des biens surnaturels et implique par conséquent une certaine transformation avec Dieu.

« L’idée que la foi assimile à la vie de Dieu affleure immédiatement dans le quatrième évangile. A plusieurs reprises, celui-ci affirme que

-posséder la foi, c’est -posséder la vie étemel-l-e. L’affirmation est par fois au futur, mais elle est aussi au présent (Jean, 3, 36; 6, 40, 47; 20, 31; comparer -avec 17, 3; 1 Jean, 5 ,10-12). Ainsi, -dans le Nouveau Tes tament, s-e prolonge et -s’amplifie l’écho de -l’An-cien Testament, qui annonçait que le salut et la vie résident dans la foi. « Pour ces raisons, -la foi ne peut être considérée comme un simple événement de la vie théologique de l’homme. Elle est une conversion au sens ontologique, et c’est un sens que l’Ancien Testament n’avait pas présenté. Le nouveau Testament, au contraire, le souligne. Dans la foi, est accordée la -présence éclairante de -Dieu (2 Cor., 4, 6). C'est un esprit nouveau qui est infusé à l’homme, ce n’est rien moins que Ti-ntelligence du Christ (1 Cor., 2, 16; comparer Phil.. 2, 5), c’est un savoir compris sous -l’action -de l'Esprit-Saint lui-même (1 Jean, 2, 20; cf. 2, 27; cf. I. de la Potteri-e, L’onction du chrétien par la foi, in Biblica, t. 40, 1959, p. 12-69, et Les deux modes de la connaissance dans le 4è Évangile, ibidem, p. 709-725)» (col. 547)32.

Retenons encore ces affirmations de l’auteur auxquelles nous donnons leur sens le plus fort: La foi « est à la racine des vertus théologales d’espérance et de charité », « elle est au principe de

32 Voir aussi M. E. Boismard, La foi selon saint Paul, in Lumière et vie, XXII, 1955, pp. 65-90. — L. Cerfaux, Le chrétien dans la théologie paulinienne (Lectio divina 33), Cerf, Paris, 1962.

la vie mystique et elle est à la base de toute expérience chré tienne » (col. 601). « La foi est la source de la prière chrétienne. C'est grâce à la foi que l’âme peut s’élever vers Dieu et demeurer en sa présence ». « D’autre part, la prière achève la foi » (col. 602).

On peut donc reconnaître la réalité d'une foi vivante et justifiante sans porter pour autant la moindre atteinte ni à la noblesse de la charité théologale ni à la doctrine de saint Jacques sur les oeuvres: « Sic et fides, si non habeat opéra, mortua est in semetipsa » (J a c 2, 17). Dieu nous unit à lui dans l’obscurité de la foi vive et nous appelle alors à la contemplation silen cieuse, actualisant ainsi, autant que possible en ce monde, l'a moureuse soumission de notre intelligence au Christ, selon le voeu de l’Apôtre: « In captivitatem redigentes omnem intellectum in obsequium Christi » (2 Cor., 10, 5).

Thérèse d’Avila et Thérèse de Lisieux

54. - Notre recherche théologique se place de manière obvie dans la mouvance thérésienne. Le votum de notre Faculté de théologie, rédigé en faveur du Doctorat de sainte Thérèse d’Avila à l’intention de la Congrégation Pro causis Sanctorum, repré sente une somme thérésienne de grand prix33.

En conclusion, le texte de la Ratio theologica résume les points les plus saillants du magistère thérésien: doctrine du Corps mystique, vie du Christ en nous par la grâce (« testificari et docere veritatem mysterii Christi in vita singulorum membrorum Mystici Corporis eius, ut aperte pateat sanctitatem nostram ré véra esse ipsam sanctitatem et vitam Christi intus nobis infusam »), transcendance de la spiritualité chrétienne sur toute philosophie humaine, insertion de notre vie intérieure dans l’hi stoire du salut, — l’oraison colloque d'amitié avec Dieu, notre Père.

Le texte met aussi en relief l'opportunité providentielle du charisme thérésien au temps de la Réforme, faisant pièce alors aux déformations luthériennes en matière d’expérience religieuse et de justification, car il manifestait en sa profondeur l'origina

33 Nous l’avons présenté de manière succincte dans La Pensée Catholique,

n. 129 [1970] 49-50. Il est ainsi divisé; I. Ratio historica (4-51). — II. Ratio liturgica (52-63). — III. Ratio theologica (63-94). — IV. Ratio ex « actualitate » Sanctae Teresiae (94-111).

54 PHILIPPE DE LA TRINITÉ

lité de la vie d'union au Christ-Jésus, dans l’âme régénérée par la grâce, à l’encontre des déviations de Martin Luther:

« cuius vero gravissimus error constitit in negatione ’ interioris iustitiae ’ caeterarumque realitatum quibus iustus intrinsecus regeneratur, his realitatibus interioribus substituendo externam imputationem meritorum et iustitiae Christi, quibus peccata et miseria homini intrinseca, miserentissime operirentur. Quo pacto, veritas vitae inte rioris, originalitas sanctitatis christianae et ipsa theologia spiritualis penitus pessundabantur » (Votum cité, Ratio theologica, numéro 5)’4.

Telle qu’elle est présentée par Luther, la justification par la foi est d’évidence une déformation tout imprégnée de philo sophie nominaliste qui bouleverse l’économie chrétienne. La doc trine catholique doit être maintenue claire et ferme contre le Réformateur35, mais il n’en est pas moins évident que, demeu rant irrecevable, la solution luthérienne nous presse de réfléchir au nom de l’Écriture sur la nécessité de revaloriser la foi, comme foi justifiante, par rapport à l’enseignement commun de la théo logie scolastique. Bien loin de nous porter à la négation de la justification intrinsèque, cette réflexion nous conduit à lui don ner plus de densité encore en affirmant dans l’intelligence la réa lité d’une fides viva, ontologique, vitale, semence de la vision béatifique, et cette revalorisation de la foi, vertu théologale de l’intelligence, réalisée dans la ligne spécifique de celle-ci, ne porte pas la moindre atteinte à la doctrine catholique traditionnelle de la confiance en Dieu, du mérite et des oeuvres. Elle en con serve de tout point le parfait équilibre, tel qu’il a été admirable ment exposé et vécu par sainte Thérèse de l’Enfant-Jésus, doc teur par excellence de la foi-confiance en l'Amour miséricordieux par delà vertus, oeuvres et mérites 36.

Exhortant les Carmélites à l’amour de Dieu sainte Thérèse d’Avila leur écrivait: « Cet amour, mes filles, ne doit pas être

w Saint Thomas l’écrivait déjà au XHIè siècle: « Per hoc autem excluditur opinio quorumdam dicentium quod gratia Dei nihil in homine ponit: sicut nihil in aliquo ponitur ex hoc quod dicitur gratiam regis habere, sed solum in rege diligente. Patet ergo eos fuisse deceptos ex hoc quod non attenderunt differentiam inter dilectionem divinam et humanam. Divina enim dilectio est causativa boni quod in aliquo diligit: non semper autem humana » (Contra Gentiles, III, cap. 150).

35 Parmi les ouvrages récents, citons Charier Boyer, s. j., Luther, sa doctrine, Presses de l’Université Grégorienne, Rome, 1970, 238 pages.

36 La Sainte conclut ainsi son manuscrit C: « Ce n’est pas parce que le bon Dieu, dans sa prévenante miséricorde, a préservé mon âme du péché mortel que je m’élève à Lui par la confiance et l’amour ».

un produit de notre imagination; il faut le prouver par les oeu vres. Ne croyez pas néanmoins que le Seigneur ait besoin de nos oeuvres; il se contente de trouver en nous la volonté ferme de les accomplir » (Château, Troisièmes demeures, chap. I, éd. Gré goire, Ed. du Seuil, Paris, 1949, p. 851), — pensée que sainte Thérèse de l’E.-J. a reprise à son tour avec force et concision: « [Jésus] n’a point besoin de nos oeuvres, mais seulement de notre amour » (Manuscrit B, fol. 1, v°, 1. 14).

IV. - TRINITÉ, VERTUS THÉOLOGALES

1. - Vertus théologales

Doctrine de la foi

55. - Le Catechismus catholicus édité par le Cardinal Gasparri présente ainsi la doctrine de la foi catholique sur les ver tus théologales:

« Virtus theologica est virtus cuius obiectum immediatum est Deus ut finis supernaturalis, hominemque ad eum directe ordinai ». « Virtutes theologicae sunt très: fides, spes, caritas ».

« Virtutes theologicae acquiri nequeunt per actus mere naturales, quia sunt natura sua supernaturales, ideoque solus Deus eas infundit una cum gratia sanctificante ».

« Virtutes theologicae in homine infunduntur in ipsa iustificatione cum remissione peccatorum acquisita vel per Baptismi sacramentum vel per actum contritionis cum voto sacramenti ».

« Virtutes theologicae sunt omnino necessariae ad salutem, quia recta ordinatio tum intellectus turn voluntatis in finem supernaturalem sine ipsis haberi nequit ».

« Inter virtutes theologicas virtus excellentissima est caritas, quae est legis perfectio, et ne in coelo quidem excidit »37.

37 Typis polyglottis vaticanis, lia editio, 1933, pp. 240-241, réponses aux ques tions 508-513. Le texte donne des références aux documents du magistère.

56 PHILIPPE DE LA TRINITÉ

Vie théologale, vie trinitaire38.

56. - La surnaturalité des vertus théologales est essentielle ment trinitaire. Il faut partir de ceci: Dieu vit en trois Personnes, la divinité est pleinement épanouie dans le Père, pleinement épanouie dans le Fils, pleinement épanouie dans l'Esprit-Saint. Il n’y a pas un atome de la divinité qui ne soit et du Père et du Fils et du Saint-Esprit; chacune des trois Personnes n’est pas un tiers de la divinité, mais la divinité tout entière. Etre or donné à Dieu comme terme surnaturel est donc être ordonné, de toute évidence, aux trois Personnes divines.

« Realis distinctio inter relationes divinas non est nisi in ratione op-

•positionis relativae » (I, 30, 2).

Il y a en Dieu très res relativae et una res absoluta (voir I, 28, 3) et cela ne fait pas quatre res car il n’y a pas un atome de la res ab soluta qui ne soit réellement identique à chacune des trois Person nes, bien que ces dernières soient réellement distinctes entre elles. « Tantus est Pater quanta tota Trinitas » (I, 30, 1, 4m). « Tota perfectio divinae naturae est in qualibet personarum » (I, 42, 4, 3m).

En d'autres termes, l’ordre substantiellement surnaturel im plique relativité à la nature divine pour autant qu’elle est réa lisée dans les Personnes divines, car la nature divine est ontolo giquement immanente à chacune d’entre elles. Pour participer à la Sagesse et à l’Amour divin de manière substantiellement sur naturelle, il faut donc participer à la vie trinitaire. Toute autre considération ne serait pas substantiellement surnaturelle quant au terme qu’il s’agit d’atteindre. L’activité des vertus théologales sera relative au cycle trinitaire, — ou elle ne sera pas39.

38 On peut se reporter aux articles suivants: Trinité (mission et habitation des personnes de la) in DTC, de A. Michel, col. 1830-1855.

Grâce in Catholicisme, spécialement: II. Les Pères Grecs, de L. Ligier, s. j., col. 141-147, — et III, Saint Augustin, 1. Divinisation, — 2. Présence trinitaire,

Grâce, in Dictionnaire de spiritualité, notamment II. Le mystère de la filia tion adoptive de Charles Baumgartner, col. 708-726.

Inhabitation, in Dictionnaire de spiritualité, de Roberto Moretti, col. 1735-1757. 39 Toutes les oeuvres ad extra sont communes aux trois Personnes divines au titre de la causalité créatrice et conservatrice efficiente, mais il ne s’ensuit pas que dans l’ordre surnaturel l’effet produit ne se réfère pas exclusivement à telle Personne déterminée (seul le Verbe s’est incarné) ou, analogiquement, à tel acte notionnel et non à tel autre. Autre est, en effet, la ligne de la causalité efficiente extrinsèque (a quo), autre celle de l’effet produit considéré dans sa relation surnaturelle intrinsèque (ad quod). Rien ne s’oppose donc à ce que nous participions à la vie trinitaire en un sens propre et non pas seulement par appropriation. — Voir Filiation adoptive, nn. 29-34, pp. 97-102 et n. 39, p. 106.

57. - Analysons de plus près notre participation de connais sance et d'amour au cycle trinitaire.

a) La vie intime de Dieu est essentiellement constituée par une procession intellectuelle et par une procession d’amour car l’activité immanente se ramène essentiellement à l’intelligence et à la volonté (I, 27, 5). Les trois Personnes s’expliquent en fonction de ces deux processions et des quatre relations qui les constituent: « Relationes reales in Deo non possunt accipi nisi secundum actiones secundum quas est processio in Deo ad intra » (I, 28, 4).

b) La foi est de l’ordre de l’intelligence, l’espérance et la charité sont de l'ordre de la volonté. Il est donc logique d’apparenter la foi à la première procession (per modum intellectus) et l'espérance et la charité à la seconde procession (per modum amoris).

c) Il y a une seule vertu, la foi, pour la procession qui im plique deux Personnes. Il y a deux vertus, espérance et charité, pour la procession qui implique une nouvelle et troisième Per sonne. Il est donc logique d’affirmer que ce ne sont pas les Per sonnes divines comme telles qui spécifient les vertus théologa les, bien qu’il y ait le nombre trois de part et d'autre, car il devrait y avoir en ce cas deux vertus de l'ordre de l’intelligence pour une seule vertu de l’ordre de la volonté, ce qui n'est pas. Or, c’est logique car les Personnes sont, comme telles, de l'ordre de l'être et non de celui de l’agir immanent dont relève la parti cipation des vertus théologales qui ne font de nous, dans l’ordre de l’union hypostatique, ni des Pères, ni des Fils, ni des Esprits- Saints. Il n’y a donc pas trois vertus théologales parce qu'il y a trois Personnes en Dieu40.

d) Les vertus théologales surélèvent notre intelligence et notre volonté en leur donnant de participer aux actes notionnels, c’est-à-dire aux relations divines exprimées par manière d’opé ration immanente aux points de vue corrélatifs de principe et de terme réellement distincts entre eux (voir I, 41), soit pour la foi generare-generari (procession per modum intellectus) et

40 Cela, contrairement à ce que nous écrivions en 1936 au sujet de ces vertus: « [...] et s’il y en a trois, c’est parce qu’elles atteindront Dieu lui-même en et par la Trinité de ses Personnes: bref, il y aurait trois vertus théologales parce qu’il y a trois Personnes en Dieu » (Recherche, 159), — perspective modifiée dès avant 1944 dans le sens que nous allons exposer.

58 PHILIPPE DE LA TRINITÉ

pour l’espérance et la charité spirare-spirari (procession per mo dum amoris).

En conclusion les vertus théologales étant spécifiées par Dieu ut vivit in se trinus, il y a lieu d'en conclure que la distinction réelle des vertus théologales entre elles ne peut être fondée en dernière analyse objective que sur la distinction réelle d’actes notionnels. On ne peut en effet atteindre Dieu ut est in se, sur le plan de l’opération immanente, sans participer aux actes no tionnels, mais il y aura lieu de voir pourquoi il n’y a pas quatre vertus théologales, bien qu’il y ait quatre actes notionnels, c'est-à-dire de manière plus précise pourquoi il n'y a qu’une seule vertu théologale, celle de la foi, pour le generare-generari de la procession per modum intellectus, tandis qu’il y en a bien deux, l’espérance et la charité, pour le spirare-spirari de la pro cession per modum amoris.

58. - Au titre de notre grâce d’adoption nous agissons radi calement comme des fils et non pas comme des pères et nous sommes donc mis en contact avec l’activité trinitaire immanente par le generari, acte notionnel du Verbe, Fils de Dieu. Personne ne va au Père si ce n’est par le Fils (Jean, 14, 6) et « nul ne con naît le Père si ce n'est le Fils et celui à qui le Fils veut bien le révéler » (Mat., 11, 27).

59. - Le Verbe étant la splendeur et le miroir du Père (Hebr., 1, 3; Col., 1, 15), imago Patris (Somme théologique I, 35), qui voit le Fils voit le Père (Jean, 14, 9). Notre vision béatifique sera celle du Verbe et c'est en Lui que nous verrons le Père.

60. - Il est donc logique que la foi vive s’apparente et se réfère directement au generari intellectuel et sapiential, et par lui au generare.

61. - Réfléchissons encore au réalisme vital d’une assimila tion-participation obscure de l’intelligence créée à l’Intelligence divine en la Sagesse du Verbe, splendeur du Père. Question: une saisie du Verbe de Dieu, intellectuelle et im médiate, peut-elle être obscure? Ne serait-elle pas contradictoi-

## Notes

du même auteur, col. 147-149.
2. - Réalisme ontologique de la foi vive$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('050290e8-6db6-5d32-a6c6-664c4d829ef6:8', '050290e8-6db6-5d32-a6c6-664c4d829ef6', 8, $bl$Pages 57 à 64$bl$, $bl$re? N'implique-t-elle pas nécessairement vision sous peine de ne pas être?

Il ne peut être démontré que la foi vive ainsi conçue soit positivement possible, puisqu’elle rentre dans l'ordre substantiellement surnaturel qui, par définition, demeure essentiellement mystérieux, mais si l’on tient compte des remarques suivantes peut-on montrer qu’elle im plique contradiction? Nous ne le pensons pas.

A. - La présence de Dieu n’implique pas visibilité de Dieu par nous. Il est gratuit d’affirmer que si l’on possède Dieu, on doit le voir car il est certain que Dieu est présent à la création et qu’on ne le voit pas; que Dieu est présent à l’âme de manière infiniment plus pro fonde par la grâce sanctifiante, et qu’on ne le voit pas; qu’il y a des degrés de présence dans la grâce sanctifiante, et qu’on ne les voit pas. Jésus était Dieu, et cela ne se voyait pas. Le corps, le sang, l’âme et la divinité du Christ sont réellement présents sous les espèces eucharistiques et cela ne se voit pas. La notion de présence divine est donc distincte de la notion de vision de Dieu par la créature. Pas de difficulté a priori à ce qu’il y ait d’autres présences sans vision.

B. - L’assentiment dans le jugement de foi.

1. - Il est important de rappeler que dans tout jugement humain de foi il y a un assentiment intellectuel qui est un acte véritable de l’esprit et qui pourtant est privé de la vision qui normalement l’accompa gnerait et en serait la cause s’il s’agissait d’un jugement directement évident. Il est donc donné un cas intellectuel de l’ordre naturel dans lequel on rencontre un acte obscur de l’intelligence. Cet acte obscur est une saisie de la vérité affirmée qui dépasse pourtant la vision que l’on en a.

Il y a donc séparabilité entre l’assentiment à une vérité et la cause connaturelle de cet assentiment, à savoir la vision directe de la vérité. L’intelligence n’est satisfaite que si elle voit directement ce à quoi elle donne son assentiment: la perfection est dans l’assenti ment causé par la vision. Il n’en reste pas moins que l’intelligence peut assentir sans voir, c’est-à-dire posséder une vérité dans l’ob scurité.

2. - En transposant ces données psychologiques sur le plan intrinsè quement surnaturel, on obtient ceci: l'intelligence est en contact avec Dieu ut est in se, unie à Lui très réellement, soit dans l’obscurité (foi vive, analogue à l’assensus sine visione) soit dans la lumière (vision béatifique, analogue à l’assensus cum visione). La foi vive est la semence, la préparation, la première étape de la vision béatifique.

- Il pourra y avoir divers degrés d’intensité de part et d’autre.

3. - Analogie de la foi vive et de la lumière de gloire:

a) ressemblance: de part et d’autre, le terme possédé est Dieu ut est in se, dans son Verbe,

b) différence: la foi vive est intrinsèquement obscure, la lumière de gloire est resplendissante.

60 PHILIPPE DE LA TRINITÉ

62. - La réalisation d'une présence surnaturelle au niveau de nos facultés ne peut être donnée qu'au titre de l’intelligence.

Au plan intellectuel et spirituel le sujet aime, désire, se réjouit, par la volonté, mais il ne peut appréhender, tenir et posséder que par l’intelligence. C’est le sens profond de l’adage nihil volïtum quin praecognitum. Une charité substantiellement surnaturelle sans une foi du même ordre, serait aussi impossible que le bonheur de la vision béatifique sans la lumière de gloire car c’est par l’intelligence qu’est possédé ce qui est aimé par la volonté.

Ou bien il y a une foi vive substantiellement surnaturelle, qui réalise une possession réelle de Dieu ut est in se — ou bien il n’y a pas d’ordre substantiellement surnaturel du point de vue de l’opération de connaissance et d’amour, sur terre, dans les membres du Corps mystique car la volonté comme telle ne réalise pas de présence.

63. - Il y a beaucoup à prendre, de notre point de vue, dans l’ouvrage du P. Pierre Rousselot, s. j., L'intellectualisme de saint Thomas, qui demeure d’actualité41. Nous nous arrêterons notam ment aux points suivants.

a) L’intelligence est la faculté de l’être.

Pour bien saisir cette vérité fondamentale il ne faut pas se laisser hypnotiser par l'intelligence humaine en tant qu’humaine. Le P. Rousselot l’a fortement rappelé: « Nous sommes les der niers, les infimes dans l’ordre intellectuel [...] Toute la noëtique de S. Thomas n’est que le développement de cette idée première [...] Qu'on oublie cette capitale restriction, qu’on lise S. Thomas en supposant implicitement l’identité de l’intelligence humaine et de l’intelligence ut sic, tout le système devient, du coup, en fantin et contradictoire » (53-54). — Pour se faire « une idée cor recte » de l’intelligence « il faut comprendre que son rôle est de capter des êtres, non de fabriquer des concepts ou d’ajuster des énoncés » (Introduction, XI).

4' Nous nous référons à sa troisième édition présentée par le P. Léonce de Grandmaison, Beauchesne, Paris, 1936, pp. XLIII, XVIII et 261.

Rappelons que, se trouvant au repos à Bar-le-Duc, le 13 octobre 1914, le sergent Rousselot y eut alors connaissance des XXIV thèses thomistes publiées par la Congrégation des Études et qu'il nota: « Cette lecture m’a fait grand plaisir. Il n’y a rien là qui ne soit, à mon humble avis, essentiel dans la doctrine de saint Thomas, et je crois toutes ces thèses vraies. Certains, sans doute, pourront en abuser par des interprétations étroites, mais de quoi n’abuse-t-on pas? » (Notice sur Pierre Rousselot, op. cit., XXXIII). On ne saurait donc douter du thomisme foncier de l’auteur.

C’est évidemment capital.

« [...] L’intelligence est de soi analogue, non seulement aux yeux des êtres corporels mais, si l’on peut dire, aux organes de préhension, mains, pattes, tentacules: facultas apprehensiva »24.

Pour S. Thomas « Yintellection en soi [est] essentiellement captatrice d’être, et non fabrication d'énoncés » (XVII).

« Les êtres sont avant les lois: c’est l'intellectualisme qui l’exige » (24). L’ordre moral est fonction de Tordre ontologique.

« L’idolâtrie de l’énonciable est donc le suicide de l’intellectualisme, loin d’être son naturel aboutissement » (25).

S’il en est ainsi, — et il en est ainsi, — pourrait-il se faire que l’élévation surnaturelle de notre intelligence, comme telle, dans et par la foi, ne dépassât pas le plan des concepts? Ou, en d'autres termes, que la foi vive ne recouvrît exclusivement que l’habitus demeurant identiquement celui de la foi morte quoad genus naturae?

b) Plus l’intuition intellectuelle est profonde, plus elle est vie et moins elle est abstraite.

L'auteur affirme justement au sujet des Anges, sujets tout spirituels: « Il y a des êtres à la fois substantiels et intelligibles dont la vision est identique à la possession, quae videre est habere » (23). Les créatures angéliques illustrent donc à merveille les principes fondamentaux que voici:

« L'immanence s’approfondissant, ¡’abstraction diminue » (13). « L’immanence et la prise de l’autre croissent de pair dans l'être in telligent » (16).

« Loin d’être en raison inverse, l’extension et la compréhension, dans l’idée intuitive, croissent de pair» (17-18)42.

Il est bon de souligner là que, par analogie, l’affirmation d’une connaissance surnaturelle de foi vive, générale et con fuse, emplissant l’intelligence de toute la plénitude de Dieu (d’après Eph., 3, 19) n’a rien a priori de contradictoire: Dieu capte l'intelligence à l’obscur et c'est pour elle la plus profonde des connaissances, par delà les concepts, — connaissance, bien évidemment, inséparable de l'amour. « La vie surnaturelle ne peut être qu’une conquête plus plénière de la réalité » (XVIII).

c) Saint Thomas est « intellectualiste » et non « volonta riste ».

42 L’auteur renvoie en ce sens, p. 19, à Contra Gentiles, livre I, chap. 44,

n. 5; livre II, chap. 47, n. 4, — chap. 98, aux Sentences, d. 27, q. 1, a. 4 et à la Somme, I, q. 26, a. 2, etc.

62 PHILIPPE DE LA TRINITÉ

Au sujet du rapport intelligence-volonté, le P. Rousselot le note très justement: « Le nerf de la théorie thomiste est la con ception de l'intelligence comme faculté qui tient, opposée à la volonté, faculté qui tend [...] Tendance avant l'acquisition du bien, plaisir après, ce sont pour S. Thomas les deux formes de la volonté et de son acte caractéristique, l’amour» (41)43. D’où l’heureuse formulation qui dit tout en sa concision: « La force et la noblesse de l’intelligence consistent en ce qu’elle est une faculté prenante. L’intellection qui saisit l’être en soi est l’ac tion par excellence; elle s’impose dès lors comme règle, raison d'être et fin de l’appétit » (53).

Pourquoi en irait-il autrement dans le couple foi vive et charité, au plan surnaturel?

« Sans même parler des réactions de la connaissance sur l’amour, que l'intuition béatifique dilatera incomparablement [ici en note: « Caritas enim viatoris non potest adaequari caritati comprehensoris aliter enim aliquis aiRcitur ad praesentia, et aliter ad absentia », de Verit., 29, 3, 5m], - l'obéissance, oeuvre propre de l’amour, ne pourra tendre qu'à l’intellection. L'acte de s’unir, dans tous les sens, sera connaître » (51).

Les deux conciles du Vatican ont bien mis en relief cette obéissance de l’intelligence et de la volonté dans la foi:

« Deo revelanti praestanda est oboeditio fidei (cf. Rom., 16, 26; cf. Rom. 1, 5; 2 Cor. 10, 5-6), qua homo se totum libéré Deo committit ’ plénum revelanti Deo intellectus et voluntatis obsequium ’ praestando (Conc. Vat. I, Const. dogm. de fide catholica, Dei Filius, cap. 3; Denz. 1789 [3008]) et voluntarie revelationi ab Eo datae assentiendo » (Constitutio dogmatica Dei Verbum, n. 5).

d) La vision béatifique n’est pas « [à] considérer comme une violente sortie hors de l'intelligence », écrit l’auteur, mais « la possibilité que nous en avons définit l’intelligence même. Celle-ci n’est faculté de l’être en général que parce qu’elle est faculté de l’Etre infini » (38). Nous en convenons parfaitement, en explicitant les choses de la manière que voici en accord avec

___________ i

« L’auteur cite longuement I-II, 3, 4 (42-43) où l’on peut lire ceci qui est capital: Consecutio autem finis non consistit in ipso actu voluntatis. L'auteur cite encore I, 81, 1, — I-II, 35, 5, et Contra Gentiles, II, 55, n. 11. Citons encore ceci: « En prenant comme principe la valeur suprême de l’acte intellectuel, nous avons conscience d'avoir mis au centre ce qui était central pour S. Thomas » (XVI). — L’intellection est « l’action vitale par excellence, l'action la plus foncière et la plus intense des êtres intelligents » (7). hauteur (p. 38, note 2): si l'intelligence est directement quoad, nos, la faculté de l’être, et donc en conséquence la faculté de l’Etre infini, c’est parce qu’elle est d’abord, quoad se, de ma nière radicale, en son fond le plus intime, faculté de l’Etre infini. Il est donc vrai de l’affirmer: « La promesse de la vision intuitive [...] couronne de la façon la plus triomphante l’intellectualisme tel que ES. Thomas] le concevait» (188)44.

« On est plus profond en concluant la vision béatifique, ou l’existence de Dieu, de la nature de l’intelligence, que de l’analyse des ’ aspira tions ’ du vouloir » (47, note 4).

Au ciel, «Dieu nous voudra ses participations possédantes» (51).

Or, tel que nous l'entendons, l’habitus spécifique de la foi vive est évidemment, au sens fort du terme, le prélude de la vision béatifique: Dieu nous rend donc déjà « ses participations possédantes » dans la ligne même de l'intelligence.

e) Nous ne rencontrons pas notre thèse dans le P. Rousselot, mais celui-ci n’est pas sans parler de la foi d'une manière fort suggestive. Citons deux textes particulièrement symptomatiques qui vise directement celle-ci.

« [La foi], écrit-il, est une proposition intellectuelle de ce qui est en core l’inintelligible. Elle est ’plantée’ (’plantatur’ - de Malo, q. 5,

a. 3) parmi nos concepts, et sa raison d’être est une prise de l’Etre extra-conceptuelle » (190-191).

Voilà bien mise en relief la disproportion d’une foi exclusi vement conceptuelle par rapport à son objet, à son terme, à sa raison d’être, et s'il est permis de parler par image, n'y a-t-il pas là un « creux », un « vide », un « fossé », qui demande à être comblé? A parler en rigueur de termes, est-il en effet logi que qu’une foi conceptuelle, ait pour raison d’être une prise extra-conceptuelle? Nous entendons bien que l’auteur pense ici d'abord à la vision béatifique. Or, deux adages sont à retenir: la nature ne fait pas de sauts, — la grâce ne détruit pas la nature. Est-il donc harmonieux que dans la ligne même de l’intelligence,

+* Le P. Rousselot n’enseigne aucunement pour autant l’exigence de la vision béatifique. Sa lecture de saint Thomas est exactement la nôtre: « S. Thomas accepte parfois de se mettre en présence de l’hypothèse où l’homme eût été laissé à sa nature, sans qu’il plût à Dieu de l'appeler à la communication de sa conscience divine. La béatitude alors n’eût pas été surnaturelle, mais elle eût pourtant été intellectuelle » et « n’eût été complète que dans la vie immor telle » (173).

64 PHILIPPE DE LA TRINITÉ

du point de vue surnaturel, le sujet passe d’une connaissance exclu sivement conceptuelle à la splendeur éblouissante de la lumière de gloire, sans connaître 1’« étape » intermédiaire de la foi viva, ab intrinseco, susceptible de s’épanouir en contemplation? Le second texte visant la foi que nous voudrions citer pour conclure est celui-ci: « Ainsi la vie de la foi a deux faces: considérée comme pré formation, comme prodrome de la vision, elle est l’aube du triomphe surnaturel de l’intellectualisme; considérée comme con naissance actuelle, elle réduit la vie de l'esprit presque au mini mum d’intellectualité qu’elle peut comporter» (192). Nous pensons que l’auteur exprime ainsi fort bien la doc trine des deux habitus complémentaires qui constituent la foi vive, telle que nous les avons présentés: fides viva ab intrinseco, — fides vera, conceptuelle (éventuellement morte). Telles sont bien les deux faces de la vie de la foi.

Or, c’est au titre du premier de ces habitus que la foi vive fonde et soutient, de manière réelle et vitale, l’oraison contem plative, « préformation », « prodrome », « aube » de la vision béatifique. « Entre toutes les opérations, écrit le P. Rousselot, c’est la contemplation qui joint le mieux à Dieu: il faut donc la préférer à l’action extérieure. C’est elle qui est la vie intense, étant la plus intime application au meilleur objet; la perfection sur terre consiste en ceci: ut mens actu feratur in Deum. On voit combien naturellement le « mysticisme » vient couronner 1'« in tellectualisme », dont il est le développement et le fruit » (196). D'où cette formule lapidaire: « L’intellectualisme fut pour [S. Thomas] vie intense, et le mysticisme, intellectualisme intégral »

(223). Mens actu fertur in Deum 45.

64. - Sans prétendre trouver dans la Somme contre les Gen tils (livre III, chap. 147, 150, 151, 152 et 153) la thèse que nous défendons, nous pensons néanmoins pouvoir en dégager les pierres d’attente.

L'intelligence et la volonté sont considérées de pair:

« Sub Deo autem, qui est primus intellectus et volens, ordinantur omnes intellectus et voluntates sicut instrumenta sub principali agente. Oportet igitur quod eorum operationes efficaciam non ha-

45 L’auteur rapporte en conclusion de son livre le mot de saint Thomas au frère Réginald: « Tout ce que j’ai écrit me paraît comme de la paille » et le commente ainsi: « On peut, sans paradoxe aucun, voir encore dans ces paroles une exacte formule de son intellectualisme » (229).

béant respectu ultimae perfectionis, quae est adeptio finalis beatitudinis, nisi per virtutem divinam. Indiget igitur rationalis natura divino auxilio ad consequendum ultimum finem » (cap. 147).

Notre activité doit être proportionnée de manière efficace à l'obtention de notre fin dernière:

« Oportet igitur, ad hoc quod homo perducatur ad ultimum finem per proprias operationes, quod superaddatur ei aliqua forma, ex qua eius operationes efficaciam aliquam accipiant promerendi ultimum finem » (cap. 150).

La grâce sanctifiante nous donne d’aimer Dieu:

« Ex praemissis autem manifestum fit quod per auxilium gratiae divinae gratum facientis hoc homo consequitur quod Deum diligat [...] Igitur ex gratia gratum faciente hoc in homine sequitur quod Deum diligat» (cap. 151).

C’est alors que nous arrivons à cette affirmation capitale:

« Ex hoc autem quod divina gratia caritatem in nobis causât (cap. praec.) necessarium est quod etiam in nobis tides per gratiam causetur » (cap. 152).

L’élévation surnaturelle de la volonté requiert, en effet, celle aussi de l’intelligence Or, la foi causée par la grâce n’est pas la foi morte, mais la foi vivante, et c’est la conclusion sui vante de saint Thomas qui nous paraît impliquer logiquement l’affirmation d’une foi viva ab intrinseco, fruit de la grâce sanc tifiante:

« [...] Concludi potest quod necessarium fuit fidem esse divinae gratiae efiectum in nobis. Hinc est quod Apostolus dicit, ad Ephesios, 2, 8: ’ Gratia salvati estìs per fidem. Et hoc non ex vobis: Dei enìm donum est ’ » (ibid.)47.

46 Saint Thomas y revient clairement: « Motus enim quo per gratiam in ultimum finem dirigimur, est voluntarius, non violentus, ut supra (cap. 148) ostensum est. Voluntarius autem motus in aliquid esse non potest nisi sit cognitum. Oportet igitur quod per gratiam in nobis cognitio ultimi finis praestituatur ad hoc quod voluntarie dirigamur in ipsum. Haec autem cognitio non potest esse secundum apertam visionem in statu isto, ut supra (cap. 48, 52) ostensum est. Oportet igitur quod sit cognitio per fidem » (ibid.).

47 Peut-il s’agir là d’une foi qui ne recouvre exclusivement, comme foi, qu'un seul et même habitus, le sujet étant ou non en état de grâce? C’est sûrement la pensée de saint Thomas, à preuve encore ce texte-ci: « Tertio considerandum est quod idem numéro habitus fidei, qui sine charitate erat informis, adveniente charitate fit virtus, quia cum charitas sit extra essentiam fidei, per eius adven- 66 PHILIPPE DE LA TRINITÉ

65. - Saint Thomas écrit lumineusement au sujet de notre béatitude éternelle:

« Beatitudo originaliter et substantialiter consistit in actu intellectus; formaliter autem et completive in actu voluntatis, quia impossibile est ipsum actum voluntatis esse ultimum finem voluntatis » (Quodl. VIII, qu. 9, art. 1, c.).

Saint Thomas s’en explique ainsi davantage:

« Finis autem nostri desiderii Deus est; unde actus quo ei primo coniungimur, est originaliter et substantialiter nostra beatitudo. « Primo autem Deo coniungimur per actum intellectus; et ideo ipsa Dei visio, quae est actus intellectus, est substantialiter et originaliter nostra beatitudo.

« Sed quia haec operatio perfectissima est, et convenientissimum obiectum; ideo consequitur maxima delectatio, quae quidem décorât operationem ipsam et perficit earn, sicut pulchritudo iuventutem, ut dicitur X Ethic, [cap. IV], Unde ipsa delectatio quae voluntatis est, est formaliter complens beatitudinem. Et ita beatitudinis ultimae origo est in visione, complementum autem in fruitione » (ibid.).

Or, la foi vive ontologique étant à la charité du viator ce que la lumière de gloire est à la charité du comprehensor, nous dirons que par elle notre intelligence est insérée originaliter et substantialiter dans le cycle trinitaire de connaissance et d’amour.

Il demeure donc parfaitement vrai d’affirmer avec saint Thomas que la charité est accidentelle à la foi vraie concep tuelle « quoad genus naturae », ne lui étant essentielle que « quoad speciem moris » lorsqu’elle l'informe et la vivifie, mais elle est essentielle à la foi vive, semence de lumière de gloire, non seulement « quoad speciem moris » mais encore « quoad genus naturae », en ce sens que, certes, réellement distinctes, l’une et l’autre demeurent cependant ici-bas absolument insépa rables, tout comme le seront au ciel lumière de gloire et charité, et cela parce que les processions du Fils et du Saint-Esprit sont également distinctes et inséparables au sein de la Trinité.

En transposant le texte de saint Thomas, nous pourrons

turn et recessum non mutatur substantia eius » (Ad Romanos, cap. I, lect. VI, Ed. Cai-Marietti, Roma, 1953, p. 21, n. 107). Mais cette position ne nous paraît pas être dans la logique de la conclusion précitée de la Somme contre les Gen tils, car l’habitus de foi produit, comme tel, par la grâce sanctifiante doit en être inséparable, ce qui est le cas de la foi viva ab intrinseco, mais non pas de la foi vraie conceptuelle car celle-ci peut être morte.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('050290e8-6db6-5d32-a6c6-664c4d829ef6:9', '050290e8-6db6-5d32-a6c6-664c4d829ef6', 9, $bl$Pages 65 à 72$bl$, $bl$affirmer de ¡’habitus de foi viva ab intrinseco: « se habet substantialiter et originaliter ad caritatem », et de la charité: « est formaliter complens beatitudinem nostram » dès maintenant déjà, pour autant que faire se peut:

« Fructus autem Spiritus est: caritas, gaudium, pax, patientia, benignitas, bonitas, longanimitas, mansuetudo, fides, modestia, continentia, castitas. Adversus huiusmodi non est lex » (Gai., 5, 22-23).

3. - Espérance et charité

Spirare - spirari

66. - La procession per modum amoris comporte deux actes notionnels corrélatifs, le spirare et le spirari.

67. - Le spirare est commun au Père et au Fils, il est l’amour qu’ils ont l’un pour l’autre: le Père ne peut pas ne pas aimer son Fils et le Fils ne peut pas ne pas aimer son Père. Ils sont ainsi un dans l’amour et bien qu’il soit la troisième relation subsistante de la Trinité, le spirare n’en constitue pas pour au tant la troisième Personne car il n’a rien qui le distingue ni du Père ni du Fils in oppositione relativa48. Il n’y a qu’un seul spirator pour deux spirantes car le Père et le Fils s’aiment l’un l’autre d’un seul et même amour (spiratio activa) qui est l’uni que origine de la procession d’amour4Ç.

Il faut y insister: le Père et le Fils s’aiment Eux-mêmes et d’Eux-mêmes. Le Père ne peut pas ne pas aimer son Fils de tout son être de Père, de même que le Fils ne peut pas ne pas

« « Hae très personae sunt unus Deus, et non tres dii [...] omniaque sunt unum, ubi non obviât relationis oppositio » (Conc. Flor., D. Sch., 1330).

49 « Si attendatur virtus spirativa, Spiritus Sanctus procedit a Patre et Filio, in quantum sunt unum in virtute spirativa [...] Si vero considerentur supposita spirationis, sic Spiritus Sanctus procedit a Patre et Filio, ut sunt plures » (I, 36, 4, lm). Voir là dans le même sens ad 4m, ad 5m et ad 6m. — Rappelant la position de ceux qui affirment deux spiratores à cause de la di stinction des personnes, et deux spirantes parce que les actes se réfèrent aux personnes (supposita), saint Thomas conclut: « Sed videtur melius dicendum quod, quia spirans adjectivum est, spirator vero substantivum, possum dicere quod Pater et Filius sunt duo spirantes propter pluritatem suppositorum, non autem duo spiratores propter unicam spirationem. Nam adjectiva nomina habent numerum secundum supposita, substantiva vero a seipsis secundum for mant significatami » (ad 7m).

68 PHILIPPE DE LA TRINITÉ

aimer le Père de tout son être de Fils. La procession de Sagesse est ainsi comme embrasée d’une relation d'amour (le spirare) qui en est inséparable.

68. - Origine de la procession d’amour, le spirare se distingue réellement du spirari, quatrième et dernière relation qui lui est corrélative et qui constitue la troisième Personne, — l’Amour, comme l’a si bien dénommée saint Augustin. Sans pour autant l’engendrer, le Père et le Fils sont ainsi l'origine de la Personne qui peut, Seule, les aimer tous deux, ne faisant qu’Un, du seul amour dont Ils sont dignes: celui d’une Personne divine. Telle est la béatitude trinitaire à laquelle nous sommes invités à par ticiper en fils adoptifs du Père50.

69. - Les deux actes notionnels qui constituent la procession d’amour, le spirare et le spirari, spécifient les deux vertus théo logales qui se réfèrent à cette procession: l’espérance et la cha rité.

L’espérance théologale nous donne d’atteindre le Père et le Fils en tant qu'ils s’aiment et sont la Source d’où jaillit l’Esprit d'Amour: participant ainsi au spirare Spiritum Sanctum, c’est par Eux, avec Eux et en Eux, que nous aimons le Saint-Esprit. La charité théologale nous donne de participer au spirari qui est l'acte naturel de l’Esprit d’Amour, et d’aimer ainsi le Père et le Fils par, avec et en Celui qui les aime infiniment.

70. - Seuls, le Père et le Fils peuvent nous conférer la no blesse de fils adoptifs participant au generari soit dans l’obscu rité de la foi vivante, soit dans la splendeur de la vision du Verbe et en Lui de celle du Père (Jo., 14, 9). Seuls donc peuvent-ils nous donner en conséquence d’aimer l’Esprit-Saint de l'amour qui est l'origine de sa procession. Ainsi, mais ainsi seulement,

50 C’est bien à tort que l’on serait tenté de voir l’échange d'amour divin le plus foncier en celui de Dieu et de l’Homo assumptus. (Voir nos articles Dieu de colère ou Dieu d’amour in Études Carmélitaines, vol. Amour et violence, 1946 (p. 123, Note sur le thomisme et le scotisme), — Du Coeur du Christ à l’Esprit d'Amour, in Études Carmélitaines, vol. Le Coeur, 1950, pp. 379-389 et A propos de la conscience du Christ..., in Ephemerides Carmeliticae 11 [1960] 3-52). Il ne faut pas oublier que, bien compris, le Christo-centrisme est Verbo-centrisme, au niveau trinitaire. C’est dans les perspectives de l'humaine volonté de Jésus embrasée de charité par la spiration de l’Esprit d’Amour que s’éclaire le plus profondément le culte de son Coeur. « C'est un culte théologal, c’est un culte trinitaire » (art. cit. in Ét. Carm., 1950, 385).

sommes-nous à même de pouvoir participer au spirari dans la charité qui marque, elle, le couronnement et l'épanouissement de notre vie trinitaire.

Espérance

71. - Qu’il soit bien entendu que nous n’entendons modifier en rien la théologie morale traditionnelle de l’espérance théolo gale. Saint Thomas en a admirablement écrit dans la II-II, qu. 17-22 et on ne saurait trop y revenir. Il est le docteur spéculativopratique de l’enseignement rendu accessible aux plus humbles, et héroïquement vécu par sainte Thérèse de l'E.-J.S1.

Ce que nous avançons, nous le proposons par manière d’ad dition, ou mieux, d’évolution que nous pensons homogène et donc valable dans les perspectives d’une théologie spéculative trinitaire.

72. - Ce qui a été dit du rapport de la foi vraie à la foi vive nous permet de résumer facilement, par analogie, notre dogma tique de l’espérance.

a) L'espérance peut être soit morte, soit vivante. Au niveau conceptuel et psychologique son objet formel demeure toujours le même: Deus auxilians, mais il y a ou non espérance vivante et vertu au sens plénier du terme selon qu'il y a ou non infor mation par la charité. La spes viva est liée d’évidence à la cha rité, et cela de manière indissoluble. Dans la mesure même où l’on se confie vraiment et pleinement, de tout coeur, on ne peut le faire qu’en aimant: la confiance est une forme de l'amour et quand on ne possède pas encore pleinement ce qu’on aime, la confiance prend le nom d'espérance.

si Tout se passe comme si la Sainte avait lu et médité la Somme théologique et pourtant il n'en est rien, mais, sous l’inspiration du Saint-Esprit dans la fidélité au Magistère de l’Eglise, la méditation de l’Écriture suffit à rendre compte de cette consonance admirable dans la ligne de prédestinations excep tionnelles.

Signalons entre autres ouvrages récents La Speranza, impegno di Dio, im pegno dell’uomo, AA. VV., Coll. « Fiamma viva », Pontificio Istituto di Spiritua lità, Ed. del Teresianum, Roma, 1972, p. 205.

Vaut d’être encore particulièrement recommandé Louis Liagre, c. s. sp., Retraite avec Sainte Thérèse de l'Enfant-Jésus, Ed. Annales de Ste Thérèse de Lisieux, réédition de 1953, 125 pages, et d’un point de vue qui est trop souvent laissé dans l’ombre rappelons notre opuscule La doctrine de Sainte Thérèse de l’Enfant-Jésus sur le purgatoire, Ed. de la Librairie du Carmel, 27, rue Madame, Paris (VI), 1950, 46 pages.

70 PHILIPPE DE LA TRINITÉ

b) Au titre de leur constitutif intrinsèque, « quoad genus naturae » l’habitus de foi viva ab intrinseco (participation du generari) et celui d’espérance viva ab intrinseco (participation du spirare) ont ceci de commun qu’ils sont l’un et l’autre réel lement distincts de la charité (participation du spirari), mais ceci de différent que la fides viva demeure de l’ordre de l’intel ligence tandis que la spes viva est, elle aussi, comme la charité, de l’ordre de la volonté, encore que ce soit à un titre différent puisque l’une et l'autre se réfèrent respectivement aux deux actes notionnels de la procession d’amour en la Trinité.

c) Au plan de l'analyse intellectuelle, l’habitus trinitaire de la spes viva est à celui de l’espérance « conceptuelle », vivante ou non, — ce que celui de la fides viva ab intrinseco est à celui de la foi vraie « conceptuelle », vivante ou non. Il y a, de ce point de vue, parfaite similitude. Foi et espérance « mortes » ne sont que « conceptuelles ».

d) Lorsque le sujet entre en possession de la vision béatifique, l'espérance, comme telle, disparaît. Voyons-le d’abord au plan « conceptuel ». Le P. Le Tilly l'a fort bien noté: « Si déjà l’amour se prête beaucoup moins à l'analyse que la connaissance, l’intelligence ayant sur elle-même des évidences et des intuitions plus directes que sur le sentiment, et le langage humain étant plutôt intellectuel qu’affectif, l’espérance exagère encore la dif ficulté des analyses et de leur expression par suite de son ca ractère d’extrême mobilité: elle est par nature une tendance, qui n’a d’autre réalité que d’être un mouvement vers la recherche d’un bien dont la possession fera disparaître la tendance à la poursuivre » 52. Cela s’applique donc à la vertu d’espérance. Dans la réciprocité de l’amour inter-personnel la confiance en l’amour de l’autre est, de part et d’autre, une composante, une garantie, de l'amour. Les époux s’aiment ainsi dans la confiance récipro que sans laquelle il n'y aurait pas de véritable amour. La con fiance-attente est une espérance, la confiance-possession est le repos terminal, — l'une et l’autre étant amour.

e) Lorsque le sujet entre en possession de la vision béatifique, l’habitus trinitaire de la spes viva connaît aussi sa muta tion: il cesse de pouvoir être dénommé espérance, car nous cessons alors « d’attendre », caractéristique essentielle de l’espé

52 Préface à l’Espérance, éd. bilingue de la Somme théologique, Revue des Jeunes, Desclée, Paris-Tournai, 1925, pp. 5-6.

rance, et car nous cessons aussi de croître en amour, mais l’habitus ne cesse pas pour autant d’être participation du spirare, en quoi consistait déjà le constitutif le plus profond de l’espé rance théologale: cette participation revêt même une chaleur toute nouvelle, en raison même de la vision béatihque, comme saint Thomas l’explique fort bien pour la charité, ainsi que nous le rappellerons ci-dessous (n. 75, b). C’est le repos, la pos session glorieuse. C’est parce que l’élu est ainsi associé au spi rare dans la plénitude du degré de sa prédestination qu'il peut en conséquence aimer le Père et le Fils dans la charité de l'Esprit-Saint selon cette même plénitude (spirari).

En bref, selon notre optique, disparaît de l’espérance, au soir de cette vie, tout ce qui en disparaissait dans la théologie traditionnelle, tandis qu'en demeure, dans la plénitude de la fin possédée, ce que nous croyons pouvoir et devoir en affirmer de nouveau au plan trinitaire, à la lumière de la révélation con cernant notre filiation adoptive et la procession d’amour.

73. - L'épître aux Hébreux ne nous donne-t-elle pas la clef de la vertu d'espérance? L'auteur inspiré écrit en effet:

« [...] confugimus ad tenendam propositam spem, quam sicut anchoram habemus animae tutam ac firmam, et incedentem usque ad interiora velaminis. Ubi praeoursor pro nobis introivit üesus, secundum ordinem Melchisedech pontifex factus in aeternum » (Heb., 6. 18-20).

Or, quel est le sanctuaire où Jésus est entré pour nous comme précurseur? Saint Jean est très clair à ce propos. Sans pour autant Le quitter (Jo., 14, 10), le Fils est venu du Père et est retourné au Père: ce sanctuaire est le sein du Père:

« Deum nemo vidit unquam: unigenitus Filius qui est in sinu Patris, ipse enarravit » (Jo., 1, 18).

« Exivi a Pâtre et veni in mundum; iterum relinquo mundum et vado ad Patrem » (Jo., 16, 28).

« Ego in eis, et tu in me: ut sint consummati in unum: et cognoscat mundus, quia tu me misisti, et dilexisti eos, sicut et me dilexisti. Pater, quos dedisti mihi, volo ut ubi sum ego, et illi sint mecum, ut videant claritatem meam, quam dedisti mihi: quia dilexisti me ante constitutionem mundi» (Jo., 17, 23-24).

Et voici les versets qui nous livrent le secret d’amour de la vertu d'espérance au niveaau trinitaire:

« [...] Dilexisti eos sicut et me dilexisti » (Jo., 17, 23).

72 PHILIPPE DE LA TRINITÉ

« [...] Ut dilectio, qua dilexisti me, in ipsis sit et ego in ipsis » (Jo., 17, 26).

« Ut omnes unum sint, sicut tu, Pater, 'in me et ego in te, ut et ipsi in nobis unum sint» (Jo., 17, 21).

Le Père nous aime parce que nous aimons son Fils: « Ipse Pater amat vos, quia vos me amastis » (Jo., 16, 27) et ce mystère d’amour tire son origine de la bienveillance du Père: « Nemo potest venire ad me nisi Pater qui misit me traxerit eum » (Jo., 6, 44).

L’espérance théologale ne pouvait donc être mieux com parée qu’à l’ancre nous rattachant solidement au commun amour du Père et du Fils, in sinu Patris, sanctuaire de la Trinité. Notre espérance théologale est le don spécifique du Père et du Fils, reposant sur l’Un et l’Autre.

Charité

74. - Notre amour pour Dieu est une réponse à son amour. Le disciple bien-aimé l’a écrit:

« In hoc est cari tas, non quasi nos dilexerimus Deum, sed quoniam ipse prior dilexit nos, et misit Filium suum propitiationem pro peccatis nostris » (1 Jo., 4, 10).

« Nos ergo diligamus Deum, quoniam Deus prior dilexit nos » (ibid., 4, 19).

Saint Thomas a bien traduit ces vérités en langage spé culatif:

« Gratia enim gratum faciens est in homine divinae dilectionis effectus. Proprius autem divinae dilectionis effectus in homine esse videtur quod Deum diligat. Hoc enim est praeoipuum in intentione diligentis, ut a dilecto reametur: ad hoc enim praecipue studium diligentis tendit, ut ad sui amorem dilectum attrahat; et nisi hoc accidat, oportet dilectionem dissolvi » {Summa Contra Gentiles, III, 151).

Ce qui concerne la charité théologale en sa profondeur trinitaire a déjà été dit: à la participation du spirare correspond celle du spirari, acte notionnel de l’Esprit d’Amour, — le Père et le Fils ont toutes les initiatives à notre égard et nous donnent en conséquence de pouvoir Les aimer tous deux par, avec et dans l’Esprit Saint.

Le Christ-Jésus l’a Lui-même très clairement affirmé: « Et ego rogabo Patrem et alium Paraclitum dabit vobis, ut maneat vobiscum in aetemum, Spiritum veritatis, quem mundus non potest accipere, quia non videt eum, nec scit eum: vos autem cognoscetis eum, quia apud vos manebit, et in vobis erit » (Jo., 14, 16-17).

Saint Paul met explicitement nos coeurs en rapport avec le Saint-Esprit par la charité: « Caritas Dei diffusa est in cordibus nostris per Spiritum Sanctum qui datus est nobis » {Rom., 5, 5).

75. - La théologie de l’exercice de la charité n’est plus à faire: amour de Dieu (vie de prière, - liturgie, contemplation) et amour du prochain. Tous les saints l’ont vécue53.

Arrêtons-nous à quelques points.

a) A la différence de la foi et de l'espérance, il ne saurait y avoir de charité théologale morte (II-II, 24, 12, c. et 4m). On peut, certes, faire des actes de bonté en état de péché mortel, mais c’est alors sans mérite aucun pour l'accroissement du Corps du Christ, car c’est sans charité: « Si distribuero in cibos pauperum omnes facultates meas [...], caritatem autem non habuero, nihil sum » (1 Cor., 13, 3).

Vivifiées par la charité, les bonnes oeuvres visibles et tan gibles en sont cependant l’aspect humain et doivent témoigner de notre foi vivante et de la vérité de notre amour pour Dieu:

« Nam in Christo Iesu neque circumoisio aliquid valet neque praeputium, sed fides, quae per caritatem operatur » (Gai., 5, 6). « Per caritatem Spiritus servite invicem » (ibid., 13).

« Si autem frater et soror nudi sint, et indigeant victu quotidiano,

53 Mentionnons entre autres Gérard Gilleman, s. j., Le primat de la charité en théologie morale, Muséum lessianum, section théologique, n. 50, Desclée de Brouwer, Paris, 1952, p. VIII-341, A. Royo-Marin, Teología de la perfección cri stiana, B. A. C., Madrid, 1955 p. XL-903 et du même auteur Teología de la caridad,

B. A. C., Madrid, 1960, p. XII-686. Voir aussi La carità, dinamismo di comunione nella Chiesa, AA. VV. Coll. « Fiamma viva », Pontificio Istituto di Spiritualité, Ed. del Teresianum, Roma, 1971, 189 pages.

Les pages que sainte Thérèse de l’E.-J. a consacrées à la pratique de l’amour fraternel comptent, d’évidence, parmi les plus belles de l’anthologie chrétienne sur ce sujet. — Les vertus théologales se tiennent de manière indissoluble et on ne peut, certes, exceller en une sans exceller en les autres, mais avec éven tuellement l’une ou l’autre dominante psychologique et sous cet angle-là « je pressens comme une affinité particulière entre la foi et saint Jean de la Croix (todo, nada, le tout et le rien) l’espérance et sainte Thérèse de l’Enfant- Jésus (confiance en l’amour miséricordieux), et la charité et sainte Thérèse de Jésus: Dédit ei Dominus latitudinem cor dis quasi arenam quae est in lit tore maris. Contemplative et fondatrice de nombreux monastères, son coeur était brûlant de charité théologale, amour de Dieu et des âmes » (Le doctorat de sainte Thérèse d’Avila, in La Pensée Catholique, n. 129, 1970, p. 48).

74 PHILIPPE DE LA TRINITÉ

dicat autem aliquis ex vobis illis: Ite in pace, calefacimini et saturamini, non dederitis autem eis quae necessaria sunt corpori, quid proderit? Sic et fides, si non habeat opera, mortua est in semetipsa » {lac., 2, 15-17).

b) Nous sommes sur la terre pour croître en charité et, comme l’écrit saint Jean de la Croix: « A la fin du jour, c’est sur l’amour qu’on vous examinera. Apprenez donc à aimer Dieu comme il désire l'être et laissez là ce que vous êtes » 54. La cha rité du ciel demeure fixée pour toujours au degré de celle que possédait le sujet au moment de sa mort.

Passée du chemin au terme, cette vertu théologale conserve encore son beau nom de charité car celui-ci n'implique aucune imperfection, mais, cela dit, la charité connaît elle aussi, en un sens, sa métamorphose à cause de la vision béatifique: son état n’est plus celui de la terre, sa splendeur en est tout autre. Au ciel, analogiquement, notre corps ressuscité sera essentiellement corps, mais dans un état de transfiguration glorieuse que nous ne pouvons guère imaginer (1 Cor., 15, 35-49).

« [...] Quantumcumque enim cognitio cognoscentis Deum per similitudinem proficiat, nunquam potest adaequari cognitioni eomprehensoris qui videi Deum per essentiam.

« Et similiter caritas viatoris non potest adaequari caritati comprehensoris: aliter enim aliquis affici tur ad praesentia, et aliter ad absentia » {de Ventate, 29, 3, 5m).

On relira ici avec fruit I-II, 67, 6, Utrum remaneat charitas post hanc vitam in gloria. - « Charitas autem est amor, de cuius ratione non est aliqua imperfectio: potest enim esse habiti, et non habiti, et visi, et non visi; unde charitas non evacuatur per gloriae perfectionem, sed eadem numero manet » (c.). « Imperfectio charitatis [in hac vita] per accidens se habet ad ipsam [...] unde, evacuata imperfectione charitatis, non evacuatur ipsa charitas» (lm). - «Charitas viae per augmentum non potest pervenire ad aequalitatem charitatis patriae, propter differentiam quae est ex parte causae: visio enim est quaedam causa arnoris [...]: Deus autem quanto perfectius cognoscitur, tanto perfectius amatur » (3m).

La charité du ciel ne peut pas ne pas être participation « sentie » au bonheur de Dieu « dont la joie (gaudium) est infi nie » (II-II, 28, 3), ce qui n’est évident pas le cas sur la terre. « Oculus non vidit, nec auris audivit, nec in cor hominis ascendit quae praeparavit Deus iis qui diligunt ilium » (1 Cor., 2, 9).

54 Maxime 80, p. 983 du volume Jean de la Croix, oeuvres complètes, version Cyprien-Lucien, Desclée de Brouwer, Paris, 4ème éd., 1967, p. XVI-1245. — Ceux qui vont en purgatoire n’y croissent plus dans l’amour.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('050290e8-6db6-5d32-a6c6-664c4d829ef6:10', '050290e8-6db6-5d32-a6c6-664c4d829ef6', 10, $bl$Pages 73 à 80$bl$, $bl$4. - Doctrine de saint Jean de la Croix

76. - Un livre pourrait être écrit pour montrer comment la doctrine du Docteur mystique illustre et fonde à la fois les thèses de théologie spéculative que nous avons tenté d’exposer. Ce n'est évidemment pas par hasard car il va de soi que les textes du Saint n'ont pas été étrangers à leur élaboration.

Nous nous contenterons ici de quelque citations55.

77. - La foi vivante. - L'illustration conceptuelle des vérités de la foi est fort peu de chose en comparaison de la lumière de l’obscurité de la foi, — comme le plus vil métal par rapport à l’or fin:

« Et quoiqu’il communique à l’âme quelque lumière en cette illu stration de vérités, néanmoins, elle est aussi différente - quant à la qualité - de celle qui est en foi, sans entendre clairement, qu’il y en a à dire de l’or fin au plus vil métal; et quant à la quantité, il y a autant à dire que d’une goutte d’eau à toute la mer. Parce qu’en l’une on lui communique la sagesse d’une ou deux ou trois vérités, etc., et en l’autre, toute la Sagesse de Dieu généralement, qui est le Fils de Dieu qui se communique à l’âme en foi » (Montée, livre II, 29, 239).

Les énoncés conceptuels sont à la vie de foi comme des la melles d’argent comparées à l'or qu’elles recouvrent:

« Les propositions et les articles que nous propose la foi, elle les ap pelle miroir de tes eaux argentées. Or, pour l’intelligence de ceci et des autres vers, il faut remarquer que la foi est comparée à l’argent

55 Nous donnons le texte de la version Cyprien-Lucien. éd. citée - Les In troductions du P. Lucien que contient ce beau volume demeurent d’un très grand prix. Signalons La comunione con Dio secondo San Giovanni délia Croce, AA. VV., Coll. « Fiamma viva », Ed. del Teresianum, Roma, 1968, p. 236.

Il y aurait également à rapporter ici tant de textes splendides de sainte Thérèse d’Avila que ses amis connaissent bien. Rappelons Marie-Eugène de I’Enfant-Jésus, Je veux voir Dieu, Éd. du Castelet, Tarascon, 3ème éd., 1963, p. 1150 et Santa Teresa maestra d’orazione, AA. W., Coll. «Fiamma viva», Éd. del Te resianum, 1963, p. 276, ainsi qu’Emmanuel Renault, Sainte Thérèse d’Avila et l’expérience mystique, Coll. Maîtres spirituels, Ed. du Seuil, Paris, 1970, p. 190.

Le P. Rousselot affirme de « la contemplation obscure infuse, proprement mystique » qu’elle a trouvé « ses docteurs classiques dans les grands saints du Carmel » (op. cit., 197, note 1). — «Ce n’est pas précisément comme avant-goût du Ciel que la contemplation est bonne et désidérable, c’est comme préparation au Ciel, écrit-il, et pour la mettre ici-bas au premier rang, il a fallu ce prin cipe réflexe qu’entre tous les moyens qui rendent capables d'une fin, il n’en est point en soi de plus efficace que celui qui est l’image de cette fin même » (199).

76 PHILIPPE DE LA TRINITÉ

en les propositions qu’elles nous enseigne, et que les vérités et la substance qu’elle contient en soi sont comparées à l’or; parce que cette même substance que nous croyons maintenant, vêtue et cou verte avec l’argent de la 'foi, nous devons la voir et en jouir à dé couvert en l’autre vie, l’or de la foi étant désormais à nu » (Cantique, XII, vers 2, 577).

On n'oubliera pas la comparaison des vases des soldats de Gédéon: « Tous les soldats avaient des lumières dans les mains et ne les voyaient pas, parce qu'elles étaient cachées dans les ténèbres des vases, lesquels étant rompus, la lumière parut aussitôt.

« De même la foi, qui est figurée par ces vases, contient en soi la lumière divine; laquelle foi étant achevée et cassée par la rupture et fin de cette vie mortelle, à l’instant paraîtra la gloire et la lumière de la divinité qu’elle contenait en soi » (Montée, II, 9, l'50).

La foi est le principe et le fondement des autres vertus:

« Et pour acquérir la grâce et l’union de l’Aimé, l’âme ne peut pren dre de meilleure tunique et chemise intérieure, pour fondement et principe des autres vêtements de vertus, que cette blancheur de foi, parce que sans elle, comme dit l'Apôtre, il est impossible de plaire à Dieu; et avec elle, il est impossible de ne pas lui plaire, puisque lui-même dit par un prophète: « Je t’épouserai en foi » [Os 2, 20], comme qui dirait: Si tu veux, ô âme, t’unir avec moi et m'épouser, tu dois venir intérieurement revêtue de foi» (Nuit, livre II, 21, 481).

Le Saint va prouver « que la foi est le moyen le plus proche et le plus proportionné à l’entendement, afin que l’âme puisse parvenir à l’union d’amour divin:

« Nous déduisons de ce qui a été dit, qu’afin que l'entendement soit disposé à cette union divine, il faut qu’il demeure net et vide de tout ce qui peut tomber dans le sens, et dénué et désoccupé de tout ce qu’il peut lui-même clairement entendre; de sorte qu’il demeure intimement en repos et accoisé, établi en la foi, laquelle seule est le plus proche et le proportionné moyen d’unir l'âme à Dieu [...]. « Et ainsi, par ce seul moyen Dieu se manifeste à l’âme en lumière divine, qui surpasse tout entendement. C’est pourquoi, tant plus l’âme a de foi, tant plus elle est unie à Dieu » (Montée, livre II, 9, 149).

Plus l’âme a de foi, plus elle est unie à Dieu en charité:

« Et parce que l’entendement ne peut trouver un plus grand recueil lement qu’en la foi, le Saint Esprit ne l’illuminera pas en autre chose davantage qu’en foi. Parce que, tant plus l’âme est pure et éminente en foi, tant plus elle a la charité de Dieu infuse; et tant plus elle a de charité, tant plus il l'éclaire et lui communique les dons du Saint Esprit, parce que la charité est la cause et le moyen par où ils se communiquent à elle » (Montée, livre II, 29, 239).

L'âme appelle la foi fontaine;

«Et elle l’appelle fontaine parce que d’elle découlent à l’âme les eaux de tous les biens spirituels. D’où vient que Notre Seigneur par lant à la Samaritaine, appela la foi du nom de fontaine, disant qu’en ceux qui croiraient en lui il se ferait une fontaine dont l’eau irait saillant jusqu’à la vie éternelle [Jn 4, 14] ; et cette eau est l’Esprit que les croyants devaient recevoir en leur foi [Jn 7, 38-39] » (Cantique, XII, vers 2, 576-577).

La foi est ici-bas l’analogue de la lumière de gloire au ciel:

« Parce que c’est là que tend et s’adresse ma plume - qui est à la divine conjonction et union de l’âme avec la substance divine - ce qui sera quand nous traiterons de l'intelligence mystique et con fuse et obscure, que nous remettons au lieu où nous dirons comment, moyennant cette notice amoureuse et obscure, Dieu s’unit avec l’âme en un degré sublime et divin; parce qu’en quelque manière, cette notice obscure amoureuse, qui est la foi, sert en cette vie pour l’union divine, comme la lumière de gloire sert en l’autre de moyen pour la claire vision de Dieu» {Montée, livre II, 24, 221).

« C’est un grand contentement et une grande satisfaction pour l’âme de voir qu’elle donne à Dieu plus qu’elle n’est en soi et plus qu’elle ne vaut, avec la même lumière et la même chaleur divines que Dieu lui donne; ce qui se fait en l'autre vie par le moyen de la lumière de gloire, et en celle-ci par le moyen de la foi très illuminée. C'est de cette façon que les profondes cavernes du sens donnent chaleur et lumière tout ensemble à leur Bien-Aimé, avec des excellences étranges. Elle dit tout ensemble, parce que la communication du Père et du Fils et du Saint Esprit est faite ensemble à l’âme, et qu’ils sont lu mière et feu d’amour en elle » (Vive Flamme d’amour, (III, vers 6, 801).

78. - L’espérance. - « Sur cette chemise [blanche] de la foi, l’âme aussitôt met la seconde couleur, qui est un pourpoint vert

«par lequel est signifiée (comme nous l’avons dit) la vertu d'espé rance avec laquelle l’âme premièrement se délivre et se défend du second ennemi, qui est le monde. Parce que cette verdure de vive espérance en Dieu donne à l’âme une telle vivacité, animosité et élèvement aux choses de la vie éternelle, qu’en comparaison de ce qu’elle espère là, tout le monde — comme il est en effet - lui semble sec, flétri, mort et de nulle valeur» {Nuit, livre II, 21, 482). « Pour cela, cette livrée de vert (parce qu’elle regarde toujours Dieu et ne met les yeux en autre chose et ne se contente que de lui seul) est si agréable à l’Aimé, qu’il est vrai de dire que l'âme obtient au tant de lui qu'elle espère de lui » (ibid., 483).

78 PHILIPPE DE LA TRINITÉ

79. - La charité.

O flamme vive d'amour Qui navres avec tendresse De mon âme le centre le plus profond...

« Cette flamme d'amour est l’Esprit de son Époux, qui n'est autre que le Saint Esprit, lequel l’âme sent désormais en soi non seule ment comme un feu qui la tient consommée et transformée en suave amour, mais aussi comme un feu qui, en outre, brûle en elle et jette flamme, ainsi que j’ai dit; et chaque fois que cette flamme flamboie, elle baigne l'âme en gloire et la rafraîchit avec la trempe d'une vie divine. Et telle est l’opération du Saint Esprit en l’âme transformée en amour » (Vive Flamme, I, vers 1, 719-720).

« En cette flamme, les actes de la volonté ravie et absorbée en la flamme du Saint Esprit s’unissent et montent, comme l’ange qui montait à Dieu dans la flamme du sacrifice de Manué [Jg 13, 20], Et ainsi, en cet état l’âme ne peut exercer d'actes. C’est le Saint Esprit qui les fait tous et y meut l’âme » (ibid., 720).

80. - Vie théologale, vie trinitaireS6.

« L’âme éprise de l’amour du Verbe Fils de Dieu son Époux, désirant de s’unir à lui par une vision claire et essentielle, pro pose ses angoisses d’amour » (Cantique, I, vers 1, 537).

« O Verbe, mon Époux, montrez-moi le lieu où vous êtes caché; en quoi elle lui demande la manifestation de sa divine essence, parce que le lieu où est caché le Fils de Dieu est (comme le dit saint Jean [1, 18]) le sein du Père, qui est l’essence divine, laquelle est éloignée et cachée aux yeux des mortels et à tout entendement; ce qu’Isaïe a voulu dire par ces paroles: Véritablement vous êtes un Dieu caché [Is 45, 15] » (ibid.).

L’âme désire la vision béatifique qui, seule, pourra la combler:

« C’est ce que l’Épouse a voulu dire en les Cantiques, lorsque, dé sirant l'union et le jonction de la divinité du Verbe son Époux, elle la demanda au Père disant: Indica mihi ubi pascas, ubi cubes in me ndie ([;C t 1, 6], ce qui signifie: Enseigriez-moi où vous paissez et où vous reposez sur le midi. Parce que lui demander où il paissait, c’était le prier qu’il lui montrât l’essence du Verbe divin, parce que le Père ne se glorifie ni se repaît en autre chose qu’en le Verbe son Fils uni

56 L’une des plus grandes gloires du Carmel est Soeur Elisabeth de la Trinité, Souvenirs, Ed. Saint-Paul, Paris, 1956, pp. XLIII-427 et Réflexions et pensées sous forme de retraite, Carmel de Dijon, 1968, pp. 84. — Mentionnons l’article du P. Philipon, Elisabeth de la Trinité, dans le Dictionnaire de Spiritualité, tome IV, col. 590-594.

que; et en le priant de lui montrer où il se couchait au midi, c’était lui demander la même chose, car le Père ne repose et n’est contenu en autre lieu qu’en son Fils, dans lequel il se repose, lui communi quant toute son essence au midi, qui est en l'éternité où il l’engendre toujours » (ibid., 538-539).

Il faut relire là en entier le commentaire du Docteur sur la XXXIX strophe du Cantique. Soulignons seulement les affir mations décisives que voici;

« [Le Saint Esprit], par une manière d’aspirer par cette sienne aspiration divine, élève hautement l’âme et l’informe afin qu’elle aspire en Dieu la même aspiration d’amour que le Père aspire au Fils et le Fils au Père, qui est le Saint Esprit même, lequel ils aspi rent en elle ladite transformation. Car ce ne serait pas une véritable transformation, si l’âme ne s’unissait et ne se transformait aussi au Saint Esprit, comme aux deux autres Personnes divines (bien que non pas en un degré manifeste et évident, à cause de la bassesse et de la condition de cette vie)» (vers 1, 680).

« L'âme unie et transformée en Dieu aspire en Dieu à Dieu la même aspiration divine que Dieu, étant en elle, aspire en soi-même à elle

- ce que saint Paul, selon que je le comprends, a voulu signifier lorsqu’il dit: Quoniam autem estis filii Dei, misit Deus Spiritum Filii sui in corda vestra clamantem: Abba, Pater, [Ga 4, 6], c’est à savoir: Or, pour autant que vous êtes enfants de Dieu, Dieu a envoyé l’Esprit de son Fils en vos coeurs, criant au Père en sa prière, ce qui arrive en les personnes parfaites de la manière susdite» (ibid., 680-681). « Et il n’y a pas de quoi s’émerveiller que l’âme puisse une chose si haute, car supposé que Dieu lui fasse cette grâce que d’arriver à être déiforme et unie en la très sainte Trinité, en quoi elle devient Dieu par participation, pourquoi est-il incroyable qu’elle opère son oeuvre d’entendement, de connaissance et d’amour en la Trinité, conjointement avec la Trinité, comme la Trinité même, toutefois par une manière participée, Dieu opérant cela en elle?» (ibid., 681). « [...] Ce qui est pour l’âme participer à Dieu en opérant en lui et en sa compagnie l'oeuvre de la sainte Trinité, en la façon que nous avons dite, à cause de l’union substantielle entre l’âme et Dieu » (ibid., 682).

La Vive Flamme d’amour redonne le même enseignement:

« Et comme en ce présent que l’âme fait à Dieu, elle lui donne le Saint Esprit comme une chose sienne et avec une volontaire remise, ann qu’il s’aime en lui ainsi qu’il le mérite, elle reçoit un contente ment et une jouissance inestimables, parce qu’elle voit qu’elle donne à Dieu une chose qui est à elle en propriété et qui ■toutefois est pro portionnée à l’être infini de Dieu [...] « Et ainsi, il se fait entre Dieu et l’âme un amour réciproque qui s’établit en conformité d'union et de don de mariage, en lequel tous deux assemblés possèdent les biens l’un de l’autre, qui consistent en la divine essence, chacun d'eux les possédant librement, à cause du don volontaire qu’ils en ont fait l’un à l’autre, disant l'un à l'autre 80 PHILIPPE DE LA TRINITÉ

ce que le Fils de Dieu disait à son Père en saint Jean [17, 10]: Omnia mea tua sunt, et tua mea sunt, et clarificatus sum in eis » (Strophe 3, vers 5 et 6, 800-801).

Le Chanoine Catherinet l’a justement écrit: « Ce que les âmes de foi possèdent réellement mais inconsciemment et sans jouissance, ce que les Saints au ciel contemplent en pleine clarté béatifiante, les âmes mystiques l’entrevoient et le savourent dans une anticipation qui est encore la foi obscure, mais que percent déjà quelques rayons lumineux et chauds de l’aurore du plein jour qui approche » 57.

81. - Il est, pour nous, bien évident que la théologie spécu lative traditionnelle des vertus théologales doit être dépassée pour pouvoir nous permettre de reconnaître la portée dogmati que des affirmations les plus audacieuses de saint Jean de la Croix, Docteur de l’Église. Ses écrits ne relèvent pas seulement d’un genre littéraire poëtico-mystique: ils ont aussi valeur spé culative et surpassent ainsi, à leur manière, l’enseignement doc trinal de saint Thomas d'Aquin en ce qui concerne notre parti cipation de grâce à la vie trinitaire.

82. - C’est dans la vie d'oraison que saint Jean de la Croix a puisé son savoir. Qu’il soit un éminent praticien de la contem plation, c’est bien sûr, et Jacques Mari tain a publié sous ce titre une fort belle étude58, mais nous ne faisons pas nôtre cepen dant, sans réserve aucune, le parallèle qu'il établit entre « le

57 Chronique de théologie ascétique et mystique, § II, — Autour de saint Jean de la Croix, in L’Ami du Clergé, 12 mai 1932, p. 298: « Ce que la foi révèle à tous les chrétiens, ce que la théologie cherche à expliquer aux doctes, le Docteur mystique l’a expérimenté dans sa propre vie spirituelle » (299). « Les formules de S. Jean de la Croix se trouvent pleinement justifiées si on les applique à l’âme du Verbe incarné. Mais du même coup elles apparaissent également justi fiées, toutes proportions gardées, si on les applique aux âmes saintes » (298). Du même auteur: La Sainte Trinité et notre filiation adoptive in La Vie Spi rituelle 39 [1934] n. 176, pp. 113-128. « Nous participons dans le Fils au mouvement d'amour envers le Père par lequel le Fils concourt à produire le Saint-Esprit » (art. cit., 125, souligné par l’A. qui cite ensuite le Cantique Spirituel, strophe 39 et renvoie à la Vive Flamme, strophe 3, vers 5 et 6).

Se reporter à Dom Germain Leblond, o. s. b.. Fils de Lumière, préface du

R. P. Louis Bouyer de l’Oratoire, Presses monastiques, Abbaye Ste-Marie de La Pierre-qui-Vire, 1961, chap. III, Rôle du don de sagesse, pp. 167-197 et à Federico Ruiz-Salvador, o. c. d.. Introducción a San Juan de la Cruz, déjà cité, Cap. 22. — En el mas profundo centro, 2. - Convivencia trinitaria, pp. 645-650 et 3. - Momen tos culminantes, pp. 650-656.

s Études Carmélitaines, vol. d’avril 1931, pp. 62-109.

Docteur de la Lumière et le Docteur de la Nuit » (art. cit., 62) de la manière que voici:

« A côté de ce savoir communicable, qui a lieu par les idées, il y a, écrit l’auteur, un autre savoir, qui porte sur le concret comme tel et qui a lieu par voie expérimentale: un savoir incommunicable [...] Lorsqu’un tel savoir porte sur Dieu, c’est la contemplation infuse [...] » (62-63).

« Saint Jean de la Croix est le grand Docteur de ce suprême savoir incommunicable, comme saint Thomas d’Aquin est le grand Docteur du suprême savoir communicable » (63).

La grandeur et la gloire de saint Jean de la Croix tiennent en réalité, très objectivement, à l’un comme à l'autre de ces deux savoirs suprêmes.

Jacques Maritain écrit encore: « Cette science pratique de la contemplation est celle où Jean de la Croix est maître » (69). Il y est maître, certes, mais son magistère transcende ce savoir pratique59.

Conclusion

83. - L’excellent article documentaire, consacré par le P. Ro berto Moretti à l’Inhabitation dans le Dictionnaire de Spiritua lité débute ainsi et c’est fort juste: « Étant donné que la voca

59 J. Maritain y insiste. « Nous savons maintenant, et c’est ce que je vou’ais avant tout préciser, nous savons situer exactement l’un par rapport à l’autre saint Jean de la Croix et saint Thomas d’Aquin. Saint Thomas, disions-nous plus haut, est le Docteur par excellence de la théologie dogmatique et moraie, il est en particulier le Docteur par excellence de la science spéculative pratique de la contemplation et de l’union à Dieu. Saint Jean de la Croix est le Docteur par excellence de la science pratiquement pratique de la contemplation et de l’union à Dieu. L’un explique et fait voir, l’autre guide et conduit; l’un projette sur l’être toutes les lumières intelligibles, l’autre même la liberté à travers toutes les nuits du dépouillement; par sa mission enseignante l’un est un démonstrateur, l’autre un praticien de la Sagesse. C’est à ce point de vue de la science pratique qu’il faut se placer pour comprendre l’enseignement de saint Jean de la Croix » (72).

Les « lexiques conceptuels » des deux Docteurs ne sont pas les mêmes, poursuit l’A. « L'intelligence passe d’un vocabulaire conceptuel à l'autre, comme elle passe du latin au chinois ou à l’arabe. Mais elle ne saurait appliquer à l’un la syntaxe de l’autre, elle ne saurait juger de la valeur ontologique d’une formule mystique ou d’un énoncé pratiquement pratique qu'en tenant compte des modifications qu’il leur faut subir lorsqu’ils sont traduits dans le registre ontologique » (83). — Qu’ü leur faut subir? Parfois, et très souvent même, oui, mais ce n’est pas toujours le cas, et cela notamment en ce qui ressortit à l’épa nouissement de notre filiation adoptive au niveau trinitaire.

82 PHILIPPE DE LA TRINITÉ

tion de l’homme, c'est la communion avec Dieu (Vatican II, Constitution Gaudium et spes, n. 19) et que cette communion se réalise surtout dans la ’ koinonia ’ avec les divines Personnes (1 Jean 1, 3), aucun autre aspect du mystère chrétien ne touche de plus près la perfection spirituelle que l'inhabitation » 60. L’auteur souligne que la problématique théologique de l’inhabitation est fort complexe (col. 1745) et fait ainsi le point de la question quant aux vérités communément admises par les théologiens:

« Les nombreuses opinions divergentes des théologiens pourraient faire croire que l’ensemble de la question demeure incertain et discuté. Il n’en est rien. Les vérités essentielles de la théologie et de la vie spirituelles sont de ’ possession tranquille ’. Il suffit d’en énu mérer quelques-unes: le fait de l’inhabitation; le fait que les trois Personnes habitent l’âme; que les trois Personnes elles-mêmes sont présentes, et pas seulement des dons sanctifiants; la connexion né cessaire et efficace entre la grâce et l'inhabitation; l’importance de la connaissance et de l'amour, au moins au niveau des ’ habitus ’; la nécessité d’une action, - qui est commune aux trois Personnes -, pour réaliser la présence; la distinction profonde entre l’inhabitation et la présence commune, dite ’d’immensité’» ‘(col. 1747).

L’auteur expose ensuite les « principales opinions des théo logiens » (col. 1747-1752) avant d’en arriver aux « points fonda mentaux de la doctrine de saint Thomas » (col. 1752-1755). Cette présentation très objective nous confirme dans la con viction de l'insuffisance non moins objective, pensons-nous, des solutions analysées. Pour sortir de l’impasse, il est nécessaire de reconnaître très clairement que notre filiation adoptive est une participation ontologique de la Filiation du Verbe, ne se référant pas à Lui par simple appropriation, et d’affirmer réso lument qu'en conséquence les trois vertus théologales sont, en leur profondeur intime, des participations vitales aux trois actes notionnels, generari, spirare et spirari, de la Trinité.

® L’exposé se divise en trois parties: I. Sources bibliques. — II. Réflexion théologique. — III. Expérience mystique (col. 1735-1767).

Le texte de la section III (col. 1757-1767) est de Guy M. Bertrand et traite de sainte Thérèse d’Avila et de Marie de l’Incarnation, ursuline.

## Notes

Philippe de la Trinité, o.c.d.$bl$);

insert into public.manual_books (id, title, author, category, description, published, sort) values ('d87e4381-60e0-52d6-b427-10833777f8b2', $bl$La doctrine de Christ$bl$, $bl$Scott Nelson — Institut biblique Logos$bl$, 'course', null, true, 1150)
  on conflict (id) do update set title = excluded.title, author = excluded.author, category = excluded.category, description = excluded.description, published = excluded.published, sort = excluded.sort;
delete from public.manual_chapters where book_id = 'd87e4381-60e0-52d6-b427-10833777f8b2';
insert into public.manual_chapters (id, book_id, number, title, content) values ('d87e4381-60e0-52d6-b427-10833777f8b2:1', 'd87e4381-60e0-52d6-b427-10833777f8b2', 1, $bl$LEÇON 1 LA PREEXISTENCE ET LA DIVINITE DE CHRIST$bl$, $bl$I. LA NATURE DE LA DOCTRINE . . .

A. La doctrine de la préexistence enseigne que Christ existait avant toutes choses. Il est donc Dieu.

B. Il y a deux façons d’appliquer cette doctrine

1. On peut montrer que Christ existe depuis longtemps, en faisant appel aux christophanies dans l’Ancien Testament ou bien un verset tel que Jean 8:58 « Jésus leur dit: En vérité, en vérité, je vous le dis, avant qu'Abraham fût, je suis. »

2. On peut montrer que Christ existe depuis toujours. Le verset le mieux connu à cet égard est Jean 1:1 « Au commencement était la Parole, et la Parole était avec Dieu, et la Parole était Dieu. »

Depuis quand Jésus-Christ existe-t-il ? ____________________________________________

II. LA PRÉ-EXISTENCE DE CHRIST DANS L’ANCIEN TESTAMENT

A. Les versets qui indiquent qu’il existe depuis longtemps

1. Si l’on accepte que « l’ange de l’Eternel » représente une christophanie dans l’Ancien Testament ; on peut y voir Christ souvent, surtout dans les passages suivants: Genèse 16:7-13; « 7L'ange de l'Éternel la trouva près d'une source d'eau dans le désert, près de la source qui est sur le chemin de Schur. 8Il dit: Agar, servante de Saraï, d'où viens-tu, et où vas-tu? Elle répondit: Je fuis loin de Saraï, ma maîtresse. 9L'ange de l'Éternel lui dit: Retourne vers ta maîtresse, et humilie-toi sous sa main. 10L'ange de l'Éternel lui dit: Je multiplierai ta postérité, et elle sera si nombreuse qu'on ne pourra la compter. 11L'ange de l'Éternel lui dit: Voici, tu es enceinte, et tu enfanteras un fils, à qui tu donneras le nom d'Ismaël; car l'Éternel t'a entendue dans ton affliction. 12Il sera comme un âne sauvage; sa main sera contre tous, et la main de tous sera contre lui; et il habitera en face de tous ses frères. 13Elle appela Atta El roï le nom de l'Éternel qui lui avait parlé; car elle dit: Ai-je rien vu ici, après qu'il m'a vue? » Exode 3:2-6; « 2L'ange de l'Éternel lui apparut dans une flamme de feu, au milieu d'un buisson. Moïse regarda; et voici, le buisson était tout en feu, et le buisson ne se consumait point. 3Moïse dit: Je veux me détourner pour voir quelle est cette grande vision, et pourquoi le buisson ne se consume point. 4L'Éternel vit qu'il se détournait pour voir; et Dieu l'appela du milieu du buisson, et dit: Moïse! Moïse! Et il répondit: Me voici! 5Dieu dit: N'approche pas d'ici, ôte tes souliers de tes pieds, car le lieu sur lequel tu te tiens est une terre sainte. 6Et il ajouta: Je suis le Dieu de ton père, le Dieu d'Abraham, le Dieu d'Isaac et le Dieu de Jacob. Moïse se cacha le visage, car il craignait de regarder Dieu. » Juge 13:3-23.

2. L’homme, dans Josué 5:13-15 « 13Comme Josué était près de Jéricho, il leva les yeux, et regarda. Voici, un homme se tenait debout devant lui, son épée nue dans la main. Il alla vers lui, et lui dit: Es-tu des nôtres ou de nos ennemis? 14Il répondit: Non, mais je suis le chef de l'armée de l'Éternel, j'arrive maintenant. Josué tomba le visage contre terre, se prosterna, et lui dit: Qu'est-ce que mon seigneur dit à son serviteur? 15Et le chef de l'armée de l'Éternel dit à Josué: Ote tes souliers de tes pieds, car le lieu sur lequel tu te tiens est saint. Et Josué fit ainsi. » est une apparition du Christ à peu près 14 siècles avant son incarnation :

## Combien de temps avant l’incarnation voyons-nous l’apparition du Christ ? ____________

a. Il est Dieu :

1) Comme l’Eternel lui-même, cet homme est appelé le chef de l’armée de l’Eternel (Josué 5:14).

2) Comme dans Exode 3:5, « Dieu dit: N'approche pas d'ici, ôte tes souliers de tes pieds, car le lieu sur lequel tu te tiens est une terre sainte. » où il s’agit explicitement de Dieu, le lieu était saint ; il a fallu que le leader humain (Moïse ou Josué) enlève ses souliers (Josué 5:15).

b. Le fait que Dieu est apparu comme un homme (Josué 5:13; Jean 1:14 « Et la parole a été faite chair, et elle a habité parmi nous, pleine de grâce et de vérité; et nous avons contemplé sa gloire, une gloire comme la gloire du Fils unique venu du Père. »).

c. Le fait qu’il a dirigé le peuple de Dieu dans la terre promise. Christ seul mène son peuple au ciel (Jean 14:3 « Et, lorsque je m'en serai allé, et que je vous aurai préparé une place, je reviendrai, et je vous prendrai avec moi, afin que là où je suis vous y soyez aussi. »)

d. Il n’a pas refusé l'adoration de Josué. (Josué 5:14b-15) comme aurait fait un ange (Apocalypse 19:10; « Et je tombai à ses pieds pour l'adorer; mais il me dit: Garde-toi de le faire! Je suis ton compagnon de service, et celui de tes frères qui ont le témoignage de Jésus. Adore Dieu. -Car le témoignage de Jésus est l'esprit de la prophétie. » 22:9 « Mais il me dit: Garde-toi de le faire! Je suis ton compagnon de service, et celui de tes frères les prophètes, et de ceux qui gardent les paroles de ce livre. Adore Dieu.) Sous quelle forme Christ s’est-il présenté dans l’Ancien Testament ? ___________________

B. Ces deux versets indiquent que Christ existe depuis toujours

1. Esaïe 9:5, « Car un enfant nous est né, un fils nous est donné, Et la domination reposera sur son épaule; On l'appellera Admirable, Conseiller, Dieu puissant, Père éternel, Prince de la paix. » la prophétie d’un fils qui nous est donné (cf. Jean 3:16), l’appelle « Père éternel »

2. Michée 5:1, « Et toi, Bethléhem Éphrata, Petite entre les milliers de Juda, De toi sortira pour moi Celui qui dominera sur Israël, Et dont l'origine remonte aux temps anciens, Aux jours de l'éternité. » la prophétie de celui qui naîtrait à Bethléem (cf. Matthieu 2:2-6), dit « ..dont les activités (ou bien, l’origine) remontent aux temps anciens, aux jours de l’éternité. »

## Quels deux versets montrent clairement que Christ existe depuis toujours ? _____________

III. LA PRE-EXISTENCE DE CHRIST DANS LE NOUVEAU TESTAMENT

A. Les versets qui indiquent qu’il existe depuis longtemps

1. Jean-Baptiste a dit, « Jean lui a rendu témoignage, et s'est écrié: C'est celui dont j'ai dit: Celui qui vient après moi m'a précédé, car il était avant moi. » (Jean 1:15), en dépit du fait que Jean est né avant Jésus.

2. Il était dans le désert avec Israël, « et qu'ils ont tous bu le même breuvage spirituel, car ils buvaient à un rocher spirituel qui les suivait, et ce rocher était Christ. » 1 Corinthiens 10:4

3. Christ a dit, « Avant qu’Abraham fût, je suis » (Jean 8:58).

B. Les versets qui indiquent que Christ existe depuis toujours :

1. Il était avec Dieu au commencement (Jean 1:1-2 « 1Au commencement était la Parole, et la Parole était avec Dieu, et la Parole était Dieu. 2Elle était au commencement avec Dieu »).

2. Il est « avant toute choses » (Colossiens 1:17 « Il est avant toutes choses, et toutes choses subsistent en lui »).

3. Avant la fondation du monde :

a. Christ avait la gloire auprès de Dieu. (Jean 17:5 « Et maintenant toi, Père, glorifie-moi auprès de toi-même de la gloire que j'avais auprès de toi avant que le monde fût »).

b. Christ était aimé par le Père (Jean 17:24 « Père, je veux que là où je suis ceux que tu m'as donnés soient aussi avec moi, afin qu'ils voient ma gloire, la gloire que tu m'as donnée, parce que tu m'as aimé avant la fondation du monde »).

c. Christ était prédestiné à devenir l’agneau de Dieu (1 Pierre 1:19-20 « 19mais par le sang précieux du Christ, comme d'un agneau sans défaut et sans tache, 20prédestiné avant la fondation du monde, et manifesté à la fin des temps, à cause de vous, »)

## Expliquez les trois choses qui montrent que Christ existe depuis toujours : ______________

______________________________________________________________________________$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('d87e4381-60e0-52d6-b427-10833777f8b2:2', 'd87e4381-60e0-52d6-b427-10833777f8b2', 2, $bl$LA DIVINITE DE CHRIST$bl$, $bl$Dans la théologie évangélique, on donne cinq façons d’établir la divinité d’un être. Elles sont : les déclarations directes, les noms et les titres divins, les attributs divins, les œuvres divines, et l’acceptation de l’adoration. On peut ainsi montrer que, selon la Bible, Christ est Dieu. Quelles sont les cinq façons d’établir la divinité d’un être ? ___________________________

______________________________________________________________________________

I. LES DECLARATIONS DIRECTES

A. Esaïe 9:5 Ŕ « Car un enfant nous est né, un fils nous est donné, Et la domination reposera sur son épaule; On l'appellera Admirable, Conseiller, Dieu puissant, Père éternel, Prince de la paix. »

1. Certaines sectes enseignent que ce verset montre que Christ n’est pas égal à Dieu, parce qu’il l’appelle Dieu puissant, tandis que la Bible appelle Dieu le Père Dieu Tout-Puissant. Face à cet argument risible, il faut leur demander en combien de dieux croient-ils. Sont-ils des polythéistes qui croient dans l’existence de deux dieux différents, à savoir « Dieu puissant » et « Dieu tout-puissant ? » Sinon, pourquoi nient-ils que ces versets se référent au même Dieu, qu’il n’y a qu’un seul Dieu, et que Christ est Dieu ?

2. Dans Esaïe 10:21, Dieu (le Père) est appelé « Dieu Puissant, » exactement la même phrase qui se trouve dans Esaïe 9:5 ! Qu’il s’agit du seul vrai Dieu se voit clairement dans le contexte, où il est aussi appelé « l’Eternel » (v. 20), « le Saint d’Israël » (v. 20), « le Seigneur » (vv. 23-24), et « l’Eternel des armées » (vv, 23-24)

Quels sont les titres attribués à Jésus qui dévoilent sa Déité ? _________________________

______________________________________________________________________________

B. Matthieu 1:23 « …on lui donnera le nom d’Emmanuel, ce qui signifie Dieu avec nous. »

C. Matthieu 4:5-7 « Le diable le transporta dans la ville sainte, le plaça sur le haut du temple, 6et lui dit: Si tu es Fils de Dieu, jette-toi en bas; car il est écrit: Il donnera des ordres à ses anges à ton sujet; Et ils te porteront sur les mains, De peur que ton pied ne heurte contre une pierre. 7Jésus lui dit: Il est aussi écrit: Tu ne tenteras point le Seigneur, ton Dieu. »

1. Après que Satan eut tenté Jésus (vv. 1, 5-6), « Jésus lui répondit : Tu ne tenteras point le Seigneur, ton Dieu » (v. 7).

2. En d’autres termes, selon Jésus Satan a enfreint le commandement de ne pas tenter Dieu (Deutéronome 6:16): Mais Satan, qu’a-t-il fait ? Il vient de tenter Jésus ! Alors Jésus se considérait Dieu.

Qui Satan a-t-il tenté lorsqu’il a tenté Jésus dans le désert ? __________________________

D. Jean 1:1 Ŕ « …et la Parole était Dieu. »

1. Le verset 14 du même chapitre montre que « la Parole » se réfère à Christ.

2. Tous les savants de la langue grecque, qu’ils soient chrétiens ou non, sont d’accord que la traduction « la parole était un dieu » n’est pas possible grammaticalement. Cette « traduction » a été formulée par les « Témoins de Jéhovah » afin d’appuyer leur reniement de la divinité du Christ.

E. Jean 1:18 - « Dieu le Fils unique...est celui qui la fait connaître. »

1. Ce verset admet un problème textuel :

a. Bon nombre de manuscrits portent « le Dieu unique... »

b. Beaucoup d’autres portent « le Fils unique... »

2. Les mots grecs qui sont traduits dans la version Segond « Dieu le Fils unique » ne peuvent pas représenter le texte original :

a. Ils sont évidemment un mélange des deux autres leçons.

b. Ils ne se retrouvent que dans un seul manuscrit latin, et dans les écrits d’Irénée et d’Origène.

F. Jean 20:28 Ŕ « Mon Seigneur et mon Dieu. »

G. Romains 9:5 Ŕ « le Christ, qui est au-dessus de toutes choses, Dieu béni éternellement. » Le sens que les « Témoins de Jéhovah » donnent a ce verset, , savoir, « le Christ, qui est au-dessus de toutes choses. Que Dieu soit béni éternellement » est possible grammaticalement, mais les savants s’accordent sur le fait qu’il n’est probablement pas correct.

H. Philippiens 2:6 « lequel, existant en forme de Dieu, n'a point regardé comme une proie à arracher d'être égal avec Dieu, »

1. Jésus existait depuis toujours « en forme de Dieu. » Ce mot « forme » se réfère à la forme externe et visible d’un objet, qui reflète son essence. Le fait d’être, biologiquement et essentiellement « homme » ou « femme » est reflété dans la forme externe d’une personne. Comment distinguer entre un animal essentiellement « chat » et un autre essentiellement « chien ? » Par leurs formes externes.

2. Pareillement Jésus, qui était essentiellement Dieu, s’est montré « en forme de Dieu. »

a. « Celui qui ma vu, a vu le Père » (Jean 14:9).

b. « Le Fils est le reflet de sa gloire et l’empreinte de sa personne » (Hébreux 1:3).

Expliquez ce que cela veut dire : Exister en forme de Dieu …_________________________

______________________________________________________________________________

I. Colossiens 2:9 Ŕ « En lui habite corporellement toute la plénitude de la divinité. » Ce verset, qui semble être un fort appui de la divinité du Christ, est encore plus fort quand on constate que les opposants de Paul à Colosses utilisaient le terme « la plénitude » pour se référer au Dieu le plus haut dans leur système de théologie. Ce que Paul veut exprimer, alors, c’est : Tout ce que vous croyez être compris dans l’essence de la divinité, je vous déclare qu’il se trouve en Christ.

Qu’est-ce qui existe en Christ selon Col. 2.9 ? _______________________________________

J. 1 Timothée 3:16 Ŕ « Et, sans contredit, le mystère de la piété est grand: celui qui a été manifesté en chair, justifié par l'Esprit, vu des anges, prêché aux Gentils, cru dans le monde, élevé dans la gloire. »

1. Ce verset aussi admet un problème textuel :

a. Bon nombre de manuscrits portent « Dieu a été manifesté.., »

b. Beaucoup d’autres portent, « Celui qui a été manifesté... »

2. Le changement dans les anciens manuscrits grecs aurait été très facile à faire accidentellement ( -O ), et il n’est pas possible de déterminer avec certitude quel mot Paul a employé en rédigeant l’épître.

K. Tite 2:13 « en attendant la bienheureuse espérance, et la manifestation de la gloire du grand Dieu et de notre Sauveur Jésus Christ, »

1. La version Segond porte, « la gloire du grand Dieu et de notre Sauveur Jésus- Christ. »

2. Le Segond, version revue, donne une meilleure traduction, « »

a. On peut comparer 2 Pierre 1:1, où la traduction correcte se lit, « la justice de notre Dieu et du Sauveur Jésus-Christ. » La structure grammaticale des deux versets est différente, Tite 2:13 appuie la divinité du Christ ; 2 Pierre 1:1 ne le fait pas.

c. La « traduction » de Tite 2:13 par les « Témoins de Jéhovah, » « la gloire de notre grand Dieu et du Sauveur Jésus-Christ » n’est pas correcte, car le mot « du » ne se retrouve pas dans le texte grec du verset.

Comment Tite 2.13 confirme la divinité de Jésus-Christ ? __________________

L. Hébreux 1:8 - Mais il a dit au Fils : « Ton trône, Ô Dieu, est éternel. »

M. I Jean 5:20 Ŕ « ...nous sommes dans le Véritable (c’est-à-dire, Dieu) en son Fils Jésus- Christ. C’est lui qui est le Dieu véritable, et la vie éternelle. »

1. C’est fort probable que le pronom « lui » se réfère à Jésus-Christ, et non « Véritable. »

2. On peut aussi comparer la description « le Dieu véritable et la vie éternelle » avec ce que Jésus dit de lui-même dans Jean 14:6, « je suis...la vérité et la vie. »

## Quelle conclusion pouvons-nous tirer de la quantité de versets qui parlent de la divinité de

Jésus ? _______________________________________________________________________

II. LES NOMS ET LES TITRES DIVINS

A. Le Fils de Dieu

1. Le terme « Fils de Dieu » en lui-même implique égalité avec Dieu :

a. Les Juifs qui s’opposaient Christ le comprenaient (Jean 5:18; « A cause de cela, les Juifs cherchaient encore plus à le faire mourir, non seulement parce qu'il violait le sabbat, mais parce qu'il appelait Dieu son propre Père, se faisant luimême égal à Dieu. » 19:7 « Les Juifs lui répondirent: Nous avons une loi; et, selon notre loi, il doit mourir, parce qu'il s'est fait Fils de Dieu »).

b. Le mot « fils » dans la culture juive à cette époque-là avait une signification beaucoup plus large que le simple « enfant mâle. » Il voulait dire « personnage présentant les caractéristiques de. »

1) Marc 3:17, où Jésus appelle Jacques et Jean « les fils du tonnerre. »

2) Actes 4:36, où Joseph reçoit le nom Barnabas,’ qui veut dire « le fils d’exhortation. »

3) Galate 3:7, où il est écrit que « ce sont ceux qui ont la foi qui sont fils d’Abraham. »

4) Actes 13:10, où le magicien Elymas est appelé « le fils du diable. »

5) Jean 8:39 « Ils lui répondirent: Notre père, c'est Abraham. Jésus leur dit: Si vous étiez enfants d'Abraham, vous feriez les œuvres d'Abraham. » et 1 Jean 3:10, « C'est par là que se font reconnaître les enfants de Dieu et les enfants du diable. Quiconque ne pratique pas la justice n'est pas de Dieu, non plus que celui qui n'aime pas son frère. » où le mot « enfant » est employé au lieu du mot « fils. »

c. Fait à remarquer : Christ ne s’appelle jamais l’enfant de Dieu ce qui impliquerait un processus de génération et de naissance.

Que pouvons-nous apprendre de l’expression « Fils de Dieu » ? _______________________

2. Les Juifs ont accusé Christ du blasphème parce qu’il :

a. S’est fait Dieu - Jean 10:33 « Les Juifs lui répondirent: Ce n'est point pour une bonne oeuvre que nous te lapidons, mais pour un blasphème, et parce que toi, qui es un homme, tu te fais Dieu. ».

b. S’est fait Fils de Dieu - Jean 10:36 « celui que le Père a sanctifié et envoyé dans le monde, vous lui dites: Tu blasphèmes! Et cela parce que j'ai dit: Je suis le Fils de Dieu. »

c. Comme la phrase « Fils de l’homme » n’implique pas une origine humaine pour Christ, mais plutôt exprime sa vraie humanité, pareillement, la phrase « Fils de Dieu » n’implique aucune origine pour Christ, même divine, mais plutôt exprime sa vraie divinité.

d. Le mot (monogenés, fils unique - Jean 1:14; 3:16, 18; 1 Jean 4:9) ne veut pas dire « seul engendré, » mais « unique » comme on voit clairement dans Hébreux 11:17, où Isaac est appelé le fils unique (monogenés) d’Abraham en dépit du fait qu’Abraham avait beaucoup d’autres fils. Isaac était le seul et unique fils qui a reçu la promesse originellement donnée à Abraham (cf. Genèse 21:12c).

De quoi les juifs ont-ils accusé Jésus? _____________________________________________

Qu’apprenons-nous de cela ? ____________________________________________________

B. Le Seigneur ( kurios)

1. « La Bible utilisée ordinairement au temps du Christ était la version grecque des Septante (LXX) où le nom sacré de Dieu, Yahweh, a été traduit par le terme grec ( Esaïe 42:8; 43:10-12; 44:6, 8; 45:5-6 affirment que Yahweh (l’Eternel) est le seul vrai Dieu. Dieu le Père est appelé « kurios » dans Apocalypse 11:15; 19:6. Ainsi en attribuant à Jésus le nom divin « kurios, » on le considérait comme Yahweh de l’Ancien Testament, et on l’associait avec Dieu le Père. » - Montgomery

## Quel titre est utilisé dans le Nouveau Testament pour distinguer le nom pour le seul vrai

Dieu ? ________________________________________________________________________

2. Des passages qui se réfèrent à Yahweh dans l’Ancien Testament et à Christ dans le Nouveau Testament :

a. Joël 2:32 « Alors quiconque invoquera le nom Romains 10:13 « Car quiconque invoquera le de l'Éternel sera sauvé; Le salut sera sur la nom du Seigneur sera sauvé. » montagne de Sion et à Jérusalem, Comme a dit Philippiens 2:10-11 « afin qu'au nom de Jésus l'Éternel, Et parmi les réchappés que l'Éternel tout genou fléchisse dans les cieux, sur la terre appellera. » et sous la terre, 11et que toute langue confesse

b. Esaïe 45:23 « Je le jure par moi-même, La que Jésus Christ est Seigneur, à la gloire de vérité sort de ma bouche et ma parole ne sera Dieu le Père. »

point révoquée: Tout genou fléchira devant Apocalypse 2:23 « Je ferai mourir de mort ses moi, Toute langue jurera par moi. » enfants; et toutes les Églises connaîtront que

c. Jérémie 17:10 « Comme une perdrix qui couve je suis celui qui sonde les reins et les coeurs, des œufs qu'elle n'a point pondus, Tel est celui et je vous rendrai à chacun selon vos qui acquiert des richesses injustement; Au œuvres. »

milieu de ses jours il doit les quitter, Et à la fin Apocalypse 3:7c « Écris à l'ange de l'Église de il n'est qu'un insensé. » Philadelphie: Voici ce que dit le Saint, le

d. Esaïe 22:22 « Je mettrai sur son épaule la clé Véritable, celui qui a la clef de David, celui de la maison de David: Quand il ouvrira, nul qui ouvre, et personne ne fermera, celui qui ne fermera; Quand il fermera, nul n'ouvrira. » ferme, et personne n'ouvrira: »

## Qu’apprenons-nous lorsque nous comparons les passages qui parlent de Yahweh dans

l’Ancien Testament et du Christ dans le Nouveau Testament ? ________________________

______________________________________________________________________________

C. Le Seigneur de G1oire Ŕ Comparez : Psaumes 24:8-10 « Qui est ce roi de gloire? -L'Éternel 1 Corinthiens 2:8 « sagesse fort et puissant, L'Éternel puissant dans les combats. qu'aucun des chefs de ce siècle n'a 9Portes, élevez vos linteaux; Élevez-les, portes éternelles! connue, car, s'ils l'eussent connue, Que le roi de gloire fasse son entrée! -10Qui donc est ce ils n'auraient pas crucifié le roi de gloire? -L'Éternel des armées: Voilà le roi de Seigneur de gloire. » gloire! -Pause. »

D. Le Saint Ŕ Comparez : Osée 11:9 « Je n'agirai pas selon mon ardente colère, Je Actes 3:14 « Vous avez renié le renonce à détruire Éphraïm; Car je suis Dieu, et non pas Saint et le Juste, et vous avez un homme, Je suis le Saint au milieu de toi; Je ne demandé qu'on vous accordât la viendrai pas avec colère. » grâce d'un meurtrier. »

E. Le roi d’Israël Ŕ Comparez : Esaïe 44:6 « Ainsi parle l'Éternel, roi d'Israël et son Jean 1:49 « Nathanaël répondit et rédempteur, L'Éternel des armées: Je suis le premier et je lui dit: Rabbi, tu es le Fils de Dieu, suis le dernier, Et hors moi il n'y a point de Dieu. » tu es le roi d'Israël. »

F. Le premier et le dernier - Comparez : Esaïe 48:12 (Voir aussi Apocalypse 1:18 « Je suis le premier et le dernier, et le vivant. Esaïe 44.6) « Écoute-moi, J'étais mort; et voici, je suis vivant aux siècles des siècles. Je tiens Jacob! Et toi, Israël, que les clefs de la mort et du séjour des morts. » 2:8 « Écris à l'ange j'ai appelé! C'est moi, moi de l'Église de Smyrne: Voici ce que dit le premier et le dernier, qui suis le premier, C'est celui qui était mort, et qui est revenu à la vie: » 22:13 « Je suis aussi moi qui suis le l'alpha et l'oméga, le premier et le dernier, le commencement et la dernier. » fin. »

G. L’alpha et 1’oméga

1. Comparez Apocalypse 21:5-6 (Dieu) avec 22:13a (Christ).

2. En Apocalypse 1:8a, qui dit « Je suis l’alpha et l’oméga. »

a. Si c’est Dieu, on peut comparer ce verset avec 22:13a pour montrer que Christ est Dieu.

b. Si c’est Christ, le verset 9, qui continue ainsi « ...dit le Seigneur Dieu...le Toutpuissant, » montre que Christ est Dieu.

## Quelle est la seule conclusion que vous pouvez tirer après avoir étudié ces versets ? _______

______________________________________________________________________________

______________________________________________________________________________

______________________________________________________________________________$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('d87e4381-60e0-52d6-b427-10833777f8b2:3', 'd87e4381-60e0-52d6-b427-10833777f8b2', 3, $bl$LEÇON 2 LES ATTRIBUTS, LES NOMS ET LES ŒUVRES DIVINS DE CHRIST$bl$, $bl$III. LES ATTRIBUTS DIVINS

A. Les attributs qui n’appartiennent qu’à Dieu

1. L’existence en soi - Jean 1:4a; 5:26; 14:6.

2. L’éternité - voir la leçon La Préexistence du Christ

3. L’immuabilité

a. Hébreux 13:8 « Jésus Christ est le même hier, aujourd'hui, et éternellement. »

b. On se demande si l’incarnation représente un changement qui contredirait Hébreux 13:8. Berkhof y répond: L’immuabilité divine ne devrait pas être comprise comme l’immobilité, comme si Dieu n’agissait pas...La Bible nous enseigne que Dieu entre dans les relations diverses avec l’homme il y a des changements autour de lui, et des changements de relation entre les hommes et lui, mais il n’y a aucun changement dans son être, ses attributs, son but, ses motifs, ou ses promesses...L’incarnation n’a porté aucun changement dans l’Etre ou les perfections de Dieu, ni dans son but, car c’était son désir éternel d’envoyer « le Fils de son amour dans le monde. »

Quels attributs appartenaient seul à Dieu mais aussi à Jésus-Christ ? __________________

______________________________________________________________________________

B. Deux attributs de l’essence divine

1. La lumière - Jean l:4b; « et la vie était la lumière des hommes. » Jean 8:12 « Jésus leur parla de nouveau, et dit: Je suis la lumière du monde; celui qui me suit ne marchera pas dans les ténèbres, mais il aura la lumière de la vie. » (cf. 1 Jean 1:5, « Dieu est lumière »). Voir aussi Apocalypse 21:23, « La ville n'a besoin ni du soleil ni de la lune pour l'éclairer; car la gloire de Dieu l'éclaire, et l'agneau est son flambeau. » où « la gloire de Dieu » et « l’agneau » sont mis en parallèle. Ils sont tous deux également la source de la lumière de la nouvelle Jérusalem.

2. La gloire - Jean 17:5 « Et maintenant toi, Père, glorifie-moi auprès de toi-même de la gloire que j'avais auprès de toi avant que le monde fût. » (cf. Esaïe 42:8, où l’Eternel dit, « Je ne donnerai pas ma gloire un autre »).

## Comment les attributs de l’essence divine dévoilent la divinité de Jésus-Christ ? _________

______________________________________________________________________________

______________________________________________________________________________

C. Les attributs qui sont infinis en Dieu

1. L’Omnipotence Ŕ Jean 5:19b « En vérité, en vérité, je vous le dis, le Fils ne peut rien faire de lui-même, il ne fait que ce qu'il voit faire au Père; et tout ce que le Père fait, le Fils aussi le fait pareillement. » (voir l’illustration au verset 21 « Car, comme le Père ressuscite les morts et donne la vie, ainsi le Fils donne la vie à qui il veut. »); Philippiens 3:21 (« qui transformera le corps de notre humiliation, en le rendant semblable au corps de sa gloire, par le pouvoir qu'il a de s'assujettir toutes choses. »); Apocalypse 1:8 « Je suis l'alpha et l'oméga, dit le Seigneur Dieu, celui qui est, qui était, et qui vient, le Tout Puissant. » (le Tout-Puissant).

2. L’Omniscience - Jean 2:24-25 « 24Mais Jésus ne se fiait point à eux, parce qu'il les connaissait tous, 25et parce qu'il n'avait pas besoin qu'on lui rendît témoignage d'aucun homme; car il savait lui-même ce qui était dans l'homme. » (cf. Jérémie 17:10 « Moi, l'Éternel, j'éprouve le cœur, je sonde les reins, Pour rendre à chacun selon ses voies, Selon le fruit de ses œuvres. »); Jean 16:30; « Maintenant nous savons que tu sais toutes choses, et que tu n'as pas besoin que personne t'interroge; c'est pourquoi nous croyons que tu es sorti de Dieu. » 21:17e (« Seigneur, tu sais toutes choses »); Colossiens 2:3 « pour connaître le mystère de Dieu, savoir Christ, 3mystère dans lequel sont cachés tous les trésors de la sagesse et de la science. »

3. L’Omniprésence - Matthieu 18:20; « Car là où deux ou trois sont assemblés en mon nom, je suis au milieu d'eux. » 28:20 « et enseignez-leur à observer tout ce que je vous ai prescrit. Et voici, je suis avec vous tous les jours, jusqu'à la fin du monde. »

## Quels sont les attributs infinis de Dieu qui sont attribués à Jésus-Christ ? _______________

______________________________________________________________________________

D. Les attributs moraux

1. La bonté Ŕ Marc 10:18 « Jésus lui dit: Pourquoi m'appelles-tu bon? Il n'y a de bon que Dieu seul. » En effet, Jésus dit à l’homme, en m’appelant « bon, » vous me faites égal à Dieu. Voulez-vous réellement le faire ? Car si vous le faites, il faudra que vous m’obéissiez.

Appeler Jésus bon : veut dire quoi ? ______________________________________________

2. La sainteté Ŕ Actes 3:l4; « Vous avez renié le Saint et le Juste, et vous avez demandé qu'on vous accordât la grâce d'un meurtrier. » Apocalypse 3:7 « Écris à l'ange de l'Église de Philadelphie: Voici ce que dit le Saint, le Véritable, celui qui a la clef de David, celui qui ouvre, et personne ne fermera, celui qui ferme, et personne n'ouvrira: » Dans Apocalypse 21:22, « Je ne vis point de temple dans la ville; car le Seigneur Dieu tout puissant est son temple, ainsi que l'agneau. »

Qui est le Saint et le Juste ? ______________________________________________________

3. L’amour - Jean 13:1; « Avant la fête de Pâque, Jésus, sachant que son heure était venue de passer de ce monde au Père, et ayant aimé les siens qui étaient dans le monde, mit le comble à son amour pour eux. » Romains 8:35-39 « 35Qui nous séparera de l'amour du Christ? Sera-ce la tribulation, ou l'angoisse, ou la persécution, ou la faim, ou la nudité, ou le péril, ou l'épée? 36selon qu'il est écrit: C'est à cause de toi qu'on nous met à mort tout le jour, Qu'on nous regarde comme des brebis destinées à la boucherie. 37Mais dans toutes ces choses nous sommes plus que vainqueurs par celui qui nous a aimés. 38Car j'ai l'assurance que ni la mort ni la vie, ni les anges ni les dominations, ni les choses présentes ni les choses à venir, 39ni les puissances, ni la hauteur, ni la profondeur, ni aucune autre créature ne pourra nous séparer de l'amour de Dieu manifesté en Jésus Christ notre Seigneur. » (cf. 1 Jean 4:8, « Dieu est amour »); Ephésiens 3:19 « et connaître l'amour du Christ, qui surpasse toute connaissance, en sorte que vous soyez remplis jusqu'à toute la plénitude de Dieu. »

## Comment Jésus a-t-il démontré l’amour de Dieu et son amour pour les siens ? ___________

______________________________________________________________________________

4. La justice - Actes 3:14; « Vous avez renié le Saint et le Juste, et vous avez demandé qu'on vous accordât la grâce d'un meurtrier. » 1 Jn, 2:1 (« Mes petits enfants, je vous écris ces choses, afin que vous ne péchiez point. Et si quelqu'un a péché, nous avons un avocat auprès du Père, Jésus Christ le juste. »). Cf. Esaïe 45:21, « Déclarez-le, et faites-les venir! Qu'ils prennent conseil les uns des autres! Qui a prédit ces choses dès le commencement, Et depuis longtemps les a annoncées? N'est-ce pas moi, l'Éternel? Il n'y a point d'autre Dieu que moi, Je suis le seul Dieu juste et qui sauve. »

Qui est le seul Juste ? _________ Donc qui est Jésus ? ________________________________

5. La véracité - Jean 14:6; « Jésus lui dit: Je suis le chemin, la vérité, et la vie. Nul ne vient au Père que par moi. » Apocalypse 3:7; « Écris à l'ange de l'Église de Philadelphie: Voici ce que dit le Saint, le Véritable, celui qui a la clef de David, celui qui ouvre, et personne ne fermera, celui qui ferme, et personne n'ouvrira: » (cf. I Jean 5, « 20Nous savons aussi que le Fils de Dieu est venu, et qu'il nous a donné l'intelligence pour connaître le Véritable; et nous sommes dans le Véritable, en son Fils Jésus Christ. 21C'est lui qui est le Dieu véritable, et la vie éternelle. Petits enfants, gardez-vous des idoles. » où Dieu est appelé « le Véritable »).

6. La miséricorde Ŕ Jacques 5:11 « Voici, nous disons bienheureux ceux qui ont souffert patiemment. Vous avez entendu parler de la patience de Job, et vous avez vu la fin que le Seigneur lui accorda, car le Seigneur est plein de miséricorde et de compassion. » (cf. Exode 34:6b, « L’Eternel, l’Eternel, Dieu miséricordieux et compatissant »)

E. Conclusion - Christ est égal à Dieu à tous égards :

1. Jean 14:9 Ŕ « Celui qui m’a vu a vu le Père. »

2. Jean 17:10, en parlant au Père, Christ dit, « Tout ce qui est à moi est à toi, et ce qui est à toi est à moi. »

3. Colossiens 2:9, « en lui habite corporellement Toute la plénitude de la divinité. »

Quels sont les attributs divins que Jésus possède ? ___________________________________

______________________________________________________________________________

IV. LES ŒUVRES DIVINES

A. Création

1. Jean 1:3, 10b « Toutes choses ont été faites par elle, et rien de ce qui a été fait n'a été fait sans elle…et le monde a été fait par elle, et le monde ne l'a point connue. » Colossiens 1:16 « Car en lui ont été créées toutes les choses qui sont dans les cieux et sur la terre, les visibles et les invisibles, trônes, dignités, dominations, autorités. Tout a été créé par lui et pour lui. » et Hébreux 1:10 « Et encore: Toi, Seigneur, tu as au commencement fondé la terre, Et les cieux sont l'ouvrage de tes mains; » disent que Christ a créé toutes choses.

2. Genèse 1:1 déclare qu’au commencement, Dieu créa.

a. Le verbe bara, traduit « créa » dans Genèse 1:1, n’admet que Dieu pour son sujet.

Pour un écrivain du Nouveau Testament de dire que Christ a créé était de l’appeler Dieu.

b. En plus, l’expression « les cieux et la terre » est une façon hébraïque d’exprimer « toutes choses. » Cf. Jean 1:3 (« toutes choses ») et Hébreux 1:10 où en s’adressant à Christ, on dit, « Seigneur, tu as au commencement fondé la terre, et les cieux sont l’ouvrage de tes mains. »

D’après les versets ci-dessus qui a créé toutes choses ? _______________________________

B. La providence - Colossiens 1:17 « Il est avant toutes choses, et toutes choses subsistent en lui. » Hébreux 1:3 « et qui, étant le reflet de sa gloire et l'empreinte de sa personne, et soutenant toutes choses par sa parole puissante, a fait la purification des péchés et s'est assis à la droite de la majesté divine dans les lieux très hauts. »

Par qui toutes choses continuent à marcher ? _______________________________________

C. Le pardon de péché

1. Marc 2:5-7 « 5Jésus, voyant leur foi, dit au paralytique: Mon enfant, tes péchés sont pardonnés. 6Il y avait là quelques scribes, qui étaient assis, et qui se disaient au dedans d'eux: 7Comment cet homme parle-t-il ainsi? Il blasphème. Qui peut pardonner les péchés, si ce n'est Dieu seul? »

a. Jésus pardonne les péchés d’un homme. Les scribes, s’appuyant sans doute d’Exode 34:7 « qui conserve son amour jusqu'à mille générations, qui pardonne l'iniquité, la rébellion et le péché, » et Esaïe 43:25 « C'est moi, moi qui efface tes transgressions pour l'amour de moi, Et je ne me souviendrai plus de tes péchés. » disent que nul ne peut pardonner les péchés sauf Dieu. Au verset 10, Jésus, en effet, s’identifie avec Dieu en déclarant qu’il a le pouvoir de pardonner les péchés.

b. Au verset 7, comme dans Jean 10:33 « Les Juifs lui répondirent: Ce n'est point pour une bonne œuvre que nous te lapidons, mais pour un blasphème, et parce que toi, qui es un homme, tu te fais Dieu. » on accuse Jésus de blasphème, parce qu’il s’est fait Dieu. Si Jésus n’était pas Dieu, ses accusateurs auraient eu raison.

2. Comparez Colossiens 3:13 (« Pardonnez-vous réciproquement. De même que Christ vous a pardonné, pardonnez-vous aussi ») avec Ephésiens 4:32 (« Soyez bons...vous pardonnant réciproquement, comme Dieu vous a pardonné en Christ »).

3. Comparez Esaïe 43:11, « C’est moi, moi qui suis l’Eternel, et à part moi il n’y a point de Sauveur. » avec Actes 4:12 « Il n'y a de salut en aucun autre; car il n'y a sous le ciel aucun autre nom qui ait été donné parmi les hommes, par lequel nous devions être sauvés. »

Qui est la seule personne qui a le droit de pardonner le péché ? _______________________

Donc qui est Jésus ? ____________________________________________________________

D. La protection des croyants

1. Jean 10:28 - « Personne ne les ravira de ma main. »

2. Jean 10:29 Ŕ « Personne ne peut les ravir de la main de mon Père. »

3. La conclusion de Jésus : « Moi et le Père nous sommes un » (v. 30).

Expliquez la triple protection du croyant : _________________________________________

______________________________________________________________________________

E. L’exaucement des prières - Marc 9:22-25 « 22Et souvent l'esprit l'a jeté dans le feu et dans l'eau pour le faire périr. Mais, si tu peux quelque chose, viens à notre secours, aie compassion de nous. 23Jésus lui dit: Si tu peux!... Tout est possible à celui qui croit. 24Aussitôt le père de l'enfant s'écria: Je crois! viens au secours de mon incrédulité! 25Jésus, voyant accourir la foule, menaça l'esprit impur, et lui dit: Esprit muet et sourd, je te l'ordonne, sors de cet enfant, et n'y rentre plus. » Matthieu 20:31-34 « 31La foule les reprenait, pour les faire taire; mais ils crièrent plus fort: Aie pitié de nous, Seigneur, Fils de David! 32Jésus s'arrêta, les appela, et dit: Que voulez-vous que je vous fasse? lui dirent: Seigneur, que nos yeux s'ouvrent. 34Ému de compassion, Jésus toucha leurs yeux; et aussitôt ils recouvrèrent la vue, et le suivirent. » (cf. Psaumes 5:2-3 « Prête l'oreille à mes paroles, ô Éternel! Écoute mes gémissements! 2(Sois attentif à mes cris, mon roi et mon Dieu! C'est à toi que j'adresse ma prière. » Psaumes 6:10 « L'Éternel exauce mes supplications, L'Éternel accueille ma prière. »)

F. La résurrection des morts - Comparez Jean 5:21a, « le Père ressuscite les morts et donne la vie » avec 5:21b, « ...ainsi le Fils donne la vie à qui il veut, » et Jean 6:40, où Jésus dit, « ...je le (à savoir, le croyant) ressusciterai au dernier jour. »

G. Le jugement

1. Dans le Nouveau Testament, Christ est le seul juge - Matthieu 25:31-46; Jean 5:22 « Le Père ne juge personne, mais il a remis tout jugement au Fils, » Actes 10:42 « Et Jésus nous a ordonné de prêcher au peuple et d'attester que c'est lui qui a été établi par Dieu juge des vivants et des morts. » Cf. Hébreux 12:23b, où l’on parle « du juge qui est le Dieu de tous. »

2. Dans l’Ancien Testament, c’est Dieu qui est le juge Ŕ Genèse 18:25 « Faire mourir le juste avec le méchant, en sorte qu'il en soit du juste comme du méchant, loin de toi cette manière d'agir! loin de toi! Celui qui juge toute la terre n'exercera-t-il pas la justice? » Sophonie 3:5 « L'Éternel est juste au milieu d'elle, Il ne commet point d'iniquité; Chaque matin il produit à la lumière ses jugements, Sans jamais y manquer; Mais celui qui est inique ne connaît pas la honte. »

H. Le règne éternel appartient :

1. A Dieu (Apocalypse 19:6 à la fin).

2. A Christ (Apocalypse 20:4 à la fin).

3. A Dieu et à Christ (Apocalypse 11:15 « Le royaume du monde est remis à notre Seigneur et à son Christ; et il régnera aux siècles des siècles. »)

I. Conclusion : « De telles œuvres dans l’Ancien Testament étaient des marques du seul vrai Dieu. Les écrivains du Nouveau Testament, bien qu’ils sachent cela, n’ont pas hésité d’attribuer ces œuvres à Jésus. »

## Faites une liste des œuvres du Christ et expliquez comment ces œuvres prouvent qu’il est

Dieu : _______________________________________________________________________

______________________________________________________________________________ ______________________________________________________________________________

______________________________________________________________________________

V. L’ACCEPTATION DE L’ADORATION

A. Il est strictement défendu d’adorer quelqu’un d’autre que Dieu

1. Dieu ne donne pas sa gloire à un autre - Esaïe 42:8 « Je suis l'Éternel, c'est là mon nom; Et je ne donnerai pas ma gloire à un autre, Ni mon honneur aux idoles. »

2. Christ lui-même a exigé qu’on n’adore que Dieu - Matthieu 4:8-10 « 8Le diable le transporta encore sur une montagne très élevée, lui montra tous les royaumes du monde et leur gloire, 9et lui dit: Je te donnerai toutes ces choses, si tu te prosternes et m'adores. 10Jésus lui dit: Retire-toi, Satan! Car il est écrit: Tu adoreras le Seigneur, ton Dieu, et tu le serviras lui seul. »

3. L’adoration a été refusée par :

a. Pierre (Actes 10:25-26 « 25Lorsque Pierre entra, Corneille, qui était allé audevant de lui, tomba à ses pieds et se prosterna. 26Mais Pierre le releva, en disant: Lève-toi; moi aussi, je suis un homme. »)

b. Paul et Barnabas (Actes 14:11-15 « 11A la vue de ce que Paul avait fait, la foule éleva la voix, et dit en langue lycaonienne: Les dieux sous une forme humaine sont descendus vers nous. 12Ils appelaient Barnabas Jupiter, et Paul Mercure, parce que c'était lui qui portait la parole. 13Le prêtre de Jupiter, dont le temple était à l'entrée de la ville, amena des taureaux avec des bandelettes vers les portes, et voulait, de même que la foule, offrir un sacrifice. 14Les apôtres Barnabas et Paul, ayant appris cela, déchirèrent leurs vêtements, et se précipitèrent au milieu de la foule, 15en s'écriant: O hommes, pourquoi agissezvous de la sorte? Nous aussi, nous sommes des hommes de la même nature que vous; et, vous apportant une bonne nouvelle, nous vous exhortons à renoncer à ces choses vaines, pour vous tourner vers le Dieu vivant, qui a fait le ciel, la terre, la mer, et tout ce qui s'y trouve. »)

c. Un ange (Apocalypse 19:10 « Et je tombai à ses pieds pour l'adorer; mais il me dit: Garde-toi de le faire! Je suis ton compagnon de service, et celui de tes frères qui ont le témoignage de Jésus. Adore Dieu. -Car le témoignage de Jésus est l'esprit de la prophétie. » 22:8-9 « 8C'est moi Jean, qui ai entendu et vu ces choses. Et quand j'eus entendu et vu, je tombai aux pieds de l'ange qui me les montrait, pour l'adorer. 9Mais il me dit: Garde-toi de le faire! Je suis ton compagnon de service, et celui de tes frères les prophètes, et de ceux qui gardent les paroles de ce livre. Adore Dieu »), où il ajoute « Adore Dieu ! » Cf. 19:5 « Et une voix sortit du trône, disant: Louez notre Dieu, vous tous ses serviteurs, vous qui le craignez, petits et grands! »

Qui a accepté l’adoration et qui l’a refusé ? ________________________________________

B. Christ accepte l’adoration et la louange

1. Des anges (Apocalypse 5:8-12 « Quand il eut pris le livre, les quatre êtres vivants et les vingt-quatre vieillards se prosternèrent devant l'agneau, tenant chacun une harpe et des coupes d'or remplies de parfums, qui sont les prières des saints. 9Et ils chantaient un cantique nouveau, en disant: Tu es digne de prendre le livre, et d'en ouvrir les sceaux; car tu as été immolé, et tu as racheté pour Dieu par ton sang des hommes de toute tribu, de toute langue, de tout peuple, et de toute nation; 10tu as fait d'eux un royaume et des sacrificateurs pour notre Dieu, et ils régneront sur la terre. 11Je regardai, et j'entendis la voix de beaucoup d'anges autour du trône et des êtres vivants et des vieillards, et leur nombre était des myriades de myriades et des milliers de milliers. 12Ils disaient d'une voix forte: L'agneau qui a été immolé est digne de recevoir la puissance, la richesse, la sagesse, la force, l'honneur, la gloire, et la louange. »).

2. Des hommes et des femmes (Matthieu 14:33 « Ceux qui étaient dans la barque vinrent se prosterner devant Jésus, et dirent: Tu es véritablement le Fils de Dieu. » 28:9, 17 « Et voici, Jésus vint à leur rencontre, et dit: Je vous salue. Elles s'approchèrent pour saisir ses pieds, et elles se prosternèrent devant lui…Quand ils le virent, ils se prosternèrent devant lui. Mais quelques-uns eurent des doutes. » Jean 9:38 « Et il dit: Je crois, Seigneur. Et il se prosterna devant lui. »).

3. On peut comparer le quatrième chapitre de l’Apocalypse, où tous les êtres du ciel adorent Dieu, avec le cinquième chapitre, où ils adorent l’Agneau.

C. L’adoration du Christ est même exigée dans l’Ecriture

1. Jean 5:23 « afin que tous honorent le Fils comme ils honorent le Père. Celui qui n'honore pas le Fils n'honore pas le Père qui l'a envoyé. » où Christ dit que le but de Dieu en remettant tout jugement au Fils était que tous honorent le Fils comme (en grec : , kathos « pareillement » ou « au même degré » ; est plus fort que le simple mot , « comme ») ils honorent le Père. »

2. Hébreux 1:6, « lorsqu’il introduit dans le monde le premier-né, il dit : Que tous les anges de Dieu l’adorent. »

a. Ce passage montre aussi que Christ n’est pas un ange, comme croient les « Témoins de Jéhovah. » Aux versets 4-8 Christ est bien distingué des anges.

b. La citation dans Hébreux 1:6 « et lorsqu'il introduit de nouveau dans le monde le premier-né, il dit: Que tous les anges de Dieu l'adorent! » Ce verset est tirée de Psaumes 97:7 « Ils sont confus, tous ceux qui servent les images, Qui se font gloire des idoles. Tous les dieux se prosternent devant lui. » Dans le contexte du psaume, la référence est « l’Eternel » (v. 5a), et au « Seigneur de toute la terre » (v. 5b)

De qui Jésus accepte-t-il l’adoration ? ____________________________________________

VI. DES TEMOIGNAGES DIVERS A LA DIVINITE DE CHRIST

A. «..Afin que vous sachiez et reconnaissiez que le Père est en moi, et que je suis dans le Père » (Jean 10:38).

B. Christ dit ses disciples : Croyez en Dieu ; et croyez en moi (Jean 14:1).

C. Christ affirme que la vie éternelle, c’est de connaître « le seul vrai Dieu, et...Jésus- Christ » (Jean 17:3).

D. Le seul sauveur est l’Eternel (Esaïe 43:11 « C'est moi, moi qui suis l'Éternel, Et hors moi il n'y a point de sauveur. »), Dieu (Osée 13:4 « Et moi, je suis l'Éternel, ton Dieu, dès le pays d'Égypte. Tu ne connais d'autre Dieu que moi, Et il n'y a de sauveur que moi. »), et Christ (Actes 4:12 « Il n'y a de salut en aucun autre; car il n'y a sous le ciel aucun autre nom qui ait été donné parmi les hommes, par lequel nous devions être sauvés. »).

1. Cf. « Dieu notre Sauveur » (Tite 1:3) avec « Christ notre Sauveur » (Tite 1:4).

2. Cf. « Dieu notre Sauveur » (Tite 3:4) avec « Jésus-Christ notre Sauveur » (Tite 3:6).

E. Dans Jean 12:41 « Jean dit qu’Esaïe dit ces choses (savoir, les citations aux versets 38 et 40), lorsqu’il vit sa gloire, et qu’il parla de lui. » Les deux pronoms se réfèrent à Christ (voir le verset 37). Mais la deuxième citation est tirée d’Esaïe 6:9-10 « 10Rends insensible le cœur de ce peuple, Endurcis ses oreilles, et bouche-lui les yeux, Pour qu'il ne voie point de ses yeux, n'entende point de ses oreilles, Ne comprenne point de son cœur, Ne se convertisse point et ne soit point guéri, » où celui qu’Esaïe a vu était « le Seigneur (Adonaï) » et « le Roi, L’Eternel des armées » (v. 5) ! « Le Roi » est Dieu (1 Samuel 12:12 « Puis, voyant que Nachasch, roi des fils d'Ammon, marchait contre vous, vous m'avez dit: Non! mais un roi régnera sur nous. Et cependant l'Éternel, votre Dieu, était votre roi. ») ainsi que « L’Eternel des armées » (Zacharie 12:5 « Les chefs de Juda diront en leur cœur : Les habitants de Jérusalem sont notre force, Par l'Éternel des armées, leur Dieu. »).

F. Dans Apocalypse 1:2 « Lequel a attesté la parole de Dieu et le témoignage de Jésus Christ, tout ce qu'il a vu. » L’apôtre Jean atteste deux choses qui sont mises en parallèle pour montrer leur importance égale Ŕ « la parole de Dieu » et « le témoignage de Jésus- Christ. »

G. L’honneur, la puissance et la gloire sont à Christ (Apocalypse 5:12 « Ils disaient d'une voix forte: L'agneau qui a été immolé est digne de recevoir la puissance, la richesse, la sagesse, la force, l'honneur, la gloire, et la louange. »), Dieu (Apocalypse 4:11 « Tu es digne, notre Seigneur et notre Dieu, de recevoir la gloire et l'honneur et la puissance; car tu as créé toutes choses, et c'est par ta volonté qu'elles existent et qu'elles ont été créées. » 19:1), et tous les deux, « A celui qui est assis sur le trône, et l’Agneau, soient la louange, l’honneur, la gloire, et la force, aux siècles des siècles » (Apocalypse 5:13b) !

## D’après ce que vous avez étudié jusqu’ici expliquez comment nous savons que Jésus-Christ

est divin : _____________________________________________________________________

______________________________________________________________________________

______________________________________________________________________________

VII. QUELQUES PROBLEMES

A. Proverbes 8:21. L’Eternel ma créée la première de ses œuvres (version Segond)

1. Que ce verset et ce passage se réfèrent à Christ est indubitable :

a. Il parle de l’action de la sagesse lors de la création du monde (v. 30a; cf. Jean 1:3).

b. Il parle de la sagesse comme « enfantée » de Dieu, dans Psaumes 2:7 qui parle du Christ.

c. Celui qui trouve la sagesse trouve la vie et la faveur de Dieu (v. 35).

d. A la lumière d’un verset tel que Colossiens 2:3, il n’est pas surprenant que la sagesse personnifiée représente Christ.

2. Le problème se trouve dans la traduction L’Eternel m’a créé.

a. Le verbe ordinaire pour créer, bara (Genèse 1:1), n’est pas employé dans ce verset.

b. Le verbe employé ici, qanah, est le verbe ordinaire pour « acquérir. »

1) Dans le livre des Proverbes, il se réfère inévitablement à l’acquisition de la sagesse - 1:5; 4:5, 7; 15:32; 16:16; 17:6; 18:15; 19:8; 23:23.

2) Voici la traduction de la version Segond revue : « L’Eternel m’a acquise au commencement de ses voies. »

c. Cela ne veut pas dire que Christ a été acquis à un moment historique, comme s’il a été créé et ensuite acquis par Dieu. Le contexte établit clairement que le sens de la phrase est « L’Eternel m’a possédé au commencement, » car l’acquisition est éternelle :

1) Elle est « avant ses œuvres les plus anciennes » (v. 22b). Alors, la sagesse est distinguée des œuvres de Dieu.

2) La sagesse a été « établie depuis l’éternité » (v. 23a), ce qui, loin d’appuyer les néfastes pensées des arianistes, est plutôt une forte indication de la préexistence du Christ !

3) La sagesse existait avec Dieu avant la création (vv. 23b-30). Cf. Jean l:1b, «..et la Parole était avec Dieu. »

## Donnez la meilleure explication du concept de la création de Jésus-Christ : ______________

______________________________________________________________________________

B. Colossiens 1:15b le premier-né de toute la création.

1. Le mot grec est (prôtotokos), qui veut dire lexicologiquement « premier-né. »

2. Il est utilisé huit fois dans le Nouveau Testament:

a. Pour signifier « le fils premier-né »- Luc 2:7 « et elle enfanta son fils premier-né. Elle l'emmaillota, et le coucha dans une crèche, parce qu'il n'y avait pas de place pour eux dans l'hôtellerie. » Hébreux 11:28 « C'est par la foi qu'il fit la Pâque et l'aspersion du sang, afin que l'exterminateur ne touchât pas aux premiers-nés des Israélites. »

b. Pour signifier ayant la supériorité sur - Romains 8:29 « Car ceux qu'il a connus d'avance, il les a aussi prédestinés à être semblables à l'image de son Fils, afin que son Fils fût le premier-né entre plusieurs frères. » Colossiens 1:15, 18 « 15Il est l'image du Dieu invisible, le premier-né de toute la création… 18Il est la tête du corps de l'Église; il est le commencement, le premier-né d'entre les morts, afin d'être en tout le premier. » Hébreux 1:6 « Et lorsqu'il introduit de nouveau dans le monde le premier-né, il dit: Que tous les anges de Dieu l'adorent! » Apocalypse 1:5 « et de la part de Jésus Christ, le témoin fidèle, le premier-né des morts, et le prince des rois de la terre! A celui qui nous aime, qui nous a délivrés de nos péchés par son sang, »

c. Avec un sens figuratif et un peu obscur - Hébreux 12:23 « de l'assemblé des premiers-nés inscrits dans les cieux, du juge qui est le Dieu de tous, des esprits des justes parvenus à la perfection, »

3. Il est évident que le mot prôtotokos doit souvent porter le sens figuratif « supériorité sur »

a. Le sens « premier-né » ne tombe pas bien dans certain contexte. Par exemple, Christ n’était pas le « premier-né » des morts (Romains 8:29; Colossiens 1:18; Apocalypse 1:5), dans le sens littéral. Il y avait d’autres qui ont été ressuscités et dans l’Ancien Testament, et dans les Evangiles avant la résurrection du Christ. Mais, il en était certainement le chef.

b. Ce sens figuratif est appuyé par l’emploi du mot premier-né dans l’Ancien Testament :

1) Exode 4:22 « Ainsi parle l’Eternel : Israël est mon fils, mon premier-né. » En réalité, les autres nations ont été établies avant Israël (Genèse 11-12). Mais Israël est, dans le plan de Dieu, la nation la plus importante. Cf. Amos 3:2 « Je vous ai choisis, vous seuls parmi toutes les familles de la terre; C'est pourquoi je vous châtierai pour toutes vos iniquités. »

2) Psaumes 89:28 Dans ce verset, que les rabbins ont interprété d’une façon messianique, Dieu dit, « Je ferai de lui le premier-né, le plus élevé des rois de la terre. » Cela se réfère non à une création ou une génération, mais plutôt à une désignation un rang de supériorité et d’honneur au-dessus de tous.

## Combien de fois « premier-né » est-t-il mentionné dans le Nouveau Testament ? _________

Quelle est sa désignation ? ______________________________________________________

4. Dans Colossiens 1:15 le contexte exige l’interprétation figurative « la supériorité sur toute la création, » et rejette l’idée que Christ a été le premier être créé :

a. Le verset 15a dit que « Le Fils est l’image du Dieu invisible. »

1) Le mot « image » voulait dire la représentation ou la manifestation de quelque chose. Par exemple, c’était le mot pour le visage sur une pièce d’argent (Matthieu 22:20 « Il leur demanda: De qui sont cette effigie et cette inscription? »).

2) Comme dit Barclay, « Quand Paul emploie ce mot, il déclare que Jésus est la manifestation de Dieu. Pour connaître Dieu, nous devons regarder à Jésus. »

3) C’est pourquoi Jésus a dit, « Celui qui m’a vu a vu le Père » (Jean 14:9b). Cf. Hébreux 1:3 « et qui, étant le reflet de sa gloire et l'empreinte de sa personne, et soutenant toutes choses par sa parole puissante, a fait la purification des péchés et s'est assis à la droite de la majesté divine dans les lieux très hauts. »

b. Le verset 16, qui se lit « car en lui ont été créées toutes les choses…Tout a été créé par lui, » est la principale indication contextuelle que Christ n’est pas une créature :

1) Il est explicitement distingué de « toutes les choses. » Il n’a pas été créé ; il était plutôt le Créateur de « toutes les choses. »

2) La faiblesse de la théologie des « Témoins de Jéhovah » se voit le plus clairement ici, où ils ajoutent le mot « autres » (en lui ont été créées toutes les autres choses) afin de soutenir leurs idées.

c. Le verset 17 distingue encore « Christ et toutes choses. »

1) Il est avant toutes choses, et toutes choses subsistent en lui.

2) Les « Témoins de Jéhovah, » encore, mettent le mot « autres » avant le mot « choses » deux fois dans ce verset, sans aucun appui textuel des manuscrits grecs.

d. Au verset 23 Paul dit que l’Evangile a été prêché à toute créature, Mais, l’Evangile n’a pas été prêché à Christ, mais par Christ, Christ n’est pas alors une créature.

e. Les Pères de l’Eglise, au cours de leurs luttes contre les arianistes, ont souvent remarqué que si Paul avait voulu dire que Christ était le premier être créé, il aurait employé le mot, prôtoktistos, un mot grec qui veut dire « premier-créé. » Mais, il ne l’a jamais utilisé.

## Selon Barclay, quelle est l’unique manière de connaître Dieu ? Pourquoi ? ______________

_____________________________________________________________________________

C. Apocalypse 3:14 « le commencement de la création de Dieu. »

1. Le mot grec est, arkhé, qui ordinairement porte le sens de « commencement. »

2. Le mot a été employé par des philosophes grecs pour indiquer « la première cause » :

a. Zeus est le commencement de toutes choses, et de Zeus viennent toutes choses » - Aelius Aristide.

b. Dieu est le commencement, le centre et la fin de toutes choses » Appian.

c. Voilà la traduction de la version Segond revue : Le principe de la création de Dieu. Cette traduction est appuyée par le fait que Jean n’a pas hésité d’utiliser le langage des philosophes afin de s’exprimer clairement au sujet de la personne du Christ, comme dans Jean 1:1 (la Parole).

3. Le mot porte aussi parfois le sens de « chef » ou « autorité » :

a. Dans l’Ancien Testament Ŕ Genèse 40:13(« ...le Pharaon relèvera ta tête et te rétablira dans ta charge. »)

b. Dans le Nouveau Testament:

1) Les autorités humaines Luc 20:20 (« ...livrer au magistrat [arkhé] et l’autorité du gouverneur. ») Cf. Luc 12:11, « les magistrats et les autorités, » et Tite 3:1 « Rappelle-leur d'être soumis aux magistrats et aux autorités, d'obéir, d'être prêts à toute bonne œuvre, »

2) Les autorités angéliques ou démoniaques Ephésiens 1:21 (« Christ...au dessus de toute domination [arkhé]... »). Cf. Ephésiens 6:12; Colossiens 1:16; 2:10; et Romains 8:38, « ni les anges ni les dominations. »

4. Alors, la phrase porte l’un des trois sens possibles :

a. Le commencement de la création ou bien, le premier-créé.

b. La première cause de la création ou bien, la source.

c. L’autorité sur la création de Dieu, ou bien, le Seigneur.

d. Parce que le contexte ne résout pas ce problème, le mot arkhé n’étant qu’un titre du Christ qui n’est pas lié grammaticalement à une autre phrase qui peut l’expliquer, il est nécessaire de faire des recherches dans les écrits de Jean pour voir sa théologie, et pour déterminer quelle idée il avait en tête en écrivant que Christ est le « arkhé » de la création de Dieu.

1) Ce Jean avait déjà écrit que Christ est : Jean 1.1-3 « Au commencement était la Parole, et la Parole était avec Dieu, et la Parole était Dieu. 2Elle était au commencement avec Dieu. 3Toutes choses ont été faites par elle, et rien de ce qui a été fait n'a été fait sans elle. »

a) Eternel (Jean 1:1a),

b) Coéternel avec Dieu (1:1b).

c) Dieu (1:1c).

d) Le Créateur de toutes choses (1:3).

Qu’est-ce qui a été faites par Jésus-Christ ? ________________________________________

2) A la lumière de ces versets, est-il possible que Jean ait voulu vraiment dire que Christ est un être créé dans Apocalypse 3:14? « Écris à l'ange de l'Église de Laodicée: Voici ce que dit l'Amen, le témoin fidèle et véritable, le commencement de la création de Dieu: »

3) « Toute la création de Dieu a son commencement et son principe fondamental en lui : Il est sa source. Le mot tout seul peut vouloir dire que Christ est le premier être créé…c’est ce sens que les arianistes et ceux que les suivent acceptent...Mais toute considération du contexte de ce verset et de la Personne du Christ comme il est présenté dans ce livre, est contre une telle interprétation...On ne peut pas douter que doit être donné le sens qu’il porte, par exemple, en la Sagesse de Salomon 12:16a, « Car ta force est la source (arkhé) de la justice, » ...et dans l’Evangile selon Nicodème, qui dit de Satan qu’il est « la source (arkhé) de la mort et la racine du péché, » c’est-àdire, sa première cause...Dusterdich pose cette question : Comment chaque créature dans les cieux et sur la terre, peut-elle l’adorer (5:11-12 « Je regardai, et j'entendis la voix de beaucoup d'anges autour du trône et des êtres vivants et des vieillards, et leur nombre était des myriades de myriades et des milliers de milliers. 12Ils disaient d'une voix forte: L'agneau qui a été immolé est digne de recevoir la puissance, la richesse, la sagesse, la force, l'honneur, la gloire, et la louange. »), S’il n’était qu’une créature comme les autres ? Nous ne devons que penser au titre de notre Seigneur « L’alpha et l’oméga » (Apo. 22:13 « Je suis l'alpha et l'oméga, le premier et le dernier, le commencement et la fin. » cf. 1:8 « Je suis l'alpha et l'oméga, dit le Seigneur Dieu, celui qui est, qui était, et qui vient, le Tout Puissant. ») dans la plénitude de sa signification, et nous verrons que dans l’alpha se trouve la nécessité qu’il soit le de la création, comme dans l’oméga, celle de son avènement afin de mettre fin à la création visible. » Alford

## Expliquez le terme « le commencement de la création de Dieu » Apocalypse 3:14 _________

______________________________________________________________________________

______________________________________________________________________________

5. Les deux sens « source de la création » et l’autorité sur toute la création sont tous les deux possibles. L’un des deux doit être la vraie interprétation ; il est inconcevable que Jean ait voulu exprimer que Christ est une créature ou bien qu’il ait écrit un verset qui contredit le témoignage clair de nombreux autres versets qui enseignent que Christ est Dieu.

D. Jean 14:28d le Père est plus grand que moi.

1. Il n’y a aucun problème textuel ou de traduction dans ce verset. C’est plutôt une question théologique qui surgit : Comment Christ peut-il être Dieu si le Père est plus grand que lui ? Le problème à résoudre est ceci : en quel sens le Père est-il plus grand que le Fils ?

2. Il est évident que ce verset ne veut pas enseigner une infériorité essentielle, comme si Christ était « moins divin » que le Père. Si oui, le verset contredirait les autres déclarations que Christ a faites dans le même Evangile, où il déclare son égalité en essence avec le Père - Jean 5:17, 21, 26 « 17Mais Jésus leur répondit: Mon Père agit jusqu'à présent; moi aussi, j'agis… 21Car, comme le Père ressuscite les morts et donne la vie, ainsi le Fils donne la vie à qui il veut… 26Car, comme le Père a la vie en luimême, ainsi il a donné au Fils d'avoir la vie en lui-même. » 10:30, 33-36, 38 « 30Moi et le Père nous sommes un… 33Les Juifs lui répondirent: Ce n'est point pour une bonne œuvre que nous te lapidons, mais pour un blasphème, et parce que toi, qui es un homme, tu te fais Dieu. 34Jésus leur répondit: N'est-il pas écrit dans votre loi: J'ai dit: Vous êtes des dieux? 35Si elle a appelé dieux ceux à qui la parole de Dieu a été adressée, et si l'Écriture ne peut être anéantie, 36celui que le Père a sanctifié et envoyé dans le monde, vous lui dites: Tu blasphèmes! Et cela parce que j'ai dit: Je suis le Fils de Dieu. 38Mais si je les fais, quand même vous ne me croyez point, croyez à ces œuvres, afin que vous sachiez et reconnaissiez que le Père est en moi et que je suis dans le Père. »

3. Il reste deux façons de comprendre l’infériorité du Christ au Père :

a. C’est une infériorité quant à sa fonction

1) Christ n’a fait que ce que le Père lui a ordonné de faire (Jean 5:19, 30 « 19Jésus reprit donc la parole, et leur dit: En vérité, en vérité, je vous le dis, le Fils ne peut rien faire de lui-même, il ne fait que ce qu'il voit faire au Père; et tout ce que le Père fait, le Fils aussi le fait pareillement… 30Je ne puis rien faire de moi-même: selon que j'entends, je juge; et mon jugement est juste, parce que je ne cherche pas ma volonté, mais la volonté de celui qui m'a envoyé. »).

2) Cette subordination n’implique aucune infériorité essentielle. Une analogie est la relation entre un employé et un patron. Ils sont tous deux des hommes, et égaux quant à leur essence, mais l’employé est subordonné au patron pour l’accomplissement du travail.

b. C’est une infériorité quant à sa position

1) « Qu’il y a un sens dans lequel le Père est plus grand même que le Fils glorifié est indubitable (voir surtout 1 Corinthiens 15:27-28 « 27Dieu, en effet, a tout mis sous ses pieds. Mais lorsqu'il dit que tout lui a été soumis, il est évident que celui qui lui a soumis toutes choses est excepté. 28Et lorsque toutes choses lui auront été soumises, alors le Fils lui-même sera soumis à celui qui lui a soumis toutes choses, afin que Dieu soit tout en tous. ») mais.., cette concession n’est pas une concession l’arianisme, parce que cette infériorité n’est pas dans l’être essentiel du Fils, mais dans son office de médiateur, » - Alford

2) Cette explication semble aller mieux que la première dans son contexte, Jésus dit que la raison pour laquelle les disciples devraient se réjouir de ce qu’il va au Père est que le Père est plus grand que lui. Aller au près du Père met le comble la gloire du Christ. Comme dit Guthrie dans le NCB : Il convient de l’envisager dans son contexte, c’est-à-dire, la lumière de la pensée que Jésus s’en va vers le Père, ce qui fait partie de sa glorification. Sa position future sera plus grande que sa position actuelle à cause de la grandeur du Père.

3) Les deux interprétations évangéliques se mélangent facilement. Le commentaire de Barrett peut servir de dernier mot : Le Père est le Dieu qui envoie et qui ordonne, le Fils est le Dieu qui est envoyé et qui obéit. La pensée de Jean ici est concentrée sur l’humiliation du Fils dans sa vie terrestre, une humiliation qui maintenant, dans sa mort, atteint à la fois son sommet et son but.

## Quelles sont les deux façons de comprendre l’infériorité du Christ au Père ?

__________________________________________________________________

__________________________________________________________________

________________________________________________________________$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('d87e4381-60e0-52d6-b427-10833777f8b2:4', 'd87e4381-60e0-52d6-b427-10833777f8b2', 4, $bl$LEÇON 3 L’INCARNATION$bl$, $bl$I. LES FAITS DE L’INCARNATION

A. Christ actif - Philippiens 2:5-7, « 5Ayez en vous les sentiments qui étaient en Jésus Christ, 6lequel, existant en forme de Dieu, n'a point regardé comme une proie à arracher d'être égal avec Dieu, 7mais s'est dépouillé lui-même, en prenant une forme de serviteur, en devenant semblable aux hommes; et ayant paru comme un simple homme, » Cf. Hébreux 2:14 « Ainsi donc, puisque les enfants participent au sang et à la chair, il y a également participé lui-même, afin que, par la mort, il anéantît celui qui a la puissance de la mort, c'est à dire le diable, »

Quel était le rôle actif du Christ dans l’incarnation ? ________________________________

B. Christ passif Ŕ Jean 1:14, « La parole a été faite chair. » Cf. Romains 8:3 « Car-chose impossible à la loi, parce que la chair la rendait sans force, -Dieu a condamné le péché dans la chair, en envoyant, à cause du péché, son propre Fils dans une chair semblable à celle du péché, » Galate 4:4 « mais, lorsque les temps ont été accomplis, Dieu a envoyé son Fils, né d'une femme, né sous la loi, » 1 Timothée 3:16 « Et, sans contredit, le mystère de la piété est grand: celui qui a été manifesté en chair, justifié par l'Esprit, vu des anges, prêché aux Gentils, cru dans le monde, élevé dans la gloire. » Hébreux 10:5 « C'est pourquoi Christ, entrant dans le monde, dit: Tu n'as voulu ni sacrifice ni offrande, Mais tu m'as formé un corps; »

Qui a envoyé Jésus dans la chair ? ________________________________________________

C. Jésus dit souvent qu’il est descendu du ciel, qu’il est venu du Père, ou bien qu’il va (retourner) au Père : Jean 3:13 « Personne n'est monté au ciel, si ce n'est celui qui est descendu du ciel, le Fils de l'homme qui est dans le ciel. » 5:43 « Je suis venu au nom de mon Père, et vous ne me recevez pas; si un autre vient en son propre nom, vous le recevrez. » 6:41, 51 « Les Juifs murmuraient à son sujet, parce qu'il avait dit: Je suis le pain qui est descendu du ciel…Je suis le pain vivant qui est descendu du ciel. Si quelqu'un mange de ce pain, il vivra éternellement; et le pain que je donnerai, c'est ma chair, que je donnerai pour la vie du monde. » 7:29; 16:5; 17:5, 11a, 18. Cf. Actes 1:9 « Après avoir dit cela, il fut élevé pendant qu'ils le regardaient, et une nuée le déroba à leurs yeux ».

D’où venait-Jésus et où retournait-il ? _____________________________________________

II. LE MOYEN DE L’INCARNATION La naissance virginale : La raison d’être de la naissance virginale était d’effectuer l’incarnation du Fils de Dieu (Luc 1:35 « L'ange lui répondit: Le Saint Esprit viendra sur toi, et la puissance du Très Haut te couvrira de son ombre. C'est pourquoi le saint enfant qui naîtra de toi sera appelé Fils de Dieu. »). L’incarnation est le plus grand miracle, bien que ce soit la naissance virginale qui soulève plus de questions et de doutes.

Qu’est-ce qui soulèvent les questions et les doutes ? __________________________________

III. LES BUTS DE L’INCARNATION

A. A l’égard de Dieu

1. Pour faire la volonté de Dieu - Hébreux 10:7, 10 « Alors j'ai dit: Voici, je viens (Dans le rouleau du livre il est question de moi) Pour faire, ô Dieu, ta volonté…C'est en vertu de cette volonté que nous sommes sanctifiés, par l'offrande du corps de Jésus Christ, une fois pour toutes. » L’incarnation faisait depuis l’éternité partie du plan de Dieu pour la rédemption des hommes.

2. Pour révélé Dieu - Jean 1:18 « Personne n'a jamais vu Dieu; le Fils unique, qui est dans le sein du Père, est celui qui l'a fait connaître. » 14:9 « Jésus lui dit: Il y a si longtemps que je suis avec vous, et tu ne m'as pas connu, Philippe! Celui qui m'a vu a vu le Père; comment dis-tu: Montre-nous le Père? »

Quel était le but de l’incarnation quand à Dieu ? ____________________________________

B. A l’égard de l’homme

1. Pour connaître la vie humaine - Hébreux 2:17 « En conséquence, il a dû être rendu semblable en toutes choses à ses frères, afin qu'il fût un souverain sacrificateur miséricordieux et fidèle dans le service de Dieu, pour faire l'expiation des péchés du peuple; » Parce qu’il a été « rendu semblable en toutes choses à ses frères, » il peut :

a. Etre un souverain sacrificateur miséricordieux et fidèle (2:17).

b. Secourir ceux qui sont tentés (2:18 « car, ayant été tenté lui-même dans ce qu'il a souffert, il peut secourir ceux qui sont tentés. »).

c. Compatir à nos faiblesses (4:15 « Car nous n'avons pas un souverain sacrificateur qui ne puisse compatir à nos faiblesses; au contraire, il a été tenté comme nous en toutes choses, sans commettre de péché. »).

Qu’est-ce que Jésus connait parce qu’il était un homme ? ____________________________

______________________________________________________________________________

2. Pour révéler à l’homme l’idéal, étant notre exemple (1 Pierre 2:21 « Et c'est à cela que vous avez été appelés, parce que Christ aussi a souffert pour vous, vous laissant un exemple, afin que vous suiviez ses traces, ») et notre idéal (1 Jean 3:2-3 « Bienaimés, nous sommes maintenant enfants de Dieu, et ce que nous serons n'a pas encore été manifesté; mais nous savons que, lorsque cela sera manifesté, nous serons semblables à lui, parce que nous le verrons tel qu'il est. 3Quiconque a cette espérance en lui se purifie, comme lui-même est pur »).

Que devons-nous faire à l’exemple du Christ ? ______________________________________

3. A l’égard du péché

a. Pour détruire les œuvres du diable Ŕ I Jean 3:8 « Celui qui pèche est du diable, car le diable pèche dès le commencement. Le Fils de Dieu a paru afin de détruire les œuvres du diable. » Cela comporte aussi la libération de ceux qui craignaient la mort (Hébreux 2:14-15 « Ainsi donc, puisque les enfants participent au sang et à la chair, il y a également participé lui-même, afin que, par la mort, il anéantît celui qui a la puissance de la mort, c'est à dire le diable, 15et qu'il délivrât tous ceux qui, par crainte de la mort, étaient toute leur vie retenus dans la servitude. »).

b. Pour condamner le péché dans la chair - Romains 8:3-4 « Car-chose impossible à la loi, parce que la chair la rendait sans force, -Dieu a condamné le péché dans la chair, en envoyant, à cause du péché, son propre Fils dans une chair semblable à celle du péché, 4et cela afin que la justice de la loi fût accomplie en nous, qui marchons, non selon la chair, mais selon l'esprit. » Le côté positif est que la loi peut être accomplie par ceux qui marchent selon l’esprit (v. 4).

c. Pour ôter les péchés Ŕ I Jean 3:5 « Or, vous le savez, Jésus a paru pour ôter les péchés, et il n'y a point en lui de péché. » Le moyen était son sacrifice (Jean 1:29 « Le lendemain, il vit Jésus venant à lui, et il dit: Voici l'Agneau de Dieu, qui ôte le péché du monde. »).

d. Pour sauver le monde - Jean 3:17 « Dieu, en effet, n'a pas envoyé son Fils dans le monde pour qu'il juge le monde, mais pour que le monde soit sauvé par lui. » 1 Jean 4:14 « Et nous, nous avons vu et nous attestons que le Père a envoyé le Fils comme Sauveur du monde ».

e. Pour sauver les pécheurs Ŕ I Timothée 1:15 « C'est une parole certaine et entièrement digne d'être reçue, que Jésus Christ est venu dans le monde pour sauver les pécheurs, dont je suis le premier ».

1) Ceux qui étaient sous la loi (Galate 4:5 « afin qu'il rachetât ceux qui étaient sous la loi, afin que nous reçussions l'adoption »). Ce salut comporte aussi l’adoption comme fils.

2) Réflexion : Qu’est-ce que c’est, le « ce qui était perdu » dans Luc 19:10 « Car le Fils de l'homme est venu chercher et sauver ce qui était perdu » ?

L’incarnation de Jésus accomplit quoi en ce qui concerne le péché ? ___________________

______________________________________________________________________________

IV. L’IMPORTANCE DE L’INCARNATION

A. Quant à l’histoire de la rédemption - c’est le seul moyen que Dieu a utilisé pour sauver le monde - Romains 8:3 « Car-chose impossible à la loi, parce que la chair la rendait sans force, -Dieu a condamné le péché dans la chair, en envoyant, à cause du péché, son propre Fils dans une chair semblable à celle du péché, » 1 Jean 4:14 « Et nous, nous avons vu et nous attestons que le Père a envoyé le Fils comme Sauveur du monde. » Réflexion : Pourquoi était-il le seul moyen que Dieu pouvait utiliser ? __________________

______________________________________________________________________________

B. Quant à la théologie

1. La croyance dans l’incarnation distingue les vrais croyants des faux (l Jean 4:2-3 « 2Reconnaissez à ceci l'Esprit de Dieu: tout esprit qui confesse Jésus Christ venu en chair est de Dieu; 3et tout esprit qui ne confesse pas Jésus n'est pas de Dieu, c'est celui de l'antéchrist, dont vous avez appris la venue, et qui maintenant est déjà dans le monde. » 2 Jean 7 « Car plusieurs séducteurs sont entrés dans le monde, qui ne confessent point que Jésus Christ est venu en chair. Celui qui est tel, c'est le séducteur et l'antéchrist. »).

2. On peut nier l’incarnation en niant :

a. Que Jésus est Dieu (les arianistes ; les « Témoins de Jéhovah »).

b. Que Jésus est devenu chair (les gnostiques).

c. Que Jésus est l’incarnation de Dieu (des libéraux modernes).

## Quelle est la plus grande leçon que vous avez apprise de l’histoire de l’incarnation? ______

______________________________________________________________________________

## Faites une dissertation avec des textes bibliques sur l’importance de l’incarnation et de la

naissance virginale de Jésus-Christ (sous une autre page).$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('d87e4381-60e0-52d6-b427-10833777f8b2:5', 'd87e4381-60e0-52d6-b427-10833777f8b2', 5, $bl$LA KENOSE$bl$, $bl$I. LA DIVINITE DE CHRIST DANS PHILIPPIENS 2:6 « Lequel, existant en forme de Dieu, n'a point regardé comme une proie à arracher d'être égal avec Dieu, »

A. Existant en forme de Dieu

1. Le mot grec :

a. Ce n’est pas ousia, qui aurait voulu dire « l’être. »

b. Ce n’est pas, physis, qui aurait voulu dire « la nature. »

c. Ce n’est pas, schéma qui aurait voulu dire « apparence changeante. »

d. C’est le mot morphé, qui veut dire « forme. »

1) Comme dit Eadie : C’est par la forme qu’on distingue ou qu’on connaît des choses...C’est vrai que Dieu n’a pas de forme, étant esprit pur (Deutéronome 4:12 « Et l'Éternel vous parla du milieu du feu; vous entendîtes le son des paroles, mais vous ne vîtes point de figure, vous n'entendîtes qu'une voix. »). La forme de Dieu alors doit signifier le mode de la manifestation divine; ce qui caractérise et permet de comprendre son apparence…Il n’est pas la nature divine, mais la manifestation visible qui rend les hommes capables de la comprendre, et qui les pousse à l’adorer.

2) Alors, la plupart des commentateurs disent que la signification du mot morphé est semblable à celle du mot eikon (image - 2 Corinthiens 4:4 « pour les incrédules dont le dieu de ce siècle a aveuglé l'intelligence, afin qu'ils ne vissent pas briller la splendeur de l'Évangile de la gloire du Christ, qui est l'image de Dieu. » Colossiens l:15 « Il est l'image du Dieu invisible, le premier-né de toute la création »), savoir, « la manifestation de. » Par exemple, Vincent dit : ici veut dire cette expression de l’être qui est identifiée avec la nature et le caractère essentiels de Dieu, et qui les révèle.

3) En d’autres mots, Christ peut montrer la forme de Dieu, parce qu’il est, dans son être, Dieu.

Définir le mot morphé : ________________________________________________________

2. Le parallèle avec le verset 7 « mais s'est dépouillé lui-même, en prenant une forme de serviteur, en devenant semblable aux hommes; et ayant paru comme un simple homme, »

a. Il existait « en forme de Dieu ; » il s’est dépouillé lui-même « en prenant une forme (morphé) de serviteur. » C’est évident que le terme a le même sens dans les deux phrases.

b. Alors, si la deuxième phrase veut dire qu’il apparaissait comme un serviteur (Esaïe 53:2-3 « Il s'est élevé devant lui comme une faible plante, Comme un rejeton qui sort d'une terre desséchée; Il n'avait ni beauté, ni éclat pour attirer nos regards, Et son aspect n'avait rien pour nous plaire.3Méprisé et abandonné des hommes, Homme de douleur et habitué à la souffrance, Semblable à celui dont on détourne le visage, Nous l'avons dédaigné, nous n'avons fait de lui aucun cas. ») parce qu’il était devenu un vrai serviteur (Marc 10:45 « Car le Fils de l'homme est venu, non pour être servi, mais pour servir et donner sa vie comme la rançon de plusieurs. » Luc 22:27 « Car quel est le plus grand, celui qui est à table, ou celui qui sert? N'est-ce pas celui qui est à table? Et moi, cependant, je suis au milieu de vous comme celui qui sert. ») Pareillement la première phrase veut dire qu’il existait dans la forme de Dieu parce qu’il était le vrai Dieu.

Si Jésus était un vrai serviteur cela indique qu’il était aussi quoi ? _____________________

B. Egal avec Dieu

1. La question clé, c’est: Quelle était l’attitude de Jésus-Christ à l’égard de son égalité avec Dieu ? Il y a deux possibilités :

a. Il « n’a point regardé comme une proie à arracher d’être égal avec Dieu. » (version Segond)…C’est la vue des arianistes qui nient que Christ était réellement égal avec Dieu.

b. Il « n’a point regardé son égalité avec Dieu comme une proie à arracher » (version Segond revue). Cette traduction soutient son égalité avec Dieu. Mais, il « ne retint pas jalousement le rang d’égalé avec Dieu. » (version Jérusalem).

c. Il est impossible de répondre définitivement à la question, parce que le mot qui se traduit « proie » n’apparaît qu’ici dans le Nouveau Testament, et peut porter un sens actif (une chose à arracher) ou bien un sens passif (une chose arrachée).

2. Parce que les deux interprétations sont possibles, il faut choisir celle qui convient le mieux dans le contexte :

a. S’il est vrai que le mot morphé veut impliquer la vraie divinité, la deuxième interprétation ci-dessus est alors préférable.

b. Cette interprétation est appuyée par le fait qu’une idée - qu’il n’a pas retenu jalousement ce qu’il avait déjà, mais plutôt il s’est dépouillé lui-même - est beaucoup plus naturelle que l’autre idée - qu’au lieu d’arracher l’égalité avec Dieu, il s’est dépouillé lui-même. S’il n’était pas égal à Dieu, il n’aurait pas eu besoin de s’en dépouiller.

c. On peut regarder le verset 4, dont les versets 5-8 ne sont qu’une illustration - Eadie dit : Ce n’était pas le cas que sa seule pensée était de rester à jamais égal à Dieu...Il n’a pas considéré que ses propres intérêts - la gloire de la divinité - mais il a considéré aussi les intérêts des autres, et alors il est descendu à l’homme et la mort. Son cœur n’était pas si épris par sa gloire qu’il refuserait absolument d’apparaître sans elle.

Expliquez comment ce passage montre l’égalité de Jésus avec Dieu : ___________________

______________________________________________________________________________

II. LE DEPOUILLEMENT DE CHRIST DANS Ŕ PHILIPPIENS 2:7

A. Les théories dites « kénotiques »

1. Le verbe grec traduit « se dépouiller » est, kenoô, qui veut dire « vider. » Alors les théories émises par des libéraux, qui comportent l’idée que Christ s’est complètement ou partiellement vidé lui-même de sa divinité lors de l’incarnation, sont appelées « kénotiques. »

2. Selon Muller, il y a trois types généraux de théories kénotiques, selon lesquelles Christ s’est dépouillé lui-même :

a. Il s’est dépouillé de tous ses attributs divins afin de devenir homme dans la pleine signification du mot.

b. Il s’est dépouillé de quelques uns de ses attributs (dits « relatifs ») divins, tels que l’omnipotence, l’omniscience, et l’omniprésence.

c. Il s’est dépouillé lui-même en abandonnant le mode divin d’existence afin de vivre comme un homme.

3. Les objections à toutes ces théories :

a. Elles annulent la doctrine de la Trinité, en disant que Dieu le Fils a cessé, pour un temps, d’être complètement Dieu.

b. Elles annulent la doctrine de l’immuabilité de Dieu (Hébreux 13:8 « Jésus Christ est le même hier, aujourd'hui, et éternellement. »), en disant que Christ, qui était Dieu, ne restait pas Dieu. La doctrine orthodoxe est que Christ, qui était Dieu, restait toujours Dieu même quand il est devenu homme.

c. Elles nient la divinité du Christ en disant que les attributs divins ne formaient pas partie essentielle de son être, mais qu’il pouvait les prendre ou les laisser selon les exigences de son œuvre et de sa situation.

d. Elles détruisent l’idée d’un médiateur. Un médiateur entre Dieu et homme devait être le Dieu-homme (Job 9:32-33; Hébreux 2:17); si Christ n’était pas pleinement Dieu après l’incarnation, il n’était assurément pas le Dieu Ŕ homme.

e. Elles ne sont que des théories récentes, qui n’ont aucun appui dans l’histoire de l’église, soit protestante, soit catholique, qui a toujours cru que Christ n’a pas anéanti ou perdu ses attributs divins, mais qu’il les a supprimés pendant son séjour terrestre.

Faites une liste des mauvaises théories kénotiques : __________________________________

______________________________________________________________________________

B. Le dépouillement du Christ

1. Le texte est assez explicite : Christ s’est dépouillé lui-même en prenant une forme de serviteur :

a. « Le participe indique la manière par laquelle ce dépouillement a été accompli, et la manière indique aussi le moyen. » - Eadie.

b. Alors, ce n’est pas que Christ a laissé sa divinité de côté, mais qu’il a pris aussi l’humanité, devenant ainsi le Dieu-homme, et le rédempteur selon le verset 8 « il s'est humilié lui-même, se rendant obéissant jusqu'à la mort, même jusqu'à la mort de la croix ».

2. La phrase participative qui suit, « en devenant semblable aux hommes, » peut se référer aussi à la manière par laquelle il s’est dépouillé lui-même, ou bien elle peut préciser la phrase qui précède, en expliquant comment il a pris une forme de serviteur. Cette dernière explication est préférable.

Quelle est la meilleure explication du dépouillement ? _______________________________

______________________________________________________________________________

3. Les changements que l’incarnation a comportés à l’égard du Christ (d’après Montgomery) :

a. Quant à sa demeure - du ciel à la terre (Jean 6:33, 51 « car le pain de Dieu, c'est celui qui descend du ciel et qui donne la vie au monde…Je suis le pain vivant qui est descendu du ciel. Si quelqu'un mange de ce pain, il vivra éternellement; et le pain que je donnerai, c'est ma chair, que je donnerai pour la vie du monde. »).

b. Quant à ses possessions - de la richesse à la pauvreté (2 Corinthiens 8:9 « Car vous connaissez la grâce de notre Seigneur Jésus Christ, qui pour vous s'est fait pauvre, de riche qu'il était, afin que par sa pauvreté vous fussiez enrichis. » Luc 9:58 « Jésus lui répondit: Les renards ont des tanières, et les oiseaux du ciel ont des nids: mais le Fils de l'homme n'a pas un lieu où il puisse reposer sa tête »).

c. Quant à sa gloire - de la gloire de Dieu à l’obscurité (Jean 1:10 « Elle était dans le monde, et le monde a été fait par elle, et le monde ne l'a point connue. » 17:5 « Et maintenant toi, Père, glorifie-moi auprès de toi-même de la gloire que j'avais auprès de toi avant que le monde fût »).

d. Quant à sa position - d’égalité avec Dieu (le rang le plus haut) à l’obéissance jusqu’à la mort (le rang le plus bas) - Philippiens 2:6-8 « lequel, existant en forme de Dieu, n'a point regardé comme une proie à arracher d'être égal avec Dieu, 7mais s'est dépouillé lui-même, en prenant une forme de serviteur, en devenant semblable aux hommes; et ayant paru comme un simple homme, 8il s'est humilié lui-même, se rendant obéissant jusqu'à la mort, même jusqu'à la mort de la croix. »

e. Quant à sa forme - de la forme de Dieu à la forme d’un esclave (Philippiens 2:6-7).

f. Tous ces changements étaient temporaires sauf le dernier. Christ garde à jamais sa forme humaine, quoique glorifié (Luc 24:39 « Voyez mes mains et mes pieds, c'est bien moi; touchez-moi et voyez: un esprit n'a ni chair ni os, comme vous voyez que j'ai. » Actes 7:56 « Et il dit: Voici, je vois les cieux ouverts, et le Fils de l'homme debout à la droite de Dieu. » 1 Timothée 2:5 « Car il y a un seul Dieu, et aussi un seul médiateur entre Dieu et les hommes, Jésus Christ homme, » Hébreux 2:14 « Ainsi donc, puisque les enfants participent au sang et à la chair, il y a également participé lui-même, afin que, par la mort, il anéantît celui qui a la puissance de la mort, c'est à dire le diable, » où le temps parfait du verbe indique qu’il a participé et continue de participer au sang et à la chair).

4. L’incarnation du Fils n’a pas entraîné un changement quant à sa personnalité divine. Il n’a pas cessé d’être homme quand il est remonté au ciel. Il a conservé sa même personnalité divine à travers tous les changements de position, de forme et d’état - Hébreux l3:8 « Jésus Christ est le même hier, aujourd'hui, et éternellement ».

## Jésus-Christ a entraîné des changements dans son être dont un seul est éternel. Expliquez :

______________________________________________________________________________

______________________________________________________________________________

______________________________________________________________________________$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('d87e4381-60e0-52d6-b427-10833777f8b2:6', 'd87e4381-60e0-52d6-b427-10833777f8b2', 6, $bl$LA NAISSANCE VIRGINALE DE CHRIST ANCIEN TESTAMENT$bl$, $bl$I. GENESE 3:15

A. « Je mettrai inimitié entre toi et la femme »

1. Comme dans Apocalypse 12:4-5 « Sa queue entraînait le tiers des étoiles du ciel, et les jetait sur la terre. Le dragon se tint devant la femme qui allait enfanter, afin de dévorer son enfant, lorsqu'elle aurait enfanté. 5Elle enfanta un fils, qui doit paître toutes les nations avec une verge de fer. Et son enfant fut enlevé vers Dieu et vers son trône. » L’hostilité est entre le serpent, qui représente Satan, et la femme qui engendra sa destruction (cf. Galate 4:4-5 « mais, lorsque les temps ont été accomplis, Dieu a envoyé son Fils, né d'une femme, né sous la loi, 5afin qu'il rachetât ceux qui étaient sous la loi, afin que nous reçussions l'adoption. » Hébreux 2:14 « Ainsi donc, puisque les enfants participent au sang et à la chair, il y a également participé luimême, afin que, par la mort, il anéantît celui qui a la puissance de la mort, c'est à dire le diable »).

2. S’il n’y avait pas de référence à sa naissance virginale dans cette phrase, pourquoi Dieu a-t-il parlé de l’inimitié entre le serpent et la femme ? Or, Satan est l’ennemi de chaque personne, y compris les hommes (1 Pierre 5:8 « Soyez sobres, veillez. Votre adversaire, le diable, rôde comme un lion rugissant, cherchant qui il dévorera »).

Qui est l’ennemi et que fait-il ? ___________________________________________________

B. Entre ta descendance et sa descendance

1. L’inimitié ici est entre la descendance du serpent (les enfants du diable) et la descendance de la femme (les enfants de Dieu) comme dans 1 Jean 3:1-10 « Voyez quel amour le Père nous a témoigné, pour que nous soyons appelés enfants de Dieu! Et nous le sommes. Si le monde ne nous connaît pas, c'est qu'il ne l'a pas connu. 2Bien-aimés, nous sommes maintenant enfants de Dieu, et ce que nous serons n'a pas encore été manifesté; mais nous savons que, lorsque cela sera manifesté, nous serons semblables à lui, parce que nous le verrons tel qu'il est. 3Quiconque a cette espérance en lui se purifie, comme lui-même est pur. 4Quiconque pèche transgresse la loi, et le péché est la transgression de la loi. 5Or, vous le savez, Jésus a paru pour ôter les péchés, et il n'y a point en lui de péché. 6Quiconque demeure en lui ne pèche point; quiconque pèche ne l'a pas vu, et ne l'a pas connu. 7Petits enfants, que personne ne vous séduise. Celui qui pratique la justice est juste, comme lui-même est juste. 8Celui qui pèche est du diable, car le diable pèche dès le commencement. Le Fils de Dieu a paru afin de détruire les œuvres du diable. 9Quiconque est né de Dieu ne pratique pas le péché, parce que la semence de Dieu demeure en lui; et il ne peut pécher, parce qu'il est né de Dieu. 10C'est par là que se font reconnaître les enfants de Dieu et les enfants du diable. Quiconque ne pratique pas la justice n'est pas de Dieu, non plus que celui qui n'aime pas son frère ».

2. Il n’y a pas de référence directe à Christ dans cette ligne, quoique l’idée soit largement répandue. Si « sa descendance » (c’est-à-dire, de la femme) se réfère à Christ (c’est-à-dire, si c’est au singulier), alors « ta descendance » (c’est-à-dire, du serpent) serait aussi au singulier, ce qui ne fait pas de bon sens. Mais les deux lignes suivantes sont une prophétie directe de l’œuvre du Christ sur la croix. Qui est la descendance ? ________________________________________________________

II. ESAIE 7:14-8.4 « 14C'est pourquoi le Seigneur lui-même vous donnera un signe, Voici, la jeune fille deviendra enceinte, elle enfantera un fils, Et elle lui donnera le nom d'Emmanuel. 15Il mangera de la crème et du miel, Jusqu'à ce qu'il sache rejeter le mal et choisir le bien. 16Mais avant que l'enfant sache rejeter le mal et choisir le bien, Le pays dont tu crains les deux rois sera abandonné. 17L'Éternel fera venir sur toi, Sur ton peuple et sur la maison de ton père, Des jours tels qu'il n'y en a point eu Depuis le jour où Éphraïm s'est séparé de Juda (Le roi d'Assyrie.) 18En ce jour-là, l'Éternel sifflera les mouches Qui sont à l'extrémité des canaux de l'Égypte, Et les abeilles qui sont au pays d'Assyrie; 19Elles viendront, et se poseront toutes dans les vallons désolés, Et dans les fentes des rochers, Sur tous les buissons, Et sur tous les pâturages. 20En ce jour-là, le Seigneur rasera, avec un rasoir pris à louage Au delà du fleuve, Avec le roi d'Assyrie, La tête et le poil des pieds; Il enlèvera aussi la barbe. 21En ce jour-là, Chacun entretiendra une jeune vache et deux brebis; 22Et il y aura une telle abondance de lait Qu'on mangera de la crème, Car c'est de crème et de miel que se nourriront Tous ceux qui seront restés dans le pays. 23En ce jour-là, Tout lieu qui contiendra mille ceps de vigne, Valant mille sicles d'argent, Sera livré aux ronces et aux épines: 24On y entrera avec les flèches et avec l'arc, Car tout le pays ne sera que ronces et épines. 25Et toutes les montagnes que l'on cultivait avec la bêche Ne seront plus fréquentées, par crainte des ronces et des épines: On y lâchera le bœuf, et la brebis en foulera le sol. 81L'Éternel me dit: Prends une grande table, et écris dessus, d'une manière intelligible: Qu'on se hâte de piller, qu'on se précipite sur le butin. 2Je pris avec moi des témoins dignes de foi, le sacrificateur Urie, et Zacharie, fils de Bérékia. 3Je m'étais approché de la prophétesse; elle conçut, et elle enfanta un fils. L'Éternel me dit: Donne-lui pour nom Maher Schalal Chasch Baz. 4Car, avant que l'enfant sache dire: Mon père! ma mère! on emportera devant le roi d'Assyrie les richesses de Damas et le butin de Samarie. »

A. Cette prophétie, semble avoir trois accomplissements.

1. Elle était un signe à Achaz, roi de Juda, face à la menace de la Syrie et d’Israël (7:14- 8:4)

a. La référence est aux événements qui auraient lieu en 732 av. J.-C., où Tiglath- Piléser III, roi d’Assyrie est venu conquérir la Syrie, et faire la guerre en Israël (7:16; 8:4), libérant ainsi Juda de la crainte de leurs rois.

b. C’était l’enfant d’Esaïe et sa femme (8:3). L’accent est mis alors sur l’enfant (7:15-16).

2. Elle était un signe à Juda (8:5-10 « 5L'Éternel me parla encore, et me dit: 6Parce que ce peuple a méprisé les eaux de Siloé qui coulent doucement Et qu'il s'est réjoui au sujet de Retsin et du fils de Remalia, Voici, le Seigneur va faire monter 7contre eux Les puissantes et grandes eaux du fleuve (Le roi d'Assyrie et toute sa gloire); Il s'élèvera partout au-dessus de son lit, Et il se répandra sur toutes ses rives; 8Il pénétrera dans Juda, il débordera et inondera, Il atteindra jusqu'au cou. Le déploiement de ses ailes Remplira l'étendue de ton pays, ô Emmanuel! 9Poussez des cris de guerre, peuples! et vous serez brisés; Prêtez l'oreille, vous tous qui habitez au loin! Préparez-vous au combat, et vous serez brisés; Préparez-vous au combat, et vous serez brisés. 10Formez des projets, et ils seront anéantis; Donnez des ordres, et ils seront sans effet: Car Dieu est avec nous. »)

a. La référence est aux événements de 701 av. J.-C., où Sanchérib, roi d’Assyrie, visait la conquête de Juda (8:5-8). Mais cause de l’intervention de l’Eternel (37:36-37 « 36L'ange de l'Éternel sortit, et frappa dans le camp des Assyriens cent quatre-vingt-cinq mille hommes. Et quand on se leva le matin, voici, c'étaient tous des corps morts. 37Alors Sanchérib, roi d'Assyrie, leva son camp, partit et s'en retourna; et il resta à Ninive. »), il ne l’a pas achevée (8:9-10).

b. L’accent est mis alors sur Emmanuel, Dieu avec nous (8:8, 10),

c. Elle était une prophétie de la naissance virginale du Christ.

Combien d’accomplissement y a-t-il dans cette prophétie ? ___________________________

B. Deux objections

1. Le Juifs prétendent que le fait que le mot hébreu ‘almah, qui veut dire « jeune fille, »

est employé dans Esaïe 7:14 au lieu du mot bethulah, qui veut dire « vierge, » indique que le verset n’est nullement une prophétie d’une naissance virginale quelconque. La réponse à cette objection est triple :

a. L’usage du mot almah dans l’Ancien Testament. Dans chacun des autres versets où il est employé - Genèse 24:43 « voici, je me tiens près de la source d'eau, et que la jeune fille qui sortira pour puiser, à qui je dirai: Laisse-moi boire, je te prie, un peu d'eau de ta cruche, et qui me répondra: » Exode 2:8 « Va, lui répondit la fille de Pharaon. Et la jeune fille alla chercher la mère de l'enfant. » Psaumes 68:26 « En tête vont les chanteurs, puis ceux qui jouent des instruments, Au milieu de jeunes filles battant du tambourin. » Proverbes 30:19 « La trace de l'aigle dans les cieux, La trace du serpent sur le rocher, La trace du navire au milieu de la mer, Et la trace de l'homme chez la jeune femme. » Cantique 1:3 « Tes parfums ont une odeur suave; Ton nom est un parfum qui se répand; C'est pourquoi les jeunes filles t'aiment. » 6:8 « Il y a soixante reines, quatre-vingts concubines, Et des jeunes filles sans nombre. » - il peut vouloir dire « vierge » et parfois c’est le seul sens admissible.

b. Les traducteurs juifs des Septante, qui comprenaient bien le texte, ont choisi le mot grec , parthenos, qui veut dire, sans aucune ambiguïté, « vierge. »

c. Quoique les Juifs ne l’acceptent pas, le Nouveau Testament considère ce verset comme une prophétie de la naissance virginale (Matthieu 1:22-23 « 3Voici, la vierge sera enceinte, elle enfantera un fils, et on lui donnera le nom d'Emmanuel, ce qui signifie Dieu avec nous. 24Joseph s'étant réveillé fit ce que l'ange du Seigneur lui avait ordonné, et il prit sa femme avec lui »).

2. Les libéraux disent que parce qu’il y a un accomplissement explicite de la prophétie dans 7:15-16; 8:1-4 (où il s’agit des événements qui se sont produits en 732 av. J.-C.), il n’y a aucune raison de croire que ce verset est une prophétie de la naissance virginale du Christ. La réponse à cette objection est double :

a. Pourquoi nier, a priori, un double accomplissement d’une prophétie ? Or, il y a même une prophétie dans la Bible qui a deux accomplissements explicites : Zacharie 12:10 « Alors je répandrai sur la maison de David et sur les habitants de Jérusalem Un esprit de grâce et de supplication, Et ils tourneront les regards vers moi, celui qu'ils ont percé. Ils pleureront sur lui comme on pleure sur un fils unique, Ils pleureront amèrement sur lui comme on pleure sur un premier-né. » qui a été accomplie lors de la crucifixion (Jean 19:37 « Et ailleurs l'Écriture dit encore: Ils verront celui qu'ils ont percé. »), et sera accomplie encore au retour du Christ (Apocalypse 1:7 « Voici, il vient avec les nuées. Et tout œil le verra, même ceux qui l'ont percé; et toutes les tribus de la terre se lamenteront à cause de lui. Oui. Amen! »)

b. Il faut constater de nouveau que Matthieu, sous l’inspiration du Saint-Esprit, a utilisé Esaïe 7:14 comme une prophétie de la naissance virginale du Christ. Expliquez votre compréhension de la prophétie dans Ésaïe 7-8 : _______________________

______________________________________________________________________________

______________________________________________________________________________

III. MICHEE 5:2 « Et toi, Bethléhem Éphrata, Petite entre les milliers de Juda, De toi sortira pour moi Celui qui dominera sur Israël, Et dont l'origine remonte aux temps anciens, Aux jours de l'éternité. C'est pourquoi il les livrera Jusqu'au temps où enfantera celle qui doit enfanter, Et le reste de ses frères Reviendra auprès des enfants d'Israël. »

A. Dans le contexte de la naissance du Messie à Bethlehem (5:1), une prophétie claire du Christ (Matthieu 2:1-6 « 1Jésus étant né à Bethléhem en Judée, au temps du roi Hérode, voici des mages d'Orient arrivèrent à Jérusalem, 2et dirent: Où est le roi des Juifs qui vient de naître? car nous avons vu son étoile en Orient, et nous sommes venus pour l'adorer. 3Le roi Hérode, ayant appris cela, fut troublé, et tout Jérusalem avec lui. 4Il assembla tous les principaux sacrificateurs et les scribes du peuple, et il s'informa auprès d'eux où devait naître le Christ. 5Ils lui dirent: A Bethléhem en Judée; car voici ce qui a été écrit par le prophète: 6Et toi, Bethléhem, terre de Juda, Tu n'es certes pas la moindre entre les principales villes de Juda, Car de toi sortira un chef Qui paîtra Israël, mon peuple »), se trouve cette prophétie : Il (Dieu) les (Israélites) livrera jusqu’au temps où enfantera celle qui doit enfanter (5:2ab).

B. Bien que les versets 4-5 « Il se présentera, et il gouvernera avec la force de l'Éternel, Avec la majesté du nom de l'Éternel, son Dieu: Et ils auront une demeure assurée, Car il sera glorifié jusqu'aux extrémités de la terre. C'est lui qui ramènera la paix. Lorsque l'Assyrien viendra dans notre pays, Et qu'il pénétrera dans nos palais, Nous ferons lever contre lui sept pasteurs Et huit princes du peuple. Ils feront avec l'épée leur pâture du pays d'Assyrie Et du pays de Nimrod au dedans de ses portes. Il nous délivrera ainsi de l'Assyrien, Lorsqu'il viendra dans notre pays, Et qu'il pénétrera sur notre territoire » du même chapitre parlent du temps du prophète, et d’une délivrance politique, il faut constater que la libération dont parlent Michée 4:9-14; 5:4-5 n’a pas été effectuée par un libérateur de Bethléem :

1. Le libérateur de Babylone (4:10) était Cyrus (Esaïe 44:26-45:3).

2. Le libérateur d’Assyrie (5:4-5) était l’Eternel lui-même (Esaïe 37:36-37).

D’où viendra le Messie ? ________________________________________________________

C. Il se peut que les trois premiers versets de Michée 5 parlent de la carrière du Christ exactement comme fait Esaïe 9:5ab:

1. Sa naissance Ŕ « un enfant nous est né ; » Michée 5:1-2ab.

2. Son œuvre de rédemption Ŕ « un fils nous est donné ; » Michée 5:2cd, le reste de ses frères (cf. Hébreux 2:11 « Car celui qui sanctifie et ceux qui sont sanctifiés sont tous issus d'un seul. C'est pourquoi il n'a pas honte de les appeler frères, ») reviendra auprès des enfants d’Israël (cf. Ephésiens 2:11-19 « 11C'est pourquoi, vous autrefois païens dans la chair, appelés incirconcis par ceux qu'on appelle circoncis et qui le sont en la chair par la main de l'homme, 12souvenez-vous que vous étiez en ce tempslà sans Christ, privés du droit de cité en Israël, étrangers aux alliances de la promesse, sans espérance et sans Dieu dans le monde. 13Mais maintenant, en Jésus Christ, vous qui étiez jadis éloignés, vous avez été rapprochés par le sang du Christ. 14Car il est notre paix, lui qui des deux n'en a fait qu'un, et qui a renversé le mur de séparation, l'inimitié, 15ayant anéanti par sa chair la loi des ordonnances dans ses prescriptions, afin de créer en lui-même avec les deux un seul homme nouveau, en établissant la paix, 16et de les réconcilier, l'un et l'autre en un seul corps, avec Dieu par la croix, en détruisant par elle l'inimitié. 17Il est venu annoncer la paix à vous qui étiez loin, et la paix à ceux qui étaient près; 18car par lui nous avons les uns et les autres accès auprès du Père, dans un même Esprit. 19Ainsi donc, vous n'êtes plus des étrangers, ni des gens du dehors; mais vous êtes concitoyens des saints, gens de la maison de Dieu. » surtout les versets 14-16).

3. Son règne Ŕ « et la domination reposera sur son épaule ; » Michée 5:3.

4. Si ce schéma est valable, la phrase « le temps où enfantera celle qui doit enfanter »

serait alors une référence à la naissance virginale du Christ.

## Si Michée 5.1-3 parle de la carrière de Jésus de quoi parle l’expression : « le temps où

enfantera celle qui doit enfanter » ? _______________________________________________

IV. JEREMIE 31:22 « Jusques à quand seras-tu errante, Fille égarée? Car l'Éternel crée une chose nouvelle sur la terre: La femme recherchera l'homme. »

A. Le verset est extrêmement obscur, mais il y a trois raisons qui suggèrent que ce verset peut faire référence la naissance virginale :

1. Le verbe veut dire « entourer. » Une meilleure traduction de la dernière ligne du verset serait : La femme entourera l’homme.

2. Il est dit du fait que la femme entourera l’homme qu’il est « une nouvelle chose sur la terre » que l’Eternel crée. « Crée » ici est le mot hébreu bara, qui porte l’idée de quelque chose que nul autre que Dieu ne peut faire.

3. Le contexte large (Jérémie 30-33) parle de la nouvelle alliance.

B. Toutefois, on ne veut pas dire sans équivoques que ce verset est une prophétie de la naissance virginale. Le contexte immédiat (31:15-22) parle de la relation entre Israël et Dieu. On a suggéré que « la femme » est Israël, et qu’un jour, laissant à côté toutes ses idolâtries, elle va rechercher Dieu. Mais on peut bien se demander si l’Eternel aurait fait référence lui-même en employant le mot « homme. »

## Expliquez les deux objections juives tirant des mots hébreux : « almah = jeune fille &

Bathulah = vierge » ____________________________________________________________

______________________________________________________________________________

## Notes

_____________________________________________________________________________________________________________________$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('d87e4381-60e0-52d6-b427-10833777f8b2:7', 'd87e4381-60e0-52d6-b427-10833777f8b2', 7, $bl$LA NAISSANCE VIRGINALE DE CHRIST - NOUVEAU TESTAMENT$bl$, $bl$I. LE FAIT DE LA NAISSANCE VIRGINALE

A. Matthieu 1:16 « Jacob engendra Joseph, l’époux de Marie, de laquelle est né Jésus qui est appelé Christ. » Le pronom en grec est au féminin singulier, ce qui ce reflète dans le français.

B. Luc 3:23 Jésus…étant, comme on le croyait, fils de Joseph. »

C. Galate 4:4 « Dieu a envoyé son Fils, né d’une femme. » S’il s’agissait d’une naissance ordinaire, la phrase « né d’une femme » serait tout à fait superflue.

D. D’autres versets qui peuvent s’y rapporter :

1. Luc 2:4-52, où la distinction que Jésus fait entre Joseph (lorsque Marie dit « ton père ») et Dieu (lorsque Jésus dit « mon Père ») indique qu’il savait les circonstances de sa naissance. Réflexion : Les savait-il dans son omniscience, ou bien les savait-il parce que ses parents les lui avaient expliquées ?

2. Jean 8:41 « Vous faites les œuvres de votre père. Ils lui dirent: Nous ne sommes pas des enfants illégitimes; nous avons un seul Père, Dieu. » où les Pharisiens l’accusaient d’être illégitime, une diffamation basée sans doute de l’idée déjà répandue de sa naissance virginale.

E. La naissance virginale se retrouve à la fin des généalogies qui n’apparaissent que dans deux des quatre évangiles. La raison se rapporte au but de chaque évangile (d’après Montgomery) :

1. Matthieu présente Jésus comme le roi des Juifs. Sa généalogie remonte alors à David et à Abraham.

2. Marc le présente comme un serviteur, qui n’a pas besoin de généalogie.

3. Luc le présente comme l’homme idéal. Sa généalogie remonte alors à Adam.

4. Jean le présente comme Dieu, qui na pas de généalogie.

## Pourquoi Matthieu et Luc présentent-ils une généalogie de Jésus et Marc et Jean ne le font

pas ? _________________________________________________________________________

______________________________________________________________________________

______________________________________________________________________________

II. LE PROCESSUS DE LA NAISSANCE VIRGINALE

A. Par l’agence directe du Saint-Esprit

1. Luc 1:35 « Le Saint-Esprit viendra sur toi, et la puissance du Très-Haut te couvrira de son ombre. » En termes « scientifiques » on dirait que le Saint-Esprit a placé Jésus, en forme embryogénique, directement dans le sein de Marie, au commencement d’un processus de grossesse et de naissance autrement ordinaire.

2. Matthieu 1:21c « ...l’enfant qu’elle a conçu vient du Saint-Esprit. »

B. Sans aucune agence d’homme

1. Luc 1:34 « Marie dit à l'ange: Comment cela se fera-t-il, puisque je ne connais point d'homme? »

2. Matthieu 1:25 « Mais il ne la connut point jusqu'à ce qu'elle eût enfanté un fils, auquel il donna le nom de Jésus. »

Qui était l’agent de la naissance de Jésus ? _________________________________________

III. L’IMPORTANCE DE LA NAISSANCE VIRGINALE

A. Sur le plan doctrinal

1. Pour protéger l’innocence de Jésus :

a. Si Jésus était le fils de Joseph et de Marie, il aurait hérité une nature humaine déchue.

b. En s’incarnant, Jésus a pris une nature humaine innocente (il est le dernier Adam - 1 Corinthiens 15:45 « C'est pourquoi il est écrit: Le premier homme, Adam, devint une âme vivante. Le dernier Adam est devenu un esprit vivifiant. »), et non une nature humaine déchue.

2. Pour protéger la personnalité de Jésus :

a. La procréation humaine produit une nouvelle personnalité.

b. Mais Jésus était déjà une personne avant l’incarnation, et il avait sa propre personnalité. Lors de l’incarnation, il n’a pas pris une autre personnalité, mais seulement une autre nature.

B. Sur le plan dévotionnel

1. Pour garder la crédibilité des évangiles de Matthieu et de Luc :

a. Si ces évangiles commencent par une histoire incrédible, comment peut-on croire les autres choses qu’ils racontent ?

b. Or, Luc commence par dire qu’il a « fait des recherches exactes sur toutes ces choses depuis leur origine. » (1:3).

2. Pour se rendre compte de l’omnipotence de Dieu, surtout à l’égard des miracles. La naissance virginale est parmi les miracles les plus critiquée par les rationalistes, probablement parce qu’elle n’admet aucune explication naturelle. Mais la réponse du vrai chrétien aux miracles devrait être : ... à Dieu tout est possible (Matthieu 19:26 « Jésus les regarda, et leur dit: Aux hommes cela est impossible, mais à Dieu tout est possible. » cf. Jérémie 32:27 « Voici, je suis l'Éternel, le Dieu de toute chair. Y a-t-il rien qui soit étonnant de ma part? » Actes 26:8 « Quoi! vous semble-t-il incroyable que Dieu ressuscite les morts? »).

## Croyez-vous à la naissance virginale de Jésus-Christ ? Pourquoi ? _______________

________________________________________________________________________

________________________________________________________________________

________________________________________________________________________

________________________________________________________________________$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('d87e4381-60e0-52d6-b427-10833777f8b2:8', 'd87e4381-60e0-52d6-b427-10833777f8b2', 8, $bl$LEÇON 4 - L’HUMANITE DU CHRIST$bl$, $bl$I. LES INDICATIONS DE L’HUMANITE DU CHRIST

A. Il est appelé « homme »

1. Par lui-même - Jean 8:40 « Mais maintenant vous cherchez à me faire mourir, moi qui vous ai dit la vérité que j'ai entendue de Dieu. Cela, Abraham ne l'a point fait ».

2. Par les écrivains du Nouveau Testament :

a. En tant que médiateur - 1 Timothée 2:5 « Car il y a un seul Dieu, et aussi un seul médiateur entre Dieu et les hommes, Jésus Christ homme. »

b. En rapport avec Adam - 1 Corinthiens 15:21, 47 « Car, puisque la mort est venue par un homme, c'est aussi par un homme qu'est venue la résurrection des morts…Le premier homme, tiré de la terre, est terrestre; le second homme est du ciel. »

c. En tant que juge - Actes 17:31 « parce qu'il a fixé un jour où il jugera le monde selon la justice, par l'homme qu'il a désigné, ce dont il a donné à tous une preuve certaine en le ressuscitant des morts... »

3. Par ses contemporains - Marc 6:3 « N'est-ce pas le charpentier, le fils de Marie, le frère de Jacques, de Joses, de Jude et de Simon? et ses sœurs ne sont-elles pas ici parmi nous? Et il était pour eux une occasion de chute. » Jean 10:33 « Les Juifs lui répondirent: Ce n'est point pour une bonne œuvre que nous te lapidons, mais pour un blasphème, et parce que toi, qui es un homme, tu te fais Dieu. »

Qui ont reconnu Jésus comme un homme ? ________________________________________

B. Il est appelé « fils de l’homme »

1. Parce que le terme « fils » utilisé par les juifs à cette époque portait parfois le sens figuratif « ayant les caractéristiques de, » le terme « fils de Dieu » appliqué au Christ implique sa vraie divinité.

2. Pareillement, le terme « fils de l’homme » ne veut pas impliquer une origine humaine de Jésus, mais plutôt sa vraie humanité.

3. Marc 2:10 « Or, afin que vous sachiez que le Fils de l'homme a sur la terre le pouvoir de pardonner les péchés: » Luc 12:8 « Je vous le dis, quiconque me confessera devant les hommes, le Fils de l'homme le confessera aussi devant les anges de Dieu; » Jean 5:27 « Et il lui a donné le pouvoir de juger, parce qu'il est Fils de l'homme ». A remarquer : le fils de l’homme est le fils de Dieu - Matthieu 16:13-16 « 13Jésus, étant arrivé dans le territoire de Césarée de Philippe, demanda à ses disciples: Qui dit-on que je suis, moi, le Fils de l'homme? 14Ils répondirent: Les uns disent que tu es Jean Baptiste; les autres, Élie; les autres, Jérémie, ou l'un des prophètes. 15Et vous, leur dit-il, qui dites-vous que je suis? 16Simon Pierre répondit: Tu es le Christ, le Fils du Dieu vivant. »

Expliquez le sens de l’expression « fils de l’homme » : _______________________________

C. D’autres expressions indiquant sa vraie humanité

1. « Né selon la chair » (Romains 1:3; 9:5).

2. Sang et chair - Hébreux 2:14 « Ainsi donc, puisque les enfants participent au sang et à la chair, il y a également participé lui-même, afin que, par la mort, il anéantît celui qui a la puissance de la mort, c'est à dire le diable, ». Que cette phrase veuille dire « l’humanité » ou bien « ce qui est humain » se voit clairement dans Matthieu 16:17 « Jésus, reprenant la parole, lui dit: Tu es heureux, Simon, fils de Jonas; car ce ne sont pas la chair et le sang qui t'ont révélé cela, mais c'est mon Père qui est dans les cieux »

_____ Vrai/Faux – Il n’y a aucune expression qui indique l’humanité de Jésus.

D. Les éléments constitutifs de la nature humaine (1Thessaloniciens 5:23 « Que le Dieu de paix vous sanctifie lui-même tout entiers, et que tout votre être, l'esprit, l'âme et le corps, soit conservé irrépréhensible, lors de l'avènement de notre Seigneur Jésus Christ! »)

1. Corps - Jean 2:21 « Mais il parlait du temple de son corps. » qui subsiste même après la résurrection (Luc 24:39 « Voyez mes mains et mes pieds, c'est bien moi; touchezmoi et voyez: un esprit n'a ni chair ni os, comme vous voyez que j'ai. »).

2. Ame - Jean 12:27 « Maintenant mon âme est troublée. Et que dirais-je?... Père, délivre-moi de cette heure?... Mais c'est pour cela que je suis venu jusqu'à cette heure. »

3. Esprit - Luc 23:46 « Jésus s'écria d'une voix forte: Père, je remets mon esprit entre tes mains. Et, en disant ces paroles, il expira. »

L’homme est fait de combien de partie ? ___________________________________________

E. Les marques de la vraie humanité

1. La croissance (Luc 2:40, 52 « Or, l'enfant croissait et se fortifiait. Il était rempli de sagesse, et la grâce de Dieu était sur lui…Et Jésus croissait en sagesse, en stature, et en grâce, devant Dieu et devant les hommes. »), qui n’implique pas du tout l’imperfection :

a. Embryon - Luc 2:5 « afin de se faire inscrire avec Marie, sa fiancée, qui était enceinte. »

b. Enfant - Luc 2:12 « Et voici à quel signe vous le reconnaîtrez: vous trouverez un enfant emmailloté et couché dans une crèche. »

c. Garçon - Luc 2:42 « Lorsqu'il fut âgé de douze ans, ils y montèrent, selon la coutume de la fête. »

d. Homme - Luc 3:23 « Jésus avait environ trente ans lorsqu'il commença son ministère, étant, comme on le croyait, fils de Joseph, fils d'Héli, »

Quels marquent d’humanité Jésus avait-il ? ________________________________________

2. Il était humain quant à :

a. Ses sentiments :

1) Compassion - Matthieu 9:36 « Voyant la foule, il fut ému de compassion pour elle, parce qu'elle était languissante et abattue, comme des brebis qui n'ont point de berger ».

2) Indignation - Marc 3:5 « Alors, promenant ses regards sur eux avec indignation, et en même temps affligé de l'endurcissement de leur cœur, il dit à l'homme: Étends ta main. Il l'étendit, et sa main fut guérie. »

3) Joie - Luc 10:21 « En ce moment même, Jésus tressaillit de joie par le Saint Esprit, et il dit: Je te loue, Père, Seigneur du ciel et de la terre, de ce que tu as caché ces choses aux sages et aux intelligents, et de ce que tu les as révélées aux enfants. Oui, Père, je te loue de ce que tu l'as voulu ainsi. »

4) Tristesse - Jean 11:35 « Jésus pleura. »

5) Inquiétude - Jean 12:27 « Maintenant mon âme est troublée. Et que diraisje?... Père, délivre-moi de cette heure?... Mais c'est pour cela que je suis venu jusqu'à cette heure. »

6) Amour - Jean 13:23 « Un des disciples, celui que Jésus aimait, était couché sur le sein de Jésus. »

Quelles émotions humaines Jésus avait-il ? _________________________________________

b. Ses appétits :

1) Faim Ŕ Matthieu 4:2 « Après avoir jeûné quarante jours et quarante nuits, il eut faim. »

2) Fatigue - Jean 4:6 « Là se trouvait le puits de Jacob. Jésus, fatigué du voyage, était assis au bord du puits. C'était environ la sixième heure. » Matthieu 8:24 « Et voici, il s'éleva sur la mer une si grande tempête que la barque était couverte par les flots. Et lui, il dormait. »

3) Soif - Jean 4:7 « Une femme de Samarie vint puiser de l'eau. Jésus lui dit: Donne-moi à boire. » 19:28 « Après cela, Jésus, qui savait que tout était déjà consommé, dit, afin que l'Écriture fût accomplie: J'ai soif. »

Quels traits humains Jésus avait-il ? ______________________________________________

c. Ses limitations :

1) A 1’égard de la force - Luc 22:43. « Alors un ange lui apparut du ciel, pour le fortifier. »

2) A l’égard de la connaissance - Marc 13:32 « Pour ce qui est du jour ou de l'heure, personne ne le sait, ni les anges dans le ciel, ni le Fils, mais le Père seul. »

3) A l’égard de ses déplacements - Matthieu 14:13, 34 « A cette nouvelle, Jésus partit de là dans une barque, pour se retirer à l'écart dans un lieu désert; et la foule, l'ayant su, sortit des villes et le suivit à pied…Après avoir traversé la mer, ils vinrent dans le pays de Génésareth. » 15:21, 29a, 39 « Jésus, étant parti de là, se retira dans le territoire de Tyr et de Sidon…Jésus quitta ces lieux, et vint près de la mer de Galilée…Ensuite, il renvoya la foule, monta dans la barque, et se rendit dans la contrée de Magadan. » 16:13 « Jésus, étant arrivé dans le territoire de Césarée de Philippe, demanda à ses disciples: Qui dit-on que je suis, moi, le Fils de l'homme? »

Quelles limitations Jésus exhibait-il ? _____________________________________________

d. Sa forme - Jean 4:9 « La femme samaritaine lui dit: Comment toi, qui es Juif, me demandes-tu à boire, à moi qui suis une femme samaritaine? -Les Juifs, en effet, n'ont pas de relations avec les Samaritains. » Philippiens 2:7 « mais s'est dépouillé lui-même, en prenant une forme de serviteur, en devenant semblable aux hommes; et ayant paru comme un simple homme, »

3. Il est mort.

F. Conclusion - Jésus de Nazareth était un homme semblable à tout homme, avec la seule exception du péché. Hébreux 2:14, 17 et 4:15 affirment que « Les enfants participent au sang et la chair ; il y a également participé 1ui-même. I1 a dû être rendu semblable en toutes choses à ses frères...il a été tenté comme nous en toutes choses, sans commettre de péché. »

Quels sont les éléments constitutifs de la nature humaine ? ___________________________

_____________________________________________________________________________

II. L’IMPORTANCE DE L’HUMANITE DE CHRIST

A. Le reniement de l’humanité de Jésus est associé historiquement avec un dualisme nonbiblique qui exaltait l’esprit et les choses immatérielles au-dessus du corps et des choses matérielles.

1. Dans l’église, un groupe d’hérétiques, appelé « gnostiques, » enseignait une doctrine, le « docétisme, » qui poussait le dualisme jusqu’à nier que Jésus avait un corps matériel, et qu’il n’était qu’un fantôme.

2. Jean a beaucoup combattu cette hérésie, en faisant souvent référence au corps physique de Jésus - 1 Jean 1:1 « Ce qui était dès le commencement, ce que nous avons entendu, ce que nous avons vu de nos yeux, ce que nous avons contemplé et que nos mains ont touché, concernant la parole de vie, » I Jean 4:2-3 « Reconnaissez à ceci l'Esprit de Dieu: tout esprit qui confesse Jésus Christ venu en chair est de Dieu; et tout esprit qui ne confesse pas Jésus n'est pas de Dieu, c'est celui de l'antéchrist, dont vous avez appris la venue, et qui maintenant est déjà dans le monde. » 2 Jean 7 « Car plusieurs séducteurs sont entrés dans le monde, qui ne confessent point que Jésus Christ est venu en chair. Celui qui est tel, c'est le séducteur et l'antéchrist. »

Qu’est-ce que les gnostiques enseignaient ? _________________________________________

## Quelle est l’application pratique de 1 Jean 4:2-3 au temps actuel, où ce qui est nié n’est pas

l’humanité, mais la divinité du Christ ? ___________________________________________

______________________________________________________________________________

B. Le médiateur entre Dieu et l’homme devait être à la fois Dieu et homme. Si Jésus n’était pas réellement humain, comment aurait-il pu être le médiateur ?

1. En fait, Paul met l’accent sur l’humanité de Jésus comme médiateur Ŕ 1 Timothée 2:5 « Car il y a un seul Dieu, et aussi un seul médiateur entre Dieu et les hommes, Jésus Christ homme, »

2. Hébreux 2:17 dit qu’il fallait que Christ soit « En conséquence, il a dû être rendu semblable en toutes choses à ses frères, afin qu'il fût un souverain sacrificateur miséricordieux et fidèle dans le service de Dieu, pour faire l'expiation des péchés du peuple; »

Quand au médiateur pourquoi l’humanité de Jésus était-elle en vue ? __________________$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('d87e4381-60e0-52d6-b427-10833777f8b2:9', 'd87e4381-60e0-52d6-b427-10833777f8b2', 9, $bl$LA PERSONNE DE CHRIST$bl$, $bl$I. INTRODUCTION

A. Pour former une doctrine de la personne du Christ qui tient compte de tous les renseignements bibliques, quatre choses sont nécessaires :

1. Christ était cent pour cent Dieu, au même titre que le Père.

2. Christ était cent pour cent l’homme, « en toutes choses, sans commettre de péché. »

3. Christ avait deux natures, à savoir la divine et l’humaine.

4. Christ n’était qu’une seule personne, avec sa propre personnalité éternelle.

B. L’Ancienne église devait lutter contre cinq hérésies principales à l’égard de la personne du Christ. Ces hérésies étaient les suivantes :

1. L’arianisme, qui niait que Jésus était Dieu.

2. Le docétisme, qui niait complètement que Jésus était homme.

3. L’apollinarianisme, qui niait que Jésus était complètement homme.

4. L’eutychianisme, qui niait que Jésus avait deux natures.

5. Le nestorianisme, qui niait que Jésus n’était qu’une seule personne.

## Quelles sont les quatre choses nécessaires pour former une doctrine conforme de la

personne du Christ ? ___________________________________________________________

______________________________________________________________________________

______________________________________________________________________________

______________________________________________________________________________

______________________________________________________________________________

II. APOLLINARIANISME

A. L’hérésie d’Apollinaire est ressortie, ironiquement, de son désir de protéger la divinité du Christ :

1. En fait, il luttait avec Athanase contre les arianistes qui niaient la divinité du Christ.

2. Mais, dans son zèle pour la divinité du Christ, il a nié son humanité complète.

B. La pensée d’Apollinaire était pseudo-mathématique :

1. Il sentait qu’il était impossible pour une personne d’être « cent pour cent Dieu » et « cent pour cent homme » - cela ferait 200, ou bien deux natures complètes dans un seul être.

2. Alors, il enseignait que Christ était un nouveau type d’être, deux tiers hommes (corps et âme) et un tiers Dieu, le Logos (la Parole) prenant la place de l’esprit humain.

3. Selon Apollinaire, Christ n’était « ni entièrement homme, ni Dieu, mais Dieu et homme mélangés, » Il donnait les illustrations suivantes :

a. Le mulet, entre le cheval et l’âne.

b. Le gris, entre le noir et le blanc.

c. Le printemps, entre l’hiver et l’été.

C. C’est évident que cette théorie nie non seulement l’humanité complète du Christ, mais aussi sa vraie divinité, ce qu’Apollinaire essayait de protéger. Cette théorie a été combattue même par Athanase, et a été déclarée hérétique au concile de Constantinople en 381 après J-C.

D’après Apollinaire le Christ était un mélange de quoi ? _____________________________

III. NESTORIANISME

A. Ce qui est ironique à l’égard de Nestor, c’est qu’il était violemment opposé aux hérétiques, mais il est devenu l’un des plus célèbres hérétiques de tous les temps !

B. La pensée de Nestor

1. A une époque où quelques-uns enseignaient que Marie était « la mère de Dieu, » et d’autres enseignaient que Marie était « la mère de Jésus, » Nestor a suggéré qu’on l’appelle « la mère du Christ, » c’est-à-dire, du Dieu-homme.

2. Cependant, afin de contrecarrer l’idée que Marie était la mère de Dieu, et d’exprimer le fait quelle n’a été que la porteuse de l’homme Jésus, qui n’a pas reçu sa nature divine d’elle, mais d’en haut, Nestor a séparé sa divinité et son humanité jusqu’au point d’enseigner deux personnes distinctes dans la même peau.

3. « Il considérait que le deux natures en Jésus étaient juxtaposées, sans une véritable union. » - Nicole

C. Deux doctrines niées par le nestorianisme

1. L’incarnation - la Parole n’est pas vraiment devenue chair. Elle est plutôt venue habiter tout près de la chair.

2. La divinité de Jésus - Jésus de Nazareth n’était pas vraiment Dieu. Il était plutôt un homme avec lequel la Parole a demeuré. Cette idée n’est guère différente de celle de Cérinthus le gnostique :

a. Cérinthus enseignait que Jésus n’était qu’un homme ordinaire, sur lequel la Parole est descendue à son baptême, le faisant divin pour un temps, et la quitté lors de la crucifixion.

b. La différence entre Nestor et Cérinthus était que Nestor ne croyait pas que la Parole n’ait jamais quitté Jésus. Or, sauf sa doctrine de la personne du Christ, Nestor était orthodoxe.

D. La condamnation de Nestor

1. Il a été attaqué par Cyril. Nestor, qui avait beaucoup persécuté des hérétiques, a fini par être persécuté lui-même.

2. Sa doctrine a été condamné au concile d’Ephèse en 431 après J.C. Malheureusement, ce concile n’a pas formulé une vraie doctrine positive au sujet de la personne du Christ, et a laissé la porte ouverte pour l’eutychianisme, une hérésie diamétralement opposée au nestorianisme.

3. L’église nestorienne existe de nos jours, surtout en Iran.

Où pouvons-nous trouver les nestoriennes aujourd’hui ? _____________________________

IV. EUTYCHIANISME

A. L’ironie de l’hérésie d’Eutychès, c’est quelle est ressortie de son attaque virulente contre le nestorianisme !

B. La pensée d’Eutychès

l. Tandis que Nestor a tant divisé les deux natures qu’il a formé deux personnes, Eutychès a tant insisté sur l’unité de la personne du Christ qu’il a fini par confondre les deux natures.

2. Il a enseigné que Christ n’était ni exactement Dieu, ni exactement homme, mais un tertium quid (latin : troisième type d’être). C’est comme lorsque l’on fond du cuivre et de l’étain ensemble ; le résultat n’est ni l’un, ni l’autre, mais quelque chose d’autre, le bronze.

3. Selon Eutychès, la partie divine a totalement dominé cette fusion, et il suffisait d’appeler Christ « Dieu. »

4. En plus, Eutychès propageait sa doctrine vigoureusement, et enseignait que les chrétiens orthodoxes, qui croyaient que Christ avait deux natures dans une seule personne, n’étaient autres que des nestoriens.

C. La condamnation d’Eutychès

l. « Le concile des voleurs » en 449, marqué par la fraude et la violence, a soutenu Eutychès et sa doctrine.

2. Eutychès a été définitivement condamné par le concile de Chalcédoine en 451 après J.C. (voir ci-dessous).

3. Ses enseignements ont été propagés par deux groupes :

a. Les monophysites (« une nature »), condamnés par le concile de Constantinople en 553.

b. Les monothélites (« une volonté »), condamnés par le concile de Constantinople en 680.

c. Quelques églises dites « Orthodoxes » - Arménienne, Coptique, Ethiopienne, et Syrienne - ont adopté et tiennent toujours une christologie monophysite.

Qui a soutenu et qui a condamné Eutychès ? _______________________________________

V. LA DECLARATION DE CHALCEDOINE

D’après les saints pères, nous enseignons unanimement un seul et même Fils, notre Seigneur Jésus-Christ, complet quant à sa divinité, et complet quant à son humanité; vraiment Dieu et vraiment homme, avec une âme rationnelle et une chair humaine; de la même substance que le Père quant à sa divinité, et de la même substance que nous quant à son humanité ; semblable à nous à tous égards, mais sans péché ; quant à sa divinité engendré du Père avant la création de toutes choses, mais quant à son humanité né dans ces derniers jours, pour nous les hommes et pour notre salut, de la vierge Marie, la mère de Jésus ; un seul et le même Christ, Fils, Seigneur, unique, connu en deux natures sans qu’il y ait confusion, transformation, division, ou séparation entre elles ; la différence des natures n’étant nullement supprimée à cause de l’union, mais la propriété de chaque nature étant plutôt sauve gardée et concourante dans une seule personne et essence. Nous ne confessons pas un Fils divisé et séparé en deux personnes, mais un seul et même Fils, et unique, et le Dieu-Logos, notre Seigneur Jésus-Christ.

Expliquez la déclaration de Chalcedoine : __________________________________________

______________________________________________________________________________

______________________________________________________________________________

______________________________________________________________________________$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('d87e4381-60e0-52d6-b427-10833777f8b2:10', 'd87e4381-60e0-52d6-b427-10833777f8b2', 10, $bl$LEÇON 5 – LES OFFICES DU CHRIST CHRIST LE PROPHETE$bl$, $bl$I. LES OFFICES DU CHRIST

A. Le titre Christ dans le Nouveau Testament correspond au « Messie » dans l’Ancien Testament. Il veut dire « l’oint. » Dans l’histoire d’Israël, il y avait trois onctions officielles.

1. Le prophète - 1 Rois 19:16 « Tu oindras aussi Jéhu, fils de Nimschi, pour roi d'Israël; et tu oindras Élisée, fils de Schaphath, d'Abel Mehola, pour prophète à ta place. »

2. Le prêtre Ŕ Lévitique 8:12 « Il répandit de l'huile d'onction sur la tête d'Aaron, et l'oignit, afin de la sanctifier. »

3. Le roi - l Samuel 10:1 « Samuel prit une fiole d'huile, qu'il répandit sur la tête de Saül. Il le baisa, et dit: L'Éternel ne t'a-t-il pas oint pour que tu sois le chef de son héritage? »

Quelles sont les trois onctions officielles dans l’histoire d’Israël ? ______________________

B. Jésus, comme le Messie du Nouveau Testament, a rempli tous ces trois offices.

l. Prophète - Luc 4:24 « Mais, ajouta-t-il, je vous le dis en vérité, aucun prophète n'est bien reçu dans sa patrie. » Luc 13:33 « Mais il faut que je marche aujourd'hui, demain, et le jour suivant; car il ne convient pas qu'un prophète périsse hors de Jérusalem. » Actes 3:19-23 « 19Repentez-vous donc et convertissez-vous, pour que vos péchés soient effacés, 20afin que des temps de rafraîchissement viennent de la part du Seigneur, et qu'il envoie celui qui vous a été destiné, Jésus Christ, 21que le ciel doit recevoir jusqu'aux temps du rétablissement de toutes choses, dont Dieu a parlé anciennement par la bouche de ses saints prophètes. 22Moïse a dit: Le Seigneur votre Dieu vous suscitera d'entre vos frères un prophète comme moi; vous l'écouterez dans tout ce qu'il vous dira, 23et quiconque n'écoutera pas ce prophète sera exterminé du milieu du peuple. » Hébreux 1:2 « Dieu, dans ces derniers temps, nous a parlé par le Fils, qu'il a établi héritier de toutes choses, par lequel il a aussi créé le monde, » Matthieu 12:41 « Les hommes de Ninive se lèveront, au jour du jugement, avec cette génération et la condamneront, parce qu'ils se repentirent à la prédication de Jonas; et voici, il y a ici plus que Jonas. » Dans ce dernier, il est écrit que Christ était plus grand que Jonas le prophète.

2. Prêtre - Hébreux 2:17 « En conséquence, il a dû être rendu semblable en toutes choses à ses frères, afin qu'il fût un souverain sacrificateur miséricordieux et fidèle dans le service de Dieu, pour faire l'expiation des péchés du peuple; » Hébreux 4:14 « Ainsi, puisque nous avons un grand souverain sacrificateur qui a traversé les cieux, Jésus, le Fils de Dieu, demeurons fermes dans la foi que nous professons. » Hébreux 5:5-6, 10 « 5Et Christ ne s'est pas non plus attribué la gloire de devenir souverain sacrificateur, mais il la tient de celui qui lui a dit: Tu es mon Fils, Je t'ai engendré aujourd'hui! 6Comme il dit encore ailleurs: Tu es sacrificateur pour toujours, Selon l'ordre de Melchisédek… 10Dieu l'ayant déclaré souverain sacrificateur selon l'ordre de Melchisédek. » Hébreux 6:20 « là où Jésus est entré pour nous comme précurseur, ayant été fait souverain sacrificateur pour toujours, selon l'ordre de Melchisédek. » Hébreux 7:17, 24, 26 « 17car ce témoignage lui est rendu: Tu es sacrificateur pour toujours Selon l'ordre de Melchisédek… 24Mais lui, parce qu'il demeure éternellement, possède un sacerdoce qui n'est pas transmissible… 26Il nous convenait, en effet, d'avoir un souverain sacrificateur comme lui, saint, innocent, sans tache, séparé des pécheurs, et plus élevé que les cieux, » Hébreux 10:11-22 « 11Et tandis que tout sacrificateur fait chaque jour le service et offre souvent les mêmes sacrifices, qui ne peuvent jamais ôter les péchés, 12lui, après avoir offert un seul sacrifice pour les péchés, s'est assis pour toujours à la droite de Dieu, 13attendant désormais que ses ennemis soient devenus son marchepied. 14Car, par une seule offrande, il a amené à la perfection pour toujours ceux qui sont sanctifiés. 15C'est ce que le Saint Esprit nous atteste aussi; car, après avoir dit: 16Voici l'alliance que je ferai avec eux, Après ces jours-là, dit le Seigneur: Je mettrai mes lois dans leurs cœurs, Et je les écrirai dans leur esprit, il ajoute: 17Et je ne me souviendrai plus de leurs péchés ni de leurs iniquités. 18Or, là où il y a pardon des péchés, il n'y a plus d'offrande pour le péché. 19Ainsi donc, frères, puisque nous avons, au moyen du sang de Jésus, une libre entrée dans le sanctuaire 20par la route nouvelle et vivante qu'il a inaugurée pour nous au travers du voile, c'est-à-dire, de sa chair, 21et puisque nous avons un souverain sacrificateur établi sur la maison de Dieu, -nous avec un cœur sincère, dans la plénitude de la foi, les cœurs purifiés d'une mauvaise conscience, et le corps lavé d'une eau pure. » Dans ce dernier, il est écrit que Christ était plus grand qu’Aaron le prêtre.

3. Roi - Jean 18:33-36 « 33Pilate rentra dans le prétoire, appela Jésus, et lui dit: Es-tu le roi des Juifs? 34Jésus répondit: Est-ce de toi-même que tu dis cela, ou d'autres te l'ont-ils dit de moi? 35Pilate répondit: Moi, suis-je Juif? Ta nation et les principaux sacrificateurs t'ont livré à moi: qu'as-tu fait? 36Mon royaume n'est pas de ce monde, répondit Jésus. Si mon royaume était de ce monde, mes serviteurs auraient combattu pour moi afin que je ne fusse pas livré aux Juifs; mais maintenant mon royaume n'est point d'ici-bas. » Jean 19:19-22 « 19Pilate fit une inscription, qu'il plaça sur la croix, et qui était ainsi conçue: Jésus de Nazareth, roi des Juifs. 20Beaucoup de Juifs lurent cette inscription, parce que le lieu où Jésus fut crucifié était près de la ville: elle était en hébreu, en grec et en latin. 21Les principaux sacrificateurs des Juifs dirent à Pilate: N'écris pas: Roi des Juifs. Mais écris qu'il a dit: Je suis roi des Juifs. 22Pilate répondit: Ce que j'ai écrit, je l'ai écrit. » Apocalypse 11:15 « Le septième ange sonna de la trompette. Et il y eut dans le ciel de fortes voix qui disaient: Le royaume du monde est remis à notre Seigneur et à son Christ; et il régnera aux siècles des siècles. » Matthieu 12:42 « La reine du Midi se lèvera, au jour du jugement, avec cette génération et la condamnera, parce qu'elle vint des extrémités de la terre pour entendre la sagesse de Salomon, et voici, il y a ici plus que Salomon. » Dans ce dernier, il est écrit que Christ était plus grand que Salomon le roi.

Qui est le plus grand ? __________________________________________________________

C. Les trois offices

1. « Ces trois offices sont nécessaires. Il faut que Christ soit un prophète pour nous sauver de l’ignorance du péché, un prêtre pour nous sauver de sa culpabilité, et un roi pour nous sauver de sa domination. » - A. H. Strong

2. Christ a fonctionné comme prophète surtout, (mais non seulement) pendant son ministère terrestre, comme prêtre dans sa mort (l’expiation) et aujourd’hui (son intercession), et il fonctionnera comme roi surtout à son retour, mais il faut constater qu’il remplit tous les trois offices à n’importe quel moment.

Pourquoi Christ devait remplir ces trois offices ? ___________________________________

II. L’OFFICE DE PROPHETE

A. L’idée biblique d’un prophète

1. Les deux éléments d’un prophète biblique :

a. L’élément passif - il reçoit la révélation et la communication de Dieu (Nombre 12:6 « Et il dit: Écoutez bien mes paroles! Lorsqu'il y aura parmi vous un prophète, c'est dans une vision que moi, l'Éternel, je me révélerai à lui, c'est dans un songe que je lui parlerai. »)

b. L’élément actif - il est envoyé vers le peuple afin de donner le message - Exode 3:10 « Maintenant, va, je t'enverrai auprès de Pharaon, et tu feras sortir d'Égypte mon peuple, les enfants d'Israël. » Exode 7:1-2 « L'Éternel dit à Moïse: Vois, je te fais Dieu pour Pharaon: et Aaron, ton frère, sera ton prophète. 2Toi, tu diras tout ce que je t'ordonnerai; et Aaron, ton frère, parlera à Pharaon, pour qu'il laisse aller les enfants d'Israël hors de son pays. » Deutéronome 18:15 « Je leur susciterai du milieu de leurs frères un prophète comme toi, je mettrai mes paroles dans sa bouche, et il leur dira tout ce que je lui commanderai. »

c. Le prophète doit avoir ces deux éléments. On les voit combinés dans les appels des trois plus grands prophètes de l’Ancien Testament, savoir Esaïe (Esaïe 6:9 « Il dit alors: Va, et dis à ce peuple: Vous entendrez, et vous ne comprendrez point; Vous verrez, et vous ne saisirez point. ») Jérémie (Jérémie 1:7 « Et l'Éternel me dit: Ne dis pas: Je suis un enfant. Car tu iras vers tous ceux auprès de qui je t'enverrai, et tu diras tout ce que je t'ordonnerai. ») et Ezéchiel (Ezéchiel 3:1 « Il me dit: Fils de l'homme, mange ce que tu trouves, mange ce rouleau, et va, parle à la maison d'Israël! »)

d. Une définition : « Ce qui fait de quelqu’un un prophète, c’est l’appel divin ; la mission de communiquer la révélation divine aux autres » - Berkhof (cf. Deutéronome 18:18 « Je leur susciterai du milieu de leurs frères un prophète comme toi, je mettrai mes paroles dans sa bouche, et il leur dira tout ce que je lui commanderai. »)

e. Une illustration négative - dans Jérémie 23:21 « Je n'ai point envoyé ces prophètes, et ils ont couru; Je ne leur ai point parlé, et ils ont prophétisé. » on voit que les faux prophètes n’avaient pas reçu la révélation de Dieu, ni le mandat de parler au peuple.

Comment peut-on reconnaître un prophète ? _______________________________________

2. L’œuvre prophétique :

a. Dire « Ainsi parle l’Eternel » - la communication au peuple de n’importe quel message qu’il avait reçu de Dieu.

b. Cette communication est triple (1 Corinthiens 14:3 « Celui qui prophétise, au contraire, parle aux hommes, les édifie, les exhorte, les console. »)

1) L’édification Ŕ bâtir ; affermir.

2) L’exhortation - dénoncer le péché ; exiger la justice et la repentance.

3) La consolation Ŕ réconforter ; encourager.

Quel est le travail du prophète ? _________________________________________________

3. Deux illustrations : Esaïe 61:1-3 « 1L'esprit du Seigneur, l'Éternel, est sur moi, Car l'Éternel m'a oint pour porter de bonnes nouvelles aux malheureux; Il m'a envoyé pour guérir ceux qui ont le cœur brisé, Pour proclamer aux captifs la liberté, Et aux prisonniers la délivrance; 2Pour publier une année de grâce de l'Éternel, Et un jour de vengeance de notre Dieu; Pour consoler tous les affligés; 3Pour accorder aux affligés de Sion, Pour leur donner un diadème au lieu de la cendre, Une huile de joie au lieu du deuil, Un vêtement de louange au lieu d'un esprit abattu, Afin qu'on les appelle des térébinthes de la justice, Une plantation de l'Éternel, pour servir à sa gloire. » Jérémie 1:10 « Regarde, je t'établis aujourd'hui sur les nations et sur les royaumes, pour que tu arraches et que tu abattes, pour que tu ruines et que tu détruises, pour que tu bâtisses et que tu plantes. »

a. La prophétie dans Deutéronome 18:15-16 « L'Éternel, ton Dieu, te suscitera du milieu de toi, d'entre tes frères, un prophète comme moi: vous l'écouterez! Il répondra ainsi à la demande que tu fis à l'Éternel, ton Dieu, à Horeb, le jour de l'assemblée, quand tu disais: Que je n'entende plus la voix de l'Éternel, mon Dieu, et que je ne voie plus ce grand feu, afin de ne pas mourir. »

1) La promesse, c’est qu’un prophète comme Moïse serait suscité parmi le peuple.

2) Au temps du Nouveau Testament, les Juifs s’attendaient encore un tel prophète - Jean 1:21, 25 « Et ils lui demandèrent: Quoi donc? es-tu Élie? Et il dit: Je ne le suis point. Es-tu le prophète? Et il répondit: Non… 25Ils lui firent encore cette question: Pourquoi donc baptises-tu, si tu n'es pas le Christ, ni Élie, ni le prophète? » Jean 6:14 « Ces gens, ayant vu le miracle que Jésus avait fait, disaient: Celui-ci est vraiment le prophète qui doit venir dans le monde. » 7:40 « Des gens de la foule, ayant entendu ces paroles, disaient: Celui-ci est vraiment le prophète. »

Quelle qualité de prophète le peuple attendait-il ? ___________________________________

B. Christ le prophète

1. Les deux éléments d’un prophète sont combinés dans Jean 8:26-29 « 26J'ai beaucoup de choses à dire de vous et à juger en vous; mais celui qui ma envoyé (l’élément actif) est vrai, et ce que j’ai entendu de lui (l’élément passif), je le dis au monde (l’œuvre prophétique) 27Ils ne comprirent point qu'il leur parlait du Père. 28Jésus donc leur dit: Quand vous aurez élevé le Fils de l'homme, alors vous connaîtrez ce que je suis, et que je ne fais rien de moi-même, mais que je parle selon ce que le Père m'a enseigné. » Jean 12:49-50 « Car je n'ai point parlé de moi-même; mais le Père, qui m'a envoyé, m'a prescrit lui-même ce que je dois dire et annoncer. Et je sais que son commandement est la vie éternelle. C'est pourquoi les choses que je dis, je les dis comme le Père me les a dites. » Jean 14:24 « Celui qui ne m'aime pas ne garde point mes paroles. Et la parole que vous entendez n'est pas de moi, mais du Père qui m'a envoyé. » et Jean 17:8 « Car je leur ai donné les paroles que tu m'as données; et ils les ont reçues, et ils ont vraiment connu que je suis sorti de toi, et ils ont cru que tu m'as envoyé. »

## Comment dévoile Jean les deux éléments d’un prophète dans la vie de Jésus ? ___________

______________________________________________________________________________

2. Il a fait l’œuvre prophétique :

a. L’édification - Luc 11:1-4 « 1Jésus priait un jour en un certain lieu. Lorsqu'il eut achevé, un de ses disciples lui dit: Seigneur, enseigne-nous à prier, comme Jean l'a enseigné à ses disciples. 2Il leur dit: Quand vous priez, dites: Père! Que ton nom soit sanctifié; que ton règne vienne. 3Donne-nous chaque jour notre pain quotidien; 4pardonne-nous nos péchés, car nous aussi nous pardonnons à quiconque nous offense; et ne nous induis pas en tentation. » (voir aussi Jean 6:22-58.)

b. L’exhortation - Matthieu 5-7, surtout Matthieu 7:24-27 « 24C'est pourquoi, quiconque entend ces paroles que je dis et les met en pratique, sera semblable à un homme prudent qui a bâti sa maison sur le roc. 25La pluie est tombée, les torrents sont venus, les vents ont soufflé et se sont jetés contre cette maison: elle n'est point tombée, parce qu'elle était fondée sur le roc. 26Mais quiconque entend ces paroles que je dis, et ne les met pas en pratique, sera semblable à un homme insensé qui a bâti sa maison sur le sable. 27La pluie est tombée, les torrents sont venus, les vents ont soufflé et ont battu cette maison: elle est tombée, et sa ruine a été grande. »

c. La consolation - Jean 14:15-31 « 15Si vous m'aimez, gardez mes commandements. 16Et moi, je prierai le Père, et il vous donnera un autre consolateur, afin qu'il demeure éternellement avec vous, 17l'Esprit de vérité, que le monde ne peut recevoir, parce qu'il ne le voit point et ne le connaît point; mais vous, vous le connaissez, car il demeure avec vous, et il sera en vous. 18Je ne vous laisserai pas orphelins, je viendrai à vous. 19Encore un peu de temps, et le monde ne me verra plus; mais vous, vous me verrez, car je vis, et vous vivrez aussi. 20En ce jour-là, vous connaîtrez que je suis en mon Père, que vous êtes en moi, et que je suis en vous. 21Celui qui a mes commandements et qui les garde, c'est celui qui m'aime; et celui qui m'aime sera aimé de mon Père, je l'aimerai, et je me ferai connaître à lui. 22Jude, non pas l'Iscariot, lui dit: Seigneur, d'où vient que tu te feras connaître à nous, et non au monde? 23Jésus lui répondit: Si quelqu'un m'aime, il gardera ma parole, et mon Père l'aimera; nous viendrons à lui, et nous ferons notre demeure chez lui. 24Celui qui ne m'aime pas ne garde point mes paroles. Et la parole que vous entendez n'est pas de moi, mais du Père qui m'a envoyé. 25Je vous ai dit ces choses pendant que je demeure avec vous. 26Mais le consolateur, l'Esprit Saint, que le Père enverra en mon nom, vous enseignera toutes choses, et vous rappellera tout ce que je vous ai dit. 27Je vous laisse la paix, je vous donne ma paix. Je ne vous donne pas comme le monde donne. Que votre cœur ne se trouble point, et ne s'alarme point. 28Vous avez entendu que je vous ai dit: Je m'en vais, et je reviens vers vous. Si vous m'aimiez, vous vous réjouiriez de ce que je vais au Père; car le Père est plus grand que moi. 29Et maintenant je vous ai dit ces choses avant qu'elles arrivent, afin que, lorsqu'elles arriveront, vous croyiez. 30Je ne parlerai plus guère avec vous; car le prince du monde vient. Il n'a rien en moi; 31mais afin que le monde sache que j'aime le Père, et que j'agis selon l'ordre que le Père m'a donné, levez-vous, partons d'ici. » Jean 16:5-33.

d. Il a fait une œuvre prophétique plus grande que toutes les œuvres des autres prophètes, savoir, il a complètement révélé le Père - Jean 1:18 « Personne n'a jamais vu Dieu; le Fils unique, qui est dans le sein du Père, est celui qui l'a fait connaître. » Jean 14:9 « Jésus lui dit: Il y a si longtemps que je suis avec vous, et tu ne m'as pas connu, Philippe! Celui qui m'a vu a vu le Père; comment dis-tu: Montre-nous le Père? »

Quelle était la plus grande œuvre de Jésus en tant que prophète ? _____________________

3. Ses affirmations directes - Lévitique 4:24 « Il posera sa main sur la tête du bouc, qu'il égorgera dans le lieu où l'on égorge les holocaustes devant l'Éternel. C'est un sacrifice d'expiation. » Lévitique 13:33 « celui qui a la teigne se rasera, mais il ne rasera point la place où est la teigne; et le sacrificateur l'enfermera une seconde fois pendant sept jours. »

4. Les affirmations des autres - Matthieu 21:11, 46 « La foule répondait: C'est Jésus, le prophète, de Nazareth en Galilée… 46et ils cherchaient à se saisir de lui; mais ils craignaient la foule, parce qu'elle le tenait pour un prophète. » Luc 7:16 « Tous furent saisis de crainte, et ils glorifiaient Dieu, disant: Un grand prophète a paru parmi nous, et Dieu a visité son peuple. » Jean 4:19 « Seigneur, lui dit la femme, je vois que tu es prophète. » 9:17 « Et il y eut division parmi eux. Ils dirent encore à l'aveugle: Toi, que dis-tu de lui, sur ce qu'il t'a ouvert les yeux? Il répondit: C'est un prophète. »

Qu’est-ce que la foule croyait au sujet de Jésus ? ____________________________________

5. Les affirmations des apôtres :

a. Christ était le plus grand des prophètes - Hébreux 1:1-2 « 1Après avoir autrefois, à plusieurs reprises et de plusieurs manières, parlé à nos pères par les prophètes, 2Dieu, dans ces derniers temps, nous a parlé par le Fils, qu'il a établi héritier de toutes choses, par lequel il a aussi créé le monde, »

b. Christ était le prophète qui avait été promis par Moïse - Actes 3:19-23 « 19Repentez-vous donc et convertissez-vous, pour que vos péchés soient effacés, 20afin que des temps de rafraîchissement viennent de la part du Seigneur, et qu'il envoie celui qui vous a été destiné, Jésus Christ, 21que le ciel doit recevoir jusqu'aux temps du rétablissement de toutes choses, dont Dieu a parlé anciennement par la bouche de ses saints prophètes. 22Moïse a dit: Le Seigneur votre Dieu vous suscitera d'entre vos frères un prophète comme moi; vous l'écouterez dans tout ce qu'il vous dira, quiconque n'écoutera pas ce prophète sera exterminé du milieu du peuple. » Actes 7:37 « C'est ce Moïse qui dit aux fils d'Israël: Dieu vous suscitera d'entre vos frères un prophète comme moi. »

Quelle était l’affirmation des apôtres ? ____________________________________________

6. Deux illustrations bibliques :

a. Une des plus grandes prophéties de l’Ancien Testament, c’est Esaïe 61:1-3 « 1L'esprit du Seigneur, l'Éternel, est sur moi, Car l'Éternel m'a oint pour porter de bonnes nouvelles aux malheureux; Il m'a envoyé pour guérir ceux qui ont le cœur brisé, Pour proclamer aux captifs la liberté, Et aux prisonniers la délivrance; 2Pour publier une année de grâce de l'Éternel, Et un jour de vengeance de notre Dieu; Pour consoler tous les affligés; 3Pour accorder aux affligés de Sion, Pour leur donner un diadème au lieu de la cendre, Une huile de joie au lieu du deuil, Un vêtement de louange au lieu d'un esprit abattu, Afin qu'on les appelle des térébinthes de la justice, Une plantation de l'Éternel, pour servir à sa gloire. » Quand Jésus est venu faire son œuvre, il l’a décrite comme l’accomplissement de cette prophétie (Luc 4:18-19 « 18L'Esprit du Seigneur est sur moi, Parce qu'il m'a oint pour annoncer une bonne nouvelle aux pauvres; Il m'a envoyé pour guérir ceux qui ont le cœur brisé, 19Pour proclamer aux captifs la délivrance, Et aux aveugles le recouvrement de la vue, Pour renvoyer libres les opprimés, Pour publier une année de grâce du Seigneur. »). Il était le prophète qui accomplirait tous les aspects de la prophétie d’Esaïe.

Comment savons-nous que Jésus est le prophète décrit dans Esaïe 61 ? _______________

b. Dans Matthieu 17:5, Dieu dit, « Celui-ci est mon Fils...Ecoutez-le ! » Ces deux derniers mots font rappeler les mots, « Vous l’écouterez ! » dans Deutéronome 18:15.

## Expliquez l’importance et la signification des trois offices du Christ

______________________________________________________________________________

______________________________________________________________________________

______________________________________________________________________________

______________________________________________________________________________$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('d87e4381-60e0-52d6-b427-10833777f8b2:11', 'd87e4381-60e0-52d6-b427-10833777f8b2', 11, $bl$CHRIST - LE PRETRE$bl$, $bl$I. L’IDEE BIBLIQUE D’UN PRETRE

A. Ses qualifications

1. Il peut compatir aux hommes (Hébreux 5:2 « Il peut être indulgent pour les ignorants et les égarés, puisque la faiblesse est aussi son partage. »).

2. Il est désigné par Dieu (Hébreux 5:4 « Nul ne s'attribue cette dignité, s'il n'est appelé de Dieu, comme le fut Aaron. »).

B. Son œuvre (Lévitique 8-9) - il présente des offrandes et des sacrifices pour les péchés (Hébreux 5:1 « En effet, tout souverain sacrificateur pris du milieu des hommes est établi pour les hommes dans le service de Dieu, afin de présenter des offrandes et des sacrifices pour les péchés. » Hébreux 8:3 « Tout souverain sacrificateur est établi pour présenter des offrandes et des sacrifices; d'où il est nécessaire que celui-ci ait aussi quelque chose à présenter. »).

Quelle est l’œuvre du prêtre ? ____________________________________________________

C. Les prophéties d’un prêtre-roi à venir

1. Psaumes 110:4 - Le Messie serait « L'Éternel l'a juré, et il ne s'en repentira point: Tu es sacrificateur pour toujours, A la manière de Melchisédek. »

a. Le sacerdoce de Melchisédech était supérieur à celui d’Aaron (Hébreux 7:11, 15- 17 « 11Si donc la perfection avait été possible par le sacerdoce Lévitique, -car c'est sur ce sacerdoce que repose la loi donnée au peuple, -qu'était-il encore besoin qu'il parût un autre sacrificateur selon l'ordre de Melchisédek, et non selon l'ordre d'Aaron? 15Cela devient plus évident encore, quand il paraît un autre sacrificateur à la ressemblance de Melchisédek, 16institué, non d'après la loi d'une ordonnance charnelle, mais selon la puissance d'une vie impérissable; 17car ce témoignage lui est rendu: Tu es sacrificateur pour toujours Selon l'ordre de Melchisédek. »)

b. Melchisédech était un type du prêtre-roi qui viendrait (Genèse 14:18 « Melchisédek, roi de Salem, fit apporter du pain et du vin: il était sacrificateur du Dieu Très Haut. » cf. Hébreux 7:1 « En effet, ce Melchisédek, roi de Salem, sacrificateur du Dieu Très Haut, -qui alla au-devant d'Abraham lorsqu'il revenait de la défaite des rois, qui le bénit, »)

Qui est Melchisédech ? _________________________________________________________

2. Zacharie 6:11-13 « 11Tu prendras de l'argent et de l'or, et tu en feras des couronnes, que tu mettras sur la tête de Josué, fils de Jotsadak, le souverain sacrificateur. 12Tu lui diras: Ainsi parle l'Éternel des armées: Voici, un homme, dont le nom est germe, germera dans son lieu, et bâtira le temple de l'Éternel. 13Il bâtira le temple de l'Éternel; il portera les insignes de la majesté; il s'assiéra et dominera sur son trône, il sera sacrificateur sur son trône, et une parfaite union régnera entre l'un et l'autre. » - le Messie serait à la fois prêtre et roi.

3. A remarquer : Dans l’histoire d’Israël, à part le Messie et ses préfigurations, il était strictement défendu qu’un roi soit aussi un prêtre (1 Samuel 13:8-14 « 8Il attendit sept jours, selon le terme fixé par Samuel. Mais Samuel n'arrivait pas à Guilgal, et le peuple se dispersait loin de Saül. 9Alors Saül dit: Amenez-moi l'holocauste et les sacrifices d'actions de grâces. Et il offrit l'holocauste. 10Comme il achevait d'offrir l'holocauste, voici, Samuel arriva, et Saül sortit au-devant de lui pour le saluer. 11Samuel dit: Qu'as-tu fait? Saül répondit: Lorsque j'ai vu que le peuple se dispersait loin de moi, que tu n'arrivais pas au terme fixé, et que les Philistins étaient assemblés à Micmasch, 12je me suis dit: Les Philistins vont descendre contre moi à Guilgal, et je n'ai pas imploré l'Éternel! C'est alors que je me suis fait violence et que j'ai offert l'holocauste. 13Samuel dit à Saül: Tu as agi en insensé, tu n'as pas observé le commandement que l'Éternel, ton Dieu, t'avait donné. L'Éternel aurait affermi pour toujours ton règne sur Israël; 14et maintenant ton règne ne durera point. L'Éternel s'est choisi un homme selon son cœur, et l'Éternel l'a destiné à être le chef de son peuple, parce que tu n'as pas observé ce que l'Éternel t'avait commandé. ») Y avait-il d’autre prêtre roi en Israël ? ______ Qui ? ________________________________

II. CHRIST LE PRETRE

A. Ses qualifications

1. Il peut compatir aux hommes :

a. Il a pris notre nature (Hébreux 2:14, 17 « Ainsi donc, puisque les enfants participent au sang et à la chair, il y a également participé lui-même, afin que, par la mort, il anéantît celui qui a la puissance de la mort, c'est à dire le diable… 17En conséquence, il a dû être rendu semblable en toutes choses à ses frères, afin qu'il fût un souverain sacrificateur miséricordieux et fidèle dans le service de Dieu, pour faire l'expiation des péchés du peuple; »)

b. Il a fait l’expérience de nos tentations (Hébreux 4:15 « Car nous n'avons pas un souverain sacrificateur qui ne puisse compatir à nos faiblesses; au contraire, il a été tenté comme nous en toutes choses, sans commettre de péché. »).

c. Par les choses qu’il a souffertes il a appris l’obéissance à Dieu (Hébreux 5:8 « a appris, bien qu'il fût Fils, l'obéissance par les choses qu'il a souffertes, »)

Quelles sont les qualifications de Jésus à l’égard d’être le prêtre ? _____________________

2. Il a été désigné par Dieu :

a. Pour être prêtre selon l’ordre de Melchisédech (Hébreux 5:5-6, 10 « Et Christ ne s'est pas non plus attribué la gloire de devenir souverain sacrificateur, mais il la tient de celui qui lui a dit: Tu es mon Fils, Je t'ai engendré aujourd'hui! 6Comme il dit encore ailleurs: Tu es sacrificateur pour toujours, Selon l'ordre de Melchisédek… 10Dieu l'ayant déclaré souverain sacrificateur selon l'ordre de Melchisédek. »).

b. Pour faire l’œuvre de la rédemption (1 Pierre 1:18-20 « 18sachant que ce n'est pas par des choses périssables, par de l'argent ou de l'or, que vous avez été rachetés de la vaine manière de vivre que vous avez héritée de vos pères, 19mais par le sang précieux de Christ, comme d'un agneau sans défaut et sans tache, 20prédestiné avant la fondation du monde, et manifesté à la fin des temps, à cause de vous, » Apocalypse 13:8 « Et tous les habitants de la terre l'adoreront, ceux dont le nom n'a pas été écrit dès la fondation du monde dans le livre de vie de l'agneau qui a été immolé. ») Par qui Jésus fut-il désigné comme prêtre ? ________________________________________

B. Son œuvre

1. Il s’est offert lui-même (Hébreux 7:27 « qui n'a pas besoin, comme les souverains sacrificateurs, d'offrir chaque jour des sacrifices, d'abord pour ses propres péchés, ensuite pour ceux du peuple, -car ceci, il l'a fait une fois pour toutes en s'offrant luimême. » Hébreux 9:26, 28 « 26autrement, il aurait fallu qu'il eût souffert plusieurs fois depuis la création du monde, tandis que maintenant, à la fin des siècles, il a paru une seul fois pour abolir le péché par son sacrifice… 28de même Christ, qui s'est offert une seul fois pour porter les péchés de plusieurs, apparaîtra sans péché une seconde fois à ceux qui l'attendent pour leur salut. » Hébreux 10:10, 12 « 10C'est en vertu de cette volonté que nous sommes sanctifiés, par l'offrande du corps de Jésus Christ, une fois pour toutes… 12lui, après avoir offert un seul sacrifice pour les péchés, s'est assis pour toujours à la droite de Dieu, ») Qu’est-ce que Jésus a offert ? ____________________________________________________

2. D’autres aspects de son ministère sacerdotal :

a. Il a perfectionné le sacerdoce d’Aaron (Hébreux 9:11-14 « 11Mais Christ est venu comme souverain sacrificateur des biens à venir; il a traversé le tabernacle plus grand et plus parfait, qui n'est pas construit de main d'homme, c'est-à-dire, qui n'est pas de cette création; 12et il est entré une fois pour toutes dans le lieu très saint, non avec le sang des boucs et des veaux, mais avec son propre sang, ayant obtenu une rédemption éternelle. 13Car si le sang des taureaux et des boucs, et la cendre d'une vache, répandue sur ceux qui sont souillés, sanctifient et procurent la pureté de la chair, 14combien plus le sang de Christ, qui, par un esprit éternel, s'est offert lui-même sans tache à Dieu, purifiera-t-il votre conscience des œuvres mortes, afin que vous serviez le Dieu vivant! »).

b. Il est devenu prêtre éternel (Hébreux 7:21 « car, tandis que les Lévites sont devenus sacrificateurs sans serment, Jésus l'est devenu avec serment par celui qui lui a dit: Le Seigneur a juré, et il ne se repentira pas: Tu es sacrificateur pour toujours, Selon l'ordre de Melchisédek. »)

c. Il est devenu intercesseur parfait (Hébreux 7:25 « C'est aussi pour cela qu'il peut sauver parfaitement ceux qui s'approchent de Dieu par lui, étant toujours vivant pour intercéder en leur faveur. » Romains 8:34 « Qui les condamnera? Christ est mort; bien plus, il est ressuscité, il est à la droite de Dieu, et il intercède pour nous! »).

d. Son sacrifice s’est fait une fois pour toutes (en grec: ephapax) - Hébreux 7:27 « qui n'a pas besoin, comme les souverains sacrificateurs, d'offrir chaque jour des sacrifices, d'abord pour ses propres péchés, ensuite pour ceux du peuple, -car ceci, il l'a fait une fois pour toutes en s'offrant lui-même. » Hébreux 9:28 « 28de même Christ, qui s'est offert une seul fois pour porter les péchés de plusieurs, apparaîtra sans péché une seconde fois à ceux qui l'attendent pour leur salut. » Hébreux 10:10, 12 « 10C'est en vertu de cette volonté que nous sommes sanctifiés, par l'offrande du corps de Jésus Christ, une fois pour toutes… 12lui, après avoir offert un seul sacrifice pour les péchés, s'est assis pour toujours à la droite de Dieu, »

Faites une liste des différents aspects de son ministère sacerdotal : _____________________

______________________________________________________________________________

______________________________________________________________________________

C. Son accomplissement des prophéties

1. Il est devenu prêtre selon l’ordre de Melchisédech (Hébreux 5:6 « Comme il dit encore ailleurs: Tu es sacrificateur pour toujours, Selon l'ordre de Melchisédek. » Hébreux 6:20 « là où Jésus est entré pour nous comme précurseur, ayant été fait souverain sacrificateur pour toujours, selon l'ordre de Melchisédek. » Hébreux 7:17 « car ce témoignage lui est rendu: Tu es sacrificateur pour toujours Selon l'ordre de Melchisédek. » Hébreux 10:9 « il dit ensuite: Voici, je viens Pour faire ta volonté. Il abolit ainsi la première chose pour établir la seconde. »)

2. Il est aussi roi (Jean 19:21-22 « 21Les principaux sacrificateurs des Juifs dirent à Pilate: N'écris pas: Roi des Juifs. Mais écris qu'il a dit: Je suis roi des Juifs. 22Pilate répondit: Ce que j'ai écrit, je l'ai écrit. » Apocalypse 11:15 « Le septième ange sonna de la trompette. Et il y eut dans le ciel de fortes voix qui disaient: Le royaume du monde est remis à notre Seigneur et à son Christ; et il régnera aux siècles des siècles. »), et ainsi, le prêtre-roi.

Comment Jésus est-il l’accomplissement des prophéties ? ____________________________$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('d87e4381-60e0-52d6-b427-10833777f8b2:12', 'd87e4381-60e0-52d6-b427-10833777f8b2', 12, $bl$CHRIST LE ROI$bl$, $bl$I. Il EST LE ROI DE L’UNIVERS

A. En tant que Dieu il est toujours roi. - Psaumes 103:19 « L'Éternel a établi son trône dans les cieux, Et son règne domine sur toutes choses. »

Pendant combien de temps Jésus sera roi ? _________________________________________

B. En tant que Dieu-homme

1. Il a reçu la royauté comme la récompense pour son travail, qui avait été promise (Psaumes 2:8-9 « 8Demande-moi et je te donnerai les nations pour héritage, Les extrémités de la terre pour possession; 9Tu les briseras avec une verge de fer, Tu les briseras comme le vase d'un potier. » Matthieu 28:18 « Jésus, s'étant approché, leur parla ainsi: Tout pouvoir m'a été donné dans le ciel et sur la terre. » Actes 2:33-35 « 33Élevé par la droite de Dieu, il a reçu du Père le Saint Esprit qui avait été promis, et il l'a répandu, comme vous le voyez et l'entendez. 34Car David n'est point monté au ciel, mais il dit lui-même: Le Seigneur a dit à mon Seigneur: Assieds-toi à ma droite, 35Jusqu'à ce que je fasse de tes ennemis ton marchepied. » Philippiens 2:9-11 « C'est pourquoi aussi Dieu l'a souverainement élevé, et lui a donné le nom qui est au-dessus de tout nom, 10afin qu'au nom de Jésus tout genou fléchisse dans les cieux, sur la terre et sous la terre, 11et que toute langue confesse que Jésus Christ est Seigneur, à la gloire de Dieu le Père. »)

Pourquoi Jésus a-t-il reçu cette position ? __________________________________________

2. En dépit du fait que sa victoire finale est sûre, en réalité il lutte pour établir son royaume (Psaumes 110:1 « De David. Psaume. Parole de l'Éternel à mon Seigneur: Assieds-toi à ma droite, Jusqu'à ce que je fasse de tes ennemis ton marchepied. »).

a. La situation actuelle du monde y donne un appui. On ne voit pas encore toutes choses soumises à lui.

b. Un processus est enseigné explicitement dans I Corinthiens 15:24-28 « 24Ensuite viendra la fin, quand il remettra le royaume à celui qui est Dieu et Père, après avoir détruit toute domination, toute autorité et toute puissance. 25Car il faut qu'il règne jusqu'à ce qu'il ait mis tous les ennemis sous ses pieds. 26Le dernier ennemi qui sera détruit, c'est la mort. 27Dieu, en effet, a tout mis sous ses pieds. Mais lorsqu'il dit que tout lui a été soumis, il est évident que celui qui lui a soumis toutes choses est excepté. 28Et lorsque toutes choses lui auront été soumises, alors le Fils lui-même sera soumis à celui qui lui a soumis toutes choses, afin que Dieu soit tout en tous. » et Hébreux 2:8-9 « 8Tu as mis toutes choses sous ses pieds. En effet, en lui soumettant toutes choses, Dieu n'a rien laissé qui ne lui fût soumis. Cependant, nous ne voyons pas encore maintenant que toutes choses lui soient soumises. 9Mais celui qui a été abaissé pour un peu de temps au-dessous des anges, Jésus, nous le voyons couronné de gloire et d'honneur à cause de la mort qu'il a soufferte, afin que, par la grâce de Dieu, il souffrît la mort pour tous. »

Expliquez le problème qui existe jusqu'à nos jours ? _________________________________

3. On voit la révélation de cette victoire dans Apocalypse 11:15 « Le septième ange sonna de la trompette. Et il y eut dans le ciel de fortes voix qui disaient: Le royaume du monde est remis à notre Seigneur et à son Christ; et il régnera aux siècles des siècles. » et son accomplissement dans Apocalypse 19:19-21 « 19Et je vis la bête, et les rois de la terre, et leurs armées rassemblés pour faire la guerre à celui qui était assis sur le cheval et à son armée. 20Et la bête fut prise, et avec elle le faux prophète, qui avait fait devant elle les prodiges par lesquels il avait séduit ceux qui avaient pris la marque de la bête et adoré son image. Ils furent tous les deux jetés vivants dans l'étang ardent de feu et de soufre. 21Et les autres furent tués par l'épée qui sortait de la bouche de celui qui était assis sur le cheval; et tous les oiseaux se rassasièrent de leur chair. » Le règne millénaire ; (Apocalypse 20:4 « Et je vis des trônes; et à ceux qui s'y assirent fut donné le pouvoir de juger. Et je vis les âmes de ceux qui avaient été décapités à cause du témoignage de Jésus et à cause de la parole de Dieu, et de ceux qui n'avaient pas adoré la bête ni son image, et qui n'avaient pas reçu la marque sur leur front et sur leur main. Ils revinrent à la vie, et ils régnèrent avec Christ pendant mille ans. ») sera la preuve visible que Christ est roi. Ce sera aussi un avantgoût de la béatitude éternelle, où Dieu régnera éternellement.

Quel sera le signe de l’accomplissement de ces prophéties ? ___________________________

II. L’AUTRE ROYAUME EN DISPUTE

A. Les théologiens des alliances disent que ce royaume est le royaume spirituel du Christ :

1. Verset clé - Colossiens 1:13 « qui nous a délivrés de la puissance des ténèbres et nous a transportés dans le royaume du Fils de son amour, »

2. Parce qu’ils croient que le royaume de Dieu, l’Eglise, et la nation d’Israël se réfèrent tous à la même chose, savoir le peuple de Dieu (ou bien, les élus), ils enseignent que cette royauté du Christ a commencé immédiatement après la chute de l’homme, au même temps que son œuvre de grâce (Genèse 3:15 « Je mettrai inimitié entre toi et la femme, entre ta postérité et sa postérité: celle-ci t'écrasera la tête, et tu lui blesseras le talon. » Genèse 4:4, 26b « et Abel, de son côté, en fit une des premiers-nés de son troupeau et de leur graisse. L'Éternel porta un regard favorable sur Abel et sur son offrande…C'est alors que l'on commença à invoquer le nom de l'Éternel. »)

a. Christ est le roi d’Israël (Michée 5:1 « Et toi, Bethléhem Éphrata, Petite entre les milliers de Juda, De toi sortira pour moi Celui qui dominera sur Israël, Et dont l'origine remonte aux temps anciens, Aux jours de l'éternité. ») et le roi des Juifs (Matthieu 2:2 « Où est le roi des Juifs qui vient de naître? car nous avons vu son étoile en Orient, et nous sommes venus pour l'adorer. » Jean 19:19-21 « 19Pilate fit une inscription, qu'il plaça sur la croix, et qui était ainsi conçue: Jésus de Nazareth, roi des Juifs. 20Beaucoup de Juifs lurent cette inscription, parce que le lieu où Jésus fut crucifié était près de la ville: elle était en hébreu, en grec et en latin. 21Les principaux sacrificateurs des Juifs dirent à Pilate: N'écris pas: Roi des Juifs. Mais écris qu'il a dit: Je suis roi des Juifs).

b. Christ est le chef suprême (Ephésiens 1:22 « Il a tout mis sous ses pieds, et il l'a donné pour chef suprême à l'Église, » Ephésiens 5:23 « car le mari est le chef de la femme, comme Christ est le chef de l'Église, qui est son corps, et dont il est le Sauveur. » Colossiens 2:19 « sans s'attacher au chef, dont tout le corps, assisté et solidement assemblé par des jointures et des liens, tire l'accroissement que Dieu donne. ») ou la tête (Colossiens l:18a « Il est la tête du corps de l'Église; ») de l’Eglise.

l) D’après Berkhof, ces termes « chef » et « tête » veulent dire « roi, » parce qu’ils ont tous deux la signification de « celui qui a l’autorité sur un autre » - cf. 1 Corinthiens 11:3 « Je veux cependant que vous sachiez que Christ est le chef de tout homme, que l'homme est le chef de la femme, et que Dieu est le chef de Christ. » (tête) et Ephésiens 5:23 « car le mari est le chef de la femme, comme Christ est le chef de l'Église, qui est son corps, et dont il est le Sauveur. » (chef).

2) La réponse dispensationnalistes : le Nouveau Testament n’appelle jamais « Christ roi de l’Eglise. »

3. C’est un royaume spirituel :

a. Personne n’y appartient par nature ; il faut être converti pour y appartenir (Matthieu 4:17 « Dès ce moment Jésus commença à prêcher, et à dire: Repentezvous, car le royaume des cieux est proche. » Colossiens 1:13 « qui nous a délivrés de la puissance des ténèbres et nous a transportés dans le royaume du Fils de son amour, »)

Comment quelqu’un appartient au royaume de Dieu ? _______________________________

b. La théocratie de l’Ancien Testament n’était qu’un type de ce royaume du Christ. Elle ne sera pas rétablie, parce que tous les types ont été abolis quand la réalité est venue.

c. Ce royaume est « le royaume des cieux » dont parlent les quatre Evangiles.

d. Sa nature spirituelle se voit dans :

l) Les versets qui contrecarrent l’idée d’un royaume physique que les Juifs attendaient (Matthieu 21:43 « Lorsque l'esprit impur est sorti d'un homme, il va par des lieux arides, cherchant du repos, et il n'en trouve point. » Jean 18:36 « Mon royaume n'est pas de ce monde, répondit Jésus. Si mon royaume était de ce monde, mes serviteurs auraient combattu pour moi afin que je ne fusse pas livré aux Juifs; mais maintenant mon royaume n'est point d'icibas. »)

2) Les versets qui parlent explicitement d’un royaume spirituel (Luc 17:21 « On ne dira point: Il est ici, ou: Il est là. Car voici, le royaume de Dieu est au milieu de vous. » Romains 14:17 « Car le royaume de Dieu, ce n'est pas le manger et le boire, mais la justice, la paix et la joie, par le Saint Esprit. »).

3) L’explication de la nature du royaume dans les paraboles du royaume (Matthieu 13 et ses parallèles).

4) Les déclarations que le royaume est une réalité actuelle, et non (seulement) un espoir futur (Matthieu 3:2 « Il disait: Repentez-vous, car le royaume des cieux est proche. » Matthieu 12:28 « Mais, si c'est par l'Esprit de Dieu que je chasse les démons, le royaume de Dieu est donc venu vers vous. »).

Où et quand se trouve le royaume de Dieu ? ________________________________________

B. Les dispensationnalistes disent que c’est la royauté terrestre du fils de David

1. Verset clé - 2 Samuel 7:16 « Ta maison et ton règne seront pour toujours assurés, ton trône sera pour toujours affermi. »

2. Parce qu’ils ne confondent pas Israël et l’Eglise, ils croient qu’il y aura un avenir pour la nation d’Israël, afin que Dieu puisse accomplir toutes les promesses qu’il lui a faites. Ainsi, ils enseignent que le royaume du Christ commencera à son retour, où il rétablira le royaume d’Israël (Matthieu 19:28 « Jésus leur répondit: Je vous le dis en vérité, quand le Fils de l'homme, au renouvellement de toutes choses, sera assis sur le trône de sa gloire, vous qui m'avez suivi, vous serez de même assis sur douze trônes, et vous jugerez les douze tribus d'Israël. » Apoc.20:4 « Et je vis des trônes; et à ceux qui s'y assirent fut donné le pouvoir de juger. Et je vis les âmes de ceux qui avaient été décapités à cause du témoignage de Jésus et à cause de la parole de Dieu, et de ceux qui n'avaient pas adoré la bête ni son image, et qui n'avaient pas reçu la marque sur leur front et sur leur main. Ils revinrent à la vie, et ils régnèrent avec Christ pendant mille ans. »).

Qui sera le juge dans ce royaume ? _______________________________________________

a. L’argument le plus fort, c’est la nature inconditionnelle de l’alliance que Dieu a faite avec Abraham (Genèse 12:1-3 « 1L'Éternel dit à Abram: Va-t-en de ton pays, de ta patrie, et de la maison de ton père, dans le pays que je te montrerai. 2Je ferai de toi une grande nation, et je te bénirai; je rendrai ton nom grand, et tu seras une source de bénédiction. 3Je bénirai ceux qui te béniront, et je maudirai ceux qui te maudiront; et toutes les familles de la terre seront bénies en toi. » Genèse 15:13-21 « 13Et l'Éternel dit à Abram: Sache que tes descendants seront étrangers dans un pays qui ne sera point à eux; ils y seront asservis, et on les opprimera pendant quatre cents ans. 14Mais je jugerai la nation à laquelle ils seront asservis, et ils sortiront ensuite avec de grandes richesses. 15Toi, tu iras en paix vers tes pères, tu seras enterré après une heureuse vieillesse. 16A la quatrième génération, ils reviendront ici; car l'iniquité des Amoréens n'est pas encore à son comble. 17Quand le soleil fut couché, il y eut une obscurité profonde; et voici, ce fut une fournaise fumante, et des flammes passèrent entre les animaux partagés. 18En ce jour-là, l'Éternel fit alliance avec Abram, et dit: Je donne ce pays à ta postérité, depuis le fleuve d'Égypte jusqu'au grand fleuve, au fleuve d'Euphrate, 19le pays des Kéniens, des Keniziens, des Kadmoniens, 20des Héthiens, des Phéréziens, des Rephaïm, 21des Amoréens, des Cananéens, des Guirgasiens et des Jébusiens » Genèse 17:7-8 « 7J'établirai mon alliance entre moi et toi, et tes descendants après toi, selon leurs générations: ce sera une alliance perpétuelle, en vertu de laquelle je serai ton Dieu et celui de ta postérité après toi. 8Je te donnerai, et à tes descendants après toi, le pays que tu habites comme étranger, tout le pays de Canaan, en possession perpétuelle, et je serai leur Dieu. ») dont une partie, la promesse d’un royaume éternelle, est reprise dans 2 Samuel 7:12-16 « 12Quand tes jours seront accomplis et que tu seras couché avec tes pères, j'élèverai ta postérité après toi, celui qui sera sorti de tes entrailles, et j'affermirai son règne. 13Ce sera lui qui bâtira une maison à mon nom, et j'affermirai pour toujours le trône de son royaume. 14Je serai pour lui un père, et il sera pour moi un fils. S'il fait le mal, je le châtierai avec la verge des hommes et avec les coups des enfants des hommes; 15mais ma grâce ne se retirera point de lui, comme je l'ai retirée de Saül, que j'ai rejeté devant toi. 16Ta maison et ton règne seront pour toujours assurés, ton trône sera pour toujours affermi. »

b. Bien que le royaume soit interrompu et en 586 av. J.C. et en 70 ap. J.C., les dons gratuits et l’appel de Dieu sont irrévocables (Romains 11:29 « Car Dieu ne se repent pas de ses dons et de son appel. »).

c. Il reste encore plusieurs prophéties à être accomplies :

d. La réponse des théologiens concernant les alliances :

l) L’alliance avec Abraham était conditionnelle comme toutes les autres alliances, et en l’enfreignant Israël a raté les bénédictions promises.

2) Les promesses du royaume dans l’Ancien Testament sont accomplies ou bien dans l’Eglise (l’interprétation figurative), ou bien dans l’état éternel (l’interprétation symbolique).

_____ Vrai/Faux – Dieu ne se repent pas de ses dons et de son appel.

3. C’est un rétablissement futur et littéral du royaume d’Israël :

a. Sa nature littérale :

1) Des grandes prophéties de l’Ancien Testament - Esaïe 11-12, 25-27, 35, 60- 62; Ezéchiel 36-37, 40-48; Sophonie 3:9-20; Zacharie 12-14; et plusieurs passages plus courts.

2) Des prophéties dans le Nouveau Testament - Luc 22:29-30; Apocalypse 20:4.

b. Sa Nature future - Matthieu 19:28, 25:1; Luc 1:33; Apocalypse 11:15.

c. Sa nature juive - Esaïe 9:5-6; Jérémie 23:5-6; Michée 5:1 et tous les passages dans le Nouveau Testament qui parlent du « roi des juifs. »

## Les grandes prophéties de l’Ancien Testament indique quelle qualité de royaume ? ______

______________________________________________________________________________

C. La conclusion

1. C’est évident, d’après l’enseignement de la Bible que le royaume de Dieu a un aspect présent et un aspect futur ; un aspect matériel et un aspect spirituel.

2. C’est aussi évident que les théologiens n’ont pas bien expliqué la nature de ce royaume.

a. Les théologiens des alliances ; en insistant sur la vérité d’un royaume présent et spirituel, ne se sont pas rendus compte de ses aspects futurs et littéraux. Ils ont minimisé la fidélité de Dieu à ses promesses, et ils ont sacrifié l’interprétation normale des livres prophétiques de l’Ancien Testament.

b. Par contre, les dispensationnalistes ont fait une erreur diamétralement opposée à celle des théologiens des alliances. En insistant tant sur la vérité d’un royaume littéral et futur, et une interprétation littérale de toute la Bible, ils ont minimisé la nature présente et spirituelle du royaume.

c. Réflexion : Quels sont les effets pratiques de chacune de ces erreurs ?

Quels sont les erreurs des deux camps de théologiens ? _______________________________

______________________________________________________________________________$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('d87e4381-60e0-52d6-b427-10833777f8b2:13', 'd87e4381-60e0-52d6-b427-10833777f8b2', 13, $bl$LA MORT DE CHRIST – SA NECESSITE$bl$, $bl$I. LA NECESSITE DE LA MORT DE CHRIST EN CE QUI CONCERNE LA NATURE DE DIEU

A. La question que l’on pourrait poser : Dieu aurait-il pu sauver les hommes par un autre moyen que la croix du Calvaire ? Trois réponses sont possibles :

1. Oui, il aurait pu sauver tout le monde par décret souverain, sans même demander la satisfaction des exigences de sa justice.

2. Non, seulement parce que dans sa pensée éternelle, il avait décidé de se servir de ce moyen, et d’aucun autre. En d’autres mots, il aurait pu choisir une autre façon, mais, il ne l’a pas fait.

3. Non, il a dû se servir de la croix pour sauver les hommes. C’était la seule façon possible.

B. La meilleure réponse semble être cette dernière :

1. En disant que Dieu a dû se servir de la croix, on ne veut pas laisser comprendre que Dieu était contraint par quelque considération en dehors de lui-même.

2. Plutôt, Romains 3:26 indique que la croix était la seule façon par laquelle Dieu pouvait « être juste, » c’est-à-dire, satisfaire les exigences de sa propre justice, tout en justifiant celui qui a la foi en Jésus, c’est-à-dire en prouvant son amour envers nous.

3. S’il y a une contrainte l’égard de l’action de Dieu, elle vient de sa propre nature immuable, et non de quelque circonstance extérieure. 2 Timothée 2:13, « il ne peut se renier lui-même. »

Quel est le seul moyen du salut ? _________________________________________________

II. LA NECESSITE DE LA MORT DE CHRIST PAR RAPPORT AU PLAN DE DIEU

A. Matthieu 16:21 « Dès lors Jésus commença à faire connaître à ses disciples qu'il fallait qu'il allât à Jérusalem, qu'il souffrît beaucoup de la part des anciens, des principaux sacrificateurs et des scribes, qu'il fût mis à mort, et qu'il ressuscitât le troisième jour. » et ses parallèles (Marc 8:31 et Luc 9:22) déclarent que Jésus disait qu’il fallait qu’il meure. En quoi consiste cette nécessite ?

1. Afin de réaliser le plan éternel du Dieu trinitaire :

a. Jean 12:22, où Jésus dit, « c’est pour cela que je suis venu jusqu’à cette heure. »

b. 1 Pierre 1:19-20 « 19mais par le sang précieux de Christ, comme d'un agneau sans défaut et sans tache, 20prédestiné avant la fondation du monde, et manifesté à la fin des temps, à cause de vous, » et Apocalypse 13:8 « Et tous les habitants de la terre l'adoreront, ceux dont le nom n'a pas été écrit dès la fondation du monde dans le livre de vie de l'agneau qui a été immolé. » parlent du Christ prédestiné et immolé avant ou dès la fondation du monde.

Pourquoi Jésus est-il venu dans le monde ? ________________________________________

2. Afin d’obéir à la volonté de son Père :

a. Il n’était pas possible d’éloigner du Christ la coupe amère de la mort (Matthieu 26:39 « Puis, ayant fait quelques pas en avant, il se jeta sur sa face, et pria ainsi: Mon Père, s'il est possible, que cette coupe s'éloigne de moi! Toutefois, non pas ce que je veux, mais ce que tu veux. »)

b. La raison pour laquelle Jésus est venu, selon Hébreux 10:7. 9a « Alors j'ai dit: Voici, je viens (Dans le rouleau du livre il est question de moi) Pour faire, ô Dieu, ta volonté…il dit ensuite: Voici, je viens Pour faire ta volonté. » était de faire la volonté du Père, qui était :

1) De supprimer l’ancienne alliance afin d’établir la seconde (v. 9b « Il abolit ainsi la première chose pour établir la seconde. »)

2) De nous sanctifier par son sacrifice (v. 10 « C'est en vertu de cette volonté que nous sommes sanctifiés, par l'offrande du corps de Jésus Christ, une fois pour toutes. ») Quelle était la volonté de Dieu a l’égard de Son Fils ? ________________________________

3. Afin d’accomplir les prophéties de l’Ancien Testament :

a. Matthieu 26:54 « Comment donc s'accompliraient les Écritures, d'après lesquelles il doit en être ainsi? »

b. Luc 24:26, 44-47 « Ne fallait-il pas que le Christ souffrît ces choses, et qu'il entrât dans sa gloire?...44Puis il leur dit: C'est là ce que je vous disais lorsque j'étais encore avec vous, qu'il fallait que s'accomplît tout ce qui est écrit de moi dans la loi de Moïse, dans les prophètes, et dans les psaumes. 45Alors il leur ouvrit l'esprit, afin qu'ils comprissent les Écritures. 46Et il leur dit: Ainsi il est écrit que le Christ souffrirait, et qu'il ressusciterait des morts le troisième jour, 47et que la repentance et le pardon des péchés seraient prêchés en son nom à toutes les nations, à commencer par Jérusalem. » Les versets 44-45 utilisent des termes qui englobent tout l’Ancien Testament, à savoir « la loi de Moïse, les prophètes et les psaumes, » et « les Ecritures (pluriel). » Selon Christ, le résumé des prophéties de l’Ancien Testament consiste en trois choses :

1. Le Christ souffrirait.

2. Il ressusciterait des morts le troisième jour.

3. L’évangile serait prêché partout en son nom.

4. Afin de devenir le sauveur des hommes - Jean 3:14-15 « 14Et comme Moïse éleva le serpent dans le désert, il faut de même que le Fils de l'homme soit élevé, 15afin que quiconque croit en lui ait la vie éternelle. » Une illustration en est donnée dans Jean 12:24 « En vérité, en vérité, je vous le dis, si le grain de blé qui est tombé en terre ne meurt, il reste seul; mais, s'il meurt, il porte beaucoup de fruit. »

Quel est le résumé des prophéties de l’Ancien Testament ? ___________________________

_____________________________________________________________________________

B. On constate que toutes ces raisons se rapportent au plan éternel de Dieu pour la rédemption de l’homme déchu.

## Dieu aurait-il pu sauver l’homme par un autre moyen que la croix du calvaire? Expliquez

______________________________________________________________________________

______________________________________________________________________________

______________________________________________________________________________$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('d87e4381-60e0-52d6-b427-10833777f8b2:14', 'd87e4381-60e0-52d6-b427-10833777f8b2', 14, $bl$LA MORT DE CHRIST - VUES ERRONEES$bl$, $bl$I. LA THEORIE D’UNE RANÇON A SATAN

A. La conception des Pères de l’église concernant l’expiation du Christ

1. Une rançon payée à Satan, qui avait le pouvoir sur les hommes à cause de leurs péchés.

2. Un sacrifice parfait pour le péché.

B. « Cette théorie a été très tenace ; son écho se faisait entendre encore aux jours d’Anselme (1033-1109). Mais, elle était si incongrue qu’elle a disparu graduellement, faute d’un manque d’appui rationnel. » - Berkhof

II. LA THEORIE DU GOUVERNEMENT DE DIEU

A. Dieu, qui a donné la loi et qui peut l’abolir s’il le veut, a remis la pénalité de la loi, sans satisfaction.

B. Christ est mort pour montrer au monde que le péché mérite d’être puni, et pour ainsi soutenir le gouvernement moral de l’univers par Dieu.

C. Il a plu à Dieu d’accepter la mort du Christ comme le moyen du salut de l’homme.

D. Objections

1. Comment soutenir le gouvernement moral de l’univers si l’on n’exécute pas la pénalité menacée ?

2. Comment soutenir le gouvernement moral de l’univers en punissant l’innocent pour le coupable, si cette punition n’accomplit pas de satisfaction ?

III. LA THEORIE COMMERCIALE (Anselme)

A. La gloire de Dieu a été outragée par le péché de l’homme.

B. Christ était sans péché, et ainsi, il n’était pas nécessaire qu’il meure.

C. Sa mort volontaire pour l’homme a apporté une gloire infinie à Dieu. Parce qu’il a rétabli la gloire de Dieu aux yeux de toutes les créatures de Dieu, Christ méritait une récompense.

D. Etant parfait, Christ n’avait besoin de rien. Ainsi, la récompense a été donnée aux hommes. Il a plu à Dieu d’accepter sa mort comme le moyen du salut des hommes, et de lui permettre de l’appliquer aux hommes.

E. Objections

1. D’après cette théorie, la mort du Christ a été basée sur la gloire de Dieu, au lieu de la justice de Dieu, ce qui est l’idée biblique (Romains 3:25-26 « C'est lui que Dieu a destiné, par son sang, à être, pour ceux qui croiraient victime propitiatoire, afin de montrer sa justice, parce qu'il avait laissé impunis les péchés commis auparavant, au temps de sa patience, afin, dis-je, de montrer sa justice dans le temps présent, de manière à être juste tout en justifiant celui qui a la foi en Jésus. »)

2. Le lien établi entre la mort du Christ et le salut des hommes n’est qu’externe. Cette théorie ne fait aucune place pour la foi ou pour l’union avec Christ.

3. Somme toute, elle n’est que la doctrine Catholique de la pénitence appliquée l’expiation du Christ.

IV. LA THEORIE DE L’EXEMPLE (libérale)

A. La justice qui doit punir le péché n’est pas un attribut de Dieu. C’est l’idée moderne des libéraux, qui nient la colère de Dieu.

B. L’homme est sauvé en suivant l’exemple du Christ, qui a démontré la vraie obéissance à Dieu et dans la vie, et dans la mort.

C. Objections

1. Cette théorie enseigne que l’homme peut se sauver.

2. Il n’y a pas de lien entre la mort du Christ et le salut des pécheurs. Réponse : Christ, en récompense pour ce qu’il a fait, a le droit d’accorder le salut à celui qui le suit.

3. Elle parle surtout de la vie du Christ, sans tenir compte de l’importance de sa mort.

4. Christ doit être notre rédempteur avant qu’il puisse être notre exemple (1 Pierre 2:21- 25 « 21Et c'est à cela que vous avez été appelés, parce que Christ aussi a souffert pour vous, vous laissant un exemple, afin que vous suiviez ses traces, 22Lui qui n'a point commis de péché, Et dans la bouche duquel il ne s'est point trouvé de fraude; 23lui qui, injurié, ne rendait point d'injures, maltraité, ne faisait point de menaces, mais s'en remettait à celui qui juge justement; 24lui qui a porté lui-même nos péchés en son corps sur le bois, afin que morts aux péchés nous vivions pour la justice; lui par les meurtrissures duquel vous avez été guéris. 25Car vous étiez comme des brebis errantes. Mais maintenant vous êtes retournés vers le pasteur et le gardien de vos âmes »).

V. LA THEORIE DE L’INFLUENCE MORALE (Abelard)

A. La mort du Christ n’est pas une satisfaction de la justice de Dieu. C’est plutôt la manifestation suprême de l’amour de Dieu, qui souffre avec ses créatures, et qui prend leurs problèmes.

B. Cette manifestation nous assure que Dieu nous aime, et qu’il ne nous rejettera pas si nous venons à lui avec un cœur attristé à cause de péché.

C. Objections

1. Quelle manifestation cruelle de l’amour, si la mort n’était pas nécessaire! Réponse: Elle était nécessaire pour montrer définitivement l’amour de Dieu.

2. Sa mort est accentuée; sa vie parfaite est ignorée.

3. Selon cette théorie, l’effet de l’expiation n’est que sur l’homme. La mort du Christ n’a pas affecté Dieu.

VI. LA THEORIE MYSTIQUE (Schleiermacher)

A. Dans la théorie de l’influence morale, l’expiation a un effet éthique sur l’homme.

B. Dans la théorie mystique, il s’agit aussi d’un effet sur l’homme, mais c’est « un changement plus profond dans la vie inconsciente, qui se produit d’une manière mystérieuse. » - Berkhof

C. Jésus s’est incarné afin d’élever l’humain au niveau divin. Christ a pris la nature humaine pécheresse, l’a surmontée graduellement pendant sa vie, et enfin par l’acte de sa mort l’a détruite. Ainsi, il a réuni la nature humaine avec Dieu. « Il est entré dans la vie de l’humanité comme un levain transformant ; et la transformation elle-même est sa rédemption - Berkhof. Il nous l’applique mystiquement.

D. Objections

1. Elle ignore la culpabilité. En effet, elle enseigne la sanctification sans la justification.

2. Elle n’a aucun appui biblique.

3. L’effet de l’œuvre du Christ est seulement sur les hommes.

4. Elle semble conduire à l’universalisme.

## Quel serait le sort de l’humanité si les vues erronées de la mort du Christ étaient les seules

connues à travers les âges ? ______________________________________________________$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('d87e4381-60e0-52d6-b427-10833777f8b2:15', 'd87e4381-60e0-52d6-b427-10833777f8b2', 15, $bl$LA MORT DE CHRIST - SACRIFICE$bl$, $bl$I. INTRODUCTION - LA DOCTRINE DU SACRIFICE

A. La justice de Dieu exige que le péché soit puni de mort (Genèse 2:17 « mais tu ne mangeras pas de l'arbre de la connaissance du bien et du mal, car le jour où tu en mangeras, tu mourras. » Ezékiel 18:4 « Voici, toutes les âmes sont à moi; l'âme du fils comme l'âme du père, l'une et l'autre sont à moi; l'âme qui pèche, c'est celle qui mourra. » Romains 6:23 « Car le salaire du péché, c'est la mort; mais le don gratuit de Dieu, c'est la vie éternelle en Jésus Christ notre Seigneur. »)

B. La culpabilité de l’homme consiste dans le fait que sa vie est perdue. Il la doit aux exigences de la justice de Dieu.

C. Le sacrifice Ŕ Lévitique 17:11 « Car l'âme de la chair est dans le sang. Je vous l'ai donné sur l'autel, afin qu'il servît d'expiation pour vos âmes, car c'est par l'âme que le sang fait l'expiation. »

1. « La vie de la chair est dans le sang » (v. 11a) C’est pourquoi les sacrifices devaient être sanglants (Hébreux 9:22 « Et presque tout, d'après la loi, est purifié avec du sang, et sans effusion de sang il n'y a pas de pardon. »)

2. « Je vous l’ai donné sur l’autel, afin qu’il serve d’expiation pour vos âmes » (v. 11b)

a. La grâce de Dieu Ŕ Dans sa souveraineté, sans aucune contrainte externe, Dieu a établi un tel système pour effectuer l’expiation.

b. La substitution - le sang sert d’expiation. La vie de la victime sacrificatoire est substituée pour la vie forfait de l’homme coupable, la vie qu’il doit aux exigences de la justice de Dieu (Ezékiel 18:4 « Voici, toutes les âmes sont à moi; l'âme du fils comme l'âme du père, l'une et l'autre sont à moi; l'âme qui pèche, c'est celle qui mourra »).

3. « …car c’est par la vie que le sang fait l’expiation » (v. 11 c)

a. Le principe dans les cas de punition est « vie pour vie » (Genèse 9:6; Exode 21:23; Lévitique 24:19). On ne peut pas substituer la repentance, l’argent, la servitude, les bonnes œuvres, la punition corporelle etc.

b. Le sang est un substitut valable pour la vie forfait de l’homme, parce qu’il représente la vie du sacrifice.

Quelle est la seule conséquence pour le péché ? _____________________________________

Quel est le seul substitue pour le péché ? ___________________________________________

II. CHRIST, LE DERNIER SACRIFICE

A. Les sacrifices de l’Ancien Testament n’étaient que des préfigurations

1. Tout le système Lévitique, qui a duré pendant quelque 15 siècles, enseignait :

a. La nécessité du sacrifice pour l’expiation des péchés (Lévitique 4:27-28 « 27Si c'est quelqu'un du peuple qui a péché involontairement, en faisant contre l'un des commandements de l'Éternel des choses qui ne doivent point se faire et en se rendant ainsi coupable, 28et qu'il vienne à découvrir le péché qu'il a commis, il offrira en sacrifice une chèvre, une femelle sans défaut, pour le péché qu'il a commis. »)

b. La provision d’un substitut

1) Avec lequel l’homme coupable pouvait s’identifier (Lévitique l:4a « Il posera sa main sur la tête de l'holocauste, qui sera agréé de l'Éternel, »).

2) Dont la vie serait ensuite offerte à l’Eternel à la place de celle du pécheur, pour faire l’expiation (Lévitique 1:4b « pour lui servir d'expiation. »)

2. Mais, selon Hébreux 10:4, « il est impossible que le sang des taureaux et des boucs ôte les péchés. »

a. Le mot hébreu qui traduit « expier » est kipper, qui veut dire littéralement « couvrir. » Les péchés dans l’Ancien Testament étaient couverts (afin que Dieu ne les voie plus), mais ils n’étaient pas ôter ou effacés.

b. C’est pourquoi les sacrifices devaient être offerts continuellement - afin de couvrir les péchés commis depuis le dernier sacrifice qu’on avait offert. Voir Hébreux 10:1-3 « En effet, la loi, qui possède une ombre des biens à venir, et non l'exacte représentation des choses, ne peut jamais, par les mêmes sacrifices qu'on offre perpétuellement chaque année, amener les assistants à la perfection. 2Autrement, n'aurait-on pas cessé de les offrir, parce que ceux qui rendent ce culte, étant une fois purifiés, n'auraient plus eu aucune conscience de leurs péchés? 3Mais le souvenir des péchés est renouvelé chaque année par ces sacrifices. »

Qu’est-ce que les sacrifices faisaient dans l’Ancien Testament ? _______________________

Combien de sacrifices fallait-il offrir ? ____________________________________________

3. Alors, les sacrifices de l’Ancien Testament n’étaient qu’un type de l’œuvre du Christ, « une ombre des biens à venir » (Hébreux l0:la; voir aussi 9:9-10 « 9C'est une figure pour le temps actuel, où l'on présente des offrandes et des sacrifices qui ne peuvent rendre parfait sous le rapport de la conscience celui qui rend ce culte, 10et qui, avec les aliments, les boissons et les divers ablutions, étaient des ordonnances charnelles imposées seulement jusqu'à une époque de réformation. »). Ils enseignaient les idées de sacrifice et de substitution, mais ne pouvaient amener les assistants à la perfection:

a. Parce qu’ils n’étaient pas des sacrifices parfaits et éternels.

b. Parce qu’ils n’avaient rapport qu’aux choses externes (Hébreux 9:13 « Car si le sang des taureaux et des boucs, et la cendre d'une vache, répandue sur ceux qui sont souillés, sanctifient et procurent la pureté de la chair, ») et terrestres (Hébreux 9:23a « Il était donc nécessaire, puisque les images des choses qui sont dans les cieux devaient être purifiées de cette manière, que les choses célestes elles-mêmes le fussent par des sacrifices plus excellents que ceux-là. »).

Que typifiait les sacrifices dans l’Ancien Testament ? ________________________________

B. Christ le sacrifice

1. Le fait du sacrifice du Christ est affirmé dans Ephésiens 5:2 « et marchez dans la charité, à l'exemple de Christ, qui nous a aimés, et qui s'est livré lui-même à Dieu pour nous comme une offrande et un sacrifice de bonne odeur. » et I Pierre 1:18-19 « 18sachant que ce n'est pas par des choses périssables, par de l'argent ou de l'or, que vous avez été rachetés de la vaine manière de vivre que vous avez héritée de vos pères, 19mais par le sang précieux de Christ, comme d'un agneau sans défaut et sans tache, »

2. La nature du sacrifice du Christ. Ce sacrifice était :

a. Unique (« une fois pour toutes ») - Hébreux 7:27 « qui n'a pas besoin, comme les souverains sacrificateurs, d'offrir chaque jour des sacrifices, d'abord pour ses propres péchés, ensuite pour ceux du peuple, -car ceci, il l'a fait une fois pour toutes en s'offrant lui-même. » et souvent aux chapitres 9 et 10.

b. Eternel Hébreux 9:12 « et il est entré une fois pour toutes dans le lieu très saint, non avec le sang des boucs et des veaux, mais avec son propre sang, ayant obtenu une rédemption éternelle. » Cf. Apocalypse 13:8 « Et tous les habitants de la terre l'adoreront, ceux dont le nom n'a pas été écrit dès la fondation du monde dans le livre de vie de l'agneau qui a été immolé. »

c. Parfait, ayant rapport à l’homme intérieur (Hébreux 9:14 « combien plus le sang de Christ, qui, par un esprit éternel, s'est offert lui-même sans tache à Dieu, purifiera-t-il votre conscience des œuvres mortes, afin que vous serviez le Dieu vivant!), et aux choses célestes (Hébreux 9:23b « que les choses célestes ellesmêmes le fussent par des sacrifices plus excellents que ceux-là »).

3. Expiatoire

a. Jean 1:29 Ŕ L’agneau de Dieu qui enlève le péché du monde.

b. Hébreux 9:26 « Il a paru une seule fois pour effacer le péché par son sacrifice. »

Pourquoi le sacrifice du Christ était différent ? _____________________________________

C. Christ, l’agneau de Dieu (Jean 1:29 « Le lendemain, il vit Jésus venant à lui, et il dit:

Voici l'Agneau de Dieu, qui ôte le péché du monde. »)

1. Que veut dire les mots « de Dieu » dans cette phrase Ŕ « l’agneau qui appartient à Dieu ? » ou bien « l’agneau dont Dieu pourvoit ? » « Jean a l’habitude d’employer des expressions qui admettent plus d’une seule signification, et le résultat est un tableau composé. » - Morris

2. À quel agneau Jean se réfère-t-il quand il utilise ce terme ?

a. L’agneau pascal (1 Corinthiens 5:7 « Faites disparaître le vieux levain, afin que vous soyez une pâte nouvelle, puisque vous êtes sans levain, car Christ, notre Pâque, a été immolé. »), mais Jean, dans ce passage, n’associe pas « l’agneau de Dieu » avec la Pâque juive, mais avec l’expiation du péché de tout le monde.

b. Un agneau qu’on mène à la boucherie (Esaïe 53:7c; cf. Jérémie 11:19 « J'étais comme un agneau familier qu'on mène à la boucherie, Et j'ignorais les mauvais desseins qu'ils méditaient contre moi: Détruisons l'arbre avec son fruit! Retranchons-le de la terre des vivants, Et qu'on ne se souvienne plus de son nom! »), mais ce verset parle de l’attitude du Christ en accomplissant son œuvre, et non de l’œuvre elle même.

c. L’holocauste perpétuel (Exode 29:38 « Voici ce que tu offriras sur l'autel: deux agneaux d'un an, chaque jour, à perpétuité. »), mais le but de ce sacrifice n’était pas l’expiation. Plutôt, il était la condition préalable de la rencontre avec Dieu (Exode 29:42 « Voilà l'holocauste perpétuel qui sera offert par vos descendants, à l'entrée de la tente d'assignation, devant l'Éternel: c'est là que je me rencontrerai avec vous, et que je te parlerai. »).

d. L’agneau dont Dieu « pourvoira lui-même...pour l’holocauste » (Genèse 22:8a), mais le contexte ne parle pas d’expiation.

e. L’agneau du sacrifice de culpabilité (Lévitique 14:12, 24 « Le sacrificateur prendra l'un des agneaux, et il l'offrira en sacrifice de culpabilité, avec le log d'huile; il les agitera de côté et d'autre devant l'Éternel…Le sacrificateur prendra l'agneau pour le sacrifice de culpabilité, et le log d'huile; et il les agitera de côté et d'autre devant l'Éternel. »), qui parle bien sûr de l’expiation, mais ordinairement l’offrande pour le sacrifice de culpabilité était un bélier (Lévitique 5:18 « Il présentera au sacrificateur en sacrifice de culpabilité un bélier sans défaut, pris du troupeau d'après ton estimation. Et le sacrificateur fera pour lui l'expiation de la faute qu'il a commise sans le savoir, et il lui sera pardonné. » ). La phrase « l’agneau de Dieu » n’aurait probablement pas rappelé ce passage dans Lévitique 14, le seul endroit où un agneau est l’offrande pour un sacrifice de culpabilité.

3. Chacune de ces possibilités a ses points forts, et ses propres faiblesses, Leon Morris décrit bien la profondeur de cette expression : La conclusion...est que Jean voulait exprimer par cette expression son assurance qu’en Jésus-Christ est rempli tout ce qui est préfiguré dans tous les sacrifices. Le terme parle du sacrifice, mais il n’est pas associé avec un sacrifice en particulier. Il exprime l’idée tout à fait satisfaisante que Jésus a accompli le sacrifice parfait qui a complètement ôté le péché du monde. Il est l’incarnation complète de toute la vérité que signifiait le système sacerdotal.

## Expliquez l’importance du sacrifice du calvaire en établissant la différence sacrificielle

entre l’Ancien et le Nouveau Testament : __________________________________________

______________________________________________________________________________$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('d87e4381-60e0-52d6-b427-10833777f8b2:16', 'd87e4381-60e0-52d6-b427-10833777f8b2', 16, $bl$LEÇON 6 LA MORT DE CHRIST— REDEMPTION$bl$, $bl$I. REDEMPTION DANS L’ANCIEN TESTAMENT

A. Ga’al

1. Ce verbe veut dire « racheter. » La forme participiale, go’el, veut dire « rédempteur, » mais il porte aussi le sens d’un parent qui rachète.

2. L’illustration la mieux connue est celle de Boaz, dans le livre de Ruth. Les mots « ga’al et go’el » sont employés vingt fois, et Boaz, qui était un parent de Ruth (3:2 « Et maintenant Boaz, avec les servantes duquel tu as été, n'est-il pas notre parent? Voici, il doit vanner cette nuit les orges qui sont dans l'aire. ») a fini par devenir son go’el, « son parent-rédempteur »

B. Padah

1. Ce verbe veut dire aussi « racheter. »

a. Il ne porte aucune idée d’un lien familial comme fait le mot go’el.

b. A cause du fait qu’il ne s’agit pas d’une obligation familiale, et que ce type de rédemption était tout à fait volontaire et pouvait être exercée par n’importe qui, on y voit parfois que le mot « padah » comporte un élément de la grâce.

2. Le verbe est employé à peu près 50 fois dans l’Ancien Testament:

a. Sens commercial - Exode 34:20 « Tu rachèteras avec un agneau le premier-né de l'âne; et si tu ne le rachètes pas, tu lui briseras la nuque. Tu rachèteras tout premier-né de tes fils; et l'on ne se présentera point à vide devant ma face. » Lévitique 27:27 « S'il s'agit d'un animal impur, on le rachètera au prix de ton estimation, en y ajoutant un cinquième; s'il n'est pas racheté, il sera vendu d'après ton estimation. »

b. Délivrer de la mort - l Samuel 14:45 « Le peuple dit à Saül: Quoi! Jonathan mourrait, lui qui a opéré cette grande délivrance en Israël! Loin de là! L'Éternel est vivant! il ne tombera pas à terre un cheveu de sa tête, car c'est avec Dieu qu'il a agi dans cette journée. Ainsi le peuple sauva Jonathan, et il ne mourut point. » Psaumes 49:7-10 « Ils ne peuvent se racheter l'un l'autre, Ni donner à Dieu le prix du rachat. 8Le rachat de leur âme est cher, Et n'aura jamais lieu; 9Ils ne vivront pas toujours, Ils n'éviteront pas la vue de la fosse. 10Car ils la verront: les sages meurent, L'insensé et le stupide périssent également, Et ils laissent à d'autres leurs biens. »

## Expliquez les différences entre les deux mots qu’on utilise pour « racheter » en Hébreux :

______________________________________________________________________________

______________________________________________________________________________

c. Ordinairement, Dieu est le sujet du verbe. Dieu rançonne (rachète) :

1) Son peuple (Psaumes 44:27 « Lève-toi, pour nous secourir! Délivre-nous à cause de ta bonté! » Jérémie 31:11 « Car l'Éternel rachète Jacob, Il le délivre de la main d'un plus fort que lui. »)

a) Sens général (Osée 7:13 « Malheur à eux, parce qu'ils me fuient! Ruine sur eux, parce qu'ils me sont infidèles! Je voudrais les sauver, Mais ils disent contre moi des paroles mensongères. »)

b) D’Egypte (Deutéronome 7:8 « Mais, parce que l'Éternel vous aime, parce qu'il a voulu tenir le serment qu'il avait fait à vos pères, l'Éternel vous a fait sortir par sa main puissante, vous a délivrés de la maison de servitude, de la main de Pharaon, roi d'Égypte. »)

c) D’exil (Zacharie 10:8 « Je les sifflerai et les rassemblerai, car je les rachète, Et ils multiplieront comme ils multipliaient. »)

d) De toutes ses détresses (Psaumes 25:22 « O Dieu! délivre Israël De toutes ses détresses! »)

e) De toutes ses iniquités (Psaumes 130:8 « C'est lui qui rachètera Israël De toutes ses iniquités. »)

f) De la mort (Osée 13:14 « Je les rachèterai de la puissance du séjour des morts, Je les délivrerai de la mort. O mort, où est ta peste? Séjour des morts, où est ta destruction? Mais le repentir se dérobe à mes regards! »)

De quoi Dieu délivre-t-il Israël ? __________________________________________________

2) Des individus

a) David (2 Samuel 4:9 « David répondit à Récab et à Baana, son frère, fils de Rimmon de Beéroth: L'Éternel qui m'a délivré de tout péril est vivant! » Psaumes 26:11 « Moi, je marche dans l'intégrité; Délivre-moi et aie pitié de moi! » Psaumes 31:6 « Je remets mon esprit entre tes mains; Tu me délivreras, Éternel, Dieu de vérité! »)

b) Abraham (Esaïe 29:22 « C'est pourquoi ainsi parle l'Éternel à la maison de Jacob, Lui qui a racheté Abraham: Maintenant Jacob ne rougira plus, Maintenant son visage ne pâlira plus. »)

c) Le croyant individuel (Psaumes 34:23 « L'Éternel délivre l'âme de ses serviteurs, Et tous ceux qui l'ont pour refuge échappent au châtiment. » 71:23 « En te célébrant, j'aurai la joie sur les lèvres, La joie dans mon âme que tu as délivrée; »)

3) C’est évident que ce rachat a pour but de délivrer celui qui est racheté. On peut comparer Exode 21:8 « Si elle déplaît à son maître, qui s'était proposé de la prendre pour femme, il facilitera son rachat; mais il n'aura pas le pouvoir de la vendre à des étrangers, après lui avoir été infidèle. » où la même idée se retrouve dans un contexte non-théologique.

4) Le verbe padah comporte aussi parfois l’idée de la substitution, comme dans Exode 13:12-13 « tu consacreras à l'Éternel tout premier-né, même tout premier-né des animaux que tu auras: les mâles appartiennent à l'Éternel. 13Tu rachèteras avec un agneau tout premier-né de l'âne; et, si tu ne le rachètes pas, tu lui briseras la nuque. Tu rachèteras aussi tout premier-né de l'homme parmi tes fils. »

Qui Dieu racheta ? _____________________________________________________________

C. Kopher

1. Ce mot désigne le prix payé pour effectuer la rédemption de quelqu’un ou de quelque chose (Exode 21:30-32 « 30Si on impose au maître un prix pour le rachat de sa vie, il paiera tout ce qui lui sera imposé. 31 Lorsque le bœuf frappera un fils ou une fille, cette loi recevra son application; 32 mais si le bœuf frappe un esclave, homme ou femme, on donnera trente sicles d'argent au maître de l'esclave, et le bœuf sera lapidé. » Nombre 35:31-32 « Vous n'accepterez point de rançon pour la vie d'un meurtrier qui mérite la mort, car il sera puni de mort. 32Vous n'accepterez point de rançon, qui lui permette de s'enfuir dans sa ville de refuge, et de retourner habiter dans le pays après la mort du sacrificateur. » Job 33:24 « Dieu a compassion de lui et dit à l'ange: Délivre-le, afin qu'il ne descende pas dans la fosse; J'ai trouvé une rançon! » Esaïe 43:3 « Car je suis l'Éternel, ton Dieu, Le Saint d'Israël, ton sauveur; Je donne l'Égypte pour ta rançon, L'Éthiopie et Saba à ta place. »)

2. Psaumes 49:8-9 « Ils ne peuvent se racheter l'un l'autre, Ni donner à Dieu le prix du rachat. Le rachat de leur âme est cher, Et n'aura jamais lieu; » montre que le méchant n’a pas ce qu’il faut donner à Dieu pour la rançon de sa vie.

## Réflexion : Que veulent dire Proverbes 13:8 et 21:18 « La richesse d'un homme sert de rançon pour sa vie, Mais le pauvre n'écoute pas la réprimande…Le méchant sert de rançon

pour le juste, Et le perfide pour les hommes droits. » ? ________________________________

______________________________________________________________________________

D. « Nous voyons alors...dans l’Ancien Testament, que l’idée fondamentale de la rédemption est le paiement d’un prix de rançon afin d’obtenir la libération...Les circonstances peuvent être variées, mais l’idée du paiement d’une rançon...s’y retrouve toujours. Quand Dieu est le sujet du verbe, on constate une légère différence, parce qu’il est inconcevable qu’il paie une rançon aux hommes. Dans ces passages on met l’accent sur l’idée de la délivrance plutôt que sur le moyen par lequel elle est effectuée. » - Morris

Pourquoi Dieu n’est jamais le sujet du verbe rançons ? ______________________________

II. REDEMPTION DANS LE NOUVEAU TESTAMENT - LES MOTS

A. agorazô = acheter

1. Ce mot veut dire « acheter, » plus spécifiquement « acheter dans le marché, et il porte souvent ce sens non-théologique (Matthieu 13:44 « Le royaume des cieux est encore semblable à un trésor caché dans un champ. L'homme qui l'a trouvé le cache; et, dans sa joie, il va vendre tout ce qu'il a, et achète ce champ. » Jean 4:8, 23 « Car ses disciples étaient allés à la ville pour acheter des vivres. » Autres fois dans le Nouveau Testament).

2. Le verbe est utilisé six fois pour indiquer la rédemption que Christ a faite :

a. I Corinthiens 6:20 « Car vous avez été rachetés à un grand prix. Glorifiez donc Dieu dans votre corps et dans votre esprit, qui appartiennent à Dieu. » Duquel découle la pratique : Glorifiez donc Dieu dans votre corps.

b. I Corinthiens 7:23 « Vous avez été rachetés à un grand prix; ne devenez pas esclaves des hommes. » duquel d’écoule la pratique : Ne devenez pas esclaves des hommes.

c. II Pierre 2:l « Il y a eu parmi le peuple de faux prophètes, et il y aura de même parmi vous de faux docteurs, qui introduiront des sectes pernicieuses, et qui, reniant le maître qui les a rachetés, attireront sur eux une ruine soudaine. » montre que la rédemption du Christ était universelle, incluant même ceux qui allaient le renier.

d. Apocalypse 5:9 « Et ils chantaient un cantique nouveau, en disant: Tu es digne de prendre le livre, et d'en ouvrir les sceaux; car tu as été immolé, et tu as racheté pour Dieu par ton sang des hommes de toute tribu, de toute langue, de tout peuple, et de toute nation; » montre que la rédemption était universelle. Aucun groupe n’est exclu.

e. Apocalypse 14 :3, 4 « 3Et ils chantaient un cantique nouveau devant le trône, et devant les quatre êtres vivants et les vieillards. Et personne ne pouvait apprendre le cantique, si ce n'est les cent quarante-quatre mille, qui avaient été rachetés de la terre. 4Ce sont ceux qui ne se sont pas souillés avec des femmes, car ils sont vierges; ils suivent l'agneau partout où il va. Ils ont été rachetés d'entre les hommes, comme des prémices pour Dieu et pour l'agneau; »

## Combien de fois rédemption ‘ est utilisée dans le Nouveau Testament ? _________

B. exagorazô = acheter

1. Le sens de ce mot n’est guère différent de celui du mot agorazô. Il est utilisé deux fois d’une manière non-théologique (Ephésiens 5:16 « rachetez le temps, car les jours sont mauvais. » Colossiens 4:5 « Conduisez-vous avec sagesse envers ceux du dehors, et rachetez le temps. »)

2. Le verbe est utilisé deux fois pour la rédemption que Christ a opérée. Dans chacun des deux cas, le but de la rédemption est déclaré explicitement :

a. Galate 3:13 « Christ nous a rachetés de la malédiction de la loi, étant devenu malédiction pour nous-car il est écrit: Maudit est quiconque est pendu au bois, » Le double but se trouve au verset 14 « afin que la bénédiction d'Abraham eût pour les païens son accomplissement en Jésus Christ, et que nous reçussions par la foi l'Esprit qui avait été promis. »

1) Afin que la bénédiction d’Abraham ait pour les païens son accomplissement...

2) ...Et que nous recevions par la foi l’Esprit.

b. Galate 4:5 « afin qu'il rachetât ceux qui étaient sous la loi, afin que nous reçussions l'adoption. » Le but : Afin que nous recevions l’adoption !

Selon ces passages pourquoi Christ nous a rachetés ? ________________________________

C. peripoioumai = faire subsister, préserver

1. La définition littérale de ce mot est « faire subsister, » alors, « préserver. » A la vois moyenne, il porte le sens « préserver pour soi-même, » ou bien s’acquérir.

2. Ce mot n’apparaît que deux fois dans le Nouveau Testament :

a. Dans le sens non-théologique (1 Timothée 3:13 « car ceux qui remplissent convenablement leur ministère s'acquièrent un rang honorable, et une grande assurance dans la foi en Jésus Christ. »)

b. Dans le sens théologique Ŕ Actes 20:28, «L’église de Dieu (ou, du Seigneur - des manuscrits portent les deux leçons, et la leçon originale ne peut être déterminée avec certitude), qu’il s’est acquise par son propre sang. » L’accent est mis sur le fait que « l’église, » savoir les chrétiens, appartient à Christ.

A qui le chrétien appartient ? ____________________________________________________

D. lutroo = rançonner, délivrer

1. L’idée principale que porte ce mot est celle de « rançonner » ou « délivrer. ».

a. Dans les LXX il est employé 42 fois pour traduire le mot hébreu padah

b. Son seul usage non-théologique dans le Nouveau Testament, Luc 24:21 « Nous espérions que ce serait lui qui délivrerait Israël; mais avec tout cela, voici le troisième jour que ces choses se sont passées. » en montre la même chose : Nous espérions que ce serait lui qui délivrerait Israël (à savoir, de la domination de Rome).

2. Ce mot est utilisé deux fois pour indiquer la rédemption que Christ a faite :

a. Tite 2:l4 « qui s'est donné lui-même pour nous, afin de nous racheter de toute iniquité, et de se faire un peuple qui lui appartienne, purifié par lui et zélé pour les bonnes œuvres. »

1) Dans l’acte, on voit :

a) La rançon par le paiement d’un prix : Il s’est donné lui-même.

b) La substitution : pour nous.

c) La délivrance : Afin de nous racheter.

2) Le but en est triple (cf. Ephésiens 2:8-10 « 8Car c'est par la grâce que vous êtes sauvés, par le moyen de la foi. Et cela ne vient pas de vous, c'est le don de Dieu. 9Ce n'est point par les œuvres, afin que personne ne se glorifie. 10Car nous sommes son ouvrage, ayant été créés en Jésus Christ pour de bonnes œuvres, que Dieu a préparées d'avance, afin que nous les pratiquions. »)

a) « De nous racheter de toute iniquité » - la délivrance.

b) « De se faire un peuple qui lui appartient » Ŕ l’acquisition.

c) « Purifié par lui et zélé pour les bonnes œuvres » - la sanctification.

Quel est le triple but de la rédemption ? ___________________________________________

b. I Pierre 1:18-20 « sachant que ce n'est pas par des choses périssables, par de l'argent ou de l'or, que vous avez été rachetés de la vaine manière de vivre que vous avez héritée de vos pères, 19mais par le sang précieux de Christ, comme d'un agneau sans défaut et sans tache, 20prédestiné avant la fondation du monde, et manifesté à la fin des temps, à cause de vous, »

1) Dans l’acte on voit :

a) La rançon par le paiement d’un prix : Pas par des choses périssables...mais par le sang précieux du Christ.

b) La substitution : Un agneau (cf. Jean 1:29)...prédestiné avant la fondation du monde, il fut manifesté...à cause de vous.

c) La délivrance : Racheté de la vaine manière de vivre.

2) Le but est une vie sage et sainte (vv: 15-17).

De quoi sommes nous racheté ? __________________________________________________

E. lutron = une rançon

1. Ce mot veut dire « une rançon. » L’accent est mis sur le prix payé pour effectuer la rédemption.

2. Il n’apparaît que deux fois dans le Nouveau Testament, où toutes les idées d’un prix à payer, de la délivrance, et de la substitution se voient clairement Ŕ Matthieu 20:28 « C'est ainsi que le Fils de l'homme est venu, non pour être servi, mais pour servir et donner sa vie comme la rançon de plusieurs. » et Marc 10:45 « Car le Fils de l'homme est venu, non pour être servi, mais pour servir et donner sa vie comme la rançon de plusieurs. »

Pourquoi Christ n’est-il pas venu ? _______________________________________________

F. lutrôsis = l’espérance

1. Ce mot semble être synonyme du mot « lutron. »

2. Comme lutroô dans Luc 24:21 « Nous espérions que ce serait lui qui délivrerait Israël; mais avec tout cela, voici le troisième jour que ces choses se sont passées. » ce mot est utilisé deux fois dans l’évangile selon Luc pour exprimer l’espérance des Juifs pour la libération du joug de Rome (Le. 1:68 [cf. les versets 71 et 74]; 2:38). .

3. Son seul emploi théologique se trouve dans Hébreux 9:12 « et il est entré une fois pour toutes dans le lieu très saint, non avec le sang des boucs et des veaux, mais avec son propre sang, ayant obtenu une rédemption éternelle. »

a. Le prix était « son propre sang. »

b. La substitution se voit dans le fait que Christ est représenté dans ce verset comme un sacrifice.

c. La rédemption qu’il a ainsi obtenue est « éternelle. »

Pour combien de temps notre espoir dure-t-elle ? ___________________________________

G. apolutrôsis = délivrance de

1. Ce mot est ou bien une forme fortifiée du mot lutrôsis, ou bien un mot qui souligne la séparation (apo, qui veut dire « de ») de l’état perdu impliqué par la définition « délivrance de. »

2. Il porte trois sens dans le Nouveau Testament:

a. La délivrance physique - Hébreux 11:35 « Des femmes recouvrèrent leurs morts par la résurrection; d'autres furent livrés aux tourments, et n'acceptèrent point de délivrance, afin d'obtenir une meilleure résurrection; »

b. La rédemption finale au jour où Christ revient - Luc 21:28 « Quand ces choses commenceront à arriver, redressez-vous et levez vos têtes, parce que votre délivrance approche. » Romains 8:23 « Et ce n'est pas elle seulement; mais nous aussi, qui avons les prémices de l'Esprit, nous aussi nous soupirons en nousmêmes, en attendant l'adoption, la rédemption de notre corps. » Ephésiens 1:14 « lequel est un gage de notre héritage, pour la rédemption de ceux que Dieu s'est acquis, à la louange de sa gloire. » Ephésiens 4:30 « N'attristez pas le Saint Esprit de Dieu, par lequel vous avez été scellés pour le jour de la rédemption. » Ces passages mélangent bien la vraie délivrance politique, la rédemption du corps, et la consommation de la rédemption spirituelle.

c. La rédemption effectuée par Christ sur la croix :

1) Ro. 3:24 « et ils sont gratuitement justifiés par sa grâce, par le moyen de la rédemption qui est en Jésus Christ. » cette rédemption est le moyen par lequel la grâce de Dieu nous justifie.

Quel est notre part dans la rédemption ? __________________________________________

2) 1 Co. 1:30-31 « Or, c'est par lui que vous êtes en Jésus Christ, lequel, de par Dieu, a été fait pour nous sagesse, justice et sanctification et rédemption, 31afin, comme il est écrit, Que celui qui se glorifie se glorifie dans le Seigneur. » Jésus-Christ est pour nous sagesse, justice, sanctification, et rédemption, ce qui montre que la rédemption est un seul aspect de l’expiation que Christ a faite.

3) Ephésiens 1:7 « En lui nous avons la rédemption par son sang, la rémission des péchés, selon la richesse de sa grâce, »

a) Le prix Ŕ « par son sang. »

b) La délivrance Ŕ « la rédemption...le pardon des péchés. »

4) Colossiens 1:14 « en qui nous avons la rédemption, la rémission des péchés. » exprime la même idée que celle d’Ephésiens 1:7.

5) Hébreux 9:15 « Et c'est pour cela qu'il est le médiateur d'une nouvelle alliance, afin que, la mort étant intervenue pour le rachat des transgressions commises sous la première alliance, ceux qui ont été appelés reçoivent l'héritage éternel qui leur a été promis. »

a) Le prix Ŕ « la mort...pour le rachat. »

b) La délivrance Ŕ « le rachat des transgresseurs. »

c) Le but Ŕ « afin que...ceux qui ont été appelés reçoivent l’héritage éternel. »

Expliquez les étapes de la rédemption : ____________________________________________

______________________________________________________________________________

H. antilutron = au lieu de, à la place de

1. Ce mot met en relief l’aspect substitutionnel de 1œuvre rédemptrice du Christ. Le mot anti, veut dire « au lieu de » ou « à la place de. » Il est le mot commun en grec pour exprimer la substitution.

2. I Timothée 2:6 « qui s'est donné lui-même en rançon pour tous. C'est là le témoignage rendu en son propre temps, » est le seul endroit où ce mot est employé dans le Nouveau Testament : Jésus-Christ s’est donné lui-même en rançon pour tous.

Quel est l’importance du mot antilutron ? __________________________________________

III. REDEMPTION DANS LE NOUVEAU TESTAMENT - LES IDEES

A. A partir de l’étude de ces mots, quatre aspects de la rédemption se font voir. Ils sont le prix (Kopher), l’achat (agorazô), la délivrance (padah, lutroô), et l’acquisition (peripoioumai). On peut alors donner la définition qui suit: La rédemption est le paiement d’un prix pour délivrer un objet de son esclavage, avec l’idée que l’objet racheté appartient désormais à son rédempteur.

Donnez une définition théologique pour rédemption : ________________________________

______________________________________________________________________________

B. De quoi sommes-nous rachetés ?

1. De la loi

a. Selon Lévitique 18:5 « Vous observerez mes lois et mes ordonnances: l'homme qui les mettra en pratique vivra par elles. Je suis l'Éternel. » (cité dans Galate 3:12 « Or, la loi ne procède pas de la foi; mais elle dit: Celui qui mettra ces choses en pratique vivra par elles. ») Pour vivre selon la loi il faut que l’homme mette en pratique la loi. Or, personne ne peut pratiquer parfaitement la loi de Dieu, et la loi, sainte, juste, et bonne qu’elle soit, « Ainsi, le commandement qui conduit à la vie se trouva pour moi conduire à la mort. » (Romains 7:10) Alors, essayer de se justifier par les bonnes œuvres, c’est-à-dire par la loi, c’est se perdre (Romains 4:4 « Or, à celui qui fait une œuvre, le salaire est imputé, non comme une grâce, mais comme une chose due; »).

## Pouvons-nous vivre par la loi et par la grâce au même temps ? ______ Expliquez : _______

______________________________________________________________________________

b. Christ nous rachète :

1) De la malédiction de la loi (Galates 3:13 « Christ nous a rachetés de la malédiction de la loi, étant devenu malédiction pour nous-car il est écrit: Maudit est quiconque est pendu au bois, ») Le contenu de cette malédiction est la mort de celui qui ne met pas en pratique tous les commandements de la loi (Galates 3:10 « Car tous ceux qui s'attachent aux œuvres de la loi sont sous la malédiction; car il est écrit: Maudit est quiconque n'observe pas tout ce qui est écrit dans le livre de la loi, et ne le met pas en pratique. » qui est une citation de Deutéronome 27:26 « Maudit soit celui qui n'accomplit point les paroles de cette loi, et qui ne les met point en pratique! -Et tout le peuple dira: Amen! » cf. Jacques 2:10 « Car quiconque observe toute la loi, mais pèche contre un seul commandement, devient coupable de tous. »)

2) De la loi comme une règle de vie (Galates 4:4-5 « mais, lorsque les temps ont été accomplis, Dieu a envoyé son Fils, né d'une femme, né sous la loi, 5afin qu'il rachetât ceux qui étaient sous la loi, afin que nous reçussions l'adoption. »)

a) Christ a parfaitement accompli la loi (Matthieu 5:17 « Ne croyez pas que je sois venu pour abolir la loi ou les prophètes; je suis venu non pour abolir, mais pour accomplir. »)

b) Cette obéissance nous est imputée, et alors (Romains 10:4 « Christ est la fin de la loi pour la justification de tous ceux qui croient. »)

c) Alors, nous ne sommes plus (Romains 6:14b) « sous la loi, mais sous la grâce. »

Selon ces passages de quoi Christ nous a rachetés ? __________________________________

2. Du péché

a. Christ nous rachète :

1) De toute iniquité (Tite 2:14 « qui s'est donné lui-même pour nous, afin de nous racheter de toute iniquité, et de se faire un peuple qui lui appartienne, purifié par lui et zélé pour les bonnes œuvres »)

2) Des péchés (Ephésiens 1:7 « En lui nous avons la rédemption par son sang, la rémission des péchés, selon la richesse de sa grâce, » Colossiens 1:14 « en qui nous avons la rédemption, la rémission des péchés. »)

3) Des transgressions commises sous la première alliance (Hébreux 9:15 « Et c'est pour cela qu'il est le médiateur d'une nouvelle alliance, afin que, la mort étant intervenue pour le rachat des transgressions commises sous la première alliance, ceux qui ont été appelés reçoivent l'héritage éternel qui leur a été promis. ») Voici le lien entre le péché et la loi (Romains 7:11-13 « 11Car le péché saisissant l'occasion, me séduisit par le commandement, et par lui me fit mourir. 12La loi donc est sainte, et le commandement est saint, juste et bon. 13Ce qui est bon a-t-il donc été pour moi une cause de mort? Loin de là! Mais c'est le péché, afin qu'il se manifestât comme péché en me donnant la mort par ce qui est bon, et que, par le commandement, il devînt condamnable au plus haut point. »)

4) De la vaine manière de vivre que vous aviez hérité de vos pères (1 Pierre 1:18 « 18sachant que ce n'est pas par des choses périssables, par de l'argent ou de l'or, que vous avez été rachetés de la vaine manière de vivre que vous avez héritée de vos pères, ») qui veut dire de la nature pécheresse (cf. Ephésiens 2:3 « Nous tous aussi, nous étions de leur nombre, et nous vivions autrefois selon les convoitises de notre chair, accomplissant les volontés de la chair et de nos pensées, et nous étions par nature des enfants de colère, comme les autres…)

b. Le prix qu’il a payé pour effectuer cette rédemption était son propre sang.

C. Pourquoi sommes-nous rachetés ?

1. Dieu voulait exercer sa grâce envers les hommes, et la rédemption a été le moyen par lequel il l’a fait (Romains 3:24 « et ils sont gratuitement justifiés par sa grâce, par le moyen de la rédemption qui est en Jésus Christ. »)

2. Galates 3:13 « Christ nous a rachetés de la malédiction de la loi, étant devenu malédiction pour nous-car il est écrit: Maudit est quiconque est pendu au bois, » Galates 4:5 « afin qu'il rachetât ceux qui étaient sous la loi, afin que nous reçussions l'adoption. » Tite 2:14 « qui s'est donné lui-même pour nous, afin de nous racheter de toute iniquité, et de se faire un peuple qui lui appartienne, purifié par lui et zélé pour les bonnes œuvres. » et 1 Pierre 1:17 « Et si vous invoquez comme Père celui qui juge selon l'œuvre de chacun, sans acception de personnes, conduisez-vous avec crainte pendant le temps de votre pèlerinage, » donnent d’autres buts qui peuvent être classés comme suit :

a. Le salut et le bonheur de l’homme.

b. L’établissement du peuple de Dieu.

c. La sanctification et les bonnes œuvres du croyant.

## En considérant la culpabilité de l’homme, quelle est la plus grande leçon que nous pouvons

tirer de la croix du Christ ? ______________________________________________________

______________________________________________________________________________

______________________________________________________________________________

______________________________________________________________________________$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('d87e4381-60e0-52d6-b427-10833777f8b2:17', 'd87e4381-60e0-52d6-b427-10833777f8b2', 17, $bl$LAMORT DE CHRIST - PROPITIATION$bl$, $bl$I. LA PROPITIATION

A. Il y a trois mots dans le Nouveau Testament qui expriment l’idée de la propitiation. Ils viennent tous de la même racine qui veut dire « apaiser ou rendre propice. » La signification invariable de ces mots dans la langue grecque était « apaiser la colère de »

1. hilastérion

a. Hébreux 9:5 « Au-dessus de l'arche étaient les chérubins de la gloire, couvrant de leur ombre le propitiatoire. Ce n'est pas le moment de parler en détail làdessus. » Où il se réfère au propitiatoire, l’un des meubles dans l’Ancien tabernacle.

b. Romains 3:25 « C'est lui que Dieu a destiné, par son sang, à être, pour ceux qui croiraient victime propitiatoire, afin de montrer sa justice, parce qu'il avait laissé impunis les péchés commis auparavant, au temps de sa patience, afin, dis-je, 26de montrer sa justice dans le temps présent, de manière à être juste tout en justifiant celui qui a la foi en Jésus. » Christ est la « victime propitiatoire » destinée par Dieu :

1) La raison pour sa manifestation est déclarée explicitement : Afin de montrer sa justice. Le verset 26 continue en expliquant que c’est par ce moyen que Dieu a montré et sa justice et son amour (« …en justifiant celui qui à la foi en Jésus. »)

2) Il est évident qu’en tant que propitiation, Christ a apaisé la colère de Dieu. Son juste jugement contre le péché devait être exercé ; Christ a porté nos péchés (1 Pierre 2:24 « lui qui a porté lui-même nos péchés en son corps sur le bois, afin que morts aux péchés nous vivions pour la justice; lui par les meurtrissures duquel vous avez été guéris. »), et ce jugement est tombé sur lui (Esaïe 53:5-6 « Mais il était blessé pour nos péchés, Brisé pour nos iniquités; Le châtiment qui nous donne la paix est tombé sur lui, Et c'est par ses meurtrissures que nous sommes guéris. 6Nous étions tous errants comme des brebis, Chacun suivait sa propre voie; Et l'Éternel a fait retomber sur lui l'iniquité de nous tous. ») Alors, les exigences de la justice de Dieu sont satisfaites, et il peut nous pardonner et même oublier nos péchés sans mettre de côté sa justice.

Que veut dire propitiation dans la langue grecque ? _________________________________

2. , hilaskomai

a. Luc 18:13 « Le publicain, se tenant à distance, n'osait même pas lever les yeux au ciel; mais il se frappait la poitrine, en disant: O Dieu, sois apaisé envers moi, qui suis un pécheur. » Le publicain dit, en effet : O Dieu, ne te fâche plus contre moi, qui suis un pêcheur.

b. Hébreux 2:l7 « En conséquence, il a dû être rendu semblable en toutes choses à ses frères, afin qu'il fût un souverain sacrificateur miséricordieux et fidèle dans le service de Dieu, pour faire l'expiation des péchés du peuple; » Christ est devenu souverain sacrificateur « pour faire l’expiation (littéralement, ‘la propitiation’) des péchés du peuple. » Les chapitres 7, 9-10 montrent qu’il l’a faite par l’offrande de lui-même comme le sacrifice parfait.

Qu’est que Christ est devenu pour nous ? __________________________________________

3. , hilasmos

a. 1 Jean 2:2 « Il est lui-même une victime expiatoire pour nos péchés, non seulement pour les nôtres, mais aussi pour ceux du monde entier. » parle non seulement du fait que Christ était la victime propitiatoire pour nos péchés, mais aussi du fait que la propitiation que Christ a faite a été universelle. La colère de Dieu a été apaisée, et il est bien disposé d’accepter celui qui croit en Jésus (Romains 3:26 « de montrer sa justice dans le temps présent, de manière à être juste tout en justifiant celui qui a la foi en Jésus. ») C’est l’homme d’être réconcilié avec Dieu (2 Corinthiens 5:20 « Nous faisons donc les fonctions d'ambassadeurs pour Christ, comme si Dieu exhortait par nous; nous vous en supplions au nom de Christ: Soyez réconciliés avec Dieu! »)

b. 1 Jean 4:10 « Et cet amour consiste, non point en ce que nous avons aimé Dieu, mais en ce qu'il nous a aimés et a envoyé son Fils comme victime expiatoire pour nos péchés. » Montre que la propitiation que Christ a faite a été une manifestation de l’amour de Dieu envers nous. Dieu « a envoyé son Fils comme victime propitiatoire pour nos péchés. » Cela rappelle Lévitique 17:11 « Car l'âme de la chair est dans le sang. Je vous l'ai donné sur l'autel, afin qu'il servît d'expiation pour vos âmes, car c'est par l'âme que le sang fait l'expiation. » Où Dieu luimême a établi le système sacrificiel.

Qu’est que la propitiation a apaisé ? ______________________________________________

B. En plus, le mot, exilaskomai, bien qu’il ne soit pas utilisé dans le Nouveau Testament, a été employé 83 fois dans les Septante (la traduction grecque de l’Ancien Testament) pour traduire le mot hébreu kipper, qui veut dire « expier » dans les contextes qui parlent du sacrifice. Or, il n’existe aucun doute que les sacrifices lévitiques étaient, entre autres choses, des propitiations.

II. LA COLERE DE DIEU

A. Les libéraux ont beaucoup critiqué la doctrine de la propitiation.

1. Ils disent que la position des évangéliques enseigne que Christ, par son sacrifice, a contraint le Père, insensé et vengeur, à être bien disposé envers le monde.

2. Il nient la colère personnelle de Dieu en disant que la colère de Dieu n’est que le châtiment impersonnel ou les conséquences naturelles du péché. Par exemple, le tyran se fera éventuellement chasser ou tuer par le peuple. Le buveur sera atteint de cirrhose du foie, etc.

3. Ils traduisent le mot « hilaskomai » et ses dérivés par « ôter le péché, » mettant l’accent sur la grâce de Dieu, tout en ignorant sa colère.

B. Les réponses des évangéliques

1. Christ n’a pas « contraint » Dieu à aimer le monde ; Dieu l’aimait déjà. En fait l’amour de Dieu était la cause directe de l’envoi de son Fils dans le monde, selon 1 Jean 4:10.

2. La colère de Dieu est personnelle et ressort de sa propre nature juste :

a. La colère de Dieu est mentionnée 580 fois dans l’Ancien Testament.

b. Des versets tels que Psaumes 85:4-6 « Tu as retiré toute ta fureur, Tu es revenu de l'ardeur de ta colère. Rétablis-nous, Dieu de notre salut! Cesse ton indignation contre nous! T'irriteras-tu contre nous à jamais? Prolongeras-tu ta colère éternellement? » et Michée 7:18 « Quel Dieu est semblable à toi, Qui pardonnes l'iniquité, qui oublies les péchés Du reste de ton héritage? Il ne garde pas sa colère à toujours, Car il prend plaisir à la miséricorde. » Enseignent explicitement que la colère de Dieu est personnelle. Voir le verset bouleversant Amos 3:6 « Sonne-t-on de la trompette dans une ville, Sans que le peuple soit dans l'épouvante? Arrive-t-il un malheur dans une ville, Sans que l'Éternel en soit l'auteur? »

c. Les libéraux oublient que nier la colère de Dieu, c’est nier sa justice, justice qui doit être exercée contre tout ce qui est pécheur.

d. « Le désastre est considéré comme le résultat inévitable du péché de l’homme, mais il l’est, selon l’Ancien Testament, non par quelque loi irrésistible d’une nature impersonnelle, mais parce qu’un Dieu saint veut verser les coupes de sa colère sur ceux qui pèchent. » - Morris

3. Il n’y a aucune évidence linguistique qui appuie la traduction « ôter des péchés » pour le mot « hilaskomai. » Il est bon de mettre l’accent sur la grâce de Dieu (Jacques 2:13 « car le jugement est sans miséricorde pour qui n'a pas fait miséricorde. La miséricorde triomphe du jugement. »), Mais on ne peut pas simplement mettre sa colère de côté.

La colère de Dieu est basée sur quoi ? _____________________________________________

C. La colère de Dieu

1. Elle n’est pas l’explosion effrénée qui est une caractéristique de l’homme, et qui est souvent appliquée aux dieux païens.

2. Elle est plutôt « l’autre côté d’un amour saint, une flamme qui brûle mais qui purifie » - Morris. Elle est un feu qui dévore nécessairement tout ce qui n’est pas aussi pur que lui-même (Hébreux 12:29 « avec piété et avec crainte, car notre Dieu est aussi un feu dévorant. »). Elle est la nature sainte de Dieu qui se manifeste dans un antagonisme implacable contre le mal. Voir le contraste avec Psaumes 36:5 « Il médite l'injustice sur sa couche, Il se tient sur une voie qui n'est pas bonne, Il ne repousse pas le mal. » où il est dit du méchant qu’il « ne repousse pas le mal. »

3. L’apaisement de cette colère ne vient pas des œuvres ou même des sacrifices qu’offre l’homme. Plutôt, Dieu lui-même a pourvu à la propitiation :

a. Le sang des sacrifices, dans l’Ancien Testament (Lévitique 17:11 « Car l'âme de la chair est dans le sang. Je vous l'ai donné sur l'autel, afin qu'il servît d'expiation pour vos âmes, car c'est par l'âme que le sang fait l'expiation. »)

b. Le sang du Christ, dans le Nouveau Testament (1 Jean 4:10 « Et cet amour consiste, non point en ce que nous avons aimé Dieu, mais en ce qu'il nous a aimés et a envoyé son Fils comme victime expiatoire pour nos péchés. » cf. 1:7 « Mais si nous marchons dans la lumière, comme il est lui-même dans la lumière, nous sommes mutuellement en communion, et le sang de Jésus son Fils nous purifie de tout péché. »).

c. Le but était de garder sa justice, tout en exerçant son amour envers nous, les pécheurs (Romains 3:25-26 « C'est lui que Dieu a destiné, par son sang, à être, pour ceux qui croiraient victime propitiatoire, afin de montrer sa justice, parce qu'il avait laissé impunis les péchés commis auparavant, au temps de sa patience, afin, dis-je, 26de montrer sa justice dans le temps présent, de manière à être juste tout en justifiant celui qui a la foi en Jésus. »)

4. Si Dieu n’était pas en colère, c’est-à-dire, si sa justice n’exigeait pas de séparation d’avec les pécheurs, alors la croix du Christ et le pardon de nos péchés n’ont aucune raison d’être, ni aucune importance. Cette vue ne peut absolument pas être supportée.

Quelle est la seule chose qui peut apaiser la colère de Dieu ? __________________________$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('d87e4381-60e0-52d6-b427-10833777f8b2:18', 'd87e4381-60e0-52d6-b427-10833777f8b2', 18, $bl$LA MORT DE CHRIST – RECONCILIATION$bl$, $bl$I. RECONCILIATION - LES MOTS

A. , katallassô (le verbe); , katallagé (le nom)

1. L’idée étymologique de ce verbe est « échanger. »

a. Il était utilisé souvent pour l’échange d’argent, où une somme a été échangée pour une autre somme de la même valeur.

b. Il a pris un sens plus abstrait, « échanger l’état d’inimitié pour l’état d’amitié, d’où vient la signification, « réconciliation. » Voir Matthieu 5:24 « laisse là ton offrande devant l'autel, et va d'abord te réconcilier avec ton frère; puis, viens présenter ton offrande. » et 1 Corinthiens 7:11 « si elle est séparée, qu'elle demeure sans se marier ou qu'elle se réconcilie avec son mari), et que le mari ne répudie point sa femme. » pour cet usage non-théologique.

c. Les autres formes composées de la même racine semblent avoir la même signification. Elles sont toutes traduites réconcilier dans le Nouveau Testament.

2. Romains 5:10-11 « Car si, lorsque nous étions ennemis, nous avons été réconciliés avec Dieu par la mort de son Fils, à plus forte raison, étant réconciliés, serons-nous sauvés par sa vie. 11Et non seulement cela, mais encore nous nous glorifions en Dieu par notre Seigneur Jésus Christ, par qui maintenant nous avons obtenu la réconciliation. »

a. La réconciliation a été effectuée par la mort du Christ (v. 10).

b. Nous l’avons obtenue (v. 11).

c. A remarquer : le parallèle entre les versets 9 et 10:

1) « Nous sommes justifiés par son sang, nous serons sauvés par lui » (v. 9).

2) « Nous avons été réconciliés par la mort de son fils...nous serons sauvés par sa vie » (v. 10).

3. 2 Corinthiens 5:18-20 « 18Et tout cela vient de Dieu, qui nous a réconciliés avec lui par Christ, et qui nous a donné le ministère de la réconciliation. 19Car Dieu était en Christ, réconciliant le monde avec lui-même, en n'imputant point aux hommes leurs offenses, et il a mis en nous la parole de la réconciliation. 20Nous faisons donc les fonctions d'ambassadeurs pour Christ, comme si Dieu exhortait par nous; nous vous en supplions au nom de Christ: Soyez réconciliés avec Dieu! »

a. Dieu nous a réconciliés avec lui par Christ (v. 18). Cette idée est détaillée au verset 19 :

1) Dieu était en Christ, réconciliant le monde avec lui-même.

2) N’imputant point aux hommes leurs offenses.

b. Dieu a confié aux chrétiens le ministère de la réconciliation (vv. 18-19).

c. Alors, l’œuvre des chrétiens actuels est d’exhorter aux autres : Soyez réconciliés avec Dieu !

Expliquez la doctrine de la réconciliation : _________________________________________

______________________________________________________________________________

B. , apokatallassô

1. Si ce n’est pas simplement un synonyme du mot « katallassô, » il n’en est qu’une forme légèrement fortifiée.

2. Colossiens 1:20 « il a voulu par lui réconcilier tout avec lui-même, tant ce qui est sur la terre que ce qui est dans les cieux, en faisant la paix par lui, par le sang de sa croix. »

a. La réconciliation était universelle (v. 20a).

b. La réconciliation a été effectuée « par le sang de sa croix » (v. 20), ou « par sa mort » (v. 21).

c. La réconciliation comporte la paix avec Dieu (v. 20) :

3. Ephésiens 2:16 « et de les réconcilier, l'un et l'autre en un seul corps, avec Dieu par la croix, en détruisant par elle l'inimitié. » où les idées de la réconciliation de l’homme avec Dieu et de la réconciliation entre les hommes sont mélangées.

Par quel moyen sommes nous réconcilié ? __________________________________________

II. RECONCILIATION - LES IDEES

A. Etant donné que le mot « réconciliation » veut dire « échanger l’inimitié contre l’amitié, »

la réconciliation de Dieu avec l’homme présuppose une relation d’inimitié entre l’homme déchu et Dieu.

1. Cette vérité est enseignée explicitement dans Rom, 5:10, « Car si, lorsque nous étions ennemis, nous avons été réconciliés avec Dieu par la mort de son Fils, à plus forte raison, étant réconciliés, serons-nous sauvés par sa vie. »

2. La base de cette inimitié est notre péché - (Esaïe 59:2 « Mais ce sont vos crimes qui mettent une séparation Entre vous et votre Dieu; Ce sont vos péchés qui vous cachent sa face Et l'empêchent de vous écouter. » Jacques 4:4 « Adultères que vous êtes! ne savez-vous pas que l'amour du monde est inimitié contre Dieu? Celui donc qui veut être ami du monde se rend ennemi de Dieu. »).

a. On peut dire avec Leon Morris : A la lumière de l’amour de Dieu, il faut comprendre que la phrase « l’homme est l’ennemi de Dieu » veut dire que l’homme est unilatéralement hostile contre Dieu, une hostilité qui ne fait face qu’à l’amour de Dieu.

b. Dans Romains 5:8-10 « Mais Dieu prouve son amour envers nous, en ce que, lorsque nous étions encore des pécheurs, Christ est mort pour nous. A plus forte raison donc, maintenant que nous sommes justifiés par son sang, serons-nous sauvés par lui de la colère. Car si, lorsque nous étions ennemis, nous avons été réconciliés avec Dieu par la mort de son Fils, à plus forte raison, étant réconciliés, serons-nous sauvés par sa vie. » L’amour de Dieu est à la base de la mort du Christ pour nous lorsque « nous étions encore des pécheurs. » Cette dernière phrase est un parallèle évident à la phrase « lorsque nous étions ennemis ».

Quelle était notre rapport avec Dieu avant notre réconciliation ? ______________________

B. La réconciliation comporte deux aspects

1. L’aspect objectif

a. Ce que Dieu a fait en Christ et son effet sur Dieu.

b. La justice de Dieu a été satisfaite ; Dieu lui-même nous a réconciliés avec lui. Nous ne sommes plus ses ennemis dans un sens passif, c’est-à-dire, nous ne sommes plus les objets de sa colère. La réconciliation est étroitement liée à la propitiation.

c. Cet aspect objectif de la réconciliation se voit dans Romains 5:10 « Car si, lorsque nous étions ennemis, nous avons été réconciliés avec Dieu par la mort de son Fils, à plus forte raison, étant réconciliés, serons-nous sauvés par sa vie. » 2 Corinthiens 5:18a, l9a; Colossiens 1:20, 21 « il a voulu par lui réconcilier tout avec lui-même, tant ce qui est sur la terre que ce qui est dans les cieux, en faisant la paix par lui, par le sang de sa croix. 21Et vous, qui étiez autrefois étrangers et ennemis par vos pensées et par vos mauvaises œuvres, il vous a maintenant réconciliés par sa mort dans le corps de sa chair, »

2. L’aspect subjectif

a. C’est l’acceptation de la réconciliation par l’homme. Nous ne sommes plus des ennemis de Dieu dans le sens actif, c’est-à-dire, nous cessons de faire la guerre contre lui. Une relation de paix avec Dieu est établie.

b. Cet aspect subjectif de la réconciliation est impliqué dans Colossiens 1:23 « si du moins vous demeurez fondés et inébranlables dans la foi, sans vous détourner de l'espérance de l'Évangile que vous avez entendu, qui a été prêché à toute créature sous le ciel, et dont moi Paul, j'ai été fait ministre. » et se voit clairement dans Romains 5:11 « Et non seulement cela, mais encore nous nous glorifions en Dieu par notre Seigneur Jésus Christ, par qui maintenant nous avons obtenu la réconciliation. » et surtout dans 2 Corinthiens 5:18b, 19b, 20.

3. Il est nécessaire de constater qu’il y a deux aspects distincts de la réconciliation - pour les deux raisons suivantes :

a. Si la réconciliation que Christ a opérée n’est qu’une seule chose, comportant les deux aspects mentionnés ci-dessus, alors Colossiens 1:20, qui enseigne que la réconciliation était universelle, conduirait à l’universalisme. C’est la position des libéraux.

b. Si on ne distingue pas entre ces deux aspects, le passage devient vide de sens dans 2 Corinthiens 5:18-20 « 18Et tout cela vient de Dieu, qui nous a réconciliés avec lui par Christ, et qui nous a donné le ministère de la réconciliation. 19Car Dieu était en Christ, réconciliant le monde avec lui-même, en n'imputant point aux hommes leurs offenses, et il a mis en nous la parole de la réconciliation. 20Nous faisons donc les fonctions d'ambassadeurs pour Christ, comme si Dieu exhortait par nous; nous vous en supplions au nom de Christ: Soyez réconciliés avec Dieu! »

1) Le passage enseigne explicitement qu’à la lumière de l’œuvre objective du Christ sur la croix (« Dieu était en Christ réconciliant le monde avec luimême »), il faut que l’homme accepte Christ et change son hostilité contre Dieu pour une relation de paix (« Soyez réconciliés avec Dieu ! »).

2) Mais, toutes ces deux choses bien différentes, à savoir l’œuvre du Christ et la réponse de l’homme, sont dénommées « la réconciliation. » Alors, elle comprend les deux aspects.

Quels sont les deux aspects de la réconciliation ? ____________________________________

C. Le ministère de la réconciliation est la tâche du croyant

1. Dieu, à cause de ce que Christ a fait sur la croix, est bien disposé d’accepter n’importe qui, qui vient à lui par la foi en Christ.

2. Chaque homme réconcilié à Dieu a reçu le ministère de la réconciliation. Le mot « nous » dans la phrase « nous a donné le ministère de la réconciliation » est le même « nous » que le « nous » dans la phrase « nous a réconciliés avec lui par Christ » (2 Corinthiens 5:18).

## Définir le mot réconciliation tout en le cordonnant avec la pratique chrétienne de votre vie

quotidienne.

______________________________________________________________________________

______________________________________________________________________________

______________________________________________________________________________

______________________________________________________________________________

______________________________________________________________________________

______________________________________________________________________________$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('d87e4381-60e0-52d6-b427-10833777f8b2:19', 'd87e4381-60e0-52d6-b427-10833777f8b2', 19, $bl$LEÇON 7 LA MORT DE CHRIST - SUBSTITUTION$bl$, $bl$I. LA DOCTRINE BIBLIQUE DE LA SUBSTITUTION

A. Dans l’Ancien Testament

1. Les sacrifices lévitiques

a. Lévitique 1:4 « Il posera sa main sur la tête de l'holocauste, qui sera agréé de l'Éternel, pour lui servir d'expiation. » Lévitique 4:4, le croyant pose « Il amènera le taureau à l'entrée de la tente d'assignation, devant l'Éternel; et il posera sa main sur la tête du taureau, qu'il égorgera devant l'Éternel. »

1) Cet acte symbolise le transfert de la culpabilité du croyant l’animal sacrificatoire.

2) L’animal devient alors le substitut pour le croyant, et quand l’animal est mis à mort, le résultat est que l’expiation est faite et le pardon est accordé (Lévitique 4:26 « Il brûlera toute la graisse sur l'autel, comme la graisse du sacrifice d'actions de grâces. C'est ainsi que le sacrificateur fera pour ce chef l'expiation de son péché, et il lui sera pardonné. »), Parce que le péché a été jugé dans la personne du substitut.

b. La même idée se trouve dans Lévitique 16:10, 20-22 « Et le bouc sur lequel est tombé le sort pour Azazel sera placé vivant devant l'Éternel, afin qu'il serve à faire l'expiation et qu'il soit lâché dans le désert pour Azazel… 20Lorsqu'il aura achevé de faire l'expiation pour le sanctuaire, pour la tente d'assignation et pour l'autel, il fera approcher le bouc vivant. 21Aaron posera ses deux mains sur la tête du bouc vivant, et il confessera sur lui toutes les iniquités des enfants d'Israël et toutes les transgressions par lesquelles ils ont péché; il les mettra sur la tête du bouc, puis il le chassera dans le désert, à l'aide d'un homme qui aura cette charge. 22Le bouc emportera sur lui toutes leurs iniquités dans une terre désolée; il sera chassé dans le désert. »

1) Dans ce passage l’animal n’est pas tué, mais il est chassé dans le désert pour ne jamais revenir. Cela signifie que l’expiation comporte la réelle séparation d’avec le péché (Psaumes 103:12 « Autant l'orient est éloigné de l'occident, Autant il éloigne de nous nos transgressions. » Michée 7:19 « Il aura encore compassion de nous, Il mettra sous ses pieds nos iniquités; Tu jetteras au fond de la mer tous leurs péchés. »)

2) Que l’animal est un substitut se voit clairement au verset 21, où le prêtre confesse sur l’animal les péchés du peuple, symbolisant encore le transfert des péchés au substitut.

c. Lévitique 17:11 « Car l'âme de la chair est dans le sang. Je vous l'ai donné sur l'autel, afin qu'il servît d'expiation pour vos âmes, car c'est par l'âme que le sang fait l'expiation. » Dieu explique qu’il a donné le sang « afin qu’il serve d’expiation pour vos âmes. » Le sang représente la vie (v. 14a) du substitut, qui fait l’expiation pour le pécheur.

Dans quel sens la mort de Christ est un substitut ? __________________________________

_____________________________________________________________________________

2. Esaïe 53:4-6 « 4Cependant, ce sont nos souffrances qu'il a portées, C'est de nos douleurs qu'il s'est chargé; Et nous l'avons considéré comme puni, Frappé de Dieu, et humilié. 5Mais il était blessé pour nos péchés, Brisé pour nos iniquités; Le châtiment qui nous donne la paix est tombé sur lui, Et c'est par ses meurtrissures que nous sommes guéris. 6Nous étions tous errants comme des brebis, Chacun suivait sa propre voie; Et l'Éternel a fait retomber sur lui l'iniquité de nous tous. » Dans ce passage, l’échange des mots « nous » et « nos » contre les mots « ils » et « lui » se fait à sept reprises pour bien montrer la vérité que le serviteur de l’Eternel était vraiment le substitut qui a porté les souffrances du peuple. Cf. vv. 10-12 « 10Il a plu à l'Éternel de le briser par la souffrance... Après avoir livré sa vie en sacrifice pour le péché, Il verra une postérité et prolongera ses jours; Et l'œuvre de l'Éternel prospérera entre ses mains. 11A cause du travail de son âme, il rassasiera ses regards; Par sa connaissance mon serviteur juste justifiera beaucoup d'hommes, Et il se chargera de leurs iniquités. 12C'est pourquoi je lui donnerai sa part avec les grands; Il partagera le butin avec les puissants, Parce qu'il s'est livré lui-même à la mort, Et qu'il a été mis au nombre des malfaiteurs, Parce qu'il a porté les péchés de beaucoup d'hommes, Et qu'il a intercédé pour les coupables. » Où cette même échange se retrouve davantage.

Expliquez les types de substitution dans l’Ancien Testament : _________________________

______________________________________________________________________________

B. Dans le Nouveau Testament

1. , anti, qui veut dire « au lieu de. »

a. Dans l’Ancien Testament - Genèse 22:13, « Abraham...l’offrit en holocauste son fils » Cf. Genèse 44:33; Nombres 3:12.

b. Dans le Nouveau Testament

1) Sens non-théologique - Luc 11:11, « ...lui donnera-t-il un serpent au lieu d’un poisson? »

2) Sens théologique Ŕ Matthieu 20:28; Marc 10:45.

2. , huper

a. Ce mot veut dire : « en faveur de » ou « pour le compte de. »

1) Il n’est pas aussi fort ni aussi direct que le mot « anti. »

2) Cependant, il porte parfois le sens « au lieu de » voir Philémon 13, « pour qu’il me serve à ta place. »

b. Avec le sens théologique de la substitution, ce mot apparaît dans plusieurs versets clés :

1) Romains 5:8 - Christ est mort pour nous.

2) 2 Corinthiens 5:21 - Il (Dieu) l’a (Christ) fait devenir péché pour nous.

3) Galate 3:13 - Christ...étant devenu malédiction pour nous.

4) 1 Timothée 2:6 - Jésus-Christ...qui s’est donné en rançon pour tous.

5) Tite 2:14 - Il s’est donné lui-même pour nous.

6) Voir aussi 1 Corinthiens 15:3; Galate 2:20; 1 Pierre 3:18.

Christ a pris la place de qui ? ____________________________________________________

3. Le but de la manifestation du Christ était de « porter les péchés de beaucoup d’hommes » (Hébreux 9:28)

4. 1 Pierre 2:24 dit qu’il « a porté lui-même nos péchés en son corps sur le bois. »

II. OBJECTIONS A LA DOCTRINE DE LA SUBSTITUTION

A. La culpabilité, étant une dette morale, ne peut être transférée comme une dette pécuniaire.

Réponse : C’est peut-être comme cela dans les codes des hommes, mais Dieu lui-même a institué le système par lequel la dette morale d’un homme pouvait être payée par un substitut (Lévitique 17:11).

B. La substitution fait souffrir l’innocent au lieu du coupable. Réponse : C’était exactement cela qui était le plan éternel (Apocalypse 13:8) et volontaire (Matthieu 20:28) du Christ. Christ est mort, « lui juste pour des injustes » (1 Pierre 3:18b). La substitution va au-delà des exigences de la justice et ressort de la miséricorde et de la grâce de Dieu.

Citez les objections de la doctrine de la substitution : ________________________________

III. L’EXPIATION DE CHRIST COMME UN SACRIFICE SUBSTITUTIONNEL

A. Le salut comporte deux aspects :

1. L’expiation, ou l’aspect objectif, savoir ce que Christ a fait sur la croix.

2. La conversion, ou l’aspect subjectif, à savoir l’acceptation de cette œuvre par l’homme comme la seule base de son bien-être éternel.

B. L’expiation comporte deux aspects :

1. Le sacrifice

a. Christ s’est offert à Dieu comme le sacrifice parfait. Il était l’agneau de Dieu qui ôte le pêché du monde.

b. Ce sacrifice a un caractère objectif et final. En tant qu’acte objectif, le sacrifice du Christ a accompli trois choses :

1) La rédemption des pécheurs.

2) La propitiation de la colère de Dieu.

3) La réconciliation de Dieu avec le monde.

2. La substitution - Ce sacrifice a été fait à notre place. L’homme devait mourir à cause de ses péchés, mais Christ est mort pour nous.

C. Alors la phrase utilisée par les théologiens évangéliques pour décrire la mort du Christ est un « sacrifice substitutionnel, » où il est compris que le sacrifice comporte la rédemption, la propitiation, et la réconciliation.

D. Comme dans le cas de la Trinité, la phrase « sacrifice substitutionnel » ne se trouve pas dans la Bible, mais l’idée est enseignée partout dans la Bible, et l’expression doctrinale est une façon de tenir compte de tout l’enseignement biblique au sujet de la mort du Christ.

Quelles trois choses sont accomplies par le sacrifice de Christ ? _______________________

_____________________________________________________________________________

IV. OBJECTIONS A LA DOCTRINE DU SACRIFICE SUBSTITUTIONNEL

A. Une telle expiation n’était pas nécessaire. Les libéraux en donnent deux raisons :

1. Le péché ne comporte pas la culpabilité, et alors l’expiation n’était pas nécessaire.

2. Rien ne peut empêcher Dieu, qui est fondamentalement un Dieu d’amour, de pardonner les péchés librement, sans demander une quelconque satisfaction.

3. La réponse à ces deux points est ceci : Ils ne tiennent pas compte de l’enseignement biblique clair concernant la justice et la sainteté de Dieu, ni de la nature sérieuse du péché.

B. Une telle expiation déprécie le caractère de Dieu

1. Quant à sa justice, parce qu’il punit l’innocent pour le coupable.

2. Quand à son amour, parce qu’il agit comme un être sévère et inflexible qui demande du sang pour apaiser sa colère.

3. Quant à sa grâce, parce qu’il demande la satisfaction avant qu’il puisse ou qu’il veuille pardonner.

4. La réponse à ses trois objections est de montrer que les libéraux ont mal compris non seulement la justice de Dieu, mais aussi son amour et sa grâce :

a. Si Dieu agissait strictement selon sa justice, il aurait laissé les hommes périr dans leurs péchés.

b. En exerçant son amour, il n’a pas tout simplement laissé sa justice à côté, mais a agi selon son caractère éternel, infiniment juste et infiniment plein d’amour.

c. Il n’est pas vrai de dire que Dieu ne pouvait pas exercer son amour et sa grâce avant que la satisfaction de sa justice soit faite. En réalité, c’était l’amour (1 Jean 4:10 « Et cet amour consiste, non point en ce que nous avons aimé Dieu, mais en ce qu'il nous a aimés et a envoyé son Fils comme victime expiatoire pour nos péchés. ») et la grâce (Tite 2:11, 14 « Car la grâce de Dieu, source de salut pour tous les hommes, a été manifestée… 14qui s'est donné lui-même pour nous, afin de nous racheter de toute iniquité, et de se faire un peuple qui lui appartienne, purifié par lui et zélé pour les bonnes œuvres. ») de Dieu qui l’ont poussé à envoyer Jésus dans le monde afin qu’il fasse l’expiation pour le péché. Voir les versets suivants :

1) Lévitique 17:11, « Je vous l’ai donné sur l’autel afin qu’il serve d’expiation. »

2) Jean 1:29, « L’agneau de Dieu qui ôte le péché du monde. »

3) Romains 5:8, « Dieu prouve son amour envers nous, en ce que, lorsque nous étions encore des pécheurs, Christ est mort pour nous. »

Selon la doctrine substitutionnelle, écrivez la quatrième parole de Jésus sur la croix.

## Expliquez pourquoi le Père l’a abandonné :

______________________________________________________________________________

______________________________________________________________________________

______________________________________________________________________________$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('d87e4381-60e0-52d6-b427-10833777f8b2:20', 'd87e4381-60e0-52d6-b427-10833777f8b2', 20, $bl$INTRODUCTION AU CALVINISME$bl$, $bl$I. INTRODUCTION

A. Le calvinisme est un système de théologie, plus spécifiquement de sotériologie, dont le point central est la souveraineté de Dieu.

B. Il consiste en cinq points. Le système opposé, l’arminianisme, nie systématiquement chacun de ces points, ou bien, il enseigne quelque chose de différent sur chacun des cinq sujets en question.

C. Il y a bien de positions médiatrices entre le calvinisme et l’arminianisme. Les cinq points du calvinisme forment une série logique. Il n’est pas obligatoire d’accepter tous les cinq points comme un tout. On peut les accepter jusqu’à un point où l’on croit qu’ils cessent d’avoir assez d’appui biblique.

1. Il y a, par exemple, des calvinistes de deux points, des calvinistes de quatre points, etc.

2. Le calvinisme de quatre points est appelé parfois « l’amyraldianisme » d’après le nom d’Amyrault, un théologien français qui a été le premier de l’enseigner.

D. Bien qu’il ne soit pas la cause des différences, il est vrai que les différentes dénominations du christianisme tiennent aux positions différentes quant au calvinisme :

1. Les libéraux et une partie des Méthodistes sont des arminiens.

2. Les Nazaréens, une partie des Pentecôtistes, et une partie des Méthodistes sont des calvinistes d’un point.

3. Une partie des Pentecôtistes et la plus grande partie des Baptistes sont des calvinistes de deux points.

4. Les Luthériens et une partie des Baptistes sont des calvinistes de quatre points.

5. Les Presbytériens sont des calvinistes (appelés parfois les calvinistes de cinq points)

II. LES CINQ POINTS DU CALVINISME

A. La dépravation totale (Ephésiens 2:l « Vous étiez morts par vos offenses et par vos péchés, » Romains 3 :10-12 « 10selon qu'il est écrit: Il n'y a point de juste, Pas même un seul; 11Nul n'est intelligent, Nul ne cherche Dieu; Tous sont égarés, tous sont pervertis; 12Il n'en est aucun qui fasse le bien, Pas même un seul; »)

1. Cette doctrine n’enseigne pas que l’homme est aussi méchant que possible. Elle enseigne plutôt :

a. La corruption totale - chaque partie de l’homme, savoir l’esprit, l’âme et le corps, est déchue.

b. La faillite totale - il n’y a rien de bon spirituellement dans l’homme, rien qui peut plaire à Dieu.

c. L’incapacité totale - l’homme ne peut pas s’améliorer spirituellement ; il est totalement dépendant de la grâce de Dieu.

Quelle est la condition de chaque personne non régénérée ? ___________________________

2. Le point correspondant de l’arminianisme est l’idée que l’homme a la capacité en luimême de se tourner vers Dieu, de se repentir, de demander le pardon de ses péchés, et de croire en Christ pour son salut.

B. La persévérance des saints (Matthieu 24:13 « Mais celui qui persévérera jusqu'à la fin sera sauvé. »)

1. Cette doctrine enseigne qu’un vrai croyant va suivre Christ jusqu’à la fin de sa vie. Cela implique deux choses :

a. Un vrai croyant n’apostasiera jamais. Quelqu’un qui tombe dans l’apostasie montre ipso facto qu’il n’était pas un vrai croyant.

b. On ne peut pas perdre son salut. Cette doctrine est appelée parfois « la sécurité éternelle »

Qui peut avoir la sécurité éternelle ? ______________________________________________

2. Le point correspondant de l’arminianisme est l’idée qu’on peut perdre son salut. Les arminiens sont divisés à ce sujet : Certains enseignent qu’on peut regagner le salut ; d’autres enseignent qu’on ne peut pas le regagner.

C. L’appel efficace (Jean 6:44 « Nul ne peut venir à moi, si le Père qui m'a envoyé ne l'attire; et je le ressusciterai au dernier jour. »)

1. Cette doctrine enseigne que Dieu, pour effectuer le salut des élus, les attire irrésistiblement à lui-même.

a. Quand Dieu les appelle, il rompt l’esclavage de leur volonté, leur donnant la vie spirituelle qui les amène à la foi en Jésus-Christ.

b. Cette doctrine est appelée parfois « la grâce irrésistible, » ou « l’appel spécial » (l’appel général est la prédication universelle de l’évangile).

Quelle est une autre expression pour la grâce efficace ? ______________________________

2. Le point correspondant de l’arminianisme est la grâce résistible, ce qui signifie que Dieu donne chaque homme « assez de grâce » pour qu’il puisse choisir de croire en Christ ou bien de le rejeter. En d’autres mots, Dieu rend possible l’exercice d’un choix libre et souverain de l’homme.

D. L’élection inconditionnelle (Romains 9:15-18 « 15Car il dit à Moïse: Je ferai miséricorde à qui je fais miséricorde, et j'aurai compassion de qui j'ai compassion. 16Ainsi donc, cela ne dépend ni de celui qui veut, ni de celui qui court, mais de Dieu qui fait miséricorde. 17Car l'Écriture dit à Pharaon: Je t'ai suscité à dessein pour montrer en toi ma puissance, et afin que mon nom soit publié par toute la terre. 18Ainsi, il fait miséricorde à qui il veut, et il endurcit qui il veut. »)

1. Cette doctrine enseigne que Dieu, dans son conseil souverain et éternel, a choisi parmi les hommes perdus ceux qu’il allait sauver par sa grâce.

a. Cette doctrine est appelée parfois « la prédestination. »

b. Il est évident que l’appel efficace et l’élection inconditionnelle vont de pair. Le premier est le moyen par lequel Dieu assure le salut de ceux qu’il a élus. Il n’y a pas alors de calvinistes de trois points - la seule position impossible dans la gamme entre l’arminianisme et le calvinisme.

Qui décide qui sera sauvé ? ______________________________________________________

2. Le point correspondant de l’arminianisme est l’élection conditionnelle, qui enseigne que l’élection a été basée sur quelque chose autre que la souveraineté de Dieu. Ordinairement, les arminiens enseignent que la base de l’élection était la prescience de Dieu par laquelle il savait ceux qui allaient accepter Christ comme sauveur, et les a donc élus.

E. L’expiation limitée

1. Cette doctrine enseigne que Christ n’est mort que pour les élus, et que sa mort a effectué leur salut. Cette doctrine est appelée parfois « l’expiation particulière. »

2. Le point correspondant de l’arminianisme est l’expiation universelle. Christ est mort pour tous, et le salut est disponible à tous, condition qu’on croie en lui.

## Faites ressortir votre compréhension sur le système théologique du calvinisme…

______________________________________________________________________________

______________________________________________________________________________

______________________________________________________________________________

______________________________________________________________________________

______________________________________________________________________________

______________________________________________________________________________$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('d87e4381-60e0-52d6-b427-10833777f8b2:21', 'd87e4381-60e0-52d6-b427-10833777f8b2', 21, $bl$LA MORT DE CHRIST – ETENDUE$bl$, $bl$I. LA QUESTION

A. Elle n’est pas de savoir si le sacrifice du Christ est suffisant pour sauver tout le monde.

B. Elle n’est pas de savoir si les résultats de son expiation sont appliqués à tout le monde.

C. Elle n’est pas de savoir si l’Evangile doit être offert obligatoirement à tout le monde.

D. Il s’agit seulement de cette question : En envoyant le Fils, Dieu avait-il l’intention de sauver tout le monde ou seulement les élus ? En d’autres termes, l’intention de Dieu, était-elle de donner la possibilité d’être sauvé à tout le monde, ou bien était-elle de sauver effectivement les élus ?

E. Les deux positions

1. Les Calvinistes disent que Christ est mort afin de sauver réellement et certainement les élus, et seulement les élus - Berkhof

a. Christ n’est mort que pour les élus.

b. La mort du Christ a sauvé, effectivement et instantanément même, les élus.

2. Les autres disent que Christ est mort afin de sauver tout le monde, pourvu qu’on l’accepte par la foi.

a. Christ est mort pour tous.

b. La mort du Christ n’a pas effectué le salut des gens, mais l’expiation ; à cause de cette expiation qu’il a faite, on peut être sauvé.

Quelle est la question qu’il se faut poser ? __________________________________________

II. L’EVIDENCE POUR UNE EXPIATION LIMITEE

A. « Il faut constater, en tout premier lieu...que les desseins de Dieu sont toujours efficaces, et ils ne peuvent pas être détournés par les actions de l’homme. Cela s’applique aussi au but de sauver des hommes par la mort de notre Seigneur Jésus-Christ. S’il avait eu l’intention de sauver tout le monde, cette intention n’aurait pas pu être échouée par l’incrédulité de l’homme. Tous admettent que seulement quelques personnes sont sauvées. Donc, elles sont les seules que Dieu a décidées de sauver. » - Berkhof

B. La mort du Christ a réellement sauvé les élus. Il n’est pas mort pour rendre le salut possible, mais plutôt pour le procurer et l’accomplir pour les siens :

1. 2 Corinthiens 5:21 « Celui qui n'a point connu le péché, il l'a fait devenir péché pour nous, afin que nous devenions en lui justice de Dieu. » Galate 1:4 « qui s'est donné lui-même pour nos péchés, afin de nous arracher du présent siècle mauvais, selon la volonté de notre Dieu et Père, » mais ces versets se servent de la construction , hina (ou, , hopôs) plus le subjonctif, impliquant que l’action est postérieure à sa mort.

2. Matthieu 1:21 Ŕ « c’est lui qui sauvera son peuple de ses péchés. »

a. Mais, Matthieu utilise le mot « peuple » (en grec: , laos) 14 fois dans son évangile, et dans tous les autres cas, il se réfère à Israël. Ainsi, dans ce passage on ne parle pas du salut dans le sens sotériologique, mais plutôt du rétablissement de la nation dans les temps eschatologiques.

b. Dans ce verset, le mot « sauver » (en grec: , sôzô) ne veut dire que « délivrer » (cf. 1 Timothée 2:15 « Elle sera néanmoins sauvée en devenant mère, si elle persévère avec modestie dans la foi, dans la charité, et dans la sainteté. »).

c. Le passage est presque parallèle Luc 1:31-33, « tu l’appelleras du nom de Jésus...il régnera sur la maison de Jacob éternellement et son règne n’aura pas de fin. »

D’après ces versets pour Christ mourait ? _________________________________________

3. Les versets qui enseignent que Christ a accompli la rédemption ou qu’il a racheté son peuple - Galate 3:13 « Christ nous a rachetés de la malédiction de la loi, étant devenu malédiction pour nous-car il est écrit: Maudit est quiconque est pendu au bois, » Ephésiens 1:7 « En lui nous avons la rédemption par son sang, la rémission des péchés, selon la richesse de sa grâce, » Tite 2:14 « qui s'est donné lui-même pour nous, afin de nous racheter de toute iniquité, et de se faire un peuple qui lui appartienne, purifié par lui et zélé pour les bonnes œuvres. » Hébreux 9:12 « et il est entré une fois pour toutes dans le lieu très saint, non avec le sang des boucs et des veaux, mais avec son propre sang, ayant obtenu une rédemption éternelle. » Apocalypse 5:9 « Et ils chantaient un cantique nouveau, en disant: Tu es digne de prendre le livre, et d'en ouvrir les sceaux; car tu as été immolé, et tu as racheté pour Dieu par ton sang des hommes de toute tribu, de toute langue, de tout peuple, et de toute nation; »

a. Mais, la rédemption n’est pas identique au salut ; c’est plutôt un aspect objectif de l’expiation que Jésus-Christ a faite.

b. Pourtant, la Bible enseigne explicitement que quelqu’un que Christ a racheté peut être néanmoins perdu - 2 Pierre 2:1-3 « 1Il y a eu parmi le peuple de faux prophètes, et il y aura de même parmi vous de faux docteurs, qui introduiront des sectes pernicieuses, et qui, reniant le maître qui les a rachetés, attireront sur eux une ruine soudaine. 2Plusieurs les suivront dans leurs dissolutions, et la voie de la vérité sera calomniée à cause d'eux. 3Par cupidité, ils trafiqueront de vous au moyen de paroles trompeuses, eux que menace depuis longtemps la condamnation, et dont la ruine ne sommeille point. »

4. Deux versets forts pour les Calvinistes Ŕ Luc 19:10 « Car le Fils de l'homme est venu chercher et sauver ce qui était perdu. » et 1 Timothée 1:15 « C'est une parole certaine et entièrement digne d'être reçue, que Jésus Christ est venu dans le monde pour sauver les pécheurs, dont je suis le premier. »

Qu’est-ce qui est certain et pourquoi Christ est-il venu ? _____________________________

C. Les versets qui enseignent que Christ est mort pour les élus

1. Les versets eux-mêmes :

a. « Pour mes brebis » - Jean 10:11, 15.

b. « Pour ses amis » - Jean 15:13.

c. « Pour l’église » - Actes 20:28; Ephésiens 5:25.

d. « Pour les élus » - Romains 8:32-33.

2. La réponse des non-Calvinistes :

a. Il n’y a aucun verset qui dit que Christ n’est pas mort pour les non-élus.

b. Il n’y a aucun verset qui dit que Christ est mort seulement pour les élus.

c. C’est vrai que la Bible enseigne que Christ est mort pour les élus. Mais cela ne nie pas forcément qu’il soit mort aussi pour tous.

d. Dans Jean 17:9 « C'est pour eux que je prie. Je ne prie pas pour le monde, mais pour ceux que tu m'as donnés, parce qu'ils sont à toi; » Christ n’intercède que pour les siens. Alors, les Calvinistes demandent pourquoi Christ limite son intercession s’il est mort pour tous.

Quelles versets indiquent que Christ est mort pour les élus ? __________________________

III. LES EVIDENCES POUR UNE EXPIATION ILLIMITEE

A. Des versets qui enseignent que Christ a fait l’expiation pour tous.

1. La rédemption - l Timothée 2:6 « qui s'est donné lui-même en rançon pour tous. C'est là le témoignage rendu en son propre temps, » Dans le contexte (v. 4 « qui veut que tous les hommes soient sauvés et parviennent à la connaissance de la vérité. »), le mot tous veut dire chaque homme, et non, comme prétendent les Calvinistes, toute classe ou tout type d’homme (tous sans distinction, et non tous sans exception).

2. La propitiation - l Jean 2:2. « Il est la propitiation pour nos péchés (nous, les élus), non seulement pour les nôtres, mais aussi pour ceux du monde entier »

3. La réconciliation - Colossiens 1:20. L’expression, « tout réconcilier...aussi bien ce qui est sur la terre que ce qui est dans les cieux » est une tournure qui veut exprimer « toutes choses » (cf. Genèse 1:1).

B. Des versets qui enseignent que Christ est mort pour tous :

1. « Pour le monde » - Jean 1:29 « Le lendemain, il vit Jésus venant à lui, et il dit: Voici l'Agneau de Dieu, qui ôte le péché du monde. »

2. « Pour tous » - 2 Corinthiens 5:14-15 « Car l'amour de Christ nous presse, parce que nous estimons que, si un seul est mort pour tous, tous donc sont morts; 15et qu'il est mort pour tous, afin que ceux qui vivent ne vivent plus pour eux-mêmes, mais pour celui qui est mort et ressuscité pour eux. » Tite 2:11 « Car la grâce de Dieu, source de salut pour tous les hommes, a été manifestée. » Hébreux 2:9 « Mais celui qui a été abaissé pour un peu de temps au-dessous des anges, Jésus, nous le voyons couronné de gloire et d'honneur à cause de la mort qu'il a soufferte, afin que, par la grâce de Dieu, il souffrît la mort pour tous. »

3. « Pour des impies, et des pécheurs » - Rom, 5:6, 8 « Car, lorsque nous étions encore sans force, Christ, au temps marqué, est mort pour des impies… 8Mais Dieu prouve son amour envers nous, en ce que, lorsque nous étions encore des pécheurs, Christ est mort pour nous. »

C. Le parallèle avec Adam, Comme tous sont morts en Adam, ainsi Christ est mort pour tous - Romains 5:18 « Ainsi donc, comme par une seule offense la condamnation a atteint tous les hommes, de même par un seul acte de justice la justification qui donne la vie s'étend à tous les hommes. » et 1 Corinthiens 15:22 « Et comme tous meurent en Adam, de même aussi tous revivront en Christ, » Quelque explication qu’on donne pour décrire la manière par laquelle ce péché ou cette justice est imputé, le fait reste que l’analogie entre les deux actes exige qu’ils aient tous deux, la même étendue.

D. Le désir de Dieu que tous soient sauvés - 1 Timothée 2:4 « qui veut que tous les hommes soient sauvés et parviennent à la connaissance de la vérité. » et 2 Pierre 3:9 « Le Seigneur ne tarde pas dans l'accomplissement de la promesse, comme quelques-uns le croient; mais il use de patience envers vous, ne voulant pas qu'aucun périsse, mais voulant que tous arrivent à la repentance. » Comment Dieu peut-il désirer qu’ils soient sauvés s’il ne leur a pas fourni le moyen d’être sauvé, savoir la mort du Christ ? Dans ces versets les Calvinistes ne peuvent pas croire que le mot « tous » veut dire « toute classe d’homme, » ce qui mettrait en doute et la bonté et la justice de Dieu.

Selon ces versets pour qui Jésus meurt-il ? _________________________________________

E. Une vraie offre de l’Evangile à chaque personne

1. La question philosophique : Dieu peut-il offrir de bonne foi l’Evangile à quelqu’un pour qui Christ n’est pas mort (cf. Apocalypse 22:17 « Et l'Esprit et l'épouse disent: Viens. Et que celui qui entend dise: Viens. Et que celui qui a soif vienne; que celui qui veut, prenne de l'eau de la vie, gratuitement. ») ?

2. La question biblique : Si l’offre de l’Evangile est universelle (2 Corinthiens 5:19b-

## 20), n’est-ce pas vrai que l’œuvre qui est à la base de cette offre est aussi universelle (2 Corinthiens 5:19a) ?

F. L’enseignement biblique que le but de Dieu en envoyant son Fils était de sauver ceux qui allaient croire

1. Jean 1:16 Ŕ « Dieu a tant aimé le monde (un amour universel), qu’il a donné son Fils unique (la mort du Christ, qui doit être aussi universelle que l’amour de Dieu), afin que quiconque croit en lui...ait la vie éternelle. »

2. Cf. Jean 6:33, 50-51 Ŕ « car le pain de Dieu, c'est celui qui descend du ciel et qui donne la vie au monde…C'est ici le pain qui descend du ciel, afin que celui qui en mange ne meure point. 51Je suis le pain vivant qui est descendu du ciel. Si quelqu'un mange de ce pain, il vivra éternellement; et le pain que je donnerai, c'est ma chair, que je donnerai pour la vie du monde. »

IV. LA CONCLUSION

A. Le but de Dieu en envoyant son Fils n’était pas de rendre effectif le salut des élus, mais plutôt de lui faire, faire l’expiation pour le péché de tout le monde, afin que celui qui croit en lui puisse être sauvé. Cela ne diminue pas du tout le rôle de Dieu dans le salut des hommes, parce que les doctrines de l’élection (Romains 9:15-16 « ), de l’appel efficace (Jean 6:44 « Nul ne peut venir à moi, si le Père qui m'a envoyé ne l'attire; et je le ressusciterai au dernier jour. »), et de la grâce (Ephésiens 2:8 « Car c'est par la grâce que vous êtes sauvés, par le moyen de la foi. Et cela ne vient pas de vous, c'est le don de Dieu. » Philippiens 1:29 « et cela de la part de Dieu, car il vous a été fait la grâce, par rapport à Christ, non seulement de croire en lui, mais encore de souffrir pour lui, ») enseignent clairement que le salut vient tout à fait de Dieu (Ephésiens 2:4-7 « Mais Dieu, qui est riche en miséricorde, à cause du grand amour dont il nous a aimés, 5nous qui étions morts par nos offenses, nous a rendus à la vie avec Christ (c'est par grâce que vous êtes sauvés); 6il nous a ressuscités ensemble, et nous a fait asseoir ensemble dans les lieux célestes, en Jésus Christ, 7afin de montrer dans les siècles à venir l'infinie richesse de sa grâce par sa bonté envers nous en Jésus Christ. » Jean 1:12-13 « Mais à tous ceux qui l'ont reçue, à ceux qui croient en son nom, elle a donné le pouvoir de devenir enfants de Dieu, lesquels sont nés, 13non du sang, ni de la volonté de la chair, ni de la volonté de l'homme, mais de Dieu. »).

B. La Bible enseigne que Christ est mort pour les élus, aussi bien que pour tout le monde. Tous les deux sont vrais. « Nous avons mis notre espérance dans le Dieu vivant, qui est le Sauveur de tous les hommes, surtout des croyants » (1 Timothée 4:10).

## Quelle conclusion pouvons-nous tirer du but de Dieu en envoyant son Fils ? _____________

______________________________________________________________________________$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('d87e4381-60e0-52d6-b427-10833777f8b2:22', 'd87e4381-60e0-52d6-b427-10833777f8b2', 22, $bl$LA MORT DE CHRIST – FINALITE$bl$, $bl$I. QUANT A L’ŒUVRE DE L’EXPIATION

A. Dans Jean 19:30, Jésus, juste avant qu’il rende son esprit, dit « Tout est accompli. » La question qui se pose, évidemment, c’est : Quel est le contenu de ce mot « tout ? »

1. L’œuvre du Christ, dont le Père lui-avait confié l’accomplissement (Jean 17:4 « Je t'ai glorifié sur la terre, j'ai achevé l'œuvre que tu m'as donnée à faire. »)

2. Cette œuvre était sa mort (Marc 10:45 « Car le Fils de l'homme est venu, non pour être servi, mais pour servir et donner sa vie comme la rançon de plusieurs. »)

3. La finalité de cette œuvre se voit dans :

a. Le lien entre Jean 19:30 « Quand Jésus eut pris le vinaigre, il dit: Tout est accompli. Et, baissant la tête, il rendit l'esprit. » et Psaumes 22:32 « Quand elle viendra, elle annoncera sa justice, Elle annoncera son œuvre au peuple nouveauné. » Quoique obscur dans la version Segond, la dernière phrase du psaume peut être aussi traduite comme suit : au peuple nouveau-né (elle annoncera) qu’il l’a fait.

1) Or, ce verset se trouve à la fin d’un psaume qui parle de la souffrance du Messie et de sa gloire subséquente.

2) Alors, ce qu’il a fait, c’est d’avoir achevé sa souffrance et d’être entré dans sa gloire.

b. Le temps du verbe dans Jean 19:30. Le temps parfait utilisé implique une action terminée, dont les résultats ou les suites durent. C’est une excellente description de la nature de l’œuvre de l’expiation que Christ a fait.

c. La phrase « une fois pour toutes » qui se retrouve à sept reprises dans l’épître aux Hébreux (7:27; 9:12, 26, 28; 10:10, 12, 14). Cf. Romains 6:14 « Car le péché n'aura point de pouvoir sur vous, puisque vous êtes, non sous la loi, mais sous la grâce. » 1 Pierre 3:18 « Christ aussi a souffert une fois pour les péchés, lui juste pour des injustes, afin de nous amener à Dieu, ayant été mis à mort quant à la chair, mais ayant été rendu vivant quant à l'Esprit, »

B. Il faut limiter la finalité de la mort du Christ à son œuvre d’expiation sur la croix, parce qu’il continue de travailler, par exemple, en faisant l’intercession pour son peuple. En plus, l’œuvre de jugement reste à faire.

Quel est l’enverdure de « tout est accompli » ? _____________________________________

II. QUANT AU SALUT DE L’HOMME

A. On ne peut rien ajouter.

1. La mort du Christ suffit à l’homme qui veut être sauvé (Hébreux 9:14 « combien plus le sang de Christ, qui, par un esprit éternel, s'est offert lui-même sans tache à Dieu, purifiera-t-il votre conscience des œuvres mortes, afin que vous serviez le Dieu vivant! » Hébreux 10:10, 14 « C'est en vertu de cette volonté que nous sommes sanctifiés, par l'offrande du corps de Jésus Christ, une fois pour toutes…Car, par une seule offrande, il a amené à la perfection pour toujours ceux qui sont sanctifiés. »)

2. Cette vérité s’oppose au légalisme, sous ses différentes formes, qui enseigne qu’il faut ajouter des œuvres à la foi en Christ pour être sauvé (Actes 15:5-7, 11 « 5Alors quelques-uns du parti des pharisiens, qui avaient cru, se levèrent, en disant qu'il fallait circoncire les païens et exiger l'observation de la loi de Moïse. 6Les apôtres et les anciens se réunirent pour examiner cette affaire. 7Une grande discussion s'étant engagée, Pierre se leva, et leur dit: Hommes frères, vous savez que dès longtemps Dieu a fait un choix parmi vous, afin que, par ma bouche, les païens entendissent la parole de l'Évangile et qu'ils crussent… 11Mais c'est par la grâce du Seigneur Jésus que nous croyons être sauvés, de la même manière qu'eux. ») Que faut-il ajouter a la mort du Christ si nous voulons être sauvés ? ___________________

B. On ne peut rien ajouter

1. La mort du Christ est la seule façon par laquelle l’homme peut être réconcilié avec Dieu (Actes 4:12 « Il n'y a de salut en aucun autre; car il n'y a sous le ciel aucun autre nom qui ait été donné parmi les hommes, par lequel nous devions être sauvés. »), parce qu’elle est le seul moyen que Dieu a prévu pour l’homme perdu (Jean 3:16). Comparez l’enseignement exclusif de Jean 14:6.

2. Cette vérité s’oppose à l’universalisme, qui, en imaginant qu’il y a d’autres chemins qui mènent à Dieu, ou bien, que Dieu pourvoira au salut des hommes par un autre moyen que la mort du Christ, nie la nécessité de la foi en Christ pour le salut.

C. On ne peut pas la répéter

1. Les Catholiques croient que la messe est non seulement une commémoration, mais une répétition du sacrifice de la croix.

2. On se demande d’où vient cette doctrine, vu que la Bible dit si explicitement que Christ est mort « une fois pour toutes. » Le mot utilisé dans les versets dans l’épître aux Hébreux, , ephapax, veut dire exactement cela : une fois pour toutes.

Quel est le seul moyen d’être réconcilié avec Dieu ? __________________________________$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('d87e4381-60e0-52d6-b427-10833777f8b2:23', 'd87e4381-60e0-52d6-b427-10833777f8b2', 23, $bl$LA MORT DU CHRIST - PRATIQUES$bl$, $bl$I. LE BUT PRATIQUE DE LA MORT DU CHRIST

A. « Le grand but pratique de la croix était de nous amener à une vie sainte » - Montgomery

B. Cette vie sainte est caractérisée par :

1. La justice de la loi (Romains 8:3-4 « Car-chose impossible à la loi, parce que la chair la rendait sans force, -Dieu a condamné le péché dans la chair, en envoyant, à cause du péché, son propre Fils dans une chair semblable à celle du péché, 4et cela afin que la justice de la loi fût accomplie en nous, qui marchons, non selon la chair, mais selon l'esprit. » cf. 10:4 « car Christ est la fin de la loi, pour la justification de tous ceux qui croient. »)

2. La justice (1 Pierre 2:24 « lui qui a porté lui-même nos péchés en son corps sur le bois, afin que morts aux péchés nous vivions pour la justice; lui par les meurtrissures duquel vous avez été guéris. »)

3. La sainteté (Colossiens 1:22 « pour vous faire paraître devant lui saints, irrépréhensibles et sans reproche, » Ephésiens 5:25-27 « Maris, aimez vos femmes, comme Christ a aimé l'Église, et s'est livré lui-même pour elle, 26afin de la sanctifier par la parole, après l'avoir purifiée par le baptême d'eau, 27afin de faire paraître devant lui cette Église glorieuse, sans tache, ni ride, ni rien de semblable, mais sainte et irrépréhensible. »)

4. La consécration totale à Christ (2 Corinthiens 5:15 « et qu'il est mort pour tous, afin que ceux qui vivent ne vivent plus pour eux-mêmes, mais pour celui qui est mort et ressuscité pour eux. »)

5. La persévérance (Hébreux 12:1-3 « Nous donc aussi, puisque nous sommes environnés d'une si grande nuée de témoins, rejetons tout fardeau, et le péché qui nous enveloppe si facilement, et courons avec persévérance dans la carrière qui nous est ouverte, 2ayant les regards sur Jésus, le chef et le consommateur de la foi, qui, en vue de la joie qui lui était réservée, a souffert la croix, méprisé l'ignominie, et s'est assis à la droite du trône de Dieu. 3Considérez, en effet, celui qui a supporté contre sa personne une telle opposition de la part des pécheurs, afin que vous ne vous lassiez point, l'âme découragée. »)

6. Le service (Hébreux 9:14 « combien plus le sang de Christ, qui, par un esprit éternel, s'est offert lui-même sans tache à Dieu, purifiera-t-il votre conscience des œuvres mortes, afin que vous serviez le Dieu vivant! »)

7. Fait à remarquer : chacune de ces pratiques est liée explicitement à la mort du Christ pour le croyant.

Quels sont les buts pratiques de la mort du Christ ? _________________________________

II. LE MOYEN PAR LEQUEL LA MORT DE CHRIST PRODUIT LA SANCTIFICATION DANS LA VIE DU CROYANT

A. En rapport avec Dieu

1. La mort du Christ nous a donné un libre accès auprès de Dieu (Hébreux 4:16 « Approchons-nous donc avec assurance du trône de la grâce afin d'obtenir miséricorde et de trouver grâce, pour être secourus dans nos besoins. » 10:19-22 « 19Ainsi donc, frères, puisque nous avons, au moyen du sang de Jésus, une libre entrée dans le sanctuaire 20par la route nouvelle et vivante qu'il a inaugurée pour nous au travers du voile, c'est-à-dire, de sa chair, 21et puisque nous avons un souverain sacrificateur établi sur la maison de Dieu, 22approchons-nous avec un cœur sincère, dans la plénitude de la foi, les cœurs purifiés d'une mauvaise conscience, et le corps lavé d'une eau pure. »)

2. Jésus, à cause de sa mort et de sa résurrection, a reçu le Saint-Esprit du Père, et la répandu sur les croyants (Actes 2:33 « cet homme, livré selon le dessein arrêté et selon la prescience de Dieu, vous l'avez crucifié, vous l'avez fait mourir par la main des impies. » cf. Jean 16:6-7 « Mais, parce que je vous ai dit ces choses, la tristesse a rempli votre cœur. 7Cependant je vous dis la vérité: il vous est avantageux que je m'en aille, car si je ne m'en vais pas, le consolateur ne viendra pas vers vous; mais, si je m'en vais, je vous l'enverrai. »)

## Qu’est-ce que la mort du Christ produit auprès de Dieu et du Saint-Esprit ? ____________

______________________________________________________________________________

B. En rapport avec Christ

1. La croix nous sépare des œuvres mortes (Hébreux 9:14 « combien plus le sang de Christ, qui, par un esprit éternel, s'est offert lui-même sans tache à Dieu, purifiera-til votre conscience des œuvres mortes, afin que vous serviez le Dieu vivant! ») La vraie sainteté ne vient pas par les œuvres de la loi, mais elle ressort de l’union avec Christ.

2. La croix nous sépare du monde (Galate 6:14 « Pour ce qui me concerne, loin de moi la pensée de me glorifier d'autre chose que de la croix de notre Seigneur Jésus Christ, par qui le monde est crucifié pour moi, comme je le suis pour le monde! » Hébreux 13:12-14 « C'est pour cela que Jésus aussi, afin de sanctifier le peuple par son propre sang, a souffert hors de la porte. 13Sortons donc pour aller à lui, hors du camp, en portant son opprobre. 14Car nous n'avons point ici-bas de cité permanente, mais nous cherchons celle qui est à venir. »)

3. La mort du Christ, le juste pour les injustes, devient notre exemple (Philippiens 2:4-8; 1 Pierre 2:20-21 « En effet, quelle gloire y a-t-il à supporter de mauvais traitements pour avoir commis des fautes? Mais si vous supportez la souffrance lorsque vous faites ce qui est bien, c'est une grâce devant Dieu. 21Et c'est à cela que vous avez été appelés, parce que Christ aussi a souffert pour vous, vous laissant un exemple, afin que vous suiviez ses traces, »)

4. La mort du Christ pour nous produit en nous la gratitude (Galate 2:20 « J'ai été crucifié avec Christ; et si je vis, ce n'est plus moi qui vis, c'est Christ qui vit en moi; si je vis maintenant dans la chair, je vis dans la foi au Fils de Dieu, qui m'a aimé et qui s'est livré lui-même pour moi. »), qui nous pousse à vivre une vie sainte (1 Corinthiens 6:20 « Car vous avez été rachetés à un grand prix. Glorifiez donc Dieu dans votre corps et dans votre esprit, qui appartiennent à Dieu. »)

5. La mort du Christ nous rend capables de vivre une vie de sainteté, parce qu’elle nous unit à lui-même (Romains 6:1-14 « Que dirons-nous donc? Demeurerions-nous dans le péché, afin que la grâce abonde? 2Loin de là! Nous qui sommes morts au péché, comment vivrions-nous encore dans le péché? 3Ignorez-vous que nous tous qui avons été baptisés en Jésus Christ, c'est en sa mort que nous avons été baptisés? 4Nous avons donc été ensevelis avec lui par le baptême en sa mort, afin que, comme Christ est ressuscité des morts par la gloire du Père, de même nous aussi nous marchions en nouveauté de vie. 5En effet, si nous sommes devenus une même plante avec lui par la conformité à sa mort, nous le serons aussi par la conformité à sa résurrection, 6sachant que notre vieil homme a été crucifié avec lui, afin que le corps du péché fût détruit, pour que nous ne soyons plus esclaves du péché; 7car celui qui est mort est libre du péché. 8Or, si nous sommes morts avec Christ, nous croyons que nous vivrons aussi avec lui, 9sachant que Christ ressuscité des morts ne meurt plus; la mort n'a plus de pouvoir sur lui. 10Car il est mort, et c'est pour le péché qu'il est mort une fois pour toutes; il est revenu à la vie, et c'est pour Dieu qu'il vit. 11Ainsi vousmêmes, regardez-vous comme morts au péché, et comme vivants pour Dieu en Jésus Christ. 12Que le péché ne règne donc point dans votre corps mortel, et n'obéissez pas à ses convoitises 13Ne livrez pas vos membres au péché, comme des instruments d'iniquité; mais donnez-vous vous-mêmes à Dieu, comme étant vivants de morts que vous étiez, et offrez à Dieu vos membres, comme des instruments de justice. 14Car le péché n'aura point de pouvoir sur vous, puisque vous êtes, non sous la loi, mais sous la grâce. »)

a. L’idée fondamentale qui unit la mort du Christ avec la sanctification du croyant se trouve dans le deuxième verset : Nous sommes morts au péché ; alors, nous ne pouvons pas continuer à vivre dans le péché.

b. Les versets 3, 4a, 5a le précisent, en montrant que nous sommes morts au péché parce que nous nous sommes identifiés avec lui dans sa mort.

c. Les deux résultats de la mort au péché :

1) Objectivement, nous vivons « en nouveauté de vie, » savoir, dans la pleine puissance de la résurrection du Christ (vv. 4b, 5b). Cela est possible parce que l’un des buts de notre salut est de réduire la vieille nature pécheresse à l’impuissance (vv. 6-7).

2) Subjectivement, nous devons nous considérer « comme morts au péché et vivants pour Dieu en Jésus-Christ » (v. 11). Ayant cette pensée fermement à l’esprit, nous allons faire des démarches convenables à une sanctification pratique.

d. La suite logique des événements :

1) Nous sommes unis avec Christ ; nous sommes donc morts au péché (vv. 3-4a).

2) Nous sommes morts au péché ; nous vivons donc en nouveauté de vie (vv. 5, 8).

3) Nous vivons en nouveauté de vie ; nous devons donc nous sanctifier (vv. 11- 13).

## Expliquez le moyen par lequel la mort du Christ sanctifie le croyant :

______________________________________________________________________________

______________________________________________________________________________

______________________________________________________________________________

______________________________________________________________________________

______________________________________________________________________________

______________________________________________________________________________$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('d87e4381-60e0-52d6-b427-10833777f8b2:24', 'd87e4381-60e0-52d6-b427-10833777f8b2', 24, $bl$LEÇON 8 LA RESURRECTION DE CHRIST (1)$bl$, $bl$I. LA RESURRECTION DE CHRIST DANS L’ANCIEN TESTAMENT

A. Luc 24:26-27 « 6Ne fallait-il pas que le Christ souffrît ces choses, et qu'il entrât dans sa gloire? 27Et, commençant par Moïse et par tous les prophètes, il leur expliqua dans toutes les Écritures ce qui le concernait. » et 1 Corinthiens 15:4 « qu'il a été enseveli, et qu'il est ressuscité le troisième jour, selon les Écritures; » enseignent que l’Ancien Testament contient des prophéties concernant la résurrection du Christ, et comment il allait entrer dans sa gloire.

B. Alors, il est frappant de constater qu’il n’y a guère de prophéties de la résurrection du Christ dans l’Ancien Testament. Les versets qui peuvent s’y rapporter sont les suivants :

1. Genèse 22 « 1Après ces choses, Dieu mit Abraham à l'épreuve, et lui dit: Abraham! Et il répondit: Me voici! 2Dieu dit: Prends ton fils, ton unique, celui que tu aimes, Isaac; va-t'en au pays de Morija, et là offre-le en holocauste sur l'une des montagnes que je te dirai. 3Abraham se leva de bon matin, sella son âne, et prit avec lui deux serviteurs et son fils Isaac. Il fendit du bois pour l'holocauste, et partit pour aller au lieu que Dieu lui avait dit. 4Le troisième jour, Abraham, levant les yeux, vit le lieu de loin. 5Et Abraham dit à ses serviteurs: Restez ici avec l'âne; moi et le jeune homme, nous irons jusque-là pour adorer, et nous reviendrons auprès de vous. 6Abraham prit le bois pour l'holocauste, le chargea sur son fils Isaac, et porta dans sa main le feu et le couteau. Et ils marchèrent tous deux ensemble. 7Alors Isaac, parlant à Abraham, son père, dit: Mon père! Et il répondit: Me voici, mon fils! Isaac reprit: Voici le feu et le bois; mais où est l'agneau pour l'holocauste? 8Abraham répondit: Mon fils, Dieu se pourvoira lui-même de l'agneau pour l'holocauste. Et ils marchèrent tous deux ensemble. 9Lorsqu'ils furent arrivés au lieu que Dieu lui avait dit, Abraham y éleva un autel, et rangea le bois. Il lia son fils Isaac, et le mit sur l'autel, par-dessus le bois. 10Puis Abraham étendit la main, et prit le couteau, pour égorger son fils. 11Alors l'ange de l'Éternel l'appela des cieux, et dit: Abraham! Abraham! Et il répondit: Me voici! 12L'ange dit: N'avance pas ta main sur l'enfant, et ne lui fais rien; car je sais maintenant que tu crains Dieu, et que tu ne m'as pas refusé ton fils, ton unique. 13Abraham leva les yeux, et vit derrière lui un bélier retenu dans un buisson par les cornes; et Abraham alla prendre le bélier, et l'offrit en holocauste à la place de son fils. 14Abraham donna à ce lieu le nom de Jehova Jiré. C'est pourquoi l'on dit aujourd'hui: A la montagne de l'Éternel il sera pourvu. » Enseigne qu’Isaac était un type du Christ, et que ce qui lui est arrivé dans ce chapitre était une préfiguration de la mort et de la résurrection du Christ. Hébreux 11:19 confirme ce concept : « Abraham pensait que Dieu est puissant, même pour ressusciter les morts; aussi le recouvra-t-il par une sorte de résurrection. »

## Quelle est l’histoire dans l’Ancien Testament qui préfigure la résurrection du Christ ? ____

______________________________________________________________________________

2. Psaumes 16:8-11 « 8J'ai constamment l'Éternel sous mes yeux; Quand il est à ma droite, je ne chancelle pas. 9 Aussi mon cœur est dans la joie, mon esprit dans l'allégresse, Et mon corps repose en sécurité. 10Car tu ne livreras pas mon âme au séjour des morts, Tu ne permettras pas que ton bien-aimé voie la corruption. 11Tu me feras connaître le sentier de la vie; Il y a d'abondantes joies devant ta face, Des délices éternelles à ta droite. »

a. C’est le passage le plus clair dans l’Ancien Testament qui parle de la résurrection du Christ.

b. Bien que les Juifs à l’époque du Christ ne l’aient pas accepté comme une prophétie de la résurrection du Christ, on voit qu’il l’était en réalité :

1) Dans son contexte, le verset parle de David lui-même, l’auteur du psaume, mais et l’Ancien Testament (Jérémie 33:15-17 « En ces jours et en ce tempslà, Je ferai éclore à David un germe de justice; Il pratiquera la justice et l'équité dans le pays. 16En ces jours-là, Juda sera sauvé, Jérusalem aura la sécurité dans sa demeure; Et voici comment on l'appellera: L'Éternel notre justice. 17Car ainsi parle l'Éternel: David ne manquera jamais d'un successeur Assis sur le trône de la maison d'Israël; »), et le Nouveau Testament (Matthieu 1:1 « Généalogie de Jésus Christ, fils de David, fils d'Abraham. ») Font ressortir clairement que David était un type du Messie qui allait venir. Comparez Esaïe 11:1-10 « 1Puis un rameau sortira du tronc d'Isaï, Et un rejeton naîtra de ses racines. 2L'Esprit de l'Éternel reposera sur lui: Esprit de sagesse et d'intelligence, Esprit de conseil et de force, Esprit de connaissance et de crainte de l'Éternel. 3Il respirera la crainte de l'Éternel; Il ne jugera point sur l'apparence, Il ne prononcera point sur un ouï-dire. 4Mais il jugera les pauvres avec équité, Et il prononcera avec droiture sur les malheureux de la terre; Il frappera la terre de sa parole comme d'une verge, Et du souffle de ses lèvres il fera mourir le méchant. 5La justice sera la ceinture de ses flancs, Et la fidélité la ceinture de ses reins. 6Le loup habitera avec l'agneau, Et la panthère se couchera avec le chevreau; Le veau, le lionceau, et le bétail qu'on engraisse, seront ensemble, Et un petit enfant les conduira. 7La vache et l'ourse auront un même pâturage, Leurs petits un même gîte; Et le lion, comme le bœuf, mangera de la paille. 8Le nourrisson s'ébattra sur l'antre de la vipère, Et l'enfant sevré mettra sa main dans la caverne du basilic. 9Il ne se fera ni tort ni dommage Sur toute ma montagne sainte; Car la terre sera remplie de la connaissance de l'Éternel, Comme le fond de la mer par les eaux qui le couvrent. 10En ce jour, le rejeton d'Isaï Sera là comme une bannière pour les peuples; Les nations se tourneront vers lui, Et la gloire sera sa demeure. » - avec Apocalypse 22:16 « Moi, Jésus, j'ai envoyé mon ange pour vous attester ces choses dans les Églises. Je suis le rejeton et la postérité de David, l'étoile brillante du matin. »

Qui est l’objet du type de David ? ________________________________________________

2) Pierre, dans Actes 2:25-32 « 25Car David dit de lui: Je voyais constamment le Seigneur devant moi, Parce qu'il est à ma droite, afin que je ne sois point ébranlé. 26 Aussi mon cœur est dans la joie, et ma langue dans l'allégresse; Et même ma chair reposera avec espérance, 27Car tu n'abandonneras pas mon âme dans le séjour des morts, Et tu ne permettras pas que ton Saint voie la corruption. 28Tu m'as fait connaître les sentiers de la vie, Tu me rempliras de joie par ta présence. 29Hommes frères, qu'il me soit permis de vous dire librement, au sujet du patriarche David, qu'il est mort, qu'il a été enseveli, et que son sépulcre existe encore aujourd'hui parmi nous. 30Comme il était prophète, et qu'il savait que Dieu lui avait promis avec serment de faire asseoir un de ses descendants sur son trône, 31c'est la résurrection du Christ qu'il a prévue et annoncée, en disant qu'il ne serait pas abandonné dans le séjour des morts et que sa chair ne verrait pas la corruption. 32C'est ce Jésus que Dieu a ressuscité; nous en sommes tous témoins. » - applique cette prophétie uniquement à Christ, montrant qu’il était impossible qu’on l’applique littéralement à David (v. 29). Il faut constater, alors, que dans le psaume Pierre a vu David comme une préfiguration du Christ. Cf. la déclaration de Paul dans Romains 1:3-4 « et qui concerne son Fils (né de la postérité de David, selon la chair, 4et déclaré Fils de Dieu avec puissance, selon l'Esprit de sainteté, par sa résurrection d'entre les morts), Jésus Christ notre Seigneur, »

3. Esaïe 53:10-12 « Il a plu à l'Éternel de le briser par la souffrance... Après avoir livré sa vie en sacrifice pour le péché, Il verra une postérité et prolongera ses jours; Et l'œuvre de l'Éternel prospérera entre ses mains. 11A cause du travail de son âme, il rassasiera ses regards; Par sa connaissance mon serviteur juste justifiera beaucoup d'hommes, Et il se chargera de leurs iniquités. 12C'est pourquoi je lui donnerai sa part avec les grands; Il partagera le butin avec les puissants, Parce qu'il s'est livré lui-même à la mort, Et qu'il a été mis au nombre des malfaiteurs, Parce qu'il a porté les péchés de beaucoup d'hommes, Et qu'il a intercédé pour les coupables. »

a. Ces versets semblent faire référence à la résurrection du Christ, surtout parce qu’ils se trouvent dans un contexte qui parle si explicitement de la mort du Christ.

b. Toutefois, « c’est un fait curieux que les écrivains du Nouveau Testament n’ont jamais fait appel à Esaïe 53:10-11 pour appuyer la résurrection de Jésus. » - Ladd

Dans quel sens Esaïe 53 s’applique à la résurrection ? _______________________________

4. Osée 6:2 « Il nous rendra la vie dans deux jours; Le troisième jour il nous relèvera, Et nous vivrons devant lui. »

a. La raison pour laquelle on y voit une mention de la résurrection du Christ est la phrase « Le troisième jour il nous relèvera, et nous vivrons devant lui. »

b. Cependant, dans le contexte il est clair qu’Osée parle du peuple de Dieu repentant, qui retourne à l’Eternel après avoir commis des péchés. Il serait très difficile d’interpréter ce passage comme une vraie prophétie de la résurrection du Christ.

II. LA RESURRECTION DES SAINTS DANS L’ANCIEN TESTAMENT

A. Par contre, la résurrection des saints est mentionnée assez souvent dans l’Ancien Testament.

1. Exode 3:6 « Et il ajouta: Je suis le Dieu de ton père, le Dieu d'Abraham, le Dieu d'Isaac et le Dieu de Jacob. Moïse se cacha le visage, car il craignait de regarder Dieu. » Comme il est expliqué par Jésus dans Matthieu 22:31-32 « Pour ce qui est de la résurrection des morts, n'avez-vous pas lu ce que Dieu vous a dit: 32Je suis le Dieu d'Abraham, le Dieu d'Isaac, et le Dieu de Jacob? Dieu n'est pas Dieu des morts, mais des vivants. »

2. Job. 19:26 « Quand ma peau sera détruite, il se lèvera; Quand je n'aurai plus de chair, je verrai Dieu. » Psaumes 49:16 « Mais Dieu sauvera mon âme du séjour des morts, Car il me prendra sous sa protection. -Pause. » Psaumes 73:24 « Tu me conduiras par ton conseil, Puis tu me recevras dans la gloire. » Parlent tous du fait qu’après la mort, le croyant verra Dieu.

3. 1Samuel 2:6b : « Il (l’Eternel) fait descendre au séjour des morts et il en fait remonter. »

4. Ezékiel 37:1-14, qui parle de la restauration d’Israël après l’exil, est souvent considéré comme un type de la résurrection du corps.

5. Osée 13:14 : « Je les rachèterai de la puissance du séjour des morts ; je les délivrerai de la mort. » Le contexte parle d’une délivrance du châtiment temporel ; mais Paul, dans 1 Corinthiens 15:54-55 « Lorsque ce corps corruptible aura revêtu l'incorruptibilité, et que ce corps mortel aura revêtu l'immortalité, alors s'accomplira la parole qui est écrite: La mort a été engloutie dans la victoire. 55O mort, où est ta victoire? O mort, où est ton aiguillon? » S’en sert comme une préfiguration de la résurrection du corps.

6. Esaïe 26:12 « Éternel, tu nous donnes la paix; Car tout ce que nous faisons, C'est toi qui l'accomplis pour nous. » et Daniel 12:2 « Plusieurs de ceux qui dorment dans la poussière de la terre se réveilleront, les uns pour la vie éternelle, et les autres pour l'opprobre, pour la honte éternelle. » sont les deux versets dans l’Ancien Testament qui expliquent le plus clairement la résurrection corporelle.

## _____ Vrai/Faux - La résurrection corporelle n’est jamais mentionnée dans l’Ancien

Testament.

B. Cet espoir était maintenu face à une autre pensée, largement répandue à l’époque, surtout chez les Grecs, qu’il n’y avait plus d’existence personnelle après la mort - Job. 7:7-10 « Souviens-toi que ma vie est un souffle! Mes yeux ne reverront pas le bonheur. 8 L'œil qui me regarde ne me regardera plus; Ton œil me cherchera, et je ne serai plus. 9Comme la nuée se dissipe et s'en va, Celui qui descend au séjour des morts ne remontera pas; 10Il ne reviendra plus dans sa maison, Et le lieu qu'il habitait ne le connaîtra plus. » Jobs 14:14 « Si l'homme une fois mort pouvait revivre, J'aurais de l'espoir tout le temps de mes souffrances, Jusqu'à ce que mon état vînt à changer. » Psaumes 88:5-6, 11-13 « Je suis mis au rang de ceux qui descendent dans la fosse, Je suis comme un homme qui n'a plus de force. Je suis étendu parmi les morts, Semblable à ceux qui sont tués et couchés dans le sépulcre, A ceux dont tu n'as plus le souvenir, Et qui sont séparés de ta main…Est-ce pour les morts que tu fais des miracles? Les morts se lèvent-ils pour te louer? Pause. Parle-t-on de ta bonté dans le sépulcre, De ta fidélité dans l'abîme? Tes prodiges sont-ils connus dans les ténèbres, Et ta justice dans la terre de l'oubli? » Cf. 1 Th. 4:13 « Nous ne voulons pas, frères, que vous soyez dans l'ignorance au sujet de ceux qui dorment, afin que vous ne vous affligiez pas comme les autres qui n'ont point d'espérance. » les païens qui n’ont aucun espoir.

C. Ce que les écrivains de l’Ancien Testament n’ont apparemment pas encore compris c’est que la résurrection des saints est liée à la résurrection de leur Messie. Paul l’explique clairement dans 1 Corinthiens 15:20-23 « Mais maintenant, Christ est ressuscité des morts, il est les prémices de ceux qui sont morts. 21Car, puisque la mort est venue par un homme, c'est aussi par un homme qu'est venue la résurrection des morts. 22Et comme tous meurent en Adam, de même aussi tous revivront en Christ, 23mais chacun en son rang. Christ comme prémices, puis ceux qui appartiennent à Christ, lors de son avènement. » et négativement aux versets 16-18 « 16Car si les morts ne ressuscitent point, Christ non plus n'est pas ressuscité. 17Et si Christ n'est pas ressuscité, votre foi est vaine, vous êtes encore dans vos péchés, 18et par conséquent aussi ceux qui sont morts en Christ sont perdus. »

A qui la résurrection des saints est-elle liée ? _______________________________________$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('d87e4381-60e0-52d6-b427-10833777f8b2:25', 'd87e4381-60e0-52d6-b427-10833777f8b2', 25, $bl$LA RESURRECTION DE CHRIST (2)$bl$, $bl$I. LA RESURRECTION DE CHRIST DANS LES QUATRE EVANGILES

A. (Matthieu 28; Marc 16; Luc 24; Jean 20-21) une étude soigneuse des récits montre que plusieurs éléments, y compris ceux qui sont les plus importants, sont communs à chacun des quatre évangiles :

1. Il était dimanche matin.

2. Quelques femmes ont été les premières à visiter le tombeau.

3. La pierre avait été déjà roulée.

4. Quelqu’un dans la tombe leur (ou bien, lui) dit que Jésus n’était pas là.

5. Elles s’éloignent du tombeau.

6. Jésus apparaît à certains groupes et individus.

Quels sont les éléments communs à chacun des évangiles ? ____________________________

______________________________________________________________________________

B. Les désaccords

1. « La plupart des désaccords ne sont pas importants, et ils peuvent être résolus sans grandes difficultés si on tient compte des points de vue différents des écrivains et des sources diverses de leur information. » - C. Brown

2. « Les désaccords sont relativement négligeables, et peuvent être harmonisés sans beaucoup de difficulté. Leur existence pourrait en fait renforcer la crédibilité des rapports en empêchant toute suggestion de collusion entre les divers témoins. - Pinnock

II. L’IMPORTANCE HISTORIQUE DE LA RESURRECTION DE CHRIST

A. La déclaration et l’explication de la résurrection se retrouvent par tout dans le reste du Nouveau Testament

1. C’est la première chose dont parle le livre des Actes (1:3 « Après qu'il eut souffert, il leur apparut vivant, et leur en donna plusieurs preuves, se montrant à eux pendant quarante jours, et parlant des choses qui concernent le royaume de Dieu. »)

2. C’est le point principal du premier sermon chrétien (Actes 2:24-32 « 24Dieu l'a ressuscité, en le délivrant des liens de la mort, parce qu'il n'était pas possible qu'il fût retenu par elle. 25Car David dit de lui: Je voyais constamment le Seigneur devant moi, Parce qu'il est à ma droite, afin que je ne sois point ébranlé. 26 Aussi mon cœur est dans la joie, et ma langue dans l'allégresse; Et même ma chair reposera avec espérance, 27Car tu n'abandonneras pas mon âme dans le séjour des morts, Et tu ne permettras pas que ton Saint voie la corruption. 28Tu m'as fait connaître les sentiers de la vie, Tu me rempliras de joie par ta présence. 29Hommes frères, qu'il me soit permis de vous dire librement, au sujet du patriarche David, qu'il est mort, qu'il a été enseveli, et que son sépulcre existe encore aujourd'hui parmi nous. 30Comme il était prophète, et qu'il savait que Dieu lui avait promis avec serment de faire asseoir un de ses descendants sur son trône, 31c'est la résurrection du Christ qu'il a prévue et annoncée, en disant qu'il ne serait pas abandonné dans le séjour des morts et que sa chair ne verrait pas la corruption. 32C'est ce Jésus que Dieu a ressuscité; nous en sommes tous témoins. »)

3. La résurrection est mentionnée plus de cent fois dans les Actes, les épîtres et Apocalypse.

Quel est le point principal du premier sermon chrétien ? _____________________________

## Combien de fois la résurrection est-elle mentionnée dans le Nouveau Testament ? ________

B. La réalité de la résurrection est confirmée par l’histoire de l’église.

1. La transformation des apôtres :

a. Il est évident que les apôtres n’ont pas bien compris l’enseignement de Jésus qu’il devait mourir et ressusciter le troisième jour (Matthieu 16:21-23 « Dès lors Jésus commença à faire connaître à ses disciples qu'il fallait qu'il allât à Jérusalem, qu'il souffrît beaucoup de la part des anciens, des principaux sacrificateurs et des scribes, qu'il fût mis à mort, et qu'il ressuscitât le troisième jour. 22Pierre, l'ayant pris à part, se mit à le reprendre, et dit: A Dieu ne plaise, Seigneur! Cela ne t'arrivera pas. 23Mais Jésus, se retournant, dit à Pierre: Arrière de moi, Satan! tu m'es en scandale; car tes pensées ne sont pas les pensées de Dieu, mais celles des hommes. »)

b. Ils croyaient plutôt que Jésus était le type de Messie que les Juifs s’attendaient à cette époque, à savoir un libérateur politique qui allait chasser les Romains et rétablir le royaume d’Israël (Jean 6:15 « Et Jésus, sachant qu'ils allaient venir l'enlever pour le faire roi, se retira de nouveau sur la montagne, lui seul. » Marc 10:35-37 « Les fils de Zébédée, Jacques et Jean, s'approchèrent de Jésus, et lui dirent: Maître, nous voudrions que tu fisses pour nous ce que nous te demanderons. 36Il leur dit: Que voulez-vous que je fasse pour vous? 37Accordenous, lui dirent-ils, d'être assis l'un à ta droite et l'autre à ta gauche, quand tu seras dans ta gloire. ») Cette espérance a été brisée par sa mort (Luc 24:19-21 « Quoi? leur dit-il. -Et ils lui répondirent: Ce qui est arrivé au sujet de Jésus de Nazareth, qui était un prophète puissant en œuvres et en paroles devant Dieu et devant tout le peuple, 20et comment les principaux sacrificateurs et nos magistrats l'on livré pour le faire condamner à mort et l'ont crucifié. 21Nous espérions que ce serait lui qui délivrerait Israël; mais avec tout cela, voici le troisième jour que ces choses se sont passées. ») Mais ses apparitions après sa résurrection l’ont rallumée (Actes 1:6 « Alors les apôtres réunis lui demandèrent: Seigneur, est-ce en ce temps que tu rétabliras le royaume d'Israël? »)

c. Néanmoins, à partir du jour de la Pentecôte, les apôtres prêchaient la résurrection du Christ, en dépit des persécutions.

## ______ Vrai/Faux - Les Juifs s’attendaient à cette époque, un libérateur politique qui allait

chasser les Romains et rétablir le royaume d’Israël.

2. La persévérance des croyants jusqu’au temps de Constantin :

a. A l’instar des apôtres, les anciens chrétiens tenaient fermes dans leur foi face aux persécutions qui devenaient de plus en plus dures.

b. Les deux dernières persécutions, aux temps de Décius (250-251 ap. J.C.) et de Dioclétien (303-313), se sont produites à travers tout l’empire romain, et ont fait des milliers de martyrs.

c. Pendant tout ce temps, la vérité centrale de la foi des chrétiens était la résurrection du Christ, ce qui prouvait qu’il était le seul vrai Dieu et sauveur. Est-il raisonnable de croire que tant de gens aient souffert volontairement pour une doctrine qui leur était douteuse ?

Quelle est la foi centrale des chrétiens ? ___________________________________________

3. Le fait que dimanche est devenu « le jour du Seigneur » (Apocalypse 1:10 « ) est inexp1iquable...si rien ne s’est passé originellement un dimanche. On se rappelle que l’église est née dans un milieu juif, où, s’il n’y avait pas de forte raison, une nouvelle fête importante aurait eu lieu le jour du sabbat, savoir le samedi.

III. L’IMPORTANCE DOCTRINALE DE LA RESURRECTION DE CHRIST

A. A l’égard de Dieu

1. Dieu est parfois décrit comme celui qui a ressuscité Jésus-Christ d’entre les morts (Galate 1:1 « Paul, apôtre, non de la part des hommes, ni par un homme, mais par Jésus Christ et Dieu le Père, qui l'a ressuscité des morts, » Hébreux 13:20 « Que le Dieu de paix, qui a ramené d'entre les morts le grand pasteur des brebis, par le sang d'une alliance éternelle, notre Seigneur Jésus »). Alors, si la résurrection n’est pas un fait historique, ceux qui la prêchent sont trouvés « faux témoins l’égard de Dieu » (1 Corinthiens 15:15).

2. La puissance de Dieu par laquelle il travaille en notre faveur est celle qu’il a « déployée en Christ, en le ressuscitant des morts » (Ephésiens 1:17-20 « afin que le Dieu de notre Seigneur Jésus Christ, le Père de gloire, vous donne un esprit de sagesse et de révélation, dans sa connaissance, 18et qu'il illumine les yeux de votre cœur, pour que vous sachiez quelle est l'espérance qui s'attache à son appel, quelle est la richesse de la gloire de son héritage qu'il réserve aux saints, 19et quelle est envers nous qui croyons l'infinie grandeur de sa puissance, se manifestant avec efficacité par la vertu de sa force. 20Il l'a déployée en Christ, en le ressuscitant des morts, et en le faisant asseoir à sa droite dans les lieux célestes, »). C’est une autre façon d’exprimer la vérité que la résurrection du Christ et notre résurrection (et la résurrection à une vie nouvelle [Romains 6:4-11 « 4Nous avons donc été ensevelis avec lui par le baptême en sa mort, afin que, comme Christ est ressuscité des morts par la gloire du Père, de même nous aussi nous marchions en nouveauté de vie. 5En effet, si nous sommes devenus une même plante avec lui par la conformité à sa mort, nous le serons aussi par la conformité à sa résurrection, 6sachant que notre vieil homme a été crucifié avec lui, afin que le corps du péché fût détruit, pour que nous ne soyons plus esclaves du péché; 7car celui qui est mort est libre du péché. 8Or, si nous sommes morts avec Christ, nous croyons que nous vivrons aussi avec lui, 9sachant que Christ ressuscité des morts ne meurt plus; la mort n'a plus de pouvoir sur lui. 10Car il est mort, et c'est pour le péché qu'il est mort une fois pour toutes; il est revenu à la vie, et c'est pour Dieu qu'il vit. 11Ainsi vous-mêmes, regardez-vous comme morts au péché, et comme vivants pour Dieu en Jésus Christ »], et la résurrection future de notre corps) sont intimement liées.

Par quel moyen Jésus est ressuscité de la mort ? ____________________________________

B. A l’égard du Christ

1. La résurrection est la preuve que Jésus est le Fils de Dieu :

a. Romains 1:4 « et déclaré Fils de Dieu avec puissance, selon l'Esprit de sainteté, par sa résurrection d'entre les morts), Jésus Christ notre Seigneur, »

b. « La résurrection de Jésus a confirmé tout ce qu’il a dit de lui-même »

(Montgomery). Matthieu 28:6 dit: « Il est ressuscité, comme il l’avait dit. » Voir Jean 10:17-18 « Le Père m'aime, parce que je donne ma vie, afin de la reprendre. 18Personne ne me l'ôte, mais je la donne de moi-même; j'ai le pouvoir de la donner, et j'ai le pouvoir de la reprendre: tel est l'ordre que j'ai reçu de mon Père. »

2. La résurrection est la preuve que Jésus est le Sauveur - Actes 3:26 « C'est à vous premièrement que Dieu, ayant suscité son serviteur, l'a envoyé pour vous bénir, en détournant chacun de vous de ses iniquités. » Actes 13:30-39 « 30Mais Dieu l'a ressuscité des morts. 31Il est apparu pendant plusieurs jours à ceux qui étaient montés avec lui de la Galilée à Jérusalem, et qui sont maintenant ses témoins auprès du peuple. 32Et nous, nous vous annonçons cette bonne nouvelle que la promesse faite à nos pères, 33Dieu l'a accomplie pour nous leurs enfants, en ressuscitant Jésus, selon ce qui est écrit dans le Psaume deuxième: Tu es mon Fils, Je t'ai engendré aujourd'hui. 34Qu'il l'ait ressuscité des morts, de telle sorte qu'il ne retournera pas à la corruption, c'est ce qu'il a déclaré, en disant: Je vous donnerai Les grâces saintes promises à David, ces grâces qui sont assurées. 35C'est pourquoi il dit encore ailleurs: Tu ne permettras pas que ton Saint voie la corruption. 36Or, David, après avoir en son temps servi au dessein de Dieu, est mort, a été réuni à ses pères, et a vu la corruption. 37Mais celui que Dieu a ressuscité n'a pas vu la corruption. 38Sachez donc, hommes frères, que c'est par lui que le pardon des péchés vous est annoncé, 39et que quiconque croit est justifié par lui de toutes les choses dont vous ne pouviez être justifiés par la loi de Moïse. » 1 Thessaloniciens 1:10 « et pour attendre des cieux son Fils, qu'il a ressuscité des morts, Jésus, qui nous délivre de la colère à venir. »

3. La résurrection est la preuve que Jésus est le Juge - Actes 10:40-42 « Dieu l'a ressuscité le troisième jour, et il a permis qu'il apparût, 41non à tout le peuple, mais aux témoins choisis d'avance par Dieu, à nous qui avons mangé et bu avec lui, après qu'il fut ressuscité des morts. 42Et Jésus nous a ordonné de prêcher au peuple et d'attester que c'est lui qui a été établi par Dieu juge des vivants et des morts. » Actes 17:31 « parce qu'il a fixé un jour où il jugera le monde selon la justice, par l'homme qu'il a désigné, ce dont il a donné à tous une preuve certaine en le ressuscitant des morts... »

4. La résurrection met le comble à l’exaltation de Jésus - Actes 2:32-33 « C'est ce Jésus que Dieu a ressuscité; nous en sommes tous témoins. 33Élevé par la droite de Dieu, il a reçu du Père le Saint Esprit qui avait été promis, et il l'a répandu, comme vous le voyez et l'entendez. » 1 Pierre 1:21 « qui par lui croyez en Dieu, lequel l'a ressuscité des morts et lui a donné la gloire, en sorte que votre foi et votre espérance reposent sur Dieu. » Ephésiens 1:20-21 « Il l'a déployée en Christ, en le ressuscitant des morts, et en le faisant asseoir à sa droite dans les lieux célestes, 21au-dessus de toute domination, de toute autorité, de toute puissance, de toute dignité, et de tout nom qui se peut nommer, non seulement dans le siècle présent, mais encore dans le siècle à venir. »

De quoi la résurrection est-elle preuve ? ___________________________________________

______________________________________________________________________________

______________________________________________________________________________

5. La prédication de l’évangile est centrée sur la résurrection du Christ :

a. Dans les Actes des Apôtres, tous les sermons de Pierre et de Paul mettent en relief le fait que Jésus est mort et ressuscité.

b. Voir Actes 4:2 « mécontents de ce qu'ils enseignaient le peuple, et annonçaient en la personne de Jésus la résurrection des morts. » où l’évangile est résumé par la résurrection des morts en la personne de Jésus, et le verset 33 « Les apôtres rendaient avec beaucoup de force témoignage de la résurrection du Seigneur Jésus. Et une grande grâce reposait sur eux tous. » Où l’évangile est résumé par la résurrection du Seigneur Jésus.

c. Fait à remarquer : la déclaration des apôtres, savoir que Jésus est ressuscité d’entre les morts, n’a jamais été niée ou contre dite par ceux qui les persécutaient.

d. Selon 1 Corinthiens 15:3-4, l’enseignement le plus important est que « Christ est mort pour nos péchés...enseveli, et il est ressuscité le troisième jour, selon les Ecritures. »

Quelle est la clé de la prédication de l’évangile ? ____________________________________

IV. L’IMPORTANCE PRATIQUE DE LA RESURRECTION DE CHRIST

A. Il faut croire en la résurrection du Christ pour être sauvé :

1. Romains 4:24 « c'est encore à cause de nous, à qui cela sera imputé, à nous qui croyons en celui qui a ressuscité des morts Jésus notre Seigneur, » Colossiens 2:12 « ayant été ensevelis avec lui par le baptême, vous êtes aussi ressuscités en lui et avec lui, par la foi en la puissance de Dieu, qui l'a ressuscité des morts. »

2. On connaît qu’il faut croire en Christ pour être sauvé. La question se pose : Que doiton croire? Romains 10:9 dit que « celui qui croit dans son cœur que Dieu a ressuscité le Seigneur Jésus des morts sera sauvé. »

Que faut-il croire pour être sauvé ? _______________________________________________

B. Trois aspects de la religion chrétienne qui sont liés à la résurrection du Christ.

1. La vie chrétienne - Romains 6:4-13 « 4Nous avons donc été ensevelis avec lui par le baptême en sa mort, afin que, comme Christ est ressuscité des morts par la gloire du Père, de même nous aussi nous marchions en nouveauté de vie. 5En effet, si nous sommes devenus une même plante avec lui par la conformité à sa mort, nous le serons aussi par la conformité à sa résurrection, 6sachant que notre vieil homme a été crucifié avec lui, afin que le corps du péché fût détruit, pour que nous ne soyons plus esclaves du péché; 7car celui qui est mort est libre du péché. 8Or, si nous sommes morts avec Christ, nous croyons que nous vivrons aussi avec lui, 9sachant que Christ ressuscité des morts ne meurt plus; la mort n'a plus de pouvoir sur lui. 10Car il est mort, et c'est pour le péché qu'il est mort une fois pour toutes; il est revenu à la vie, et c'est pour Dieu qu'il vit. 11Ainsi vous-mêmes, regardez-vous comme morts au péché, et comme vivants pour Dieu en Jésus Christ. 12Que le péché ne règne donc point dans votre corps mortel, et n'obéissez pas à ses convoitises. 13Ne livrez pas vos membres au péché, comme des instruments d'iniquité; mais donnez-vous vous-mêmes à Dieu, comme étant vivants de morts que vous étiez, et offrez à Dieu vos membres, comme des instruments de justice. » 8:11 « Et si l'Esprit de celui qui a ressuscité Jésus d'entre les morts habite en vous, celui qui a ressuscité Christ d'entre les morts rendra aussi la vie à vos corps mortels par son Esprit qui habite en vous. »

2. L’espérance - 1 Corinthiens 15:12-21 « 12Or, si l'on prêche que Christ est ressuscité des morts, comment quelques-uns parmi vous disent-ils qu'il n'y a point de résurrection des morts? 13S'il n'y a point de résurrection des morts, Christ non plus n'est pas ressuscité. 14Et si Christ n'est pas ressuscité, notre prédication est donc vaine, et votre foi aussi est vaine. 15Il se trouve même que nous sommes de faux témoins à l'égard de Dieu, puisque nous avons témoigné contre Dieu qu'il a ressuscité Christ, tandis qu'il ne l'aurait pas ressuscité, si les morts ne ressuscitent point. 16Car si les morts ne ressuscitent point, Christ non plus n'est pas ressuscité. 17Et si Christ n'est pas ressuscité, votre foi est vaine, vous êtes encore dans vos péchés, 18et par conséquent aussi ceux qui sont morts en Christ sont perdus. 19Si c'est dans cette vie seulement que nous espérons en Christ, nous sommes les plus malheureux de tous les hommes. 20Mais maintenant, Christ est ressuscité des morts, il est les prémices de ceux qui sont morts. 21Car, puisque la mort est venue par un homme, c'est aussi par un homme qu'est venue la résurrection des morts. » 1 Pierre 1:3 « Béni soit Dieu, le Père de notre Seigneur Jésus Christ, qui, selon sa grande miséricorde, nous a régénérés, pour une espérance vivante, par la résurrection de Jésus Christ d'entre les morts, »

3. La résurrection des chrétiens Ŕ 1 Corinthiens 6:14 « Et Dieu, qui a ressuscité le Seigneur, nous ressuscitera aussi par sa puissance. » 15:22-23 « 22Et comme tous meurent en Adam, de même aussi tous revivront en Christ, 23mais chacun en son rang. Christ comme prémices, puis ceux qui appartiennent à Christ, lors de son avènement. » 2 Corinthiens 4:14 « sachant que celui qui a ressuscité le Seigneur Jésus nous ressuscitera aussi avec Jésus, et nous fera paraître avec vous en sa présence. » Philippiens 3:21 « qui transformera le corps de notre humiliation, en le rendant semblable au corps de sa gloire, par le pouvoir qu'il a de s'assujettir toutes choses. »

Quels trois aspects de la religion chrétienne sont lies à la résurrection ? _________________

C. La croyance dans la résurrection du Christ distingue les vrais croyants des faux

1. La doctrine de la résurrection distingue le christianisme des autres religions. Voici le résumé de Pagels : « Jésus-Christ est ressuscité des morts. Avec cette déclaration, l’église chrétienne a commencé. Elle est, peut-être, l’élément fondamental de la foi chrétienne ; elle en est certainement le plus radical. D’autres religions célèbrent des cycles de la naissance et de la mort : Le christianisme insiste qu’à un moment historique unique, le cycle a été renversé, et un homme mort est revenu la vie ! Tertullien déclare que celui qui nie la résurrection corporelle un hérétique, et non un chrétien.

2. A la lumière de l’état actuel du monde, où si peu de gens croient dans la résurrection littérale du Christ, il est encore plus étonnant de constater que les arguments contre et les explications différentes de la résurrection littérale sont si faibles. Ils ne sont qu’au nombre de cinq :

a. Les récits de la résurrection dans le Nouveau Testament se contredisent : Voir les citations de Brown et de Pinnock à la page 44. Il est vrai que les récits ne sont pas mot à mot identiques ; il est aussi vrai qu’ils s’accordent dans tous les faits saillants.

b. Jésus n’est jamais mort ; plutôt il s’est évanoui et a failli mourir sur la croix. Ensuite, il a été revivifié par la froideur de la tombe et les soins de ses amis. Cette théorie est trop stupide pour être sérieusement considérée (Jean 19:33-34 « S'étant approchés de Jésus, et le voyant déjà mort, ils ne lui rompirent pas les jambes; 34mais un des soldats lui perça le côté avec une lance, et aussitôt il sortit du sang et de l'eau. »), mais elle réapparaît de temps en temps.

c. Jésus est mort, et n’est jamais revenu à la vie. Plutôt ses disciples ont volé le corps, et ont propagé l’idée qu’il a été ressuscité. C’est la fausse explication la plus ancienne (voir Matthieu 28:11-15 « 11Pendant qu'elles étaient en chemin, quelques hommes de la garde entrèrent dans la ville, et annoncèrent aux principaux sacrificateurs tout ce qui était arrivé. 12Ceux-ci, après s'être assemblés avec les anciens et avoir tenu conseil, donnèrent aux soldats une forte somme d'argent, 13en disant: Dites: Ses disciples sont venus de nuit le dérober, pendant que nous dormions. 14Et si le gouverneur l'apprend, nous l'apaiserons, et nous vous tirerons de peine. 15Les soldats prirent l'argent, et suivirent les instructions qui leur furent données. Et ce bruit s'est répandu parmi les Juifs, jusqu'à ce jour. »), Mais elle est invalidée par l’histoire subséquente des apôtres. Il est impossible de croire qu’ils se seraient exposés à tant de persécutions pour une idée qu’ils savaient être fausse.

d. La résurrection de Jésus est un symbole de la vérité que l’œuvre de Dieu dans le monde n’est jamais éteinte. C’est la vue des libéraux, qui disent aussi que quiconque se met à poursuivre l’œuvre de Jésus (décrite ordinairement comme l’agenda des libéraux du 20e siècle), vit une « vie de résurrection. » Cette vue tombe souvent dans l’altruisme désintéressé et séculier, ce qui n’est pas surprenant, étant donné qu’elle se concentre sur le monde présent, et ignore le monde à venir.

e. Jésus n’est pas revenu à la vie parce que les gens ne reviennent pas à la vie :

1) Cette idée forme la vraie base du reniement de la résurrection littérale de Jésus par les libéraux et les non-croyants :

a) Les libéraux y tiennent à cause « d’une philosophie non-biblique qui se trouve dans leurs théologies non-orthodoxes. » - Pinnock

b) Les non-croyants y tiennent à cause d’une philosophie positiviste et pseudo-scientifique qui dit, en effet, que les miracles ne se produisent pas, parce qu’ils violeraient les lois naturelles.

2) Et les chrétiens et les autres utilisent le même syllogisme de Paul :

a) Les morts ne ressuscitent pas.

b) Christ est mort.

c) Alors, Christ n’est pas ressuscité (1 Corinthiens 15:13, 16).

d) La différence, c’est que Paul et les chrétiens évangéliques rejettent la prémisse majeure (1 Corinthiens 15:20), tandis que les autres l’acceptent.

3) La réponse des chrétiens cette idée est toute simple : Quoi ! Vous semble-t-il incroyable que Dieu ressuscite les morts (Actes 26:8) ?

Citez les arguments contre la résurrection littérale : _________________________________

______________________________________________________________________________

______________________________________________________________________________$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('d87e4381-60e0-52d6-b427-10833777f8b2:26', 'd87e4381-60e0-52d6-b427-10833777f8b2', 26, $bl$L’ASCENSION ET LE MINISTERE ACTUEL DE CHRIST$bl$, $bl$I. LASCENSION DE CHRIST

A. Jésus 1ui-même a parlé du fait qu’il allait monter au ciel (Jean 6:62 « Et si vous voyez le Fils de l'homme monter où il était auparavant?... » 14:2-3 « Il y a plusieurs demeures dans la maison de mon Père. Si cela n'était pas, je vous l'aurais dit. Je vais vous préparer une place. 3Et, lorsque je m'en serai allé, et que je vous aurai préparé une place, je reviendrai, et je vous prendrai avec moi, afin que là où je suis vous y soyez aussi. » 20:17 « Jésus lui dit: Ne me touche pas; car je ne suis pas encore monté vers mon Père. Mais va trouver mes frères, et dis-leur que je monte vers mon Père et votre Père, vers mon Dieu et votre Dieu. »).

B. L’ascension du Christ a eu lieu 40 jours après la résurrection (Actes 1:3 « près qu'il eut souffert, il leur apparut vivant, et leur en donna plusieurs preuves, se montrant à eux pendant quarante jours, et parlant des choses qui concernent le royaume de Dieu. »)

C. Le récit de l’Ascension se trouve dans Actes 1:9-12 « Après avoir dit cela, il fut élevé pendant qu'ils le regardaient, et une nuée le déroba à leurs yeux. 10Et comme ils avaient les regards fixés vers le ciel pendant qu'il s'en allait, voici, deux hommes vêtus de blanc leur apparurent, 11et dirent: Hommes Galiléens, pourquoi vous arrêtez-vous à regarder au ciel? Ce Jésus, qui a été enlevé au ciel du milieu de vous, viendra de la même manière que vous l'avez vu allant au ciel. 12Alors ils retournèrent à Jérusalem, de la montagne appelée des oliviers, qui est près de Jérusalem, à la distance d'un chemin de sabbat. »

1. Il a été élevé « pendant qu’ils le regardaient. » (v. 9). Cela laisse entendre :

a. Que l’ascension était littérale et physique, et non, comme enseignent des libéraux, seulement un symbole de la haute position du Christ.

b. Qu’il y avait, pendant la période de temps que décrit le livre des Actes, des témoins oculaires de l’ascension du Christ.

_____ Vrai/Faux - L’ascension était un symbole de la haute position du Christ.

2. Deux anges annoncent aux disciples que Jésus reviendra « de la même manière » qu’il est monté au ciel. Cette phrase, « de la même manière, » est interprétée de différentes façons :

a. Qu’il viendra dans une nuée (v. 9b; Luc 21:27 « Alors on verra le Fils de l'homme venant sur une nuée avec puissance et une grande gloire. » Apocalypse 1:7a « Voici, il vient avec les nuées. Et tout œil le verra, même ceux qui l'ont percé; »).

b. Qu’il viendra ouvertement et visiblement (v. 9a ; Apocalypse l:7b « et toutes les tribus de la terre se lamenteront à cause de lui. Oui. Amen! »).

c. Qu’il viendra à la montagne des oliviers (v. 12; Zacharie 14:4 « Ses pieds se poseront en ce jour sur la montagne des oliviers, Qui est vis-à-vis de Jérusalem, du côté de l'orient; La montagne des oliviers se fendra par le milieu, à l'orient et à l'occident, Et il se formera une très grande vallée: Une moitié de la montagne reculera vers le septentrion, Et une moitié vers le midi. »).

Qu’est-ce que cela veut dire ; « de la même manière » ? ______________________________

______________________________________________________________________________

D. L’Ascension du Christ faisait partie de la prédication des apôtres (Actes 2:33-34 « Élevé par la droite de Dieu, il a reçu du Père le Saint Esprit qui avait été promis, et il l'a répandu, comme vous le voyez et l'entendez. 34Car David n'est point monté au ciel, mais il dit lui-même: Le Seigneur a dit à mon Seigneur: Assieds-toi à ma droite, »), et des déclarations de foi de l’église primitive.

E. Le résultat de l’Ascension est que Christ est comblé de gloire.

1. Ils s’asseoit à la droit de Dieu, comme l’accomplissement de Psaumes 110:1 « Assieds-toi à ma droite, Jusqu'à ce que je fasse de tes ennemis ton marchepied. »

2. Réflexion : La phrase « Dieu l’a souverainement élevé » dans Philippiens 2:9, se réfère-t-elle à la résurrection ou bien à l’Ascension du Christ ?

Quel était le résultat de l’ascension ? ______________________________________________

II. LE MINISTERE ACTUEL DE CHRIST

A. L’intercession

1. Son intercession assure le pardon de nos péchés. Il est notre avocat (1 Jean 2:1 « Mes petits enfants, je vous écris ces choses, afin que vous ne péchiez point. Et si quelqu'un a péché, nous avons un avocat auprès du Père, Jésus Christ le juste. »).

2. Son intercession assure la sécurité du croyant. « C'est aussi pour cela qu'il peut sauver parfaitement ceux qui s'approchent de Dieu par lui, étant toujours vivant pour intercéder en leur faveur. » (Hébreux 7:25).

B. Le secours. Quand vient la tentation, on peut recourir à Christ, qui nous comprend (Hébreux 4:15 « Car nous n'avons pas un souverain sacrificateur qui ne puisse compatir à nos faiblesses; au contraire, il a été tenté comme nous en toutes choses, sans commettre de péché. »), et veut alors nous aider surmonter les tentations (Hébreux 2:18 « car, ayant été tenté lui-même dans ce qu'il a souffert, il peut secourir ceux qui sont tentés. » Hébreux 4:16 « Approchons-nous donc avec assurance du trône de la grâce afin d'obtenir miséricorde et de trouver grâce, pour être secourus dans nos besoins. »).

C. La préparation de notre demeure éternelle.

1. Une preuve frappante de la divinité du Christ :

a. Dans Jean14:23 « Jésus lui répondit: Si quelqu'un m'aime, il gardera ma parole, et mon Père l'aimera; nous viendrons à lui, et nous ferons notre demeure chez lui. » c’est Christ qui nous prépare une place.

b. Dans Hébreux 11:16b « C'est pourquoi Dieu n'a pas honte d'être appelé leur Dieu, car il leur a préparé une cité. » c’est Dieu qui a préparé une cité pour les croyants.

2. La ville sainte sera prête pour l’habitation des saints après le dernier jugement (Apocalypse 21:2 « Et je vis descendre du ciel, d'auprès de Dieu, la ville sainte, la nouvelle Jérusalem, préparée comme une épouse qui s'est parée pour son époux. »)

D. La construction de l’ég1ise

1. « Je bâtirai mon église » (Matthieu 16:18). Cf. Ephésiens 2:21 « En lui tout l'édifice, bien coordonné, s'élève pour être un temple saint dans le Seigneur. »

2. Le moyen par lequel il fait son travail dans l’église est en la nourrissant et en prenant soin d’elle (Ephésiens 5:29 « Car jamais personne n'a haï sa propre chair; mais il la nourrit et en prend soin, comme Christ le fait pour l'Église, »). Si « nourrir » se réfère à sa parole, « prendre soin » semble se référer à la protection. Voir 1 Thessaloniciens 2:7 « mais nous avons été pleins de douceur au milieu de vous. De même qu'une nourrice prend un tendre soin de ses enfants, » où se trouve le seul autre emploi de ce mot dans le Nouveau Testament.

3. Son but est de la perfectionner en sainteté (Ephésiens 5:25-27 « Maris, aimez vos femmes, comme Christ a aimé l'Église, et s'est livré lui-même pour elle, 26afin de la sanctifier par la parole, après l'avoir purifiée par le baptême d'eau, 27afin de faire paraître devant lui cette Église glorieuse, sans tache, ni ride, ni rien de semblable, mais sainte et irrépréhensible. »).

## Expliquer la pérégrination ministérielle du Christ entre sa résurrection et son ascension :

______________________________________________________________________________

______________________________________________________________________________

______________________________________________________________________________

______________________________________________________________________________

______________________________________________________________________________

______________________________________________________________________________$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('d87e4381-60e0-52d6-b427-10833777f8b2:27', 'd87e4381-60e0-52d6-b427-10833777f8b2', 27, $bl$CHRIST LE LIBERATEUR$bl$, $bl$Ce qui suit n’est pas une exposition exhaustive de la christologie des théologiens de la libération. C’est plutôt une présentation de la compréhension de deux d’entre eux, Segundo Galilea, un prêtre de Chili, et Jon Sobrino, professeur de philosophie et de théologie à une université d’El Salvador, et l’écrivain principal parmi les théologiens de la libération au sujet de la christologie.

I. LA CHRISTOLOGIE DE SEGUNDO GALILEA

A. Le système mondial actuel correspond au système mondial du temps du Christ

1. Les Hérodiens, qui étaient alliés avec les Romains, et qui abusaient du système socioreligieux pour leur propre compte, correspondent aux oligarchies latinoaméricaines.

2. Les Esséniens, qui étaient séparés de la société générale, et qui vivaient dans leurs propres communautés religieuses dans le désert correspondent aux sectes chrétiennes de nos jours qui ignorent les dimensions sociopolitiques de la foi.

3. Les Zélotes, qui cherchaient l’indépendance par moyen de la subversion, correspondent aux mouvements révolutionnaires en Amérique latine.

B. Jésus n’était ni Essénien, ni Zélote

1. « C’est un fait important que l’on a souvent associé Jésus avec les Zélotes et les Esséniens. Toutefois, aujourd’hui on peut prouver, incontestablement, qu’il n’a pas participé à aucun de ces mouvements. »

2. Jésus était un juif de son temps, qui avait alors les mêmes désirs de n’importe quel autre juif, mais, son message ne comporte rien de temporel ou de politique :

a. Il a refusé de devenir un leader politique.

b. « Jésus était fondamentalement un leader religieux qui annonçait le royaume de Dieu comme un message religieux. »

C. La nature de la libération de Jésus :

1. « Avant tout, nous devons la chercher dans la nature même du message du Christ…Dans ce sens, le message religio pastoral de Jésus a donné naissance à un dynamisme de changement social pour son temps et pour tous les temps à venir. »

2. « Les conséquences temporelles libératrices du message de Jésus dans la société de son temps découle du fait qu’il a semé dans le système romain la semence durable de la liberté et de la communauté. »

a. Premièrement, la proclamation du seul vrai Dieu met fin à toute idolâtrie. Elle défend l’idée que l’état peut être absolument souverain, et donc « détruit la base idéologique de son totalitarisme. »

b. Deuxièmement, le message de Jésus libère parce qu’il a appelé les pauvres pour qu’ils entrent dans son royaume d’une manière privilégiée « Il a proclamé même qu’il fallait devenir pauvre en esprit pour entrer dans le royaume » (Matthieu 5 :3 ; Luc 6 :20).

c. Troisièmement, le royaume de Jésus est universel. Alors, aucun groupe religieux ne peut dire qu’il faut qu’on lui appartienne pour être accepté par Dieu.

d. On constate que ces trois vérités libèrent les hommes et les femmes de la tyrannie de l’état, des riches, et de l’église, respectivement.

D. Les moyens de cette libération :

1. « Christ libère complètement, y compris de l’oppression temporelle Ŕ mais par des moyens non-politiques.

2. Le croyant actuel à la recherche de la justice et de la libération n’utilisera que des moyens dits prophétiques savoir l’instar des prophètes :

a. La dénonciation, au nom de l’Eternel, de toute injustice.

b. La proclamation : « Le royaume de Dieu est proche. Repentez-vous et croyez à la bonne nouvelle » (Marc 1 :15).

3. On ne se sert pas des moyens politiques pour les trois raisons suivantes :

a. Jésus ne s’en est pas servi, et il est notre exemple.

b. Jésus a résisté à la tentation de devenir le chef d’un royaume politique.

c. On tombe facilement dans le piège que « la fin justifie les moyens. »

E. Conclusion

1. « A mesure que les valeurs proposées dans les béatitudes pénètrent les cœurs des individus et de la société, elles condamneront n’importe quelle structure sociale incompatible avec cet idéal. »

2. « Sans être politicien, et sans vouloir prendre aucun leadership temporel, Jésus est le vrai libérateur dans le sens le plus profond du mot, y compris même les conséquences sociales. »

3. La doctrine du Christ comporte et l’évangile (comme il est compris par les évangéliques) et la libération de l’oppression temporelle.

II. LA CHRISTOLOGIE DE JON SOBRINO

A. Parce que chaque christologie est liée à la situation historique où elle a été formulée, la déclaration de Chalcédoine, formulée contre les hérétiques lors d’une lutte intellectuelle contre les hérétiques, n’est pas adéquate pour la situation actuelle en Amérique latine, où la lutte est pour la simple existence face à un système social oppressif.

B. Chaque christologie a besoin d’un point de départ objectif, et d’un point de départ subjectif.

1. Le point de départ subjectif de la christologie est « la foi comme une expérience vivante. » C’est une particularisation de l’une des idées distinctives de la théologie de la libération, que la pratique vient avant et chronologiquement et quant à son importance, la réflexion sur cette pratique, ce qui est la théologie.

2. Le point de départ objectif : Sobrino dit simplement : Ici, je propose le Jésus historique.

a. Il veut dire le Jésus des évangiles, aux dépens du Jésus ressuscité des Actes, des épîtres, et des déclarations de foi de l’église primitive, « Je veux dire la personne, la proclamation, l’activité, les attitudes et la mort par crucifixion de Jésus de Nazareth, au degré que tout cela peut être connu des textes du Nouveau Testament. »

b. Sobrino ajoute qu’il prône une christologie sans une sotériologie, afin d’empêcher que les aspects « religieux » (dans le sens péjoratif du mot) du christianisme usurpent le message de libération de Jésus ceux qui souffrent et qui sont opprimés dans le présent.

C. La proclamation de Jésus était eschatologique

1. Jésus a annoncé que le royaume de Dieu était proche :

a. Sobrino rejette l’idée qu’il s’agit de la fin chronologique de l’histoire.

b. Plutôt, le royaume de Dieu, caractérisé par la justice, est parmi nous, et alors il revient aux chrétiens de travailler pour réaliser plus complètement la manifestation de ce royaume dans le monde.

2. Les paroles et les actions de Jésus montrent toutes deux que le royaume de Dieu était arrivé :

a. « Jésus prêchait la bonne nouvelle que Dieu s’approchait des hommes en grâce et avec un amour libérateur, »

b. Ses actions, et surtout ses miracles, « étaient des signes de la présence de Dieu, ce qui est expérimenté concrètement comme la libération de n’importe quelle forme d’oppression. »

3. Le disciple de Jésus, alors, est quelqu’un qui a accepté Jésus inconditionnellement, et qui se met à faire ce que Jésus faisait, savoir « un service actif en faveur du royaume ; un effort consacré semblable à celui qu’il a, lui-même, fait. »

D. La doctrine traditionnelle du Christ est révisée

1. Le Fils de Dieu :

a. Sobrino nie que Christ était le fils éternel de Dieu dans le sens abstrait, comme étant un résultat de l’application de la philosophie grecque à la personnalité de Jésus,

b. Il exprime la filiation de Jésus dans les termes de relation. Sa relation de Dieu comme fils se voit dans sa confiance absolue en Dieu, et dans son obéissance à la mission que son père lui a confiée.

2. La mort du Christ :

a. « La croix présente une affirmation fondamentale au sujet de Dieu. Elle dit que sur la croix, Dieu est crucifié. Dieu souffre la mort du fils et prend toute la souffrance et la peine de l’histoire. Cette solidarité avec l’humanité révèle Dieu comme un Dieu d’amour d’une manière réelle et crédible, au lieu d’une manière idéaliste. Des abîmes ultimes du côté négatif de l’histoire, ce Dieu d’amour, par la croix, ouvre la possibilité d’espoir et d’un avenir. »

b. Sobrino dit que l’influence de la philosophie grecque sur le christianisme a eu pour résultat une diminution de l’importance de la croix vis-à-vis de la résurrection, et une perte de l’idée de la solidarité de Dieu avec les souffrances de l’homme. La foi chrétienne est donc devenue abstraite (les formulations christologiques basées sur un Christ ressuscité) au lieu d’être concrète (l’union avec Dieu dans son identification avec, et sa lutte contre la souffrance humaine à l’instar du Christ).

c. Il va sans dire que Sobrino ne considère pas la mort du Christ comme un sacrifice substitutionnel, et qu’il ne fait aucune mention d’une expiation objective.

3. La résurrection

a. La pensée de Sobrino concernant la résurrection est faible. Tandis, qu’il prend les récits de la vie et de la mort de Jésus comme des faits, quand il parle de la résurrection, il a recours aux théories critiques des libéraux. C’est le résultat de son point de départ explicite, savoir « le Jésus historique. »

b. Selon Sobrino, il y a trois aspects de la résurrection :

1) L’aspect historique Ŕ que le tombeau vide soit important. Il croit plutôt que ce qui est important, ce sont les apparitions de Jésus à ses disciples. Il hésite à choisir entre une explication littérale et une explication psychologique ou symbolique de ces apparitions.

2) L’aspect théologique :

a) La première chose que la résurrection affirme est quelque chose de très semblable aux efforts de 1’Ancien Testament de définir Dieu en termes historiques plutôt qu’en termes des caractéristiques abstraites…La nouvelle définition de Dieu est celui qui a ressuscité Jésus d’entre les morts…Dieu est défini comme une puissance libératrice, qui est devenue aussi un amour historique dans la croix de Jésus.

b) L’importance de la résurrection pour l’homme est que nous pouvons et devrions vivre comme de nouveaux êtres humains ressuscités ici-bas, dans l’histoire. Cette concentration sur le présent, aux dépens de l’espoir d’une vie éternelle, est typique de toute espèce de théologie libérale.

c) En réfléchissant sur la position privilégiée de Jésus, laquelle position il a obtenue de Dieu à cause de son obéissance et de son union avec Dieu, les anciens chrétiens ont progressivement formulé des doctrines du Christ de plus en plus exaltées : la transfiguration, le baptême, la naissance virginale, et enfin sa préexistence éternelle avec Dieu.

d) Le Nouveau Testament ne parle pas ordinairement de la divinité absolue de Jésus, mais plutôt il parle de sa relation avec Dieu.

3) L’aspect herméneutique

a) « Premièrement, l’expression la résurrection des morts…vient de la Bible, non du monde grec. La formulation grecque était « l’immortalité de l’âme. » La formulation biblique suggère la transformation totale de la personne et de l’histoire, Alors, la première condition herméneutique pour la compréhension de la résurrection de Jésus est un espoir dans une telle transformation, un espoir qui surmonte tous les éléments négatifs du monde. C’est un espoir dont la mort et l’injustice (le modèle biblique) plutôt que seulement un espoir au-delà de la mort et de l’injustice (le modèle grec). »

b) « Deuxièmement, saisir la signification de la résurrection présuppose que nous saisissons l’histoire comme une promesse, et que nous comprenons qu’il y a une mission. »

c. « Troisièmement et finalement, dans le Nouveau Testament les apparitions de Jésus ressuscité vont de paire avec une vocation, un appel une mission…La signification de la résurrection de Jésus ne peut pas être saisie à moins qu’on s’engage dans le service actif pour la transformation du monde perdu. »

## Faites résumer la connaissance que vous avez acquise à travers la Christologie :

______________________________________________________________________________

______________________________________________________________________________

______________________________________________________________________________

______________________________________________________________________________

______________________________________________________________________________

______________________________________________________________________________

______________________________________________________________________________

______________________________________________________________________________

______________________________________________________________________________

______________________________________________________________________________

______________________________________________________________________________

______________________________________________________________________________

______________________________________________________________________________$bl$);

insert into public.manual_books (id, title, author, category, description, published, sort) values ('6d134c17-ea08-5047-aae3-735b721701bd', $bl$Cours de christologie$bl$, $bl$Équipes Notre-Dame — Équipe satellite de formation chrétienne$bl$, 'course', null, true, 1151)
  on conflict (id) do update set title = excluded.title, author = excluded.author, category = excluded.category, description = excluded.description, published = excluded.published, sort = excluded.sort;
delete from public.manual_chapters where book_id = '6d134c17-ea08-5047-aae3-735b721701bd';
insert into public.manual_chapters (id, book_id, number, title, content) values ('6d134c17-ea08-5047-aae3-735b721701bd:1', '6d134c17-ea08-5047-aae3-735b721701bd', 1, $bl$INTRODUCTION$bl$, $bl$## POUR TOI, QUI EST JESUS-CHRIST ?

Si quelqu’un te demandait : Pour toi, qui est Jésus-Christ ? Que répondrais-tu ? Comment répondrais-tu ?

Tu te souviens de la réponse de Pierre à la question posée par Jésus à ses disciples : Et vous, que dites-vous ? Pour vous, qui suis-je ? Pierre lui a répondu : Tu es le Christ, le Fils du Dieu vivant.

Parler du Christ, c’est parler du cœur du christianisme. Transmettre la foi chrétienne c’est avant tout annoncer Jésus-Christ. Au centre de la catéchèse chrétienne, nous trouvons la personne de Jésus de Nazareth, le Fils unique du Père. C’est bien ce que nous enseigne le Catéchisme de l’Eglise catholique (CEC, 422-429).

Le Christ est donc le centre de la catéchèse chrétienne. Aussi, catéchiser revient à dévoiler dans la Personne du Christ tout le dessein éternel de Dieu [...] C’est chercher à comprendre la signification des gestes et des paroles du Christ, des signes réalisés par lui. Le but de l’eucharistie dominicale, c’est de mettre en communion avec Jésus-Christ : lui seul peut conduire à l’amour du Père dans l’Esprit et nous faire participer à la vie de la Trinité Sainte (CEC, 426).

Le Catéchisme nous enseigne qui est le Christ. Mais ce n’est pas suffisant. Le Pape François note que pour connaître réellement le Christ, il faut la prière, l’adoration et se reconnaître pécheur1.

Citant la Lettre aux Ephésiens, le Pape rappelle que le Christ doit habiter dans nos cœurs. C’est ce qui est capital. Et le Saint Père de poursuivre : Comment pouvons-nous connaître le Christ ? Comment pouvons-nous comprendre l’amour du Christ qui dépasse toute connaissance ?

Le Christ est présent dans l’Evangile. Lorsque nous lisons l’Evangile, nous connaissons le Christ. Et c’est ce que nous faisons tous. Du moins, nous écoutons l’Evangile lorsque nous allons à la Messe. L’étude du Catéchisme nous enseigne qui est le Christ. Mais ce n’est pas suffisant. Pour être capables de comprendre quelle est la largeur, la longueur, la hauteur et la profondeur du Christ, il est nécessaire tout d’abord, de prier, comme Paul, à genoux : « Père envoie-moi ton Esprit pour que je connaisse Jésus- Christ ».

Pour connaître Jésus -poursuit le Pape- il faut donc prier. Mais pas seulement. Il faut aussi adorer ce mystère qui dépasse toute connaissance car one peut connaître le Seigneur si l’on n’a pas l’habitude d’adorer et d’adorer en silence. Adorer. Si je ne me trompe, la prière d’adoration est celle que nous connaissons le moins ; celle que nous pratiquons le moins. Perdre du temps – j’emploie ce terme à dessein -devant le Seigneur, devant le mystère du Christ. Et le faire en silence. Dans le silence de l’adoration. C’est le Seigneur et moi je l’adore.

Enfin, pour connaître le Christ, la connaissance de soi est nécessaire. Il faut avoir l’habitude de nous accuser, de reconnaître que nous sommes pécheurs. On ne peut adorer – poursuit le Pape – sans se reconnaître pécheur. Pour entrer dans cette mer sans fond et sans rivage qu’est le mystère du Christ, cela est vraiment nécessaire. Pour résumer, il faut d’abord prier : « Père, envoie-moi ton Esprit pour qu’il me conduise à Jésus. Ensuite, il faut adorer le mystère, entrer dans le mystère par l’adoration. Enfin, il faut se reconnaître pécheur : « Je suis un homme aux lèvres impures ». Que le Seigneur nous donne cette grâce que Paul demandait pour les Ephésiens. Qu’il nous donne aussi cette grâce de connaître et de gagner le Christ.

Que signifie donc croire en Jésus-Christ aujourd’hui ? Sa vie, sa personne son style de vie, son destin me parlent-ils ?

Entrer dans le cœur de la foi au Christ suppose que l’on réponde à ces questions. Qu’est-ce donc que la Christologie ? De quoi traite donc la Christologie ? pourquoi son étude est-elle importante pour tout chrétien ?

La Christologie est une partie ou un domaine de la théologie catholique2. Elle étudie la personne et l’œuvre de Jésus, le Christ. C’est-à-dire sa nature divino-humaine, son Incarnation, la révélation de Dieu qu’il apporte, ses miracles, son enseignement, sa mort, sa résurrection, son ascension, son intercession en notre faveur, son titre de juge et de Tête de toute chose, sa centralité dans le dessein de salut de Dieu3.

Quelle est l’étymologie du terme Christologie ?

Christos, ce mot grec traduit le terme hébreu Messie, qui signifie Oint. Jésus est le messie, c’est-à-dire l’Oint de Dieu. Aussi, Christos est-il un des titres du Christ utilisé par la communauté chrétienne primitive pour exprimer sa foi en Jésus de Nazareth, sauveur de tous les hommes.

Logia, ce terme signifie étude, enseignement, traité, réflexion.

Aussi, le mot Christologie signifie-t-il l’étude et la réflexion concernant la personne de Jésus, son message, son action, sa mort et sa résurrection. C’est une réflexion menée à la lumière de la foi. Elle naît à l’intérieur de la communauté des Apôtres et des disciples qui ont vécu avec Jésus, cru en son témoignage. Elle croît, se développe et demeure vivante et efficace aujourd’hui.

La réflexion de la Christologie catholique est nécessaire. L’Eglise catholique est christocentrique. Elle a Jésus-Christ comme centre de son existence et de sa mission. C’est ce que nous dit la constitution dogmatique Lumen gentium sur l’Eglise : le Christ est la lumière des peuples. À cette union avec le Christ, lumière du monde, de qui nous procédons, par qui nous vivons, vers qui nous tendons, tous les hommes sont appelés4.

Le centre de la foi chrétienne est donc le Christ. Savoir qui est Jésus-Christ, connaître ce qu’il propose est l’authentique chemin pour s’engager envers lui jusqu’au bout, jusqu’à la mort. Le Christ est le centre de l’Histoire : on compte les années avant Jésus-Christ et après Jésus-Christ dans le monde entier.

La Christologie sous-tend la prédication de l’Eglise catholique. La mission de l’Eglise de tous les temps, c’est d’annoncer Jésus, le Christ. L’enseignement de l’Eglise veut promouvoir la rencontre personnelle avec le Christ vivant. Aussi est-il nécessaire de connaître Jésus-Christ pour le présenter de manière authentique à tout homme.

Le Messie est la grande espérance du peuple d’Israël dans l’Ancien Testament. Cette espérance est offerte à toute l’humanité avec la venue du Christ, lui qui a été promis pour accomplir cette espérance. Il s’est fait homme et est entré dans l’Histoire.

Mais il est aussi Dieu. Il est l’oint de Dieu. Ses œuvres révèlent qu’il est le Christ. Il révèle la volonté de Dieu : que toute l’humanité soit délivrée de l’esclavage et des ténèbres du péché. Il a écrasé la tête du serpent. Il a été l’exemple de l’obéissance à Dieu et a racheté l’homme en le rendant capable de retrouver la communion avec Dieu.

Dans cette Auberge d’Emmaüs/Cours, nous trouverons les tables ou chapitres suivants :

1) L’ACCES A JESUS PAR LE BIAIS DE L’ESPERANCE HISTORIQUE ET DE L’EXPERIENCE DE SALUT D’ISRAEL

2) LE MINISTERE PUBLIC DE JESUS DE NAZARETH

3) PASSION ET MORT DE JESUS DE NAZARETH

4) RESURRECTION ET ASCENSION DE JESUS, LE CHRIST

5) LE MYSTERE DE L’INCARNATION DU FILS DE DIEU

6) JESUS, LE CHRIST DANS LA FOI DE L’EGLISE

7) LES RELATIONS DE JESUS

8) MARIE, MERE DU FILS DE DIEU ET MERE DES HOMMES Le cours/Auberge d’Emmaüs de Christologie contient donc une réflexion sur Jésus, le Christ. Elle a pour objectif d’aider à répondre à la question posée par Jésus à ses disciples : Et vous, que dites-vous ? Pour vous, qui suis-je ?

## Notes

1 Homélie de la Messe matinale célébrée à la chapelle de la Maison Sainte Marthe, le 20 octobre 2016.
2 La Théologie se compose de divers traités : la Christologie, la théologie trinitaire, l’Ecclésiologie, la Mariologie, l’anthropologie théologique, la révélation. Comme le Christ, est le centre de la révélation, la Christologie est centrale pour justifier et légitimer l’étude des autres traités puisque tout parle de Jésus-Christ.
3 CHAMPLIN, R. N., Enciclopédia de Bíblia, teologia e filosofia, vol. 1, São Paulo, Editorial Hagnos, 2002.
4 LG, n°3.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('6d134c17-ea08-5047-aae3-735b721701bd:2', '6d134c17-ea08-5047-aae3-735b721701bd', 2, $bl$TABLE 1 — L’ACCES A JESUS PAR LE BIAIS DE L’ESPERANCE HISTORIQUE ET DE$bl$, $bl$## L’EXPERIENCE DE SALUT D’ISRAEL

En nous asseyant à cet table, nous désirons connaître son objectif. Pour comprendre Jésus, le Christ, sa personne, son message, son œuvre de salut, il importe de connaître le contexte religieux d’Israël. C’est dans ce contexte de foi et d’espérance d’Israël que Jésus et ses disciples ont vécu. C’est en reprenant leur chemin que nous pouvons mieux le connaître. C’est en voyant le développement de la révélation de Dieu dans l’histoire salvifique d’Israël et dans ses traditions que nous pouvons découvrir comment l’Ancien Testament est orienté vers Jésus mais aussi comment le Christ mène à son plein accomplissement la Loi et les Prophètes.

## 1.1. Les questions concernant Jésus de Nazareth

Les questions concernant Jésus de Nazareth, son histoire, sa personne, son œuvre et son message se sont posées dès les débuts de la communauté chrétienne. Lors de la Pentecôte, l’Esprit Saint donne un éclairage soudain et définitif aux disciples sur l’œuvre et la personne du Christ. Pierre conclut son discours, le jour de la Pentecôte, par la définition solennelle suivante : Que toute la maison d’Israël le sache donc avec certitude : Dieu l’a fait Seigneur (Kyrios) et Christ, ce Jésus que vous aviez crucifié (Act. 2, 36). A partir de ce jour-là, la communauté primitive commença à relire la vie de Jésus, sa mort et sa résurrection différemment. Tout apparut clairement. Comme si un voile était enlevé de devant ses yeux (cf. 2 Cor. 3, 16) Si l’Eglise n’était pas illuminée par l’Esprit Saint, elle ne pourrait pas pénétrer la profondeur du mystère de son Seigneur Jésus-Christ. Saint Paul en vient à affirmer : Personne n’est capable de dire : « Jésus est Seigneur » sinon dans l’Esprit Saint (1 Cor. 12, 3). Il attribue au Saint Esprit la connaissance du mystère du Christ qu’il a reçue comme il a été révélé à ses saints Apôtres et aux prophètes (cf. Eph. 3, 4-5). Il ajoute que les croyants seront capables de comprendre la largeur, la longueur, la hauteur, la profondeur et de connaître ce qui dépasse toute connaissance : l’amour du Christ. Ils ne le peuvent que s’ils sont fortifiés par l’Esprit (cf. Eph. 3, 16-19).

Dans l’évangile de Jean, Jésus lui-même annonce l’œuvre du Paraclet le concernant. Il recevra ce qui vient de Jésus pour le faire connaître aux disciples. Il leur rappellera tout ce qu’il a dit. Il les conduira dans la vérité tout entière sur ce qui concerne sa relation au Père. Il rendra témoignage à Jésus (cf. Jn. 16, 7-15).

Cela met en lumière le fait que dans le Nouveau Testament (NT), l’histoire de Jésus ne peut pas être pris comme une biographie, au sens moderne de ce terme. Les évangiles, inspirés par l’Esprit Saint, sont des témoignages de foi provenant des témoins privilégiés qui cherchent à susciter la foi en Jésus, comme Christ et Seigneur.

Lors du XVIIIe siècle, marqué par l’esprit des Lumières surgirent les questions suivantes : Le Jésus historique est-il le même que le Christ de la prédication des Apôtres et de l’Eglise ?Les évangiles sont-ils des récits historiques ou une invention des disciples de Jésus ?

De là est venu la division entre le « Jésus de l’histoire » et le « Christ de la foi » qui devait avoir un grand retentissement. Autrement dit, ce qui intéresse ce n’est pas de savoir qui est Jésus-Christ mais qui a été en réalité le Jésus de l’histoire.

Benoît XVI, dans son livre Jésus de Nazareth, constate avec une préoccupation pour la foi, que ce débat a donné l’impression que nous ne savions, en définitive, que peu de choses certaines sur Jésus et que c’est la foi des Apôtres et de l’Eglise qui a dessiné son visage. Autrement dit, le présupposé commun à tous ceux qui cherchaient le véritable Jésus, c’est qu’il fallait le chercher hors de l’Eglise, délier les bandelettes du dogme de l’Eglise. Pour eux, le témoignage qui a de la valeur, c’est le témoignage de l’histoire et non pas le témoignage apostolique de l’Eglise.

Benoît XVI a corrigé la méthode historico-critique. Il affirme que l’existence historique de Jésus de Nazareth est l’unique raison qui explique l’origine des évangiles. Ceux-ci sont, par nature, le « souvenir » d’individus au sein de la communauté chrétienne conduite par l’Esprit Saint. Il affirme qu’en ce sens la résurrection est l’évènement qui a réveillé ce « souvenir » de l’histoire de Jésus et qui a permis de pénétrer ce qui était arrivé, c’est-à-dire la relation entre les faits et les paroles du Seigneur.

On est convaincu, en Christologie catholique, que seule la foi de l’Eglise animée par l’Esprit Saint permet d’entrer en contact avec Jésus de Nazareth. Ce n’est qu’à travers elle que l’on remonte à sa source.

## 1.2. Relation entre l’Ancien et le Nouveau Testament

Rappelons que pour mieux connaître Jésus de Nazareth il faut le situer fondamentalement dans le contexte de la foi, de l’espérance historique et de l’expérience de salut d’Israël. L’AT n’est pas seulement nécessaire : il est essentiel pour comprendre la personne, le message et l’œuvre de Jésus dans le NT. C’est ce dont témoignent tous les livres du NT.

## 1.2.1 Jésus-Christ et l’Ancien Testament

Dans les évangiles – comme dans tout le NT, d’ailleurs – Jésus est présenté comme Celui en qui s’accomplissent les Ecritures. Jésus lui-même a confirmé cette interprétation en se référant aux Ecritures dans la synagogue de Nazareth (cf. Lc. 4, 14- 30). Dans sa prédication Jésus annonce que le Règne de Dieu est proche grâce à sa venue. De même, après Pâques, sur le chemin d’Emmaüs, Jésus montre à ses disciples la nécessité de connaître les Ecritures pour comprendre qu’elles sont orientées vers lui et qu’elles trouvent en lui leur accomplissement (cf. Lc. 24, 25-27. 44-45).

Enfin, il existe un consensus pour dire que Jésus de Nazareth a repris à son compte des titres présents dans l’Ecriture. Il s’est présenté comme Fils de David (Mc. 12, 35-37), Serviteur du Seigneur (Lc. 4, 16-30), Fils de l’homme (Lc. 12, 8).

Nous pouvons donner brièvement ici quelques caractéristiques de l’interprétation que Jésus donne à l’Ecriture en disant ceci :

➢ Jésus, lorsqu’il interprète l’Ecriture pour ce qui le concerne, indique clairement que ce qui a été annoncé par Moïse et les prophètes, trouve en lui son accomplissement (cf. Mt. 5, 17). De plus, il éclaire et donne sens à tous les épisodes de l’histoire d’Israël.

➢ Jésus, lorsqu’il utilise l’Ecriture, lors des tentations ou de ses discussions avec les scribes et les pharisiens par exemple, réaffirme que l’AT conserve sa valeur propre en fait de révélation (cf. Mc. 12, 29-31).

➢ Enfin, il faut noter la nouveauté de l’évènement Jésus-Christ. En relation avec l’Ecriture, Jésus révèle aussi par le pouvoir de sa parole et de son œuvre, le dépassement des schémas antérieurs. Ainsi, lors de la controverse sur le sabbat, l’idée de messie, de serviteur de Dieu et de Fils de l’homme trouventelles, en Jésus, une signification nouvelle et une réalisation définitive.

## 1.2.2. La communauté chrétienne primitive et l’Ancien Testament

L’AT a été, pour la communauté chrétienne primitive et les auteurs du NT, la principale source pour articuler ses convictions concernant Jésus, son message, son œuvre, sa mort et sa résurrection et mettre en lumière la nouveauté radicale de son mystère. Quelques textes permettent de voir que les chrétiens lisent l’AT à la lumière du Christ mort et ressuscité.

Dans l’évangile de Luc, le Ressuscité explique tout ce qui le concerne dans les Ecritures aux disciples d’Emmaüs (cf. Lc. 24, 32). Pierre, lors de son premier discours le jour de la Pentecôte, dit aux Israélites :

Il s’agit de Jésus le Nazaréen, homme que Dieu a accrédité auprès de vous en accomplissant par lui des miracles, des prodiges et des signes au milieu de vous, comme vous le savez vous-mêmes. Cet homme livré selon le dessein bien arrêté et la prescience de Dieu, vous l’avez supprimé en le clouant sur le bois par la main des impies. Mais Dieu l’a ressuscité en le délivrant des douleurs de la mort, car il n’était pas possible qu’elle le retienne en son pouvoir. En effet, c’est de lui que parle David dans le psaume : » Je voyais le Seigneur devant moi sans relâche : il est à ma droite, je suis inébranlable » (Act. 2, 22-25).

Paul lui aussi a recours aux Ecritures : Le Christ est mort pour nos péchés conformément aux Ecritures, et il fut mis au tombeau ; il est ressuscité le troisième jour conformément aux Ecritures (1 Cor. 15, 3). La catéchèse primitive fait elle aussi constamment référence à l’AT (cf. 1 Cor. 5, 6-8 ; 10, 1-11).

Le Catéchisme de l’Eglise Catholique rappelle que, dès les temps apostoliques, la Tradition de l’Eglise a lu l’AT à la lumière de son accomplissement en Jésus-Christ . beaucoup d’images et d’évènements de l’histoire de l’AT annoncent, de manière prophétique, ce qui arrivera à Jésus. Ainsi en va-t-il de l’image du Nouveau Moïse appliquée à Jésus, de celle de Jésus comme Grand-Prêtre préfigurée par Melchisédech ; du Serviteur souffrant d’Isaïe annonçant Jésus obéissant jusqu’à la mort de la Croix. Tout cela a permis de voir les œuvres de Dieu de l’Ancienne Alliance comme des préfigurations de ce que Dieu a réalisé, lorsque vint la plénitude des temps, en la personne de son Fils incarné (CEC, 128).

A. Amato met en lumière l’aspect de préparation de l’AT : Le NT, en proclamant que Jésus est le Christ, nous renvoie à l’AT. C’est à partir de l’AT que nous apprenons ce que signifie pour Jésus être Christ, Fils de David et Fils de Dieu, Fils de l’homme et Serviteur de Dieu et aussi expiation, réconciliation, salut et rédemption5.

Cet éclairage mutuel de l’AT et du NT :

a) Met en lumière le rôle de préparation de l’AT à la venue de Jésus-Christ ;

b) Evite de comprendre l’événement-Christ sans référence à l’AT ;

c) Met en relief les difficultés d’une interprétation littérale et immédiate de l’AT.

## 1.3. Le Dieu de la Promesse et le Peuple de l’Espérance

Le futur d’Israël a toujours été guidé par l’espérance de l’accomplissement des promesses de Dieu. Abraham entendit l’appel du Seigneur et partit comme le Seigneur le lui avait dit (cf. Gn. 12, 1-9), prenant appui uniquement sur les promesses de son Dieu. A partir de ce moment, Israël fut toujours un peuple pèlerin, espérant la réalisation de la promesse.

La relation entre Dieu et son peuple fut loin d’être harmonieuse et pacifique. L’histoire d’Israël est marquée par la tension permanente entre les promesses de Dieu et l’espérance de leur accomplissement futur. C’est dans la tension entre la rencontre et l’éloignement, entre l’expérience et la promesse - note B. Forte -que jaillit l’expression la plus profonde de l’âme de l’AT : le messianisme6. Le messianisme fut à même de conserver vivant le souvenir de la promesse de Dieu lors de toutes les époques de l’histoire d’Israël. Aussi, l’espérance messianique est-elle la colonne vertébrale de l’AT : il prend, au long de l’histoire d’Israël, différentes formes. On attend un messie qui soit prophète, roi, prêtre voire même Sagesse de Dieu.

## 1.3.1 Le messianisme prophétique

Moïse est le prototype du prophète. La Parole de la Promesse lui fut confiée de manière originale. Elle demeura vivante et efficace par le biais des prophètes lors des différentes époques de l’histoire du peuple. Fait partie de cette promesse l’annonce de la venue d’un nouveau prophète semblable à Moïse : Je ferai lever au milieu de leurs frères un prophète comme toi ; je mettrai dans sa bouche mes paroles, et il leur dira tout ce que je lui prescrirai (Dt. 18, 18).

Dans ce texte, Moïse lui-même met en exergue les principales caractéristiques du prophète :

a) Il est appelé personnellement par Dieu ;

b) Sa mission est de parler de la part de Dieu à son peuple et de parler de la part des hommes à Dieu.

L’espérance d’Israël prend diverses formes. Elle dépend des diverses situations historiques. Lors des périodes de paix et de tranquillité, cette espérance réveille la conscience du peuple de Dieu en Israël. A l’époque de l’exil, l’espérance est soutenue par l’annonce d’un prophète qui restaurera Israël, d’un prophète des derniers temps, de quelqu’un comme Elie (cf. Mal. 3, 23) ou comme un nouveau Moïse. Au temps de Jésus, dans le peuple juif apparaît la grande attente d’un nouveau messie qui soit un prophète, un prophète comme Moïse qui rétablirait la Loi de Dieu et établirait l’alliance définitive.

Le NT reconnaît Jésus non seulement comme un des prophètes du style de ceux de l’AT, mais comme l’Oint en qui Dieu accomplit toutes les prophéties (cf. Lc. 9, 8. 24, 44- 45).C’est dans ce sens que Benoît XVI souligne que Matthieu nous présente Jésus comme le nouveau Moïse, dans le sens profond que nous avons vu précédemment : la promesse d’un prophète relatée par le Deutéronome7.

## 1.3.2. Le Messianisme royal8

Dans l’AT, l’espérance du salut est étroitement liée à la descendance du roi David. Cette espérance s’enracine dans la promesse de Dieu à David, annoncée par le prophète Nathan : Ta maison et ta royauté subsisteront toujours devant moi, ton trône sera stable pour toujours (2 Sam. 7, 16).

Jérémie, lors des années qui précèdent la destruction de Jérusalem, annonce des temps nouveaux où Dieu suscitera pour David un Germe juste : il régnera en vrai roi, il agira avec intelligence, il exercera dans le pays le droit et la justice (Jr. 23, 5). Ezéchiel, prophète de l’exil, ne renonce pas à attendre un nouveau David (Ez. 37, 24 sqq ; 34, 23 ; 17, 22-24). Après l’exil, l’espérance du règne du Messie est comprise et annoncée comme un évènement eschatologique et universel qui est imminent.

Dans le NT, lors de l’Annonciation, l’Ange présente Jésus sous les traits d’un personnage royal qui renvoie à l’espérance du Messie-Roi de l’AT : Il sera grand, il sera appelé Fils du Très-Haut ; le Seigneur Dieu lui donnera le trône de David son père : il régnera pour toujours sur la maison de Jacob, et son règne n’aura pas de fin. (Lc. 1, 32- 33). La promesse de Zacharie 9, 9 est utilisée par Marc (11, 1-11) et citée littéralement par Matthieu et Jean pour faire comprendre les évènements du jour des rameaux : Dites à la fille de Sion : Voici ton roi qui vient vers toi, plein de douceur, monté sur une ânesse et un petit âne, le petit d’une bête de somme (Mt. 21, 5 ; cf. Jn. 12, 15)9.

## 1.3.3. Le Messianisme Sacerdotal10

On trouve, dans l’AT un courant messianique sacerdotal. Dans le NT, les chrétiens se sont servi de la figure sacerdotale pour exprimer leur expérience et leur foi en Jésus. Rappelons que, là-aussi, on a fait des ajustements par rapport à ce que portait l’AT :

a) Dans l’AT, depuis Moïse, le sacerdoce est étroitement lié à la tribu de Lévi. C’est pourquoi on parle de lévites. Ils doivent offrir le sacrifice. Dans le culte, ils exercent la médiation entre Dieu et son peuple (cf. Dt. 33, 8-11).

b) Lors de l’établissement de la monarchie, le roi demeure le vrai prêtre d’Israël (cf. Ps. 109 [110]). Son sacerdoce est un sacerdoce selon l’ordre de Melchisédech, Prêtre du Dieu Très-Haut : Tu es prêtre à jamais selon l'ordre du roi Melchisédech (Ps. 109 [110], 4 ; cf. Gn. 14, 17-20.

c) Après la chute de la monarchie, le sacerdoce commence à assumer des fonctions royales. Le grand-prêtre devient l’unique et authentique représentant du peuple et le véritable médiateur du salut (cf. Lv. 4, 3. 5. 16). Commence aussi à naître l’espérance d’un messie-prêtre. C’est ce que l’on voit chez Ezéchiel (40-48) et dans la vision de Zacharie (v. 520 Av. JC.) où Josué est présenté comme grand-prêtre (Za. 3, 1-7).

d) A. Amato écrit ce qui suit : Dans le siècle qui précède l’ère chrétienne naît à nouveau une espérance messianique liée à un Messie sacerdotal des derniers temps. Elle s’accomplira, en définitive, en Jésus-Christ, Fils de David, qui sera également prêtre éternel selon l’ordre de Melchisédech (cf. Hbx. 5, 10)11.

## 1.3.4. Le Messianisme apocalyptique

Il nous reste à examiner l’espérance d’un médiateur qui viendrait totalement d’En- Haut : C’est le messianisme de la figure d’une espérance pure, absolue, d’ une attente d’une intervention divine par excellence. Il justifie les attentes les plus radicales et, dans ce sens, les plus contradictoires aussi face au présent12.

## 1.3.4.1. L’Ange de Yahvé

De l’époque des patriarches à celle de l’exil, l’Ange de Yahvé est parfois identifié avec Yahvé lui-même. D’autres fois, il est distinct de lui mais agit en son nom. L’Ange de Yahvé a, comme mission de faire connaître la volonté et le salut de Dieu (cf. Ex. 3, 2) et aussi, d’intercéder auprès de lui (cf. Za. 1, 12). Après l’exil, il est l’objet de l’espérance messianique. C’est ce que l’on trouve dans le Livre de Malachie, écrit vers 740 Av. JC : Voici que j’envoie mon messager pour qu’il prépare le chemin devant moi ; et soudain viendra dans son Temple le Seigneur que vous cherchez. Le messager (l’Ange) de l’Alliance que vous désirez, le voici qui vient, – dit le Seigneur de l’univers (Mal. 3, 1).

## 1.3.4.2. La Sagesse de Dieu

La Sagesse est une autre figure de l’AT. Elle mène à la perception de Jésus comme Sagesse de Dieu, comme le dit. S. Paul (1 Cor. 1, 24-30). Grâce à la Sagesse, le salut se rend proche hic et nunc.

La Sagesse a des traits prophétiques (cf. Pr. 1, 20-23), sacerdotaux (cf. Pr. 9, 1-6) et royaux (cf. Pr. 8, 12-36). La Sagesse participe à la création du monde (cf. Sg. 9, 9 ; Pr. 3, 19-20 ; 8, 28-29). La médiation salvifique et la bienveillance de la Sagesse sont destinées à Israël et à toute l’humanité (cf. Sir. 24, 6-8 ; Sg. 10, 15). La Sagesse reçoit ainsi les traits messianiques d’un médiateur qui descendrait du ciel.

## 1.3.4.3. Le Fils de l’homme

Cette expression hébraïque est fréquente chez Ezéchiel. Elle désigne simplement l’homme, créature faible et mortelle. Chez Daniel, elle semble désigner un homme dont la condition dépasse la condition humaine, une figure céleste et apocalyptique (cf. Dn. 7, 2- 27). Ce mystérieux Fils de l’homme, d’origine céleste, est intronisé par Dieu comme roi. Il en reçoit un pouvoir universel et éternel. Chez les Synoptiques, Jésus s’attribue ce titre. Il évoque par là sa vie et son œuvre sur la terre (Mt. 8, 20 ; 11, 19), sa mort et sa résurrection (cf. Mc. 8, 31) mais aussi son retour glorieux et le jugement final qu’il prononcera (cf. Mc. 8, 38 ; 13, 26-27). Dans l’évangile de Jean, une nouvelle signification est mise sur les lèvres de Jésus. Il évoque sa pré-existence (cf. Jn. 3, 13 ; 6, 62)13.

## 1.4. Noms et titres de Jésus

Pour continuer à mettre en lumière la contribution apportée par l’AT au message christologique du NT, examinons quelques titres et noms qui désignent Jésus dans le NT : le nom de Jésus, Christ, Fils de Dieu et Seigneur.

1.4.1. Jésus Généralement, les noms bibliques contiennent une signification théologique. Il en va ainsi du nom de Jésus. Lors de l’annonciation, l’ange Gabriel demande à Joseph de donner à l’enfant le nom de Jésus. Il lui en explique la signification : c’est lui qui sauvera son peuple de ses péchés (Mt. 1, 21) Le nom de Jésus signifie, en Hébreu : Dieu sauve. Ce nom contient le nom de Dieu révélé autrefois à Moïse : Yahvé. Le salut que Dieu apporte à son peuple n’est pas seulement la libération de l’esclavage d’Egypte mais, plus fondamentalement, celle du péché.

Le Catéchisme de l’Eglise Catholique note : Ile nom de Jésus signifie que le nom même de Dieu est présent dans la Personne de son Fils (cf. ActI. 5, 41 ; 3 Jn. 7)14.

1.4.2. Christ Le mot Christ est la traduction du terme hébreu qui signifie Messie. Il signifie oint. En Israël, le terme Messie désigne ceux qui sont oints et donc consacrés par Dieu pour une mission déterminée. C’est le cas des rois et des prêtres et, dans certains cas, des prophètes.

Christ, Jésus est Prophète, Prêtre et Roi. En ce sens, le Catéchisme de l’Eglise Catholique nous aide à comprendre ce que nous avons exposé précédemment sur l’espérance messianique d’Israël lorsqu’il note : Jésus a accompli l’espérance messianique d’Israël dans sa triple fonction de prêtre, de prophète et de roi (CEC, n° 436).

Dans le NT Jésus est présenté dès sa naissance comme le Messie promis à Israël (cf. Lc. 2, 11). Lors de son baptême, il apparaît comme celui qui est consacré par Dieu : Jésus de Nazareth, Dieu lui a donné l’onction d’Esprit Saint et de puissance (Act. 10, 38). Les premiers chrétiens ont très vite identifié Jésus avec le Messe. Ce n’est pas le résultat d’un développement tardif : on le trouve déjà dans les formules exprimant le kérygme, dans les confessions de foi et les hymnes (cf. 1 Th. 1, 1 ; Ph. 2, 6-11).

Le terme Christ va en venir à désigner l’identité et l’activité de Jésus. Il va se transformer en un nom propre qui va le désigner : Jésus accomplit parfaitement la mission divine qu’il signifie (CEC, n°436).

1.4.3. Fils de Dieu15 Dans l’AT, ce titre est donné aux anges, au peuple élu (cf. Os. 11, 1) mais aussi à des personnages comme les rois (cf. Ps. 81 [82], 6 ; 2 Sam. 7, 14). Voire même au juste. Il indique la relation particulière entre Dieu et celui qu’il a élu.

Dans le NT, la voix qui se fait entendre du ciel lors du baptême et de la transfiguration de Jésus ainsi que la façon personnelle et intime avec laquelle Jésus s’adresse à Dieu comme à un Père ainsi que sa propre résurrection (cf. Ro. 1, 4 ; Gal. 1,

16) ont contribué à faire de cette expression un titre propre à Jésus.

Jésus accepte que Pierre le reconnaisse dans la foi comme le Christ, le Fils du Dieu vivant (Mt. 16, 16). Il répondra solennellement : Ce n’est pas la chair et le sang qui t’ont révélé cela, mais mon Père qui est aux cieux (Mt. 16, 17).

Cette révélation vient de Jésus lui-même comme le signale le Catéchisme de l’Eglise Catholique : Si Pierre a pu reconnaître le caractère transcendant de la filiation divine de Jésus Messie, c’est que celui-ci l’a nettement laissé entendre (CEC, n°443). Ce titre occupe une place centrale dans les évangiles. Ainsi, Marc commence et conclut son évangile en proclamant Jésus comme Fils de Dieu (cf. Mc. 1, 1 ; 15, 39). Il est surtout utilisé par Paul (cf. GalI. 1, 15-16) et Jean (cf. Jn. 20, 31).

La confession de Jésus comme Fils de Dieu sera dès le début (cf. 1 Th 1, 10) le centre de la foi apostolique (cf. Jn 20, 31) professée d’abord par Pierre comme fondement de l’Église (cf. Mt 16, 18)16. Ce que signifie cette confession de foi, W. Kasper le résume ainsi : La profession de foi en Jésus-Christ, Fils de Dieu est un résumé qui exprime l’essence et la spécificité de toute la foi chrétienne. Sans la profession de foi en Jésus, Fils de Dieu, il ne peut y avoir de foi chrétienne17.

## 1.4.4. Seigneur

Dans la Bible hébraïque, le nom de Yahvé, que Dieu avait révélé à Moïse et que les Juifs évitaient de prononcer par respect de sa transcendance - était transformé en Adonaï, Mon Seigneur.

Dans la Bible grecque des Septante, ce nom sera traduit par Kyrios qui signifie Seigneur.

Dans l’AT, Seigneur est la manière la plus usuelle de désigner la divinité du Dieu d’Israël.

Dans les évangiles, Jésus est fréquemment appelé Seigneur (cf. Mt. 8, 2 ; 14, 30 ; 15, 22). En attribuant à Jésus le titre de Seigneur, qui qualifiait à l’origine Yahvé, le Dieu d’Israël et le Créateur, on reconnaît comme appartenant à Jésus le pouvoir, l’honneur, la gloire et la divinité propre à Dieu le Père (cf. Ac. 2, 34-36 ; Ro. 9, 5 ; Tt. 2, 13 ; Ap. 5, 13).

Pour Paul, le Père, en ressuscitant Jésus d’entre les morts et en l’exaltant dans la gloire, lui donne son nom même et manifeste sa souveraineté divine : C’est pourquoi Dieu l’a exalté : il l’a doté du Nom qui est au-dessus de tout nom, afin qu’au nom de Jésus tout genou fléchisse au ciel, sur terre et aux enfers, et que toute langue proclame : « Jésus Christ est Seigneur » à la gloire de Dieu le Père (Ph. 2, 9-11)18.

## Pistes de réflexion :

1. Le terme Christ vient du terme Messie qui signifie Oint. En Israël, il designait une personne ointe pour une mission. Comme couple d’équipiers, vous considérez-vous comme oints, disposés à assumer n’importe quelle mission confiée par votre équipe ou par le Mouvement ? Pourquoi ? Comment l’avez-vous montré ? Que vous manque-t-il pour être de véritables Messies ?

2. Jésus est présenté comme Celui en qui s’accomplissent les Ecritures. Nous croyons en ce Jésus de Nazareth, en son histoire, sa personne, son œuvre et son message. Est-ce que nous travaillons à ce que les Ecritures s’accomplissent dans notre vie ?

## Notes

5 AMATO, A., Jesus el Senor, Biblioteca de Autores Cristianos, Madrid, 2002, p. 68.
6 FORTE, B., Gesu di Nazaret, storia de Dio, Dio della storia, p. 73.
7 Jésus de Nazareth, I, 92.
8 Nous nous inspirons pour ce qui suit de B. FORTE, op. cit., pp. 78-81 et d’A. AMATO, op. cit., pp. 70-78.
9 Cf. BENOÎT XVI, Jésus de Nazareth II ; GNILKA, J., Jésus de Nazaret, pp. 334-336.
10 AMATO, A., Jésus el Senor, pp. 78-83 ; FORTE, B., Gesu di Nazaret, storia de Dio, Dio della storia, pp. 81-83.
11 AMATO, A., op. cit., pp. 82-83.
12 FORTE, B., op. cit., p. 84.
13 Cf. O’COLLINS, G., Christology, pp. 62-67; FORTE, B., op. cit. pp. 84-86; AMATO, A., op.cit., pp. 100-103.
14 CEC, n° 432.
15 Cf. O’COLLINS, G., op.cit., pp. 62-67 ; FARUGIA, E. G., « Hijo de Dios », Diccionario abreviado de teologia, p.
16 CEC, n° 442.
17 KASPER, W., Jésus, el Cristo, p. 189.
18 CEC, n°446-451; GRESHAM, J.L., Jesus. Gode and Man., pp. 50-53.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('6d134c17-ea08-5047-aae3-735b721701bd:3', '6d134c17-ea08-5047-aae3-735b721701bd', 3, $bl$TABLE 2 — LE MINISTERE PUBLIC DE JESUS DE NAZARETH$bl$, $bl$Pour connaître une personne, il faut la fréquenter, partager avec elle, connaître sa pensée, ses projets, son idéal. Mais lorsque cette personne n’a pas vécu à notre époque, nous devons consulter les témoignages de ceux qui l’ont connue, qui ont partagé sa vie et transmis ses souvenirs.

Jésus a vécu dans un lieu et à un moment déterminé de l’histoire. Beaucoup d’hommes et de femmes l’ont connu, ont recueilli son message, l’ont suivi. Ils l’ont suivi comme disciples et ont été constitués en communauté.

L’Eglise est cette communauté qui suit le Christ, qui conserve son souvenir, qui offre au monde son témoignage et qui fonde en lui son espérance. L’Eglise fait l’expérience qu’elle est unie et soutenue par lui pour accomplir une mission : celle de révéler qu’il est le Sauveur de l’humanité et qu’il est présent dans notre histoire.

Tel est l’objectif de cette seconde table : connaître Jésus en revenant sur quelques moments centraux de sa vie publique : son Baptême, ses tentations, son enseignement concernant le Royaume de Dieu, son pouvoir de faire des miracles.

## 2 .1. Le Baptême de Jésus

Jésus inaugure son ministère public par le Baptême reçu de Jean-Baptiste dans le Jourdain (cf. Lc. 3, 23 ; Act. 1, 22). Pour comprendre le baptême de Jésus, il faut voir quelle était la signification de baptême de Jean.

Jean proclamait – nous dit saint Luc - un baptême de conversion pour le pardon des péchés (Lc. 3, 3). Ce baptême est intimement lié à sa sévère prédication concernant le jugement de Dieu. Il est important de noter que la prédication de Jean et son baptême sont dans la continuité du curant d’espérance messianique d’Israël tel qu’il est révélé dans l’AT et tel que nous l’avons présenté dans la Table 1.

On connaissait, au temps du Baptiste, les bains sacrés et les purifications avec de l’eau. Toutefois, la prédication de Jean apporte quelque chose de nouveau : l’urgence de la conversion et la nécessité de ce baptême pour le pardon des péchés. Et il y a le symbolisme de ce baptême. Il s’agit d’un bain complet. L’immersion dans les eaux vives du Jourdain est un symbole de vie. Il s’agit de se purifier des souillures du passé pour être prêts à accueillir le Royaume de Dieu qui est imminent.

Les évangiles montrent qu’une multitude de pécheurs, de publicains et de soldats (cf. Lc. 3, 10-14), de pharisiens et de saducéens (cf. Mt. 3, 7) ainsi que de prostituées (cf. Mt. 21, 32) venaient se faire baptiser par Jean.

On ne peut nier que Jésus ait été baptisé par Jean. Les récits évangéliques en témoignent (cf. Mc. 1, 9-11 ; Mt. 3, 14-15 ; Lc. 3, 21-22 ; Jn. 1, 29-30. 33-34).

Le baptême de Jésus par Jean est, en premier lieu, un évènement qui porte une révélation : celle du mystère du Fils de Dieu et de sa mission de Messie, oint par l’Esprit de Dieu. Jésus n’avait pas besoin de se soumettre au baptême de Jean pour changer de vie ou confesser ses péchés. Il était sans péché. Toutefois, il s’est mêlé à la multitude de ceux qui attendaient le pardon de leurs péchés. Il a partagé leur destin. Il s’est solidarisé avec eux. Il est devenu l’un d’eux. Il porte déjà la faute de toute l’humanité.

Ainsi, par son baptême, Jésus inaugure le mystère de notre rédemption. Il prend la place des pécheurs. Il se laisse compter parmi les pécheurs (cf. Is. 53, 12). Ce baptême est donc une acceptation anticipée de sa mort pour les péchés de l’humanité. La voix venant du ciel : Celui-ci est mon Fils bien-aimé, en qui je trouve ma joie (Mt. 3, 17) manifeste l’acceptation par le Père de la mort rédemptrice de son Fils, mort qui trouvera sa plénitude dans la Résurrection.

L’évangile de Jean met en relation le baptême de Jésus avec le sacrifice rédempteur de l’agneau pascal. Le Baptiste présente Jésus à ses disciples comme l’Agneau de Dieu, qui enlève le péché du monde (Jn. 1, 29). Notons que même dans la liturgie, ces paroles sont prononcées avant la communion. Cette expression, sur les lèvres du Baptiste, après le baptême de Jésus anticipent la mort de Jésus. Elles en manifestent le sens rédempteur.

Lors du baptême, Jésus fut oint par l’Esprit Saint pour sa triple mission messianique de prophète, de prêtre et de roi. Jésus reçoit l’Esprit pour nous. Pour le donner en plénitude à tous ceux qui croient en lui et qui s’unissent à lui par le baptême (cf. Act. 1, 5 ; 2, 38). Cet épisode est le premier témoignage du choix volontaire fait par Jésus : celui de se livrer pour le salut des hommes.

Lors du baptême de Jésus, la Sainte Trinité se manifeste aussi. Les quatre évangiles mettent en lumière ce mystère trinitaire. Le Fils est baptisé. Au moment où Jésus sort de l’eau, le ciel s’ouvre. L’Esprit descend et repose sur lui sous la forme d’une colombe. Enfin, le Père, du ciel, manifeste que Jésus est son Fils bien aimé. Ces faits sont d’une grande importance. Le fait que les cieux s’ouvrent sur Jésus montre son intime communion avec le Père. Jésus réalise son élection en adhérant profondément à la volonté du Père. Et le Père manifeste quelle est la mission du Christ : une mission qui dépasse le faire. Une mission qui consiste à être son Fils bien aimé, rempli de son Esprit (cf. CEC, n° 536).

## 2.2. Les tentations de Jésus19

Les Synoptiques relatent qu’immédiatement après son baptême par Jean, Jésus, poussé par l’Esprit, va au désert. Il y demeure jeûnant durant 40 jours. A la fin de ces 40 jours, Satan le tente à trois reprises. L’objectif du Tentateur est de proposer à Jésus une autre manière d’exercer sa mission de Messie, Fils de Dieu, en faveur de l’humanité. Au cœur des tentations se trouve la question de l’« élection messianique » de Jésus.

Après avoir jeûné quarante jours et quarante nuits, Jésus eut faim (Mt. 4, 2). Si tu es Fils de Dieu, ordonne que ces pierres deviennent des pains (Mt. 4, 3) : telle est la première tentation.

Dans les évangiles, on trouve deux autres récits en relation avec le pain qui nous aide à comprendre la gravité de cette première tentation.

Le premier est celui de la multiplication des pains pour des milliers de personnes qui ont suivi le Christ dans un endroit désert. Pourquoi Jésus fait-il là ce qu’il avait rejeté comme une tentation ? Les gens étaient venus écouter la Parole de Dieu et avaient, à cause de cela, laissé tout le reste de côté. Ayant ouvert le cœur à la Parole de Dieu annoncée par Jésus, ils sont maintenant prêts à recevoir le pain que Jésus multiplie.

Le second est celui de la dernière Cène qui va se transformer en Eucharistie de l’Eglise et en miracle permanent de Jésus sur le pain. Jésus s’est transformé en grain de blé qui, en mourant, a donné beaucoup de fruit (Jn. 12, 24). Il est devenu notre pain. Cette multiplication, inépuisable, durera jusqu’à la fin des temps. C’est de cette manière que nous comprenons les paroles de Jésus qu’il emprunte à l’AT (Dt. 8, 3) pour rejeter le tentateur : L’homme ne vit pas seulement de pain, mais de toute parole qui sort de la bouche de Dieu.

Lors de la seconde tentation de Jésus, une fois qu’il a constaté qu’à l’homme Jésus la simple satisfaction de la faim corporelle ne suffit pas, le diable lui propose le plaisir d’émotions de plus grande intensité. Cette tentation comporte une menace particulière pour la condition de Fils de Dieu de l’homme Jésus et pour sa mission. Tout d’abord, le diable cite le psaume 90 [91], 11 qui parle de la protection que Dieu offre à l’homme fidèle : Il donne mission à ses anges de te garder sur tous tes chemins. Ils te porteront sur leurs mains pour que ton pied ne heurte les pierres.

La réponse de Jésus, extraite aussi des Ecritures (Dt. 6, 16) est la suivante : Tu ne mettras pas à l’épreuve le Seigneur ton Dieu. Cela fait allusion aux vicissitudes d’Israël dans le désert. Craignant de mourir de soif, le peuple se rebelle contre Moïse, le prophète de Dieu. Cette rébellion est ainsi décrite dans la Bible : Les fils d’Israël avaient mis le Seigneur à l’épreuve, en disant : « Le Seigneur est-il au milieu de nous, oui ou non ? (Ex. 17, 7).

La scène concernant le sommet du Temple dirige nos regards vers la Croix. Le Christ ne se jette pas du sommet du Temple. Il ne saute pas dans l’abîme. Il ne met pas Dieu à l’épreuve. Mais il est descendu dans l’abîme de la mort, dans la nuit de l’abandon, dans la détresse de ceux qui sont sans défense. Il a osé faire ce saut, poser cet acte de l’amour de Dieu pour les hommes. Il savait qu’en sautant, il ne pouvait que tomber dans les mains pleines de bonté du Père. Il révèle ainsi le sens véritable du Psaume 90 [91].

Lors de la troisième et dernière tentation, le diable conduit le Seigneur, en vision, sur une haute montagne. Il lui montre tous les royaumes de la terre et leur splendeur. Il lui offre la domination sur le monde s’il se prosterne devant lui et l’adore.

Il y a deux scènes équivalentes dans la vie de Jésus qui nous aident à comprendre cette dernière tentation. La première est celle où le Seigneur réunit les siens sur la montagne (cf. Mt. 28, 16). Il leur dit : Tout pouvoir m’a été donné au ciel et sur la terre (Mt. 28, 18).

Il y a là deux aspects nouveaux et différents. Le Seigneur exerce son pouvoir non seulement sur la terre qu’on voit, mais aussi au ciel. A cela il faut ajouter : Jésus reçoit ce pouvoir du Père, lors de sa résurrection. Cela confirme que le pouvoir du Ressuscité présuppose la croix, présuppose sa mort, présuppose une autre montagne, celle du Golgotha, où il meurt, cloué sur une croix.

L’autre scène, c’est celle où Pierre, au nom des disciples, émet sa confession de foi en Jésus Messie-Christ, Fils du Dieu vivant. Et c’est précisément à ce moment crucial que se présentent le Tentateur et le danger de tout bouleverser. Le Seigneur explique que le concept de Messie doit s’entendre à partir de la totalité du message des prophètes. Il ne signifie pas pouvoir mondain. Il suppose la croix et la nouvelle communauté diversifiée qui naît de la croix. Mais Pierre ne l’avait pas compris ainsi : Pierre, le prenant à part, se mit à lui faire de vifs reproches : « Dieu t’en garde, Seigneur ! cela ne t’arrivera pas. » (Mt. 16, 23) En lisant ces paroles en ayant comme arrière-plan le récit des tentations, nous pouvons comprendre la réponse incroyablement dure de Jésus : Passe derrière moi, Satan ! Tu es pour moi une occasion de chute : tes pensées ne sont pas celles de Dieu, mais celles des hommes (Mt. 16, 23).

Jésus nous dit aussi par là ce qu’il a objecté à Satan, ce qu’il a dit à Pierre, ce qu’il expliquera à nouveau aux disciples d’Emmaüs : aucun royaume de ce monde n’est le règne de Dieu, aucun n’assure le salut de toute l’humanité. Le royaume des hommes demeure humain. Celui qui affirme qu’il peut édifier le monde en se laissant tromper par Satan fait tomber le monde entre les mains du diable.

Les évangélistes notent dans leurs récits que les tentations que Jésus a affrontées récapitulent les tentations d’Adam au Paradis et celles d’Israël dans le désert. Ils indiquent le sens salvifique de cet évènement mystérieux (CEC, n°539).

Dans une synthèse, voyons comment elles expriment le sens salvifique de cet épisode de la vie de Jésus :

➢ Jésus, nouvel Adam, vainc, par son obéissance, la désobéissance du premier Adam ;

➢ Les 40 jours de jeûne de Jésus rappellent les 40 ans de révolte d’Israël contre Dieu au désert. Jésus, de son côté, a accompli parfaitement la vocation d’Israël (CEC n° 539).

➢ Là où Adam et Israël ont failli, Jésus est vainqueur : il ouvre pour l’humanité un chemin nouveau d’obéissance et de fidélité.

➢ Le Christ se révèle comme le Serviteur de Dieu, pleinement obéissant à la volonté du Père (CEC, n°539).

➢ La victoire de Jésus sur le Tentateur anticipe la victoire de la Passion, acte suprême d’obéissance et d’amour du Fils envers le Père (CEC, n° 539). Le Catéchisme de l’Eglise Catholique met en lumière la manière qu’a Jésus d’être messie lors des tentations : La tentation de Jésus manifeste la manière qu’a le Fils de Dieu d’être Messie, à l’opposé de celle que lui propose Satan et que les hommes (cf. Mt 16, 21-23) désirent lui attribuer. C’est pourquoi le Christ a vaincu le Tentateur pour nous (CEC, n° 540).

## 2.3. Le Royaume de Dieu, cœur du message de Jésus

Le cœur de la prédication de Jésus, c’est le Royaume de Dieu. Et nous pouvons le comprendre à partir de l’ensemble de son message.

Jésus commence sa vie publique en annonçant, comme une espèce de synthèse du contenu fondamental de son message, la proximité du Royaume de Dieu : Les temps sont accomplis : le règne de Dieu est tout proche. Convertissez-vous et croyez à l’Évangile (Mc. 1, 15). Matthieu, de son côté, résume ainsi les paroles et l’activité de Jésus : Jésus parcourait toute la Galilée ; il enseignait dans leurs synagogues, proclamait l’Évangile du Royaume, guérissait toute maladie et toute infirmité dans le peuple (Mt. 4, 23).

D’un point de vue historique la prédication du Royaume de Dieu par Jésus trouve son fondement dans l’AT. Elle rejoint les aspirations et les attentes les plus profondes d’Israël.

Rappelons-nous ce que nous avons dit dans la Table 1. Dans le Judaïsme de l’époque de Jésus, le thème de la souveraineté de Dieu est partie intégrante de la liturgie du Temple et de la vie quotidienne du juif pieux. Ce dernier priait ainsi : Ecoute, Israël : le Seigneur notre Dieu est l’Unique. Tu aimeras le Seigneur ton Dieu de tout ton cœur, de toute ton âme et de toute ta force (Dt. 6, 4. 11. 13 ; cf. Nb. 15, 37-41). Israël vivait de cette foi. Aussi, lorsque les Israélites entendent parler de la venue de Dieu, l’espérance s’éveille-t-elle dans leur cœur. Dieu libérera bientôt Israël de l’oppression étrangère. Il établira au milieu d’eux la justice, la paix et la dignité.

Jésus était un véritable Israélite. Toutefois, lorsqu’il proclame que le Royaume de Dieu est proche – on peut aussi traduire : le Royaume est en vous ou est parvenu jusqu’à vous – y-a-t-il quelque chose de nouveau. La nouveauté de l’annonce et de l’avènement du Royaume est l’œuvre de Jésus.

Les évangiles montrent combien l’annonce de Jésus – le Royaume de Dieu est arrivé – a surpris Israël. Ce Royaume est là. L’assurance du Christ a provoqué perplexité chez certains et enthousiasme chez d’autres. Il faut le dire clairement : la grande nouveauté de l’annonce du Royaume de Dieu par Jésus, c’est tout simplement Dieu luimême. Dieu en est le cœur. Sa souveraineté sur le monde s’exerce d’une manière nouvelle. Elle devient réalité dans l’histoire. . les théologiens parlent du théocentrisme du Royaume.

Benoît XVI explique ainsi cette centralité de Dieu dans l’annonce du Royaume : Lorsqu’il parle du Royaume de Dieu, Jésus annonce simplement Dieu. Le Dieu vivant qui est capable d’agir dans le monde, dans l’histoire de manière concrète. Et c’est précisément ce qu’il est en train de faire. Il nous dit : Dieu existe. Et encore : Dieu est réellement Dieu : il a dans ses mains les destinées du monde. En ce sens, le message de Jésus est très simple, totalement théocentrique. Ce qui est nouveau, ce qui fait la spécificité de ce message c’est qu’il nous dit : Dieu agit maintenant. C’est maintenant l’heure où Dieu se manifeste dans l’histoire comme son véritable Seigneur, comme le Dieu vivant. Et ce, d’une manière qui dépasse toutes les modalités antérieures20.

Cette grande nouveauté de la souveraineté de Dieu, qui, de manière nouvelle, se fait proche de l’humanité est liée à la personne et à l’œuvre de Jésus.

Le Catéchisme nous enseigne le sens de cette relation : Jésus accompagne ses paroles par de nombreux " miracles, prodiges et signes " (Ac 2, 22) qui manifestent que le Royaume est présent en Lui. Ils attestent que Jésus est le Messie annoncé (cf. Lc 7, 18- 23 (CEC, 547). Les théologiens reconnaissent dans cette relation le christocentrisme du Royaume de Dieu.

Jésus est celui qui annonce et révèle le Royaume. Ce que nous voulons dire, c’est que le Royaume advient en Jésus et avec Jésus. Pour accomplir la volonté de salut du Père, il a inauguré sur terre le Royaume des cieux (cf. CEC, n° 541). On comprend donc que le Royaume de Dieu, c’est ce que Dieu réalise par Jésus. Il n’existe pas en marge ou hors de Jésus. C’est le lieu où le règne de Dieu advient pour l’humanité et devient accessible à tout homme grâce à sa relation avec Jésus.

Ayant en ligne de mire ce christocentrisme du Royaume de Dieu, le pape Benoît XVI pouvait écrire :

La nouvelle proximité du Royaume dont parle Jésus et dont la proclamation fait l’originalité de son message, cette proximité tout à fait nouvelle réside en sa Personne. A travers sa présence et son activité, Dieu entre dans l’histoire hic et nunc et ce, de manière tout à fait nouvelle, comme Celui qui agit. C’est pourquoi les temps sont accomplis (Mc. 1, 15). C’est maintenant, de manière singulière, le temps de la conversion et du repentir. Mais c’est aussi le temps de la joie car, en Jésus, Dieu vient à notre rencontre. En lui, maintenant, c’est Dieu qui agit et qui règne. Il règne de manière divine, c’est-à-dire sans pouvoir terrestre, par l’amour qui va jusqu’au bout (Jn. 13, 1), jusqu’à la croix21.

Cette réalité du Royaume, Jésus l’oriente aussi vers le futur, vers sa pleine accréditation, vers son accomplissement définitif. L’établissement définitif du Royaume passe par la Croix. Tout homme est appelé à accueillir le message du Royaume qui viendra et qui atteindra sa plénitude lorsque le Christ remettra toute la création et l’humanité rachetée au Père (Ro. 8, 18-25 ; 1 Cor. 15, 24-28).

Tout ce que nous venons de dire nous laisse entendre qu’on ne peut comprendre le Royaume de Dieu grâce à des définitions. Jésus parle constamment du Royaume de Dieu mais n’explique jamais directement en quoi il consiste. Il invite à entrer dans le Royaume par des paraboles, qui caractérisent son enseignement.

En décrivant le Royaume de Dieu à l’aide de diverses paraboles, Jésus nous introduit dans un évènement qui nous implique par ses exigences. Il exige un choix radical du Christ pour parvenir au Royaume : il s’agit de devenir ses disciples.

Une des paraboles les plus typiques, utilisée par Jésus pour décrire le Royaume est celle des invités au festin (Mt. 22, 1-14). D’après cette parabole, il y a des gens qui sont invités d’office : c’est le peuple juif qui, théoriquement, accomplit la loi. Mais ces invités refusent de se rendre au banquet. Alors le roi ordonne d’en inviter d’autres : les déshérités, les pauvres et les pécheurs, pour recevoir ce cadeau qu’est le Royaume de Dieu. Tous sont appelés au Royaume. Tous sont appelés à jouir de l’amour gratuit et inconditionnel de Dieu. Matthieu parlera, de plus, de l’invité qui ne porte pas l’habit de fête. Il souligne ainsi la nécessité de répondre à cette invitation.

Le message de Jésus concernant le Royaume met en lumière l’insignifiance de ce Royaume dans l’Histoire. Il ressemble à la graine de moutarde, qui est la plus petite de toutes les semences ou comme la levure qui est peu de chose par rapport à la pâte, mais qui est déterminante pour obtenir le résultat final.

Pour conclure, indiquons brièvement quelques caractéristiques de l’annonce du Royaume de Dieu :

➢ Le Royaume de Dieu est étroitement lié à la présence et à l’activité de Jésus.

➢ Le Royaume de Dieu vient pour tous. Il vient gratuitement. Tous les hommes sont appelés à y entrer. Il est appelé à accueillir les hommes de toutes les nations (cf. CEC, n° 543).

➢ Les premiers destinataires du Royaume sont les pauvres et les petits (cf. Lc. 4, 18). C’est-à-dire ceux qui l’accueillent avec humilité de cœur. Le Catéchisme de l’Eglise Catholique enseigne : Jésus partage la vie des pauvres, de la crèche à la croix ; il connaît la faim, la soif et le dénuement. Plus encore : il s’identifie aux pauvres de toutes sortes et fait de l’amour actif envers eux la condition de l’entrée dans son Royaume (CEC, n° 544).

➢ Les premiers appelés à participer à ce Royaume, ce sont les pécheurs : Je ne suis pas venu appeler des justes, mais des pécheurs (Mc. 2, 17). Jésus les invite à la conversion : il leur montre en parole et en acte la miséricorde sans bornes de son Père pour eux (CEC n°545).

## 2. 4. Les miracles de Jésus, signes du Royaume de Dieu

Les évangiles se réfèrent beaucoup aux miracles de Jésus. Dans la première partie de l’Evangile de Marc, par exemple, la proclamation du Royaume de Dieu a lieu à partir des miracles de Jésus. Si l’on veut parler de Jésus, il est difficile de le faire sans parler des miracles qu’il a accomplis. Les sources chrétiennes affirment de manière unanime : Jésus parcourait toute la Galilée […] Il proclamait l’Évangile du Royaume, guérissait toute maladie et toute infirmité dans le peuple (Mt. 4, 23 ; cf. Mc. 1, 39 ; Lc.6, 18 ; Mt. 9, 35).

Sans vouloir dire par là qu’on peut attester le caractère historique de chacun des miracles tels qu’ils sont relatés dans les évangiles, il faut toutefois affirmer qu’on ne peut nier historiquement que Jésus fut considéré par ses contemporains comme un thaumaturge et un exorciste qui avait grand prestige22.

Après Pâques, le souvenir des miracles de Jésus resta gravé dans l’esprit des premiers chrétiens. C’est ce que dit Pierre : Jésus de Nazareth, Dieu lui a donné l’onction d’Esprit Saint et de puissance. Là où il passait, il faisait le bien et guérissait tous ceux qui étaient sous le pouvoir du diable, car Dieu était avec lui (Act. 10, 38).

Devant ces faits incontestables, nous pouvons nous demander quel est l’importance et le sens des miracles dans tout le message et l’œuvre de Jésus. Le Catéchisme de l’Eglise Catholique synthétise ce qui est important :

➢ Les miracles sont des signes de la proximité du Royaume de Dieu : Jésus accomplissait des miracles, des prodiges et des signes (Act. 2, 22) qui manifestent que le Royaume est présent en lui (CEC, n° 547).

➢ Les miracles révèlent et rendent témoignage que Jésus est le Messie : Ils attestent que Jésus est le Messie annoncé (CEC, n° 547). Le Catéchisme ajoute : Les signes accomplis par Jésus témoignent que le Père l’a envoyé (CEC, n° 548).

➢ Les miracles invitent à croire en Jésus comme Fils de Dieu : A ceux qui s’adressent à lui avec foi, il accorde ce qu’ils demandent. Alors les miracles fortifient la foi en Celui qui fait les œuvres de son Père : ils témoignent qu’il est le Fils de Dieu (CEC, n° 548).

➢ Les miracles sont les signes de la mission messianique libératrice de Jésus : En libérant certains hommes des maux terrestres de la faim, de l’injustice, de la maladie et de la mort, Jésus a posé des signes messianiques ; il n’est cependant pas venu pour abolir tous les maux icibas, mais pour libérer les hommes de l’esclavage le plus grave, celui du péché (CEC, n° 549).

En définitive, les miracles sont les signes de la présence de Dieu en Jésus. Pour Jésus, guérir des malades et délivrer des possédés ne sont pas des faits isolés. Ils font partie de la proclamation du Royaume de Dieu. C’est sa manière d’annoncer à tous cette bonne nouvelle que Dieu est en train d’agir au milieu d’eux.

Dans les évangiles, on n’emploie pas le terme miracle pour décrire les actions prodigieuses de Jésus. On parle plutôt d’actions puissantes, de force de Jésus, de signes ou d’œuvres où agissent le pouvoir et la force de Dieu qui guérit23. La première partie de l’Evangile de Jean est aussi intitulée Le Livre des Signes.

Pour la Bible, le miracle est un signe inhabituel, incompréhensible, inespéré, quelque chose dont on s’émerveille et qui permet à Dieu de tirer les gens de leur indifférence et d’orienter leur attention sur lui24. Les miracles de Jésus, plus que des faits extraordinaires dépassant ou allant contre la nature, il faut les considérer d’abord comme un puissant soutien et comme un renforcement des forces de la nature et de l’homme de la part de Dieu.

Dans ce contexte, il est important d’avoir en tête que Dieu n’intervient jamais dans le monde pour supprimer ou méconnaître les lois de la nature, la liberté ou l’indépendance de l’homme ni pour remplacer, par son action, ce que l’homme doit faire. Le miracle ne détruit pas l’ordre de la nature des choses. Il les mène à leur perfection. Ainsi en va-t-il de la grâce de Dieu. Elle ne détruit pas l’action de l’homme : elle lui permet de se réaliser dans une liberté et une indépendance authentiques.

Cela est patent dans ces miracles que sont les guérisons opérées par Jésus. Elles ne sont possibles que lorsqu’on croit, lorsqu’il y a la foi.

La foi, don de Dieu, élève toutes les virtualités de l’homme. Elle oriente sa liberté, sa conscience et son intelligence à accepter la personne de Jésus et son salut. Ainsi en va-t-il de l’hémorroïsse. Jésus lui dit : Ma fille, ta foi t’a sauvée. Va en paix et sois guérie de ton mal (Mc. 5, 34). Sa foi en Jésus Sauveur l’a guérie. Sans la foi, elle n’aurait pas obtenu de guérison. C’est pourquoi Jésus ne guérit pas des groupes de personnes mais seulement des individus. Les miracles de Jésus sont conditionnés – pourrait-on dire – par la foi de personnes concrètes qui s’ouvrent librement à lui25.

Le miracle ne se produit pas pour que des personnes aient la foi. Au contraire, ceux qui ont la foi pourront voir le miracle. Pour ceux qui ne l’ont pas, le miracle pourra être considéré uniquement comme quelque chose d’extraordinaire ou de merveilleux. S’il n’y a pas de foi, il ne peut y avoir de miracle.

Marc nous dit explicitement que Jésus n’a pu faire aucun miracle à Nazareth à cause de l’incrédulité des gens (Mc. 6, 5-6). Ce n’est que dans la foi que l’on fait l’expérience que le miracle est action de Dieu. Ceci dit, il ne force pas la foi. Au contraire, il la requiert et la confirme.

Retenons, en reprenant la pensée de Gerhard Lohfink, quelques caractéristiques des miracles de Jésus :

➢ Jésus n’agit pas comme un magicien, il n’utilise pas des amulettes et ne prononce pas de paroles magiques.

➢ La foi est partie prenante du miracle : Jésus la requiert pour que le miracle puisse avoir lieu.

➢ Jésus n’accomplit pas de miracle pour lui-même. Les miracles sont effectués pour d’autres personnes.

➢ La miséricorde que Jésus manifeste envers les personnes n’est pas pure sympathie. Elle est l’image de la miséricorde que Dieu porte à son peuple.

➢ Chaque miracle est une manifestation du nouveau ciel et de la nouvelle terre.

## Pistes de réflexion :

1. Quelles tentations trouvez-vous ou affrontez-vous dans votre vie ? Comment faites-vous pour les vaincre ?

2. Sur vos chemins de conversion, êtes-vous conscients de l’infinie miséricorde du Père ?

3. Le miracle ne se produit que pour celui qui a la foi. S’il n’y a pas de foi, il ne peut y avoir de miracle. Avez-vous expérimenté en l’une ou l’autre occasion un miracle dans votre vie ? Quand ? Comment cela a-t-il marqué votre spiritualité conjugale ?

## Notes

19 Cf. Joseph RATZINGER-BENOÎT XVI, Jésus de Nazareth I : Du Baptême dans le Jourdain à la Transfiguration.
20 Jésus de Nazareth, I, 83.
21 Ibid., I, 88.
22 PAGOLA, J. A., Jesus. Aproximacion historica, p. 161.
23 Cf. KESSLER, H., Manual de Cristologia.
24 LOHFINK, G., Jesus of Nazareth.
25 Ibid., pp. 140-142.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('6d134c17-ea08-5047-aae3-735b721701bd:4', '6d134c17-ea08-5047-aae3-735b721701bd', 4, $bl$TABLE 3 — PASSION ET MORT DE JESUS DE NAZARETH$bl$, $bl$Toute la vie et le ministère de Jésus ont comme objectif le Royaume de Dieu. Ce Royaume n’est pas quelque chose d’abstrait ou de vague. Nous l’avons vu dans la Table

2. En Jésus, dans la puissance de sa parole, dans son activité de Thaumaturge, le Royaume de Dieu se rend présent. Miracles, prodiges et signes accompagnent ses paroles. Ils révèlent qu’il est le Messie, le Fils de Dieu.

Dans cette troisième table, nous allons montrer comment la réalité du Royaume se rend visible et marque l’histoire dans la Passion et la mort de Jésus de Nazareth. Pour la communauté chrétienne primitive, par sa Passion et sa mort sur la Croix, Jésus rend possible le salut pour tous les hommes (cf. Mt. 26, 28). Saint Paul écrit : Le Christ est mort pour nos péchés conformément aux Écritures (1 Cor. 15, 3).

Parcourir le chemin de Jésus jusqu’à la croix comme chemin d’obéissance et de don au Père dans l’Esprit, don qui inclut le don inconditionnel du Fils aux hommes avec toutes ses conséquences, notamment sa passion et sa mort pour nous réconcilier avec Dieu : tel est l’objectif de cette Table 3.

## 3.1. La montée de Jésus à Jérusalem 3.1.1. L’annonce de la Passion lors de la montée à Jérusalem26

A partir du jour où Pierre a confessé que Jésus est le Christ, le Fils du Dieu vivant, le Maître " commença de montrer à ses disciples qu’il lui fallait s’en aller à Jérusalem, y souffrir (...) être mis à mort et, le troisième jour, ressusciter " (Mt 16, 21)27.

Notons tout d’abord que la confession de foi de Pierre à Césarée de Philippe ouvre une nouvelle phase de l’histoire de Jésus (cf. Mt. 16, 13-20 ; Mc. 8, 27-30 ; Lc. 9, 18-21). La discussion de Jésus avec Pierre met en lumière le cœur de la problématique : l’identité du Messie.

La conception de Pierre est celle d’un Messie glorieux et terrestre. C’est d’ailleurs l’opinion de ceux qui ont écouté l’enseignement de Jésus et qui ont vu ses miracles. Jésus réprimande Pierre et l’invite à porter la croix, à le suivre jusqu’à Jérusalem : Si quelqu’un veut marcher à ma suite, qu’il renonce à lui-même, qu’il prenne sa croix et qu’il me suive (Mt. 16, 24 ; Mc. 8, 34 ; Lc. 9, 23).

Jésus met en œuvre une nouvelle étape pédagogique qui éclaire sa condition de Messie et l’annonce du Royaume de Dieu. Il introduit ses disciples dans un messianisme marqué par l’expérience du Serviteur souffrant de Yahvé.

Cette décision de monter à Jérusalem est sûrement décisive dans l’histoire de Jésus. Il se met en route avec ses disciples. Il lui fallait, en effet, faire connaître aussi à Jérusalem le message de la venue imminente du Royaume de Dieu. Jérusalem est pour lui non seulement la capitale mais la ville à laquelle est lié le destin d’Israël, le salut de Dieu.

Cela nous permet maintenant d’examiner les motifs qui poussaient Jésus à monter à Jérusalem. Le Catéchisme de l’Eglise Catholique met en exergue l’obéissance, la liberté et la conscience de Jésus face à sa mort : " Or, comme approchait le temps où il devait être emporté de ce monde, Jésus prit résolument le chemin de Jérusalem " (Lc 9, 51 ; cf. Jn 13, 1). Par cette décision, il signifiait qu’il montait à Jérusalem prêt à mourir (CEC, n° 557).

C’est à Jérusalem que tout prophète doit accréditer sa mission : Mais il me faut continuer ma route aujourd’hui, demain et le jour suivant, car il ne convient pas qu’un prophète périsse en dehors de Jérusalem (Lc. 13, 31-33).

Alors qu’il prévoit prophétiquement sa mort comme martyr, Jésus monte toutefois à Jérusalem. Il montre ainsi sa volonté salvifique : Jésus rappelle le martyre des prophètes qui avaient été mis à mort à Jérusalem (cf. Mt 23, 37a). Néanmoins, il persiste à appeler Jérusalem à se rassembler autour de lui (CEC, n° 558).

Jésus est bien conscient que son peuple ne veut pas reconnaître le temps de sa venue. Il est conscient du refus du Salut qu’il apporte et qu’il offre. Cette prise de conscience de Jésus se manifeste lorsqu’il raconte la parabole du propriétaire de la vigne qui envoie son fils en recueillir les fruits : les vignerons le jettent hors de la vigne et le mettent à mort (cf. Mt. 21, 33-41).

Les évangiles maintiennent le lien entre :

➢ la confession de foi de Pierre ;

➢ la décision de Jésus de monter à Jérusalem ;

➢ la triple annonce de la Passion, sur la route vers la Ville sainte. C’est surtout Luc qui établit un lien rigoureux entre la confession de foi de Pierre, à laquelle Jésus répond par l’annonce de sa Passion (Lc. 9, 18-22), l’invitation à prendre sa croix pour le suivre (Lc. 9, 23-27) sans oublier le récit de la transfiguration, perçue comme anticipation de sa résurrection glorieuse.

## 3.1.2. L’entrée de Jésus à Jérusalem

Le récit de l’entrée à Jérusalem et surtout l’histoire de la Passion et de la mort de Jésus dans les évangiles se distinguent de tous les récits antérieurs. Ce, par les détails que donnent ces récits et les liens qu’ils établissent entre les divers épisodes. Les évangiles relatent les faits de sorte à rendre visible l’action de Dieu. Ils veulent aussi montrer que Jésus accomplit pleinement les Ecritures.

De nombreux textes des prophètes et des psaumes apparaissent dans la narration. Ils sont non seulement cités explicitement mais aussi implicitement à travers certains détails et certaines allusions.

Dans le récit de l’entrée de Jésus à Jérusalem, notons un détail qui n’est pas évident pour le lecteur d’aujourd’hui : c’est que Marc, dans sa narration, décrit une entrée royale. La scène décrit l’entrée du roi dans sa ville, la venue du Messie à Sion. Jésus prend possession de sa ville.

Tel est le sens de la présence de l’ânon que personne n’avait monté et sur lequel Jésus entre dans la ville. Ce fait est chargé de références mystérieuses pour les Juifs, contemporains de Jésus. Dans chaque détail est présent le thème de la Royauté et de ses promesses28. Il est fait allusion ici à Genèse 49, 10 et à Zacharie 9, 9 que Matthieu et Jean citent explicitement : Exulte de toutes tes forces, fille de Sion ! Pousse des cris de joie, fille de Jérusalem ! Voici ton roi qui vient à toi : il est juste et victorieux, pauvre et monté sur un âne, un ânon, le petit d’une ânesse.

Jésus veut que l’on comprenne son chemin et ses agissements sur la base des promesses de l’AT qui se réalisent en lui. Son exigence trouve son fondement sur l’obéissance aux commandements du Père. Il marche sur les chemins de la Parole de Dieu. Son pouvoir a un caractère différent : il réside dans la pauvreté, dans la paix de Dieu qu’il considère comme l’unique puissance de salut29.

D’autres éléments des Evangiles mettent en lumière le thème de la royauté. C’est le cas des rameaux et des vêtements jetés sous les pas de Jésus et de l’exclamation Hosanna ! qui est à l’origine une supplication : Aide-nous ! Etendre les manteaux a aussi son sens pour la royauté, en Israël (cf. 2 R. 9, 13). Ce que font les disciples est un geste d’intronisation dans la tradition royale davidique et, également, pour l’espérance messianique30.

Benoît XVI présente les trois sentiments qui se font jour : une joyeuse louange envers Dieu lors de cette entrée ; l’espérance que l’heure du Messie est arrivée ainsi que la demande d’instaurer à nouveau le Règne de David et, avec lui, le règne de Dieu sur Israël.

Enfin, le Catéchisme de l’Eglise Catholique souligne le lien entre l’entrée triomphale à Jérusalem et le Royaume de Dieu : L’entrée de Jésus à Jérusalem manifeste la venue du Royaume que le Roi-Messie, accueilli dans sa ville par les enfants et les humbles de cœur, va accomplir par la Pâque de sa Mort et de sa Résurrection (CEC, n° 570).

## 3.1.3. La purification du Temple

Marc relate qu’après son entrée comme Messie-Roi dans la cité de David, Jésus s’est ensuite dirigé vers le Temple. Il y a tout observé. Comme il se faisait tard, il s’est rendu de là à Béthanie (cf. Mc. 11, 11). Le lendemain, il est revenu au Temple (cf. Mc. 11, 15). La succession de ces évènements laisse entendre que le lien que Jésus fait entre son entrée à Jérusalem et sa visite immédiate au Temple n’est pas accidentel.

Ce n’est pas l’unique action symbolique que l’on trouve là. Jésus en a fait d’autres : manger avec les pécheurs, choisir les Douze, entrer à Jérusalem, partager la dernière cène. En un mot, cela a été une action prophétique de Jésus (cf. Mc. 11, 15-17 ; Mt. 21, 12-13 ; Lc.19, 45-46 ; Jn. 2, 13-19).

Nous pouvons nous demander, puisqu’il s’agit d’une action symbolique de type prophétique, ce que Jésus a voulu faire comprendre par là.

Il y a eu plusieurs interprétations de ce fait. Nous présentons brièvement ici celle donnée par le Pape Benoît XVI :

➢ Jésus explique ce geste symbolique. Il enseignait, et il déclarait aux gens : « L’Écriture ne dit-elle pas : Ma maison sera appelée maison de prière pour toutes les nations note Marc ( Mc. 11, 17a). Cet enseignement de Jésus concernant le Temple reflète la vision universaliste d’Isaïe (56, 7) d’un futur où tous les peuples adoreront le Seigneur comme l’unique Dieu dans la maison de Dieu. Aussi l’intention de Jésus est-elle d’ouvrir l’espace du Temple en vue de l’adoration de tous.

➢ Or vous, vous en avez fait une caverne de bandits – telle est la seconde partie de l’enseignement de Jésus rapporté par Marc ( Mc. 11, 17b). Jésus rapproche de la vision universaliste d’Isaïe celle du prophète Jérémie. Ce dernier lutte avec acharnement pour que le culte rendu à Dieu dans son Temple ne soit pas étranger à la pratique de la justice envers les autres hommes, voulue par Dieu.

➢ Pour compléter la signification de l’allusion au prophète Jérémie, le Pape s’appuie de nouveau sur l’évangile de Jean lorsqu’il se réfère à la parole de Jésus sur le Temple : Détruisez ce sanctuaire, et en trois jours je le relèverai (Jn. 2, 19). Tel sera le véritable signe que Jésus donnera à ses contradicteurs. Son signe, c’est la croix et la résurrection. Il conclut : Le rejet de Jésus, sa crucifixion signifie aussi la fin du Temple. L’époque du Temple est révolue. Apparaît un nouveau culte dans un Temple qui n’est pas construit de main d’homme. Ce Temple est le Corps du ressuscité qui rassemble les peuples et les unit dans le sacrement de son Corps et de son Sang. Jésus est le nouveau Temple de l’humanité31.

## 3.2. La dernière Cène

Lors de la dernière Cène, au moment où il se livre dans l’Eucharistie, Jésus anticipe et assume sa mort. Il y transforme sa mort en acte d’amour, en sacrifice pour nos péchés, en glorification de Dieu. Tout le sens de la mission de Jésus y est exprimé. Ainsi, toutes les paraboles – tout le message concernant le Royaume de Dieu – est ainsi mis sous le signe de la croix32.

Les paroles et les gestes de Jésus par lesquelles il se livre à ses disciples dans le pain et le vin sont le cœur de la tradition concernant la dernière Cène. On trouve le récit de l’institution dans les Synoptiques (cf. Mc. 14, 22-24 ; Mt. 26, 26-28 ; Lc. 22, 17-20) mais également dans la Première Lettre de saint Paul Apôtre aux Corinthiens (cf. 11, 23-26).

➢ Les paroles de l’Institution mettent en lumière l’offrande libre et volontaire que Jésus fait de lui-Même. Jésus a exprimé suprêmement l’offrande libre de Lui-même dans le repas pris avec les douze apôtres (cf. Mt 26, 20), dans " la nuit où Il fut livré " (1 Co 11, 23)33.

➢ Les paroles et les gestes de Jésus montrent également la conscience personnelle qu’il a que sa propre mort est un sacrifice d’expiation. C’est ce qu’il signifie lorsqu’il dit que son Corps sera livré et son sang versé pour le pardon des péchés (cf. CEC, n° 611). Jésus unit consciemment ce moment à la Croix. En assumant le langage des prophètes et en se l’appliquant personnellement, Jésus exprime qu’il est le vrai sacrifice, le sacrifice définitif.

➢ De plus, en posant les gestes prophétiques du don du pain et du vin, qu’il livre à ses disciples pour qu’ils les partagent à tous, Jésus transforme ce repas d’adieu en grand acte sacramentelle. C’est acte le plus important de sa vie, celui qui résume le mieux son service du Royaume de Dieu. Jésus veut que ce geste soit gravé pour toujours dans la mémoire de ses disciples. Jésus inclut les apôtres dans sa propre offrande et leur demande de la perpétuer (cf. Lc 22, 19)34. Jésus exprime sa volonté que l’Eucharistie qu’il institue en ce moment crucial de sa vie soit le mémorial de la nouvelle alliance, scellée dans son offrande sacrificielle sur la Croix. C’est ce qu’il signifie lorsqu’il dit : Faites cela en mémoire de moi (cf. Lc. 22, 19).

➢ On ne peut séparer la dernière Cène de la Croix. On ne peut pas la séparer non plus de la résurrection. Cène, Croix et Résurrection forment l’unique et indivisible mystère pascal. Chez les trois Synoptiques, la prophétie de Jésus concernant sa mort et sa résurrection font partie de la Cène.

➢ C’est ce qui permet d’aborder la dimension ecclésiale de l’Eucharistie. D’après la Tradition, il est parfaitement clair que l’Eglise naît de l’Eucharistie. Elle en reçoit unité et mission. C’est en ce sens que le pape Benoît XVI pouvait écrire : L’Eglise provient de la dernière Cène. C’est précisément pour cela qu’elle naît de la mort et de la résurrection du Christ, anticipées par lui dans le don de son corps et de son sang35.

## 3.3. La mort de Jésus sur la Croix

L’évènement fondamental de la vie et du ministère terrestre de Jésus, c’est sa mort. En lui, il n’y a pas de rupture entre l’annonce du Royaume de Dieu et l’acceptation de son sacrifice. C’est à cette relation entre sa mort et le Royaume de Dieu qu’il fait allusion lors de la dernière Cène, comme semble ressortir du récit de l’évangile de Marc : Amen, je vous le dis : je ne boirai plus du fruit de la vigne, jusqu’au jour où je le boirai, nouveau, dans le royaume de Dieu (Mc. 14, 25).

Les récits évangéliques mettent en lumière un itinéraire surprenant de Jésus vers sa Passion et la croix. C’est la fidélité et l’obéissance à sa mission d’annoncer le Royaume de Dieu qui le conduisent jusqu’au Vendredi Saint. Jésus le dit à ses disciples : Voici que nous montons à Jérusalem. Le Fils de l’homme sera livré aux grands prêtres et aux scribes ; ils le condamneront à mort, ils le livreront aux nations païennes, qui se moqueront de lui, cracheront sur lui, le flagelleront et le tueront, et trois jours après, il ressuscitera (Mc. 10, 33-34).

Les Pères de l’Eglise aimaient à dire que l’Incarnation était orientée vers la Pâque. Le Catéchisme le note bien : sa passion rédemptrice est la raison d’être de son Incarnation . (CEC. 607), soulignant ainsi que la rédemption de l’homme présuppose l’Incarnation.

3.3.1. La mort La mort de Jésus est un évènement historique attesté par des sources chrétiennes, juives et romaines. Toutefois, bien que les Evangiles consacrent une grande partie de la narration à la Passion et à la mort de Jésus et concordent essentiellement sur cet évènement, toute cette histoire demeure dans une certaine pénombre.

Des causes proches et lointaines sont à l’origine de la mort de Jésus. Les Synoptiques énumèrent comme cause de sa condamnation lors du procès juif sa provocation dans le Temple et sa prétention à se présenter comme le Messie, Fils de Dieu, béni et Fils de l’homme (Mc. 14, 58-64). Jean, de son côté, note comme chef décisif d’accusation le fait que Jésus, bien qu’étant un homme, se soit mis sur le même plan que Dieu (Jn. 5, 18 ; 10, 33 ; 19, 7).

Les évangiles notent, dès leurs premières pages, la nouveauté apportée par Jésus. L’autorité qu’il manifeste par ses paroles et par les signes qu’il réalise est ce qui va d’abord attirer l’attention de ses auditeurs. Ils remarquent également que dès les débuts du ministère public de Jésus, des Pharisiens et des partisans d’Hérode, avec des prêtres et des scribes, se sont mis d’accord pour le perdre (cf. Mc 3, 6)36.

Les accusations que l’on porte contre Jésus sont fondamentalement au nombre de trois. On accuse Jésus de :

a) De s’opposer à l’obéissance et à l’intégralité de la loi ainsi qu’aux prescriptions écrites. Le Catéchisme met en relation la mission de Jésus avec sa fidélité à la loi. En Jésus, la Loi n’apparaît plus gravée sur des tables de pierre mais " au fond du cœur " (Jr 31, 33) du Serviteur qui, parce qu’il " apporte fidèlement le droit " (Is 42, 3) est devenu " l’alliance du peuple " (Is 42, 6)37.

b) Comme on peut le voir, la mort de Jésus sur la croix s’explique par sa profonde solidarité avec la Loi et avec Israël. De ce fait, la Bonne Nouvelle de l’Evangile ne supprime pas la loi. Au contraire, la Loi évangélique accomplit les commandements de la Loi (CEC. 1968).

c) De s’opposer au caractère central du Temple et de la ville de Jérusalem où Dieu demeure. Aussi, la purification du Temple a-t-elle été la cause d’un grand scandale.

d) Jésus est accusé de blasphème, d’agir en lieu et place de Dieu. Pour les Juifs, Jésus blasphème parce qu’il est homme et qu’il prétend se faire l’égal de Dieu. (cf. CEC, 588, 589). Jésus, par son attitude envers les pécheurs confirme que Dieu seul peut pardonner les péchés et que lui peut le faire parce qu’il est le Fils de Dieu. Jésus a surtout scandalisé parce qu’Il a identifié sa conduite miséricordieuse envers les pécheurs avec l’attitude de Dieu Lui-même à leur égard.

## 3.3.2. La mort de la croix

Jésus n’a pas subi la lapidation, peine juive due au blasphème. Il a été condamné à mort à cause de prétentions à un messianisme politique. D’où l’inscription sur la croix : Roi des Juifs (Mc. 15, 27).

Les Romains réservaient la crucifixion aux esclaves et aux rebelles, jamais aux citoyens romains. On considérait que c’était la peine la plus cruelle et la plus ignominieuse. Pour les Juifs, être suspendu au bois ou à un pieux était, de plus, le châtiment des idolâtres ou des blasphémateurs après qu’on leur ait appliqué la peine la peine de la lapidation ou de la décapitation. Celui qui avait été exécuté apparaissait ainsi comme maudit par Dieu (Dt. 21, 23 b : Un homme ayant commis une faute passible de mort a été condamné à mort et pendu à un arbre […] est une malédiction de Dieu).

Le chemin de croix et la crucifixion, compris comme signe de l’abandon et de la malédiction de la part de Dieu, ont provoqué des moments d’angoisse chez Jésus. Seul le Dieu auquel Jésus s’était accroché lors de son agonie et à qui il s’était entièrement confié comme Fils de Dieu véritable et juste pouvait clarifier cela.

## 3.3.3. Jésus devant sa mort

Beaucoup de questions se sont posées au sujet de la mort de Jésus. Lors de sa rencontre avec des disciples, sur le chemin d’Emmaüs, Jésus situe sa mort dans le plan divin du salut : Ne fallait-il pas que le Christ souffrît cela pour entrer dans sa gloire (Lc. 24, 26). Pierre, lors de son discours de la Pentecôte, la voit prévue dans le plan divin du salut : Cet homme, livré selon le dessein bien arrêté et la prescience de Dieu (Act. 2, 23)38.

A la lumière des Synoptiques, on peut soutenir que Jésus, à un certain moment de son ministère, devant les accusations, les nombreuses fermes oppositions qui avaient vu le jour avant la dernière Pâque, a commencé à considérer une mort violente non seulement comme une possibilité réelle mais comme quelque chose d’inévitable.

Jésus est conscient de cela lorsqu’il explique la parabole des vignerons homicides où le maître de la vigne envoie son propre fils pour en recevoir les fruits : Mais, voyant le fils, les vignerons se dirent entre eux : “Voici l’héritier : venez ! tuons-le, nous aurons son héritage ! (Mt. 21, 37-38). Son obéissance libre apparaît de manière évidente lors de la dernière Cène et lors de sa prière à Gethsémani (cf. Mt. 14, 17-42).

Admettre que Jésus fut libre devant sa mort et que c’est conscient qu’il s’est avancé vers elle a un fondement théologique. Suggérer le contraire ferait du Christ une victime totalement passive, voire même involontaire. Une mort assumée de manière purement passive ne serait pas un évènement salvifique dans le Christ39.

Pour Jésus, la probabilité et l’acceptation de la mort ne signifie pas un acte calculé et directement provoqué, quelque chose qui serait comme un suicide. La mort violente qu’il prévoit, il l’accepte non seulement comme une simple conséquence de sa mission. Mais, si c’était le cas, on pourrait penser que c’est un échec. Il n’en est pas ainsi. Pour Jésus, la mort est l’accomplissement de sa mission dont chaque acte annonçait, promettait et offrait le salut. Aussi, Jésus n’a-t-il pas considéré sa mort comme un échec mais comme l’acte définitif d’amour et d’obéissance au Père ainsi que d’amour et de don aux hommes.

## 3.4. La mort de Jésus, évènement de salut

Le mystère pascal de la Croix et de la Résurrection du Christ est au centre de la Bonne Nouvelle que les apôtres, et l’Église à leur suite, doivent annoncer au monde (CEC, n° 571).

C’est ainsi que le Catéchisme introduit l’article sur la Passion et la mort de Jésus. Il complète cette affirmation en rappelant que les disciples et la communauté chrétienne primitive, à partir de la résurrection, a vu que le dessein sauveur de Dieu s’est accompli " une fois pour toutes " (He 9, 26) par la mort rédemptrice de son Fils Jésus-Christ (CEC, n° 571).

Face à cette affirmation, beaucoup se sont demandé si ce dessein sauveur que les disciples ont vu dans la mort du Christ a un quelconque fondement chez Jésus luimême, avant sa mort. Autrement dit, si Jésus a donné à sa mort une valeur salvifique. Jésus a-t-il eu conscience de cela ?

La mort de Jésus n’a pas été un évènement fortuit ou soudain qui l’a pris par surprise. Encore moins la conséquence d’un destin aveugle. Jésus a une parfaite conscience de ce que serait sa mort (cf. Mc. 9, 30-32). Jésus voit sa mort non comme la conséquence dramatique ou naturelle de sa mission, mais comme faisant partie de cette mission elle-même. Il a voulu sa mort. Il l’a acceptée directement, de manière délibérée.

Ce que nous voulons dire, c’est que l’aspect salvifique de la mort de Jésus doit être considéré à partir de la totalité de sa vie et de son ministère dont la mort est l’accomplissement.

Mettons en exergue ici deux aspects qui donne à la mort de Jésus une valeur salvifique :

a) Le désir de Jésus d’accepter le dessein d’amour rédempteur du Père anime toute sa vie. A partir de son Incarnation, le Fils de Dieu a accueilli le dessein de salut de Dieu dans sa mission rédemptrice. Ainsi, toute la vie de Jésus est un évènement rédempteur car toute sa vie a été animée par l’accomplissement de la volonté du Père : Ma nourriture, c’est de faire la volonté de Celui qui m’a envoyé et d’accomplir son œuvre (Jn. 4, 34).

Son sacrifice pour ôter les péchés du monde (cf. 1 Jn. 2, 2) met en lumière sa communion d’amour avec le Père. Lui-même affirme : Voici pourquoi le Père m’aime : parce que je donne ma vie (Jn. 10, 17). Il manifeste aussi sa parfaite obéissance à la volonté du Père : Il faut que le monde sache que j’aime le Père, et que je fais comme le Père me l’a commandé (Jn. 14, 31)40.

b) Jésus a accepté librement dans son cœur d’homme l’amour rédempteur du Père pour les hommes. Il les a aimés également jusqu’à la fin (cf. Jn. 13, 1) car il n’y a pas de plus grand amour que de donner sa vie pour ceux qu’on aime ( Jn. 15, 13). En effet, il a accepté librement sa Passion et sa mort par amour du Père et des hommes qu’il veut sauver. Cette conscience, cette liberté, Jésus la manifeste : Nul ne peut m’enlever ma vie : je la donne de moi-même (Jn. 10, 18)41.

## Pistes de réflexion :

1. Jésus invite Pierre et les autres disciples à prendre la croix et à le suivre jusqu’à Jérusalem. Comment voyez-vous la croix ? Comment la portezvous ?

2. Penser à la croix du Christ et à l’invitation qu’il nous adresse vous aide-t-il dans votre vie quotidienne et personnelle ?

3. Que signifie pour vous que Jésus ait transformé sa mort en acte d’amour, en sacrifice pour nos péchés et en glorification de Dieu ?

4. Avez-vous eu l’occasion de faire quelque expérience en lien avec cette affirmation ?

## Notes

26 BORKMAN, G., Jésus de Nazareth, ed. Sigueme, Salamanca, 1975.
27 CEC, n° 554.
28 BENOÎT XVI, op. cit., II, 14.
29 Ibid., II, 15.
30 Ibid., II, 16.
31 Ibid., II, 33-34.
32 Ibid., II, 48.
33 CEC, n° 610.
34 Ibid., n° 611.
35 BENOÎT XVI, op. cit., 165.
36 CEC, n° 574.
37 Ibid., n° 580.
38 Cf. CEC, n° 599.
39 Commission internationale de Théologie, Questions choisies de christologie, IV, B, 22.
40 Cf. CEC, n° 606.
41 CEC, n° 609.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('6d134c17-ea08-5047-aae3-735b721701bd:5', '6d134c17-ea08-5047-aae3-735b721701bd', 5, $bl$TABLE 4 — RESURRECTION ET ASCENSION DE JESUS, LE CHRIST$bl$, $bl$Chrétiens, nous confessons dès l’origine du christianisme que Jésus, le Crucifié, le troisième jour, est ressuscité d’entre les morts, est monté aux cieux et est assis à la droite de Dieu le Père tout-puissant. Cette proclamation trouve de profondes racines dans le NT.

La conviction que Dieu a vraiment ressuscité Jésus pour notre salut est contenue et présupposée dans tout le NT. Il en va de même des récits historiques concernant Jésus, de l’annonce de l’évangile par Paul aux païens, des discussions avec les juifs, de la lecture nouvelle de l’AT, de l’existence de l’Eglise et de sa mission dans le monde.

La résurrection du Christ est le fondement de toute la foi chrétienne. L’objectif de cette Table est d’approfondir la connaissance de ce noyau central et fondamental de la foi chrétienne : la Résurrection de Jésus et sa glorification auprès du Père. Cette Table nous permettra de mettre en lumière une fois de plus l’évènement de la mort du Christ et sa signification rédemptrice.

## 4.1. La Résurrection de Jésus, le Christ

Il semblait que tout s’était terminé avec la mort violente et ignominieuse de Jésus sur la croix. Les disciples pensèrent aussi que sa mort sonnait la fin de leurs espérances. Déçus et résignés, ils revinrent vers leur famille et reprirent leur profession. Le message de Jésus concernant le Royaume de Dieu qui était devenu proche semblait être démenti par sa fin.

Toutefois, les choses évoluèrent après le Vendredi Saint. Elles prirent un tout autre tour. Le groupe des disciples se réunit à nouveau. La communauté se forma et l’Eglise commença une mission universelle. Ce nouveau commencement avec son puissant dynamisme historique ne peut se comprendre, d’un point de vue historique, que s’il y a eu, à la base, une espèce d’explosion initiale.

Le NT ne nous dit pas que la résurrection de Jésus était attendu par les disciples. Il nous la présente comme réalisée, opérée par Dieu, et révélée à des témoins déterminés. La résurrection de Jésus n’est pas un fait qu’on peut prouver et démontrer historiquement mais bien une réalité que la foi peut accueillir et expérimenter.

La Résurrection du Christ ne fut pas un retour à la vie terrestre, comme ce fut le cas pour les résurrections qu’il avait accomplies avant Pâques : la fille de Jaïre, le jeune de Naïm, Lazare. Ces faits étaient des événements miraculeux, mais les personnes miraculées retrouvaient, par le pouvoir de Jésus, une vie terrestre " ordinaire ". A un certain moment, ils mourront de nouveau. La Résurrection du Christ est essentiellement différente. Dans son corps ressuscité, il passe de l’état de mort à une autre vie au-delà du temps et de l’espace. Le corps de Jésus est, dans la Résurrection, rempli de la puissance du Saint-Esprit ; il participe à la vie divine dans l’état de sa gloire, si bien que S. Paul peut dire du Christ qu’il est " l’homme céleste " (cf. 1 Co 15, 35-50)42.

D’après le témoignage de tout le NT, les disciples de Jésus ont annoncé, peu de temps après sa mort que Dieu l’avait ressuscité, que le crucifié s’était montré vivant et qu’il les avait envoyés annoncer cette Bonne Nouvelle au monde entier.

Le témoignage biblique prend deux directions différentes : celle du Kérygme pascal et celle des histoires pascales. Le Kérygme pascal, à son tour, se présente soit sous la forme de confessions de foi, soit sous une forme liturgique.

Le Père José Ramon Busto Saiz43 explique comment ces témoignages bibliques doivent être compris d’après l’exégèse historico-critique actuelle.

## 4.1.1. Les confessions de foi

Les confessions de foi sont des phrases brèves qui témoignent de la résurrection de Jésus. Elles étaient répétées et enseignées. Elles servaient à exprimer la conviction de la communauté primitive que le Seigneur, après la mort, vit. Ce sont les témoignages littéraires les plus primitifs de la résurrection de Jésus.

La plus ancienne se trouve en Romains 10, 9 ou en 1 Corinthiens 15, 3-5. Dans la Première aux Corinthiens (15, 5) nous est transmis par écrit l’un des premiers témoignages conservés au sujet de la résurrection de Jésus : Avant tout, je vous ai transmis ceci, que j’ai moi-même reçu : le Christ est mort pour nos péchés conformément aux Écritures, et il fut mis au tombeau ; il est ressuscité le troisième jour conformément aux Écritures, il est apparu à Pierre, puis aux Douze. Ou bien la phrase de Romains 10, 9 : Jésus est Seigneur. Il y a aussi Luc 24, 34 : Le Seigneur est réellement ressuscité : il est apparu à Simon-Pierre.

## 4.1.2. Récits concernant le tombeau vide

Les quatre évangiles relatent tous la découverte du sépulcre ouvert et vide au matin du premier jour de la semaine. Ils sont également d’accord pour la présentation de certains éléments. Mais, ils divergent pour d’autres. Ils relatent tous que le sépulcre a été trouvé ouvert et vide par quelques femmes et que cela a eu lieu au matin du premier jour de la semaine, après le sabbat. La raison qu’ont les femmes de visiter le tombeau, c’est de compléter les rites funéraires. Seul Matthieu nous dit qu’elles vinrent pour regarder le sépulcre. Elles courent ensuite l’annoncer aux disciples.

Chez les Synoptiques, les femmes sont témoins d’une annonciation (hiérophanie), ce que l’on ne trouve pas chez Jean. Ce dernier « concentre » les femmes en Marie- Madeleine même si celle-ci utilise un pluriel : Nous ne savons pas où on l’a déposé. Cela laisse supposer l’existence d’un texte antérieur où les femmes devaient être plusieurs.

L’interprétation de chaque évangéliste va prendre comme base cette tradition commune.

Chez Marc, un message est adressé aux femmes pour leur indiquer où chercher le Seigneur désormais. Marc nous laisse entendre que Jésus ne se trouve plus parmi les morts. Il faut situer sa narration dans le contexte du message qu’il veut transmettre à la communauté chrétienne :les chrétiens ne parviendront à la résurrection que s’ils parcourent le chemin de la croix et s’ils livrent leur vie comme Jésus l’a fait.

Matthieu transforme le récit en y adjoignant des éléments apocalyptiques connus par la tradition juive : le tremblement de terre, l’ange qui a l’aspect de l’éclair, dont le vêtement est blanc comme neige, qui fait rouler la pierre du sépulcre et qui s’assied dessus. Chez Matthieu, autour du sépulcre commence la polémique judéo-chrétienne : Jésus, le crucifié, est-il ressuscité ou les disciples ont-ils volé son corps ? le récit relate comment les gardes restent sans voix tandis que les femmes reçoivent la mission d’annoncer la résurrection du Seigneur.

Chez Luc, les femmes constatent les premières que le sépulcre est vide mais c’est Pierre qui le confirme officiellement. Jésus a disparu du sépulcre parce qu’il a été enlevé : il est vivant. Cela suppose l’accomplissement de ce que Jésus avait prédit. Il n’y a pas d’annonce, ni d’envoi en Galilée. Chez Luc, Jésus apparaît à ses disciples à Jérusalem.

Chez Jean, c’est sur une femme qui reconnaît le Seigneur en écoutant sa parole – Marie – que se concentre l’épisode. Le récit s’achève en se concentrant sur les rôles de Pierre et du disciple que Jésus aimait. Ce dernier représente la communauté johannique et croit avant Pierre.

Les souvenirs des faits qui ont eu lieu lors du matin du premier jour de la semaine ont été orientés et interprétés par les évangélistes selon leur vision du mystère chrétien ? toutefois, le fait que l’on ait trouvé le tombeau ouvert et vide ne prouve pas par lui-même la résurrection du Seigneur.

A ce sujet, Walter Kasper peut écrire : La constatation d’un noyau historique dans les récits autour du tombeau n’a rien à voir avec une preuve de la résurrection. Historiquement, la seule chose que l’on puisse prouver c’est la probabilité que le tombeau ait été trouvé vide. Mais rien ne peut être dit, d’un point de vue historique, sur la manière dont le tombeau a été vidé. Le tombeau vide, par lui-même est un phénomène ambigu. On trouve, dans le NT, diverses explications (Mt. 28, 11-15 ; Jn. 20, 15). La clarté sur cette question se fait grâce à la prédication qui se base sur les apparitions pascales. Le tombeau vide ne constitue pas pour la foi une quelconque preuve, mais bien un signe44.

## 4.1.3. Les récits d’apparitions

C’est par les récits d’apparition que les premiers témoins nous racontent l’expérience de leurs rencontres avec le Ressuscité. Et cette rencontre directe avec Dieu n’a pas eu d’équivalent dans l’histoire. Pour transmettre leur expérience, les premiers témoins vont utiliser les récits d’apparitions.

Tous ces récits comportent cinq éléments structurels. Ils ont tous la même structure :

a) Une situation donnée : la présence des apôtres ou des femmes ;

b) Jésus va à leur rencontre de manière inopinée ;

c) Jésus les salue ;

d) Il est reconnu, parfois dans le doute, mais il est reconnu ;

e) Une mission est reçue : le Seigneur ressuscité les charge de quelque chose. Ces cinq éléments se trouvent toujours dans toutes les apparitions. Il existe des narrations dramatisées, plus amples. On y trouve toujours ces cinq éléments auxquels s’ajoute une série de détails qui nous disent comment les premiers témoins ont perçu et compris la résurrection. On note fréquemment que le Seigneur n’est pas reconnu de prime abord.

Marie-Madeleine, les disciples d’Emmaüs ne reconnaissent pas le Seigneur. On veut nous faire comprendre par-là que comme Jésus n’est pas revenu à la vie terrestre que nous connaissons, il n’est pas perceptible comme un objet ou comme une personne que nous verrions face à nous. Jésus est entré dans la vie de Dieu. On peut être près de Jésus sans se rendre compte que c’est lui.

Le Seigneur ressuscité doit être reconnu avec les yeux de la foi. On croit au Seigneur Ressuscité. Il apparaît à celui qui croit. La communauté se rend compte qu’il existe des moments où le Seigneur ressuscité se rend présent et où l’on peut le reconnaître. Et cela, elle l’exprime dans les récits.

Le Seigneur est apparu aux disciples d’Emmaüs sur le chemin et ils l’ont reconnu à la fraction du pain. Dans l’évangile de Jean, lorsque Marie Madeleine ne le reconnaît pas et qu’elle croit que c’est le jardinier, Jésus se fait reconnaître en l’appelant « Marie ». c’est en entendant sa parole qu’elle l’a reconnu. A partir de là, nous pouvons savoir comment le Seigneur va se rendre présent dans l’Eglise : par la fraction du pain, par sa parole et lorsque nous suivons son chemin, éclairés par les Ecritures.

## 4.2. La Résurrection, fondement de notre foi

Paul écrit : Si le Christ n’est pas ressuscité, notre proclamation est sans contenu, votre foi aussi est sans contenu […] vous êtes encore sous l’emprise de vos péchés ; et donc, ceux qui se sont endormis dans le Christ sont perdus (1 Cor. 15, 14-18).

Ainsi donc Paul affirme rien moins que l’inconsistance et la vacuité de notre Foi si le Christ n’est pas ressuscité d’entre les morts. La résurrection du Crucifié est pour lui comme pour tout le NT le nerf et l’axe de la foi chrétienne. C’est ainsi que l’Eglise l’a également compris tout au long de l’Histoire comme en témoigne surtout la liturgie45.

La Foi en la résurrection est l’origine, le cœur et le modèle de l’être chrétien. Qu’est-ce qui fait que nous sommes chrétiens si ce n’est, en définitive, le fait que nous croyions que Dieu a ressuscité Jésus, qu’il l’a fait passer de la mort à la vie pour notre salut.

Celui qui croit à la résurrection est convaincu que Dieu agit dans le monde. Ce qui est arrivé lors de la résurrection de Jésus est le premier exemple que cela arrive lorsque des personnes sont vraiment unies, qu’elles forment une communauté où l’esprit suscite une compréhension progressive du sens de la vie et où tout acte de service aimant se transforme en témoignage de Dieu et de Jésus-Christ46.

## 4.3. Contenu de la foi en la Résurrection de Jésus 4.3.1. La résurrection, acte de puissance de Dieu

La résurrection de Jésus ne signifie pas un retour à l’état de vie antérieur. Ressuscité d’entre les morts, le Christ ne meurt plus ; la mort n’a plus de pouvoir sur lui […] Lui qui est vivant, c'est pour Dieu qu'il est vivant (Ro. 6, 9 sqq). la résurrection ne consiste pas à revenir à la vie antérieure. Elle est le commencement de la nouvelle création (cf. 1 Cor. 15, 42 sqq.) Aussi, lorsque le NT parle de la résurrection de Jésus, il affirme qu’avec Jésus ont commencé les temps eschatologiques. Jésus est le premier des ressuscités (cf. Act. 26, 23 ; 1 Cor. 15, 20 sqq ; Col. 1, 18).

La résurrection est la révélation et la réalisation du Royaume de Dieu annoncé par Jésus. En ressuscitant Jésus d’entre les morts, Dieu a montré sa fidélité dans l’amour. Il s’est définitivement identifié à Jésus et à sa cause. La foi en la résurrection se fonde sur le pouvoir créateur et la fidélité de Dieu.

La foi pascale témoigne que Dieu a un pouvoir qui dépasse la réalité existante, qui transcende même la mort. Elle ose parier sur la vie et la mort à cause de ce Dieu pour qui tout est possible. Une foi chrétienne qui ne serait pas foi en la résurrection serait une contradiction. Ce n’est pas quelque chose qui a été rajouté à la en Dieu et en Jésus-Christ. La résurrection récapitule et est l’essence de cette fois.

## 4.3.2. La résurrection de Jésus comme exaltation

La résurrection de Jésus constitue une action divine unique. Il n’y en pas d’analogue. Cette action de Dieu, toutefois, a lieu en celui qui a été crucifié et enseveli. La résurrection a, en Jésus de Nazareth, son terme historique : il ne s’agit pas d’un simple évènement de foi. La continuité et l’identité entre le Crucifié et le Ressuscité se fondent exclusivement sur la fidélité de Dieu à la création et à l’alliance.

De nombreux passages du NT parlent d’exaltation au lieu de parler de résurrection. L’évangile de Jean est celui qui établit le plus clairement le lien entre la croix, la résurrection, l’exaltation et le don du Saint Esprit. Le terme exaltation ou plutôt élévation est une expression qui y a une double signification : elle indique l’élévation sur la croix tout comme l’élévation auprès du Père (cf. Jn. 3, 14 ; 8, 28 ; 12, 32) et la glorification (cf. Jn. 7, 39 ; 12, 16).

L’exaltation à la droite du Père ne signifie un éloignement de Jésus loin de ce monde mais le fait que Jésus se trouve près de Dieu, qu’il partage la condition divine, son pouvoir et sa gloire. Jésus, de ce fait, ne s’éloigne pas du monde. Il est présent à nos côté d’une nouvelle manière. Près de Dieu, il devient notre intercesseur.

La corporéité du ressuscité signifie par sa résurrection et son exaltation, Jésus- Christ, participe totalement à la condition divine et qu’il est, en même temps, d’une nouvelle façon toute divine près du monde, près de nous et avec nous jusqu’à la fin du monde (Mt. 28, 20).

## 4.3.3. La Résurrection de Jésus, évènement de salut

Pour le NT, la résurrection du Crucifié – avec son investiture et son pouvoir divin - n’est pas un évènement isolé, mais le début et l’anticipation de la résurrection des morts. Ce n’est pas un évènement singulier mais un évènement par lequel le monde s’ouvre au futur.

Elle ne signifie pas seulement l’accueil définitif de Jésus dans la communion et l’amour de Dieu, mais aussi qu’il a établi définitivement la paix et la réconciliation avec le monde. En Jésus, à travers Jésus, l’amour de Dieu s’est tourné irrévocablement vers tous les hommes.

L’amour et la fidélité de Dieu, révélés dans la croix et la résurrection de Jésus, sont la réalité eschatologique par excellence qui détermine le présent et à laquelle appartient tout futur. Dans la mesure où Jésus-Christ est en relation avec la personne, l’homme devient une créature nouvelle. La meilleure manière de décrire ce nouvel Etre dans le Christ, c’est d’utiliser le concept de liberté chrétienne.

La liberté chrétienne peut être décrite de la manière suivante :

➢ La liberté chrétienne est tout d’abord liberté par rapport au péché. Lorsque des réalités créées par Dieu deviennent des idoles et des buts ultimes, elles rendent esclave. L’homme ne s’en sert pas, il est asservi par elles. Elles deviennent des manières erronées de s’assurer la vie. Alors que c’est en Dieu qui donne la vie aux morts que l’on reçoit la vie. Aussi, la liberté chrétienne est-elle avant tout liberté par rapport au péché.

➢ La liberté chrétienne est ensuite liberté par rapport à la mort. Le salaire du péché, c’est la mort. Aussi, la mort n’est-elle pas un châtiment quelconque imposé par Dieu à cause du péché : elle en est la conséquence intrinsèque (Ro. 8, 13 ; Gal. 6, 8).

La présence nouvelle de Jésus au milieu de ses disciples non seulement fonde l’espérance et la liberté. Elle crée aussi une nouvelle communauté des disciples autour du Seigneur, présent d’une manière nouvelle. Aussi, après Pâque, l’Eglise se réunit-elle comme le peuple de Dieu de la nouvelle alliance.

La résurrection de Jésus montre que la Passion, la mort, la résurrection du Crucifié et le don de l’Esprit n’est pas un nouvel acte de Dieu mais un acte de salut décisif et définitif, que c’est le nouvel exode et le nouveau jour de l’expiation. En somme, une vision nouvelle et définitive du projet de salut de Dieu dont le cœur est la résurrection du crucifié.

## 4.3.4. La Résurrection comme révélation

La résurrection met en lumière la relation intime qui existe entre le salut et la révélation que Jésus fait de son Père, de lui-même et de l’homme.

En ce qui concerne Jésus, la résurrection révèle ce qui suit :

➢ Que son sacrifice n’est pas un châtiment imposé par Dieu mais une offrande agréable au Père qui confirme son identité de Messie.

➢ Que son humanité est glorifiée pour toujours. Et, dans son humanité, toute sa vie, son histoire et son message.

➢ Sa condition divine et la dignité de Jésus.

➢ Elle confirme le pouvoir et l’autorité qui émanait de lui lorsqu’il annonçait le Royaume de Dieu.

En ce qui concerne Dieu, la résurrection révèle ce qui suit :

➢ L’identité du Dieu de Jésus-Christ. La résurrection a donné aux disciples de voir sur le visage du Christ crucifié le visage humain de Dieu.

➢ Elle le fait reconnaître non seulement comme celui qui appelle à la vie, mais aussi comme celui qui donne la vie nouvelle. Dieu est identifié désormais non seulement comme celui qui ressuscite les morts mais aussi comme celui qui a ressuscité Jésus de la mort.

Au sujet des hommes et du monde, la résurrection révèle que par l’action de Dieu, la nouvelle vie des hommes et la transformation finale de l’Histoire ont commencé. En définitive, pour ce qui nous concerne et pour ce qui concerne le monde, la résurrection signifie l’irruption de l’eschatologie dans notre histoire.

## 4.4. L’Ascension de Jésus47

Tous les Evangiles notent que les apparitions du Ressuscité ont eu lieu durant une période de temps limité. La dernière apparition de Jésus se termine par l’entrée irréversible de son humanité dans la gloire divine symbolisée par la nuée et par le ciel où Il siège désormais à la droite de Dieu. Ce n’est que de manière tout à fait exceptionnelle et unique qu’ils se montrera à Paul (1 Cor. 15, 8) en une dernière apparition qui le constitue apôtre (cf. 1 Cor. 9, 1 ; Gal. 1, 16)48.

Le but de ces apparitions, c’est avant tout de réunir un groupe de disciples qui puissent témoigner que Jésus n’est pas resté dans le sépulcre, mais qu’il est vivant. Ce témoignage concret se transforme essentiellement en mission : annoncer au monde que Jésus est le vivant, qu’il est la vie même. Fait également partie du message, le fait d’annoncer que Jésus reviendra pour juger les vivants et les morts, et pour établir définitivement le Royaume de Dieu dans le monde.

Luc termine son Evangile en disant : Puis Jésus les emmena au dehors, jusque vers Béthanie ; et, levant les mains, il les bénit. Or tandis qu’il les bénissait, il se sépara d’eux et il était emporté au ciel. Ils retournèrent à Jérusalem en grande joie. Et ils étaient sans cesse dans le Temple à bénir Dieu (Lc. 24, 50-53).

Luc nous dit qu’ils étaient pleins de joie. On se serait attendu au contraire après que le Seigneur se soit éloigné d’eux définitivement. Jésus s’était séparé d’eux et la tâche qu’ils avaient reçue était apparemment irréalisable, au-dessus de leurs forces. Toute séparation produit de la souffrance. Comment comprendre tout cela ?

Les disciples ne se sentent pas abandonnés. Ils ne croient pas que Jésus se soit évanoui dans le ciel. Ils sont sûrs que le Ressuscité est présent parmi eux, d’une manière nouvelle et puissante. Ils savent que la droite de Dieu où il a été élevé implique un nouveau mode de présence qu’on ne peut pas perdre. C’est le mode par lequel Dieu peut nous être proche.

Le Livre des Actes des Apôtres commence avec le récit de l’ascension de Jésus. A la question de savoir si est arrivé le moment d’instaurer le royaume d’Israël, Jésus répond par une promesse et une mission. Il promet aux disciples qu’ils seront remplis de la force de l’Esprit Saint ; il leur donne comme mission d’être ses témoins jusqu’aux extrémités de la terre.

Le texte continue en mentionnant la nuée qui l’enveloppe et le soustrait à leurs yeux. Elle nous rappelle la nuée de la transfiguration (cf. Mt. 17, 5 ; Mc. 9, 7 ; Lc. 9, 34 sqq.). Elle nous fait penser à la Tente de la Rencontre de l’Ancienne Alliance, où la nuée manifeste la présence de Yahvé (cf. Ex. 40, 34 sqq.) qui, toujours sous forme de nuée, précède Israël lors de la marche au désert (cf. Ex. 13, 21).

La mention de la nuée a un caractère nettement théologique. Elle présente la disparition de Jésus non comme un voyage stellaire, mais comme son entrée dans le mystère de Dieu.

Le Jésus qui quitte les apôtres ne va pas quelque part, dans le lointain cosmos. Il entre en communion de vie et de puissance avec Dieu. Il ne nous a pas quittés. Au contraire, en vertu du pouvoir même de Dieu, il est maintenant toujours présent près de nous.

Si Jésus est près du Père, il n’est toutefois pas loin mais bien proche de nous. Il ne se trouve plus maintenant à un seul endroit du monde, comme avant son ascension. Grâce à son pouvoir, il transcende l’espace. Il n’est pas en un seul endroit. Il est désormais présent auprès de tous. Tous peuvent l’invoquer quel que soit le lieu, quelle que soit l’époque de l’Histoire.

Le texte de l’Ascension continue en mentionnant deux hommes en vêtements blancs qui adressent un message aux disciples : Galiléens, pourquoi restez-vous là à regarder vers le ciel ? Ce Jésus qui a été enlevé au ciel d’auprès de vous, viendra de la même manière que vous l’avez vu s’en aller vers le ciel (Act. 1, 11).

Ces propos confirment la foi au retour de Jésus. Ils soulignent en même temps que la tâche des disciples n’est pas de rester là à regarder le ciel ou de connaître les temps et les moments présents dans le secret de Dieu. Leur tâche est de témoigner du Christ jusqu’aux extrémités de la terre.

L’Ascension du Christ marque l’entrée définitive de l’humanité de Jésus dans le domaine céleste de Dieu d’où il reviendra (Act. 1, 11), mais qui entre-temps le cache aux yeux des hommes (cf. Col. 3, 3)49.

## Pistes de réflexion :

1. La rencontre avec Jésus ressuscité a produit un retournement et un changement dans la vie des Apôtres. Quel changement la présence du Seigneur a-t-il produit dans notre vie de couple ?

2. Reconnaissons-nous le Ressuscité chaque fois que nous recevons le pain eucharistique et que nous écoutons sa Parole ?

3. Lors de l’Ascension de Jésus, les Apôtres ont reçu la tâche de témoigner jusqu’aux extrémités de la terre. Comment accomplissons-nous cette tâche de disciples missionnaires ? La mettons-nous en œuvre avec la même joie et le même bonheur que les disciples lorsqu’ils l’ont reçues ?

## Notes

42 CEC, n° 646.
43 BUSTO SAIZ, J. R., Cristologia para empezar, 4a edicion, Editorial Sal Terrae.
44 Jesus el Cristo, ediciones Sigueme, Salamanca, 1976.
45 KESSLER, H., Manual de Cristologia, editorial Herder, 2003.
46 NEUMAN, M., Cristologia : Verdadero Dios, verdadero hombre, Loyola Press, 2005.
47 BENOÎT XVI, op. cit. De l’entrée à Jérusalem à la Résurrection.
48 CEC, n° 659.
49 CEC, n° 665.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('6d134c17-ea08-5047-aae3-735b721701bd:6', '6d134c17-ea08-5047-aae3-735b721701bd', 6, $bl$TABLE 5 — LE MYSTERE DE L’INCARNATION DU FILS DE DIEU$bl$, $bl$A bien des reprises et de bien des manières, Dieu, dans le passé, a parlé à nos pères par les prophètes ; mais à la fin, en ces jours où nous sommes, il nous a parlé par son Fils qu’il a établi héritier de toutes choses et par qui il a créé les mondes (Hbx. 1, 1-2).

La présence de Dieu dans le monde est une conviction qui habite le christianisme dès les premiers temps. Toutefois, il est aussi intimement persuadé qu’à partir de l’Incarnation du Fils, cette proximité de Dieu a atteint son degré maximum, indépassable. Il s’agit d’un évènement unique et définitif.

L’Église appelle " Incarnation " le fait que le Fils de Dieu ait assumé une nature humaine pour accomplir en elle notre salut (CEC 461).

La foi en la vérité de l’Incarnation du Fils de Dieu est la joyeuse conviction de l’Eglise depuis ses débuts. Le mystère de l’Incarnation comporte deux aspects théologiques, liés l’un à l’autre : un aspect de révélation puisque par l’Incarnation du Fils et par toute sa vie nous est révélé le mystère de l’amour Dieu envers les hommes de manière tout à fait insoupçonnée, un aspect de salut, puisque par sa présence le Fils nous a révélé Dieu et apporté le Salut.

C’est cette conviction que réaffirme le Catéchisme. : La foi en l’Incarnation véritable du Fils de Dieu est le signe distinctif de la foi chrétienne : " A ceci reconnaissez l’esprit de Dieu : Tout esprit qui confesse Jésus-Christ venu dans la chair est de Dieu " (1 Jn 4, 2)50.

Ce mystère est présent dans le NT et sa formulation par l’Eglise remonte au témoignage de foi qui y est proclamé. Saint Jean, dans le Prologue, le proclame clairement : Et le Verbe – qui était auprès de Dieu – s’est fait chair et il a habité parmi nous (Jn. 1, 14). Et il ajoute : Jésus est venu enlever le péché du monde (cf. Jn. 1, 29). La volonté de salut universel de Dieu et l’unique médiation du Christ, qui s’est livré lui-même en rançon pour tous les hommes sont mises en relation, l’une avec l’autre, dans le NT.

Ce mystère est également présent dans ce que l’on appelle les évangiles de l’enfance (Mt. 1, 17-25 ; Lc. 1, 26-38 ; 2, 1-20). On y décrit la naissance de Jésus et on en donne la signification. Matthieu et Luc mettent en lumière, dans la naissance de Jésus, l’intervention de Dieu le Père, d’une part, et de l’Esprit Saint, de l’autre.

D’un point de vue humain, selon Luc, c’est Marie qui est le personnage central. Librement, par son consentement, elle a ouvert son sein à l’Incarnation du Fils de Dieu. Comme on peut le voir, le récit évangélique de l’Incarnation, s’il contemple Dieu qui décide de s’incarner et de venir participer à l’aventure humaine, n’en contemple pas moins Marie qui, par sa participation libre de créature, rend possible l’Incarnation.

Telle est la nouveauté mise en exergue par les évangiles : dabs l’Incarnation du Verbe, Dieu et l’humanité collaborent. C’est le mystère de la Nouvelle Alliance. L’Alliance entre Dieu et l’humanité, qui, dans l’AT, s’était réalisée grâce à des hommes – Abraham, Moïse et les prophètes – se réalise maintenant en plénitude en Marie.

Saint Paul cite d’ailleurs une hymne où l’Eglise de son temps chante le mystère de l’Incarnation :

Ayez en vous les dispositions qui sont dans le Christ Jésus : Le Christ Jésus, ayant la condition de Dieu, ne retint pas jalousement le rang qui l’égalait à Dieu. Mais il s’est anéanti, prenant la condition de serviteur, devenant semblable aux hommes. Reconnu homme à son aspect, il s’est abaissé, devenant obéissant jusqu’à la mort, et la mort de la croix (Ph. 2, 5-8).

Saint Paul considère l’Incarnation comme le mystère par excellence révélé par Dieu à ses saints et à ses élus pour qu’ils puissent comprendre le dessein de salut et d’amour de Dieu dans le Christ.

Le Credo de la Tradition vivante de l’Eglise nous laisse voir la relation intime entre la venue du Fils de Dieu dans le monde et la libération du péché lorsque nous confessons : Pour nous les hommes et pour notre salut, il descendit du ciel. Par l’Esprit Saint, il a pris chair de la Vierge Marie et s’est fait homme (Symbole de Nicée-Constantinople).

Aussi, le mystère de l’Incarnation contient-il la puissance de tous les secrets et de toutes les figures de l’Ecriture. Seul le Verbe de Dieu fait chair peut nous enseigner la science de Dieu51.

## 5. 1. Le but de l’Incarnation

Dieu a agi de manière spéciale et vraiment unique en nous envoyant son Fils. Il s’agit d’un évènement unique et définitif. Le Fils de Dieu prend chair de la Vierge Marie, sa mère. D’une manière mystérieuse et merveilleuse, le Fils de Dieu, en naissant comme homme du sein de la Vierge devient Jésus de Nazareth. Il est pleinement homme et pleinement Dieu52.

Arrivé à ce point de la réflexion surgit nécessairement la question : Pourquoi le Fils de Dieu s’est-il fait homme ? Le Catéchisme de l’Eglise Catholique y répond en résumant le but de l’Incarnation en quatre points. Chacun de ces aspects s’oriente nécessairement vers la révélation de l’amour de Dieu et la réconciliation du monde avec Dieu. Aussi, peut-on observer que la première bénéficiaire de l’Incarnation, c’est l’homme. Elle se produit pour l’homme, pour notre salut (CEC, n°456-460) :

➢ Le Verbe s’est fait chair pour nous sauver en nous réconciliant avec Dieu : " C’est Dieu qui nous a aimés et qui a envoyé son Fils en victime de propitiation pour nos péchés " (1 Jn 4, 10). La venue du Fils de Dieu en ce monde est en elle-même un évènement sauveur. Il est venu dans le monde une seule fois pour nous libérer du péché. Aussi, l’unique sacrifice du Christ doit-il être mis en relation – dans une relation inséparable – avec l’évènement unique et définitif de l’Incarnation.

➢ Le Verbe s’est fait chair pour que nous connaissions ainsi l’amour de Dieu. Par l’Incarnation du Fils et par toute sa vie, le mystère de l’amour de Dieu est révélé aux hommes. La preuve que Dieu nous aime, c’est que le Christ est mort pour nous, alors que nous étions encore pécheurs (Ro. 5, 8). Dieu a tellement aimé le monde qu’il a donné son Fils unique (Jn. 3, 16). L’amour du Christ est manifestation de l’amour du Père. En lui qui est l’image du Dieu invisible, nous voyons le Père lui-même qui nous a aimés jusqu’au bout. Le Fils, en nous révélant le visage miséricordieux du Père nous a apporté le salut.

➢ Le Verbe s’est fait chair pour être notre modèle de sainteté. Par son Incarnation, le Fils de Dieu se révèle comme le modèle à suivre : Prenez sur vous mon joug et apprenez de moi... (Mt 11, 29) parce qu’il est la voie, la vérité et la vie (Jn 14, 6). Jésus est le modèle du commandement nouveau et de la Loi nouvelle exprimée dans les Béatitudes. Le Père demande aux disciples d’écouter son Fils (Mc. 9, 7).

➢ Le Verbe s’est fait chair pour nous rendre " participants de la nature divine " (2 P 1, 4). Le NT. Affirme avant tout que le Christ est l’image de Dieu (2 Cor. 4, 4 ; Col. 1, 15). Par ailleurs, il enseigne que l’homme est appelé à reproduire l’image du Christ, l’homme céleste (Ro. 8, 29 ; 1 Cor. 15, 49 ; 2 Cor. 3, 18). Saint Athanase disait : Car le Fils de Dieu s’est fait homme pour nous faire Dieu. Tel est le but de l’Incarnation : que l’homme, en entrant en communion avec le Verbe, devienne fils de Dieu. La perfection de la nature humaine qui vient de ce que le Fils de Dieu l’a assumée indique que la perfection de l’homme se réalise en étant configuré au Christ. Il l’a rendu lui-même possible en assumant notre condition d’homme par l’Incarnation.

## En résumé, on peut dire que :

➢ L’unicité du sacrifice du Christ a une relation intime avec l’unicité de l’Incarnation.

➢ L’Incarnation du Christ et son sacrifice rédempteur, dans la relation intime qu’ils ont l’un avec l’autre, ne sont pas orientés seulement vers le pardon des péchés mais surtout vers l’abondance d’amour et de grâce

➢ Le Fils, image du Père, par son Incarnation réalise la véritable humanité. Il est la véritable icône de l’homme selon le plan de Dieu.

➢ Il est le Premier-Né de beaucoup de frères (Ro. 8, 20). Il s’ensuit donc que le Fils de Dieu s’est fait homme surtout pour mener la création à son accomplissement.

➢ Dès avant la création, Dieu avait en vue une humanité rachetée par le Christ, appelée à vivre pleinement dans la gloire du Royaume de Dieu53.

➢ Aussi, faut-il entendre l’affirmation du Credo selon laquelle le Verbe s’est fait chair pour nous les hommes et pour notre salut, dans un contexte ample de création-rédemption-plénitude.

## 5. 2. La préexistence du Verbe

Au commencement était le Verbe et le Verbe était auprès de Dieu et le Verbe était Dieu […] C’est par lui que tout est venu à l’existence, et rien de ce qui s’est fait ne s’est fait sans lui […] Et le Verbe s’est fait chair, il a habité parmi nous (Jn. 1, 1. 14). C’est par cette affirmation que Jean commence son Evangile.

Ce texte de l’évangile de Jean tout comme tout le NT assure qu’il n’est indifférent pour aucun être humain que le Fils de Dieu se soit fait homme et soit entré dans l’histoire des hommes. Le Logos, le Verbe – la Parole – est la lumière qui éclaire tout homme en venant en ce monde (Jn. 1, 9). Parvient à tous même si nous ne savons pas comment – la lumière qu’est le Verbe fait chair.

Le cardinal Ratzinger, préfet de la S. Congrégation pour la Doctrine de la Foi, face aux opinions qui soutiennent que ne nous a pas été révélé que le Fils de Dieu subsiste de toute éternité dans le mystère de Dieu, distinct du Père et du Saint Esprit, écrivait : l’énoncé concernant la préexistence du Verbe n’est pas le résultat d’un raisonnement spéculatif mais la simple formulation d’un mystère : Jésus est vraiment le Fils unique du Père, aimé depuis toujours. Il est le Verbe, la Parole en qui Dieu s’auto communique aux hommes54.

Aussi pouvons-nous comprendre que confesser la préexistence du Verbe est un présupposé nécessaire pour la foi en l’Incarnation. Cela signifie aussi que lorsque Jésus a été conçu et qu’il est né, ce n’est pas une nouvelle personne qui est entrée en scène. L’origine du Christ, ce n’est pas quand il est né. Il existait déjà comme Fils éternel de Dieu ou comme Verbe éternel de Dieu. C’est ce qu’affirme le Symbole de Nicée-Constantinople que nous confessons : né du Père avant tous les siècles.

Aussi, confesser la consubstantialité et la préexistence du Verbe équivaut à reconnaître Jésus-Christ comme celui en qui se trouve la substance, l’essence de Dieu luimême. Cela implique que la réalité et l’intimité profonde de Dieu se révèle en Jésus, dans la mesure où il est Fils du Père55.

Nous trouvons là les motifs centraux pour affirmer la préexistence : la divinité du Verbe, sa consubstantialité avec le Père, son rôle créateur et l’Incarnation.

La foi en la préexistence du Verbe met en lumière l’amour de Dieu envers les hommes. Dieu aurait pu continuer d’envoyer des prophètes. La présence personnelle de son Fils préexistant exprime de manière totalement insoupçonnée le désir de Dieu d’être avec nous, de partager notre souffrance et de nous racheter de notre condition de pécheurs. Si Jésus-Christ, en effet, n’avait pas été éternel, il n’aurait pas pu non plus nous introduire dans la vie éternelle, c’est-à-dire dans la communion définitive avec Dieu. De même, si Jésus n’avait pas été semblable à nous en toute chose, excepté le péché, il n’aurait pas pu nous racheter non plus du péché.

La préexistence du Fils de Dieu maintient parfaitement unies entre elles les doctrines de la création, de l’Incarnation et de la rédemption. Le Fils de Dieu qui a participé à l’œuvre créatrice du Père est celui qui, devenu homme, a mené à son accomplissement la rédemption de l’humanité en mourant sur la croix. En effet, ce n’est que si le don du Christ pour l’humanité trouve son origine en Dieu, c’est-à-dire dans le Fils coéternel au Père, que son don acquiert réellement un caractère salvifique.

Réaffirmons encore ce que nous avons dit plus haut : loin d’être un discours intellectuel, la préexistence éternelle de Jésus-Christ comme Verbe de Dieu constitue le présupposé indispensable pour ce qui regarde la vérité concernant la vie éternelle et le message salvifique de Jésus.

## 5.3. La personne de Jésus, le Christ56

L’Incarnation nous oriente vers l’admirable mystère de la réalité divine et humaine unies en la personne de Jésus de Nazareth. La réflexion théologique des Pères de l’Eglise montre que cela a toujours été un aspect central de la foi de l’Eglise.

Le développement du dogme des premiers siècles de l’Eglise a mis en relief la perfection de la divinité et de l’humanité du Christ. Les considérations concernant le salut de l’homme ont provoqué le développement du dogme de foi en Jésus-Christ, toujours en étroite relation avec le mystère trinitaire de Dieu. Elles ont amené à affirmer la consubstantialité de Jésus avec le Père, lors du Concile de Nicée et sa consubstantialité avec nous par son humanité, lors de celui de Chalcédoine.

Résumons ce point fondamental : les Pères de l’Eglise ont développé l’un et l’autre aspect en mettant en lumière la double génération : celle, éternelle, du Père comme Fils de Dieu, celle, temporelle de Marie, en tant qu’homme.

Le Concile de Chalcédoine tranchera de manière définitive la question de l’union de la nature divine et de la nature humaine dans l’unique personne du Christ. L’Incarnation du Fils de Dieu ne signifie pas que Jésus-Christ soit partiellement Dieu et partiellement homme. Cette union n’est pas un mélange confus du divin et de l’humain, ni une union extrinsèque des deux natures.

A la question Qu’est Jésus-Christ ? on répond qu’il est constitué de deux natures humaine et divine. A la question Qui est Jésus-Christ ? on répond qu’il est la personne divine du Fils de Dieu devenu homme véritable.

Fruit de la réflexion théologique et philosophique, le terme de personne a diverses acceptions. On l’utilise pour exprimer le mystère de la Trinité en dieu – un seul Dieu et trois personnes divines -, le mystère du Fils de Dieu fait homme – une personne en deux natures divine et humaine – et le mystère de tout être humain qu’est la personne humaine.

Dans le texte de Jean : Le Père et moi, nous sommes UN (Jn. 10, 30), on remarquera que pour distinguer l’unicité de nature en Dieu - nous sommes UN – de la relation - Le Père et moi -, on suppose le terme de personne.

Aussi, le terme personne s’entend-il de la relation qui constitue le Père, le Fils et l’Esprit Saint comme des personnes singulières. En même temps les unit la commune participation à la nature divine. Le terme personne dans la Trinité désigne la distinction et, pour le Christ, désigne l’unité.

On présentera plus en détail, dans la table 6, ce qui concerne la divinité et l’humanité dans l’unique personne de Jésus-Christ.

## 5.4. La conscience de Jésus

La question de la conscience de Jésus nous introduit encore plus dans le mystère de la personne de Jésus-Christ et de la foi christologique de l’Eglise. L’existence d’une conscience humaine chez Jésus est une nouvelle confirmation de l’intégrité et de la perfection de sa nature humaine. Celle-ci a une volonté propre et produit des opérations authentiquement humaines (Conciles de Constantinople I, Chalcédoine et Constantinople III).

Cette perfection, loin de l’éloigner de notre condition humaine, lui permet de s’unir plus intimement à elle car, par obéissance à la volonté du Père, elle lui permet de porter les péchés de tous les hommes et ainsi de nous racheter de l’esclavage dans lequel le péché nous avait plongé.

La conscience que jésus possède de sa singulière relation filiale avec le Père est le fondement et le présupposé de sa mission. Mais on peut aussi, à partir de sa mission, comprendre quelle était sa conscience. Des attitudes humaines, des paroles et des actions du Jésus historique, on peut tirer des indications utiles concernant la conscience qu’il avait de lui-même et de sa mission. Jésus demande une réponse à sa question : Et vous, que dites-vous ? Pour vous, qui suis-je ? (Mt. 16, 15).

Cette question adressée aux disciples suppose que de la vie partagée avec leur Maître, ils ont pu obtenir des éléments suffisants pour lui donner une réponse adéquate, même avant l’évènement pascal.

Le Jésus historique manifeste surtout la conscience d’être dans une relation filiale avec Dieu – Père et Fils -. Jésus s’adresse à Dieu comme à son Père, d’une manière unique et authentique qui met en lumière la conscience de la réalité et de la vérité de cette affirmation. Mais Jésus n’appelle pas seulement Dieu Père ou Mon Père, de manière générale. Mais, lorsqu’il s’adresse à lui dans la prière, il l’invoque en disant Abba. Il indique ainsi qu’il y a là une relation absolument nouvelle (cf. Mc. 14, 36 ; Ro. 8, 15 ; Gal. 4, 6). Tous les Evangiles en témoignent.

Jésus avait conscience d’être le Fils du Père, d’être l’envoyé du Père, avec un pouvoir semblable à celui du Père. Ses contemporains comprirent la gravité inouïe de cette affirmation. Les Juifs cherchaient d’ailleurs à le faire périr : non seulement il violait le sabbat, mais encore il disait que Dieu était son propre Père, et il se faisait ainsi l’égal de Dieu (Jn. 5, 18). A travers sa conscience humaine, Jésus manifestait sa relation unique avec Dieu, son Père.

Les récits du NT montrent que Jésus avait une intention salvifique. La conscience qu’il a de sa relation filiale singulière avec son Père est le fondement et le présupposé de sa mission. Il a conscience d’être l’unique Sauveur, d’apporter un salut définitif. Toute sa vie est mission. Jésus a conscience d’être venu et d’être envoyé pour annoncer le Royaume de Dieu (Lc. 4, 43 ; Mt. 15, 24), pour accomplir la Loi (Mt. 5, 27), pour servir, et donner sa vie en rançon pour la multitude (Mc. 10, 45 ; 14, 24), pour chercher et sauver ce qui était perdu (Lc. 19, 10).

Toute la vie du Christ, depuis son entrée dans le monde (Hbx. 10, 5) jusqu’au don de sa vie est un « oui » unique à la volonté du Père, pour nous, pour notre salut. C’est ce que l’Eglise a prêché dès le début (cf. Ro. 5, 8 ; 1 Th. 5, 10 ; 2 Cor. 5, 15 ; 1 P., 2, 21 ; 3, 18).

La conscience qu’a Jésus de sa mission implique, par conséquent, celle de sa préexistence. Il est conscient et manifeste l’origine divine de la mission qu’il a reçue du Père : Moi, c’est de Dieu que je suis sorti et que je viens (Jn. 8, 42). Autrement dit, la conscience humaine de sa mission traduit dans le langage d’une vie humaine sa relation éternelle avec le Père.

La conscience salvifique de Jésus est aussi manifestée par sa volonté de fonder l’Eglise et de sauver tous les hommes en les invitant à former le Peuple de Dieu.

La conscience humaine de Jésus comporte deux aspects essentiels : sa propre conscience filiale de la relation avec Dieu comme étant son Père et sa conscience messianique en relation avec le salut de l’humanité. Il s’agit d’une unique conscience humaine dont le contenu manifeste l’origine divine de Celui qui a été envoyé par le Père pour dire les paroles de Dieu (Jn.3, 34 ; 12, 42) et accomplir sa volonté de salut (Jn.5, 30 ; 6, 38 ; 9, 4).

## 5.5. La Liberté de Jésus57

Malgré les tentations, l’hostilité de Satan, l’incompréhension, l’abandon, la tahison, la crucifixion et la mort ? jésus est demeuré sans tache, séparé des pécheurs (Hbx. 7, 26).

Jésus a conscience de venir non pour être sauvé mais pour sauver. Sa sainteté parfaite est d’ailleurs source de salut. Jésus n’a pas commis de péché. Lui-même a porté nos péchés, dans son corps, sur le bois, afin que, morts à nos péchés, nous vivions pour la justice.

Il existe une relation parfaite entre la sainteté de Jésus et sa mission de salut. Pour accomplir la volonté du Père, Jésus est venu détruire l’origine du péché et les œuvres du diable (1 Jn. 3, 5-8). La sainteté de Jésus, le don total de son humanité dans la personne divine se traduisent par son impeccabilité qui est non seulement absence de péché, mais impossibilité de pécher. L’union de la nature humaine et de la nature divine font que le Fils est orienté vers le bien. Par ailleurs, les sources bibliques montrent, en Jésus, une grande liberté, une maîtrise de ses actions et de son destin.

A première vue, il semble difficile qu’existe une relation entre impeccabilité et liberté. Mais la définition de la liberté la plus adéquate, c’est la possibilité de choisir et de déterminer son propre agir. Telle est la liberté de Dieu. Telle est celle du Christ de déterminer son propre agir en choisissant le bien.

La liberté de Jésus-Christ consiste en sa détermination à obéir à la volonté du Père. On peut en conclure qu’au lieu de s’opposer à la liberté, l’impeccabilité du Christ rend plus parfaite cette liberté. Le Christ avait la faculté parfaite de s’orienter pour obéir à la volonté du Père.

## 5.6. La Sainteté de Jésus le Christ

« Saint » est un titre appliqué à Jésus dès sa conception dans le sein de la Vierge. L’Ange explique en effet à Marie que celui qui va naître sera saint (Lc. 1, 35). Jésus sera reconnu comme le « Saint de Dieu » par les esprits impurs (Mc. 1, 24 ; Lc. 4, 34). Il sera confessé comme tel par Simon Pierre : Nous croyons, et nous savons que tu es le Saint de Dieu (Jn. 6, 68).

Dans le récit de l’Annonciation, « Saint » est le nom de Jésus. Ce n’est pas un attribut, c’est son nom propre. La sainteté de Jésus consiste en l’appartenance totale de sa nature humaine à la personne divine du Verbe. C’est la consécration de son humanité par Dieu et en Dieu. Jésus lui-même se définit comme celui que le Père a consacré et envoyé dans le monde (Jn. 10, 36).

La sainteté de Jésus est présente lors de sa conception mais elle reçoit croissance et réalisation progressive durant toute sa vie terrestre : Quant à Jésus, il grandissait en sagesse, en taille et en grâce, devant Dieu et devant les hommes (Lc. 2, 52). Et ce, jusque son accomplissement dans le mystère pascal.

Jésus prie le Père : Et pour eux je me sanctifie moi-même, afin qu’ils soient, eux aussi, sanctifiés dans la vérité (Jn. 17, 19). La consécration suppose le don qu’il fait de luimême lors de sa mort. Telle est la dimension sacrificielle de la sainteté de Jésus. Sa croissance en sainteté ne signifie pas aller de moins à plus. Son développement consiste dans la correspondance avec les divers moments de sa vie terrestre qui s’accomplit dans la Pâque.

## Pistes de réflexion :

1. Comme couples d’équipiers, nous sommes appelés à marcher vers la sainteté. Jésus est notre modèle. Comme couple, que faisons-nous pour nous convaincre que nous avons Jésus comme chemin, vérité et vie ? Comment mettons-nous en pratique l’invitation du Père à écouter son Fils ? Où en sommes-nous de l’écoute dans notre propre couple ?

2. Dieu nous a donné la liberté pour prendre nous-mêmes nos propres décisions. Comment utilisons-nous cette liberté pour obéir à la volonté du Père ? Nous sommes appelés à ne pas commettre de péchés : cela nous fait-il nous sentir vraiment libres ?

## Notes

50 CEC, n° 463.
51 AMATO, A., op. cit.
52 COLLINS, G. O, La encarnacion, editorial Sal Terrae, 2002.
53 AMATO, A., op. cit. 54RATZINGER, J., Introduccion a la declaracion « Mysterium Filii Dei » dans El Misterio del Hijo de Dios, Declaracion y Comentarios, ed. Palabra, Madrid, p. 27.
55 Ibid.
56 AMATO, A., op. cit.
57 AMATO, A., op. cit.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('6d134c17-ea08-5047-aae3-735b721701bd:7', '6d134c17-ea08-5047-aae3-735b721701bd', 7, $bl$TABLE 6 — JESUS, LE CHRIST DANS LA FOI DE L’EGLISE$bl$, $bl$Après l’Ascension du Seigneur, les Apôtres ont commencé à prêcher l’Evangile, remplissant ainsi la mission à eux confiée par le Ressuscité. Par l’évangélisation menée à bien par les Apôtres et leurs successeurs, le christianisme s’est développé et répandu dans tout l’Empire Romain, dans beaucoup de cités et chez des peuples lointains. Mais les différences d’interprétation concernant le donné biblique, notamment concernant l’identité humano-divine de Jésus et sa mission de salut sont apparues rapidement.

Le but de cette Table, c’est, en tenant compte du développement de la foi ecclésiale en la personne de Jésus, d’inviter à s’approprier de manière simple le contenu de la foi en la personne de Jésus, tel qu’il est défini et confessé par l’enseignement magistériel des premiers Conciles.

D’un certain point de vue, il s’agit de passer de la vérité de la Révélation sur le Christ Jésus telle qu’on la trouve dans les Saintes Ecritures et la Tradition de l’Eglise au dogme christologique de l’Eglise dont le contenu de foi lie le croyant.

## 6.1. Des Apôtres aux Pères de l’Eglise58

Le NT et la Tradition de l’Eglise montrent que les Apôtres ont choisi et déterminé quels seraient leurs successeurs – les évêques – pour diriger l’Eglise et transmettre la vraie foi, la foi catholique aux générations suivantes. Compte tenu de son rôle fondamental de transmettre fidèlement le contenu de la foi des Apôtres, un groupe de pasteurs et d’écrivains ecclésiastiques des huit premiers siècles dont la plupart sont des évêques est connu sous le nom de Pères de l’Eglise. Ils se distinguent par la sainteté de leur vie, la fidélité à la foi de l’Eglise par un enseignement solide et la défense de la vérité concernant le Christ dans des milieux culturels, philosophiques et religieux nouveaux.

Lors des premiers siècles, commencent à surgir, dans certaines communautés chrétiennes, des questions qui affecteront beaucoup l’unité et la communion de foi de l’Eglise. Elles sont apparues lors du culte et dans les coutumes et les particularités de certaines communautés. Elles ont surtout concerné la personne et la mission rédemptrice du Christ59.

Lors des premiers temps, la certitude du salut reçu de Dieu dans le Christ est une certitude fondamentale. Confesser la vérité concernant le Christ a pour but d’affirmer la certitude du salut de l’homme dans le Christ. Toutefois, comme l’affirme le Catéchisme de l’Eglise Catholique, l’Eglise a du défendre et préciser la foi en Jésus-Christ, vrai Dieu et vrai homme durant les premiers siècles face à des hérésies qui l’altéraient (cf. CEC, n° 464). Ces premières hérésies christologiques nièrent davantage l’humanité du Christ que sa divinité (cf. CEC, n° 465).

La majorité des hérésies que nous allons citer ont surgi lors du IIe siècle, avant le Concile de Nicée (325).

L’Ebionisme : cette hérésie surgit lors des Ier- IIe siècles au sein de communautés judéo-chrétiennes qui vivaient selon la loi juive. Pour elle, Jésus est simplement un homme, fils de Joseph et de Marie. L’Esprit Saint est descendu sur lui lors de son baptême. Il a été doté de dons prophétiques et charismatiques extraordinaires. Mais l’Ebionisme nie sa préexistence et sa filiation divine. Saint Irénée de Lyon condamnera cette hérésie. Il affirmera que le Christ est vrai homme et vrai Dieu. Vrai Dieu parce que seul Dieu peut sauver et rétablir l’union avec les hommes. Vrai homme, car il revient à l’homme de réparer sa propre faute. Aussi, le Christ, parce qu’il était Dieu a-t-il pu réparer l’offense infinie commise par l’homme contre Dieu. Parce qu’il était homme, il a pu racheter l’homme de sa faute.

L’Adoptianisme : cette hérésie du IIe siècle affirme que le Dieu unique n’avait pas de fils. Il pouvait toutefois adopter comme fils n’importe quelle créature. Cette hérésie affirme que le Christ est simplement un homme que Dieu a adopté comme fils lors de son baptême dans le Jourdain, le rendant porteur d’une grâce divine exceptionnelle. Elle nie l’Incarnation du Verbe et la divinité du Christ, lorsqu’il parle de cette hérésie le Catéchisme de l’Eglise Catholique note que dès le troisième siècle, l’Église a dû affirmer contre Paul de Samosate, dans un Concile réuni à Antioche, que Jésus-Christ est Fils de Dieu par nature et non par adoption (CEC, n° 465).

Le Gnosticisme : Cette philosophie s’enracine dans la gnose, mot grec signifiant sagesse. Ce mouvement religieux dualiste – qui exalte ce qui est spirituel et rejette ce qui est matériel – eut une importance considérable au IIe siècle. Ces groupes qui se sont abreuvés à des sources juives, chrétiennes et païennes conçoivent le salut comme une libération de l’esprit de la matière qui représente le mal pour les gnostiques chrétiens. Aussi, considèrent-ils Jésus comme un « principe » spirituel existant entre Dieu et le monde. Ils rejettent la vérité de l’Incarnation du Christ et le salut de la chair. Ils soutiennent que Jésus n’est pas réellement un homme et la majorité des chrétiens gnostiques ne croit pas qu’il soit mort sur la croix. Pour eux, Jésus est une espèce de révélateur semi-divin qui a apporté la connaissance caché et véritable concernant Dieu, le monde et les hommes60.

Le Docétisme : ce terme vient du grec dokein, qui signifie paraître, sembler. Cette hérésie s’est diffusée lors du Ier siècle. Ses principaux promoteurs s’appellent Marcion, Valentin et Basilide qui, de plus, sont gnostiques. Ils enseignent que Jésus semblait être un homme et nient sa véritable humanité. Le Christ a eu un corps céleste, angélique ou de quelque autre nature, mais ce n’était qu’une apparence. Ils nient les actions indignes de sa divinité, comme la souffrance par exemple.

Face au Docétisme et au Gnosticisme, l’Eglise a enseigné que le Christ a pris de Marie un vrai corps semblable au nôtre, qu’il a réellement souffert de manière humaine. A ce sujet, le Catéchisme enseigne : Dès les temps apostolique la foi chrétienne a insisté sur la vraie incarnation du Fils de Dieu, " venu dans la chair " (cf. 1 Jn 4, 2-3 ; 2 Jn 7)61.

Face à ses groupes de déviants, on trouve la communauté qui demeure fidèle à la Tradition reçue des Apôtres. Ils croient en une foi qui s’exprime de manière unique et universelle, c’est-à-dire Catholique. Cette dernière expression apparaît dans les premiers temps de l’Eglise. Ces chrétiens vont se qualifier eux-mêmes d’apostoliques ou de chrétiens catholiques. Les divergences entre les diverses factions chrétiennes vont faire que les chrétiens catholiques établiront une Tradition ecclésiale dont le but serait de consolider et de transmettre la foi des Apôtres.

Cette Tradition chrétienne repose sur quatre piliers :

a) Trouver un accord concernant le Canon des livres de la Sainte Ecriture qui deviendra le Nouveau Testament.

b) Formuler un Credo, un bref résumé récapitulant les points essentiels de la foi chrétienne auquel adhéreraient les Eglises catholiques.

c) Les Sacrements, actes sacrés et publics, tout comme la liturgie et la prière publique des chrétiens catholiques sont le troisième pilier.

d) Le quatrième est le leadership stable du Pape et du Collège des évêques. De plus, pasteurs et évêques se réuniront en conciles pour réfléchir sur la Bible, le Credo, le culte rendu par le peuple et les nouveaux apports des théologiens. Lors des IIe et IIIe siècles, ces rencontres ont eu lieu au niveau régional. Mais, lors du IVe siècle et dans les périodes qui ont suivi, ont eu lieu des faits qui ont donné naissance à un système plus

60 Ibid.

ample, novateur que l’on appellera concile œcuménique. Ce concile comprend tous les évêques de l’Eglise Catholique.

## 6.2. Jésus, vrai Dieu - L’enseignement du Concile de Nicée

Dès la rédaction des Symboles de foi, la personne du Christ occupe la réflexion dogmatique de l’Eglise.

A la question sur l’identité de Jésus – est-il vraiment Fils de Dieu et vraiment homme ? comment comprendre la relation entre sa divinité et son humanité – se joint celle de sa médiation salvifique autrement dit on se demande comment le Christ nous libère du péché et nous donne de communier filialement à la vie divine.

La certitude du salut reçu de Dieu en Jésus-Christ est une donnée fondamentale du NT. et la grande conviction des premiers temps de l’Eglise. Aussi, en étudiant les premiers Conciles christologiques, faut-il se rappeler ce lien étroit entre la question de l’identité du Christ et celle de sa parfaite solidarité avec nous, c’est-à-dire de la manière dont le Christ nous sauve. Nous avons là une donnée fondamentale de la foi chrétienne vers laquelle s’orientent les définitions de foi concernant le Christ.

Après cette brève introduction, venons-en à l’histoire du Concile de Nicée (325). Durant les années de Tradition catholique (150 à 300) qui ont précédé le Concile de Nicée, quelques penseurs chrétiens ont essayé de donner une réponse à la question de la possibilité du salut pour tous les hommes dans le Christ et de la faire comprendre dans le contexte de la culture gréco-romaine, très différent du contexte juif dans lequel Jésus avait vécu.

Préoccupés de donner une réponse chrétienne considérée comme valide dans le cadre des exigences philosophiques et religieuses des IIe et IIIe siècles – notamment dans le cadre de la pensée grecque – quelques penseurs comme Justin et d’autres apologistes, suivis par Origène, vont introduire la théologie du Logos.

En qualifiant Jésus de Logos de Dieu, on avait trouvé une réponse valide à la question de la possibilité du salut de tous les hommes qu’ils soient Juifs ou païens. De plus, on montrait que la foi chrétienne était la véritable philosophie. Ce qui répondait aux aspirations des intellectuels chrétiens qui voulaient démontrer que la foi avait du sens face à la raison.

En ce qui concernait le Christ, la question centrale à la fin du IIIe et au début du IVe siècle, c’était de comprendre l’origine du Fils dans le cadre de la Trinité éternelle. En ce sens, la théologie du Logos permettait alors de mieux expliquer la nature divino-humaine du Christ. Elle permettait aussi d’exprimer avec une plus grande clarté que le Christ existait avant toutes les créatures en se basant sur l’évangile de Jean selon lequel le Logos – le Verbe – préexistant de Dieu s’était fait chair. Cela permettait aussi de mettre en lumière que le Christ n’était pas un nom ou un ange, mais le Fils même de Dieu, celui qui avait racheté l’humanité62.

Mais cette christologie du Logos n’allait pas sans ambigüité et posait aussi quelques problèmes. Elle s’était développée, à l’origine, pour donner une réponse à la question du salut de tous les hommes. Elle devait, par la suite, être dominée par une perspective cosmologique qui avait en vue d’expliquer les relations entre Dieu et le monde.

Aussi, la christologie basée sur l’image du Logos voulait-elle expliquer la place et le rôle du Fils dans la relation entre Dieu et la création ex nihilo. On peut ainsi en résumer la problématique : décider s’il fallait situer le Logos, par qui tout a été créé, complètement dans la sphère divine du Créateur ou dans celle du monde créé63.

Cela eut comme conséquence que certains chrétiens soutenaient des points de vue opposés. Les uns considéraient le Fils éternel comme le Père. D’autres jugeaient que le Fils était inférieur au Père et créé par lui. Cela déboucha, en 318, sur une controverse christologique mieux connue sous le nom de crise arienne. Arius, prêtre d’Alexandrie en Egypte diffusa sa manière particulière de comprendre la transcendance et l’unicité du Dieu chrétien et la relation existant entre le Père et le Fils dans la Trinité ;

## Tentons de résumer la doctrine d’Arius :

➢ Arius est convaincu, suivant un monothéisme strict, de la transcendance absolue et de l’unité du Dieu chrétien. Dieu est l’unique Dieu, éternel, sans principe et incréé. Aussi, le Fils puisqu’il est engendré, créé – pour Arius les deux termes ont le même sens – ne peut être égal au Père. Il est impossible qu’il provienne de son être. Arius soutient que le Fils est d’une substance différente de celle du Père.

➢ Si Dieu est éternel, sans principe et incréé, le Fils n’existait pas avant d’avoir été engendré-créé. Le Fils a eu un principe. Il a été créé, fait à partir de rien comme toutes les créatures ? mais il est la première des créatures et a été créé avant le temps. C’est ce qui fonde la supériorité du Fils et qui fait qu’on peut l’appeler Dieu. Les autres créatures ont été créées dans le temps et à travers le Logos. Arius ignore la différence entre l’origine éternelle du Fils du Père et la création dans le temps de toutes choses. Il met le Fils du côté des créatures et sépare le Christ de la Parole de Dieu, du Verbe du Père.

➢ Il ne nie pas la divinité du Fils. Mais c’est un Dieu qui occupe une seconde place ou un second degré dans le mystère de Dieu. Le Dieu véritable et unique, c’est le Père. On peut certes appeler le Fils Dieu, mais ce n’est qu’un nom. En réalité, c’est un Dieu créé, inférieur au Père par nature, par rang, par autorité et par gloire.

➢ Arius est également convaincu lorsqu’il considère l’Incarnation et la vie de Jésus, que le Fils qui s’est fait chair pour être un modèle de filiation divine et d’obéissance, a été soumis à la faim, à la soif, à la fatigue, aux humiliations et aux souffrances de la croix, c’est à direà des changements qui, d’entrée de jeu, font qu’on n’a pas pu le considérer comme égal à Dieu qui lui est immuable. Le Fils, par nature, n’est pas immuable.

➢ Le Fils, intermédiaire pour la création, est également intermédiaire pour la rédemption. Le Dieu Père, unique et éternel, a créé et racheté le monde par l’intermédiaire du logos64.

L’autre faction, dirigée par l’évêque d’Alexandrie, Alexandre, soutient l’idée d’une génération éternelle du Fils du Père, qui se situe sur le même plan que le Père et qui, de ce fait, est pleinement Dieu.

Pour dirimer le conflit, l’Empereur Constantin va convoquer un Concile d’évêque qui se réunit dans la ville de Nicée en 325. Il fallait donner une réponse claire à la question de savoir si le Logos était du côté de la création ou du Créateur. En définitive, c’était la question de la véritable divinité du Christ qui était en ligne de mire.

Les évêques, lors du concile, écoutèrent les deux positions, débattirent de la question et une majorité écrasante vota en faveur de la position de l’évêque Alexandre qui affirmait la divinité du Christ. Nicée s’opposa aux conceptions d’Arius.

On trouve, dans le Catéchisme de l’Eglise Catholique, l’affirmation centrale de la profession de foi de Nicée : Le premier Concile œcuménique de Nicée, en 325, confessa dans son Credo que le Fils de Dieu est " engendré, non pas créé, de la même substance (homousios) que le Père " et condamna Arius qui affirmait que " le Fils de Dieu est sorti du néant "et qu’il serait " d’une autre substance que le Père " (CEC, n° 465).

Les évêques réunis à Nicée s’appuyèrent sur les formules baptismales et les symboles de foi déjà existant dans les traditions d’Eglises comme celles de Jérusalem, Antioche et Césarée pour introduire les nouvelles affirmations christologiques et promulguèrent une nouvelle formule de Credo pour les chrétiens catholiques.

Le Credo de Nicée eut une incidence dans la Liturgie de l’Eglise et dans la vie des fidèles. Il mettait en lumière que prier le Christ et adorer le Christ, c’était prier et adorer le Dieu unique et véritable : Il est Dieu né de Dieu, lumière née de la lumière, vrai Dieu né du vrai Dieu, engendré non pas créé de même nature que le Père.

Les évêques, à Nicée, utilisèrent comme formule le terme grec Homoousios. Elle est composée de homo qui signifie égal ou du même et de ousia qui signifie substance ou essence. Le mot veut dire qu’il est de la même essence.

## 6.3. Jésus, vrai homme - L’enseignement du premier Concile de Constantinople (381)

Quelques dizaines d’années plus tard, alors que s’implantait fermement la déclaration et la définition du Concile de Nicée concernant la divinité du Christ, deux hérésies firent leur apparition.

La première provenant d’Apollinaire (315-392), évêque de Laodicée en Syrie et connue sous le nom d’Apollinarisme, se fondant sur l’affirmation de Nicée sur la Divinité du Christ, met en question la véritable humanité du Christ.

La seconde, l’hérésie macédonienne, soutenu par Macedonius et ses disciples, suit le Concile de Nicée lorsqu’il défend la consubstantialité – la même nature ou essence

– du Fils avec le Père mais admet une espèce de subordinationisme de l’Esprit Saint. Il le considère supérieur aux anges mais ne reconnaît pas son égalité avec le Père et le Fils. Il n’est pas de nature divine mais il est créé. De ce fait, l’Esprit Saint ne pouvait pas être glorifié comme le sont le Père et le Fils Dans ce contexte de discussion théologique, quelques théologiens soutenaient que Jésus avait un corps comme le nôtre mais non point un esprit humain, capable de décider. Ce, afin de garantir l’impeccabilité de Jésus. D’autres objectaient qu’il était nécessaire que Jésus fût un homme complet, réel avec un corps, un esprit et une âme comme les nôtres. Sinon nous ne pourrions pas être sauvés65.

Ceux qui attribuent à Jésus un corps humain véritable comme le nôtre mais qui lui dénient un esprit capable de décider, soutiennent que le Logos divin occupe dans le Christ la place de l’âme humaine. La nature humaine de Jésus n’aurait pas d’âme propre. Apollinaire est connu pour avoir défendu cette théorie et en avoir tiré les ultimes conséquences.

Apollinaire affirme que le Logos a assumé une nature humaine qui ne comprenait pas d’âme rationnelle. La personne divine du Fils aurait pris la place de l’âme rationnelle dans le corps de Jésus. Le Christ serait donc composé du Logos divin et d’un corps humain. Il aurait employé l’humanité – qui aurait consisté seulement en son corps -comme un instrument inerte. Pour terminer, Apollinaire affirmait l’unité et la sainteté du Christ mais au détriment de l’intégrité de sa nature humaine. Le Christ est un composé unitaire dont l’unique principe de décision et d’action est le Logos divin, qui domine complètement la nature humaine66.

Pour confirmer la foi de Nicée et répondre aux hérésies post-nicéeenes – notamment à l’Apollinarisme concernant l’humanité du Christ et à celle de Macedonius -, l’empereur Théodose le grand convoquera, en 381, à Constantinople, un concile composé uniquement d’évêques orientaux. Parmi eux se trouvent d’éminents théologiens comme Grégoire de Nazianze, Grégoire de Nysse et son frère, Basile le Grand, connu sous le nom de Pères cappadociens puisqu’ils venaient de Cappadoce. Il faut mentionner également Cyrille de Jérusalem et Diodore de Tarse.

Ce concile se fonde sur la certitude du salut dans le Christ. En refusant au Christ une nature humaine véritable et complète, on refuse aussi sa médiation pour le salut de l’homme. Les évêques réunis à Constantinople réaffirmèrent le grand principe, commun aux Pères et aux écrivains ecclésiastiques : Le Fils est venu sauver tout l’homme ; aussi a-t-il assumé une humanité complète ; il a sauvé ce qu’il a assumé ; il n’a pas sauvé ce qu’il n’a pas assumé67.

A partir de ce Concile œcuménique, le Symbole de Nicée-Constantinople devient la profession de foi de l’Eglise. Non que le Concile de Constantinople ait eu l’intention d’élaborer un nouveau Symbole de foi. Son but a été de confirmer la définition dogmatique de Nicée en introduisant les précisions opportunes et nécessaires sur l’humanité véritable et complète du Christ et sur la divinité du Saint Esprit face à de nouvelles hérésies.

En répondant à ces questions, le Concile ajoute au Symbole de Nicée les affirmations suivantes qui développent l’enseignement biblique et théologique concernant le mystère du Christ et de l’Esprit Saint :

➢ (Engendré) né du Père avant tous les siècles ;

➢ (Il descendit) du ciel

➢ Par l’Esprit Saint (il a pris chair) de la Vierge Marie ;

➢ Crucifié pour nous sous Ponce-Pilate ;

➢ Il est assis à la droite du Père ;

➢ (Il viendra de nouveau) dans la gloire ;

➢ Et son règne n’aura pas de fin.

La troisième partie du Credo est complétement consacrée à l’Esprit Saint. Plus qu’une affirmation contre l’hérésie macédonienne, le Concile élabore une définition définitive de la consubstantialité du Fils avec le Père qui est intimement liée à l’affirmation de la divinité du Saint Esprit. Nous avons là une donnée fondamentale de théologie trinitaire : une des Personnes de la Trinité ne peut être comprise ou définie hors d’une relation avec les deux autres.

A partir de l’enseignement du premier Concile de Constantinople, Vatican II insiste sur le fait qu’en assumant notre humanité, Jésus a rétabli dans sa dignité l’humanité de chaque personne humaine. Le Catéchisme de l’Eglise Catholique va dans le même sens :

Parce que dans l’union mystérieuse de l’Incarnation " la nature humaine a été assumée, non absorbée " (GS 22, § 2), l’Église a été amenée au cours des siècles à confesser la pleine réalité de l’âme humaine, avec ses opérations d’intelligence et de volonté, et du corps humain du Christ. Mais parallèlement, elle a eu à rappeler à chaque fois que la nature humaine du Christ appartient en propre à la personne divine du Fils de Dieu qui l’a assumée68.

## 6.4. Jésus, le Christ, une unique personne : celle du Fils de Dieu – L’enseignement du Concile d’Ephèse (431)

Après que les Conciles œcuméniques de Nicée et de Constantinople aient affirmé comme contenu certain de la foi chrétienne la véritable divinité et la véritable humanité du Christ, le débat va rebondir avec la question : comment la divinité et l’humanité s’allientelles dans le christ ?

Le fait que de cette unité dépend la médiation unique de salut du Christ est une doctrine pleinement reçue dans l’enseignement des Pères de l’Eglise. Evêques et théologiens des premiers siècles, à partir de la réflexion sur l’Incarnation avertissent que toute séparation entre l’humanité et la divinité dans le Christ rendrait infranchissable le passage entre l’homme et Dieu.

Pareille question était apparue, dans le passé, lors de l’hérésie adoptianiste. L’Eglise avait rejeté cette hérésie parce qu’elle niait la vérité de l’Incarnation, autrement dit que le Fils de Dieu se soit vraiment fait homme. L’Adoptianisme soutenait que l’homme Jésus avait été adopté par le Fils de Dieu qui était venu sur lui lors du baptême de Jean. La divinité du Fils était venue habiter dans l’homme Jésus, mais le Fils n’avait pas vraiment partagé la condition humaine. Aussi, n’y avait-il pas authentique unité entre la divinité et l’humanité dans le Christ.

La question de savoir comment, dans le Christ s’unissent la divinité et l’humanité surgit à nouveau au début du Ve siècle, en Orient, avec l’enseignement de Nestorius, Patriarche de Constantinople en 428. En Orient, deux écoles christologiques s’affrontent : celle d’Alexandrie et celle d’Antioche. Chacune d’elles a ses propres limites comme son propre unilatéralisme en ce qui concerne le mystère du Christ. Dans cette affaire, celle d’Antioche a, en Nestorius, son principal représentant tandis que celle d’Alexandrie a Cyrille (370-444), patriarche d’Alexandrie, grand opposant de Nestorius.

Nestorius lance la controverse dans sa prédication sur la Vierge Marie. Il n’accepte pas, il refuse la légitimité de l’expression employée par la majeure partie des Pères de l’Eglise du IVe siècle et adoptée par le peuple chrétien pour désigner Marie : celle de Thétokos-Mère de Dieu. Il lui substitue celle de Christotokos-Mère du Christ. Cela scandalisa le peuple chrétien et produisit une grande agitation qui s’étendit rapidement.

Nestorius considère que l’expression Mère de Dieu n’est pas appropriée car, à ses yeux, Marie n’est que la mère de l’homme Jésus. Aussi n’admet-il que celle de Christotokos, celle qui porte le Christ. Il argumentait en disant que les Pères de Nicée avait seulement dit que Notre Seigneur Jésus-Christ s’était fait chair par l’opération du Saint Esprit et de la Vierge Marie. Il ajoutait que les Ecritures parlaient de Marie comme Mère du Christ et non comme Mère du Logos-Dieu.

En présentant ainsi les choses, Nestorius laisse entendre qu’existent dans le Christ deux sujets distincts Logos-Anthropos, le Logos et l’homme qui se trouvent étroitement unis par un lien d’habitation qui met en cause la communication entre Dieu et l’humanité. Il introduit ainsi une séparation entre la nature divine du Verbe et la nature humaine du Christ même s’il affirme que telle n’est pas son intention. Sa position est aussi caractérisée par son insistance à dire que certains titres et noms correspondent à l’homme

- comme Jésus, serviteur et Fils de l’Homme - tandis que d’autres appartiennent exclusivement à la divinité du Fils - comme Fils de Dieu, Verbe et Seigneur -.

Cyrille, l’évêque d’Alexandrie va s’opposer à cette christologie. Sa formation théologique alexandrine l’empêchait d’accepter la christologie diviseuse des Antiochiens. Cyrille va affirmer l’intégrité de la nature humaine du Christ mais il considérera le Logos divin comme le centre d’action du Christ. Pour lui, dans le Verbe incarné, l’homme est le Verbe, mais le Verbe en tant qu’uni à la chair.

A partir de cette parfaite unité et communication entre la nature humaine et la nature divine du Christ, on peut attribuer à la personne divine du Verbe des propriétés ou des caractéristiques tant humaines que divines. On peut dire par exemple que Dieu a souffert et est mort bien que cette souffrance et cette mort ont seulement et proprement lieu dans l’humanité.

Cyrille explique qu’à partir de là on peut légitimement appeler Marie, Mère de Dieu non pas parce qu’elle aurait été à l’origine de la nature du Logos ou de sa divinité mais parce que le corps saint a été engendré d’elle et est parfaitement uni au Logos.

Théodose II, l’empereur d’Orient, va convoquer un concile à Ephèse pour la Pentecôte de 431 en vue de restaurer la paix et la tranquillité dans l’Eglise, troublée par la controverse entre Cyrille et Nestorius.

Sous la conduite de Cyrille, les évêques réunis à Ephèse vont condamner Nestorius. Tout comme lors des autres conciles, les évêques sont préoccupés par le salut. Notre salut s’enracine dans le mystère de la véritable unité de Dieu et de l’homme dans l’Incarnation. Cyrille note que le Corps et le Sang que nous recevons dans l’eucharistie est divin parce que le corps humain est le corps du Divin Fils. Nous recevons le salut comme un don de vie divine partagée à notre humanité à travers de l’Incarnation du Fils de Dieu et qui nous est livré dans les sacrements69.

Nestorius avait parlé de l’Incarnation comme de l’union de la divine Parole et du corps humain de Jésus mais en divisant le Christ en deux personnes : une personne humaine conjointe à la personne divine du Fils de Dieu. Au contraire, Cyrille a insisté sur le fait que dans le Christ, la personne divine du Verbe s’est unie la nature humaine parfaite qu’elle a assumée. Ce qui signifie que dans le Christ, il n’y a pas deux sujets mais un seul : la personne divine du Fils de Dieu Dans une synthèse remarquable, le Catéchisme de l’Eglise présente la confession de foi formulée à Ephèse :

L’hérésie nestorienne voyait dans le Christ une personne humaine conjointe à la personne divine du Fils de Dieu. Face à elle S. Cyrille d’Alexandrie et le troisième Concile œcuménique réuni à Ephèse en 431 ont confessé que " le Verbe, en s’unissant dans sa personne une chair animée par une âme rationnelle, est devenu homme " (DS 250). L’humanité du Christ n’a d’autre sujet que la personne divine du Fils de Dieu qui l’a assumée et faite sienne dès sa conception. Pour cela le Concile d’Ephèse a proclamé en 431 que Marie est devenue en toute vérité Mère de Dieu par la conception humaine du Fils de Dieu dans son sein : " Mère de Dieu, non parce que le Verbe de Dieu a tiré d’elle sa nature divine, mais parce que c’est d’elle qu’il tient le corps sacré doté d’une âme rationnelle, uni auquel en sa personne le Verbe est dit naître selon la chair " (DS 251)70.

## 6.5. Le Christ, une seule personne en deux natures - L’enseignement du Concile de Chalcédoine (451)

A Nicée, on a réaffirmé la véritable divinité du Christ, à Constantinople l’intégrité de sa nature humaine et à Ephèse sa parfaite unité.

Malgré le consensus obtenu à Ephèse la question sur la manière dont sont unies divinité et humanité dans le Christ resta ouverte. Les vingt ans qui vont d’Ephèse à Chalcédoine vont permettre de préciser le langage et d’éclaircir le contenu de l’affirmation de l’union des deux natures dans le Christ.

Le moine Eutychès de Constantinople argumentait en disant qu’il existait bien deux natures, l’une humaine, l’autre divine avant l’Incarnation, mais seulement une seule nature après celle-ci. Pour lui, la nature humaine de Jésus se perdait dans la nature divine comme la goutte d’eau dans la mer. Dans sa pensée, le divin absorbait l’humain. Il en résultait que la chair du Christ n’était plus consubstantielle à la nôtre.

Un nouveau concile fut d’abord convoqué à Nicée, puis transféré à Chalcédoine en 451 pour répondre principalement à Eutychès. On prétendait y donner une réponse nouvelle capable d’éclaircir le problème de l’unité du Christ dans la totalité de sa condition humaine et divine.

Un grand apport à Chalcédoine est venu du pape Léon I qui s’est opposé à Eutychès. Le Pape affirme que le Verbe fait chair a une double nature et qu’il est consubstantiel au Père et aux hommes. Il souligne clairement la communion de ces deux natures qui se fait dans l’unité concrète d’une seule personne, d’un seul et même sujet, le Christ médiateur. .

Léon I présente sa christologie en ayant en ligne de mire le salut de l’homme par Jésus-Christ. Son argumentation concernant le salut se base comporte trois aspects inséparables : la vérité de la divinité du Christ, la vérité de son humanité et la vérité de leur union dans l’unité d’une même personne71.

Certes, la définition christologique de Chalcédoine est la plus célèbre de toutes les définitions dogmatiques. C’est la clef de voute, la formule définitive de l’expression ecclésiale de la foi au Christ.

Désormais, toute réflexion sur le Christ doit nécessairement se situer par rapport à Chalcédoine. Dans son ensemble, la formule de Chalcédoine se réfère à la tradition de foi venant de l’enseignement des prophètes, du Christ lui-même et des Symboles de foi promulgués à Nicée, Constantinople et Ephèse. La formule est très bien articulée.

On peut apprécier chacune des parties de la confession de foi de Chalcédoine que porte le Catéchisme au n° 467 :

a) Elle commence en affirmant l’unité concrète du Christ en mentionnant ses titres : A la suite des saints Pères, nous enseignons unanimement à confesser un seul et même Fils, notre Seigneur Jésus-Christ… ;

b) La seconde partie affirme la distinction et analyse les deux aspects divin et humain du Christ :

➢ le même parfait en divinité et parfait en humanité ;

➢ le même vraiment Dieu et vraiment homme, composé d’une âme rationnelle et d’un corps ;

➢ consubstantiel au Père selon la divinité, consubstantiel à nous selon l’humanité, " semblable à nous en tout, à l’exception du péché " (He 4,

15) ;

➢ engendré du Père avant tout les siècles selon la divinité, et en ces derniers jours, pour nous et pour notre salut, né de la Vierge Marie, Mère de Dieu, selon l’humanité.

c) Pour terminer cette séquence sur la distinction entre nature divine et nature humaine du Christ, la formule affirme à nouveau l’unité en reprenant les titres qu’elle a cités au début : Un seul et même Christ, Seigneur, Fils unique, que nous devons reconnaître en deux natures.

d) La formule chalcédonienne présente ici son plus grand apport, l’élément le plus nouveau de la définition. Les Pères conciliaires se sont efforcés de concilier, avec des concepts nouveaux, l’unité et la distinction dans le Christ. Autrement dit, après l’union de la nature divine et de la nature humaine dans l’Incarnation, le Christ est d’une part un et d’autre part en deux natures. Aussi faut-il mentionner en lui deux natures après l’union : en deux natures, sans confusion, sans changement, sans division, sans séparation. La différence des natures n’est nullement supprimée par leur union, mais plutôt les propriétés de chacune sont sauvegardées.

e) Pour conclure, la formule revient sur l’affirmation de l’union moyennant le concept de personne et d’hypostase, compréhensible par les Latins et par les Grecs, affirmant ainsi l’unité de personne dans le Christ : elles confluent en un seul sujet et une seule personne72..

Revenons une fois de plus au mouvement interne à la formule de Chalcédoine. Il part de l’unité en Jésus-Christ et à partir de cette unité, sans la perdre de vue, il analyse et affirme la distinction pour revenir à l’unité comme le porte la formule résumée : une seule hypostase ou personne en deux natures73.

Terminons en disant que le Concile de Chalcédoine affirme non seulement la perfection de l’humanité de Jésus en tant que le Fils a assumé une humanité parfaite, mais aussi sa parfaite solidarité avec nous, à l’exception du péché. Autrement dit, il partage notre condition pour nous libérer du péché et nous communiquer la vie divine.

## 6.6. La volonté humaine du Christ - L’enseignement du troisième Concile de Constantinople (680-681)

Le Concile de Chalcédoine a enseigné que Jésus était consubstantiel au Père par sa nature divine et consubstantiel aux hommes par sa nature humaine ainsi que l’union des deux natures dans l’unique personne du Christ. Grâce à quatre négations, le Concile a soutenu la distinction des deux natures et leur unité dans la personne du Christ : en deux natures, sans confusion, sans changement, sans division, sans séparation. La différence des natures n’est nullement supprimée par leur union, mais plutôt les propriétés de chacune sont sauvegardées et réunies en une seule personne et une seule hypostase.

La formule de Chalcédoine fut loin d’obtenir de suite une adhésion unanime. L’histoire témoigne que l’unité de l’Eglise fit les frais de la lutte pour ou contre les deux natures. Il reste encore aujourd’hui à résorber certaines de ces ruptures, notamment avec les Eglises monophysites qui maintiennent que, dans le Christ, les deux natures existent sans séparation mais confondues, de sorte que la nature humaine se perd, absorbée par la nature divine.

Si l’on a accepté sans difficulté, en Occident, la définition de Chalcédoine, en Orient, par contre, elle suscita de sérieuses disputes et de profondes divisions. L’évolution postérieure contribuera toutefois à en préciser le contenu et la portée de la perfection de l’humanité du Christ qui, libre de tout péché, affecte toute l’humanité.

Le troisième Concile de Constantinople dut assumer des questions doctrinales concernant l’activité et la volonté du Christ. C’est le récit de l’agonie de Jésus au jardin des Oliviers qui se trouve au cœur des débats : Mon Père, s’il est possible, que cette coupe passe loin de moi ! Cependant, non pas comme moi, je veux, mais comme toi, tu veux (Mt. 26, 39. Le débat porte sur un point important de l’anthropologie du Christ et sur ses conséquences pour le salut de l’humanité.

La question de la parfaite humanité du Christ est soulevée par l’hérésie monothélite. Elle soutenait que le Christ n’avait qu’une seule volonté. Le Patriarche Serge de Constantinople cherchait des formules conciliantes pour attirer vers la communion des groupes monophysites. Considérant le cas de l’agonie et de la Passion de Jésus, il conclut que la volonté humaine du Christ n’aurait pas pu faire moins que de résister. Il propose donc la formule qui affirme que dans le Christ, il y a un seul voulant et une seule volonté en deux natures. Cette formule de Serge sera condamnée comme hérétique par Constantinople III.

Pour lui, dans le Christ, il n’y a qu’une seule volonté dans sa réalité humano-divine. La conséquence pour l’humanité de Jésus c’est la réduction de son humanité à un rôle purement instrumental et extérieur. Sa nature humaine cesse d’être un principe vital d’action et n’est qu’un objet que l’on meut. Autrement dit cette hérésie réduit la valeur de la liberté et de l’obéissance humaine de Jésus. Il s’ensuit que le salut réalisé par le Christ n’est plus le fruit d’un acte vraiment humain74.

L’hérésie monothélite sera condamnée par le Pape Jean IV en 641 tandis que saint Maxime le Confesseur (580-662), moine originaire de Constantinople mais installé à Carthage, défendra en Afrique la doctrine des deux volontés. Il affirmera :

Le Christ, en qui il y a les deux natures, possède ce qui est propre à chacune : la volonté et l’opération divine et la volonté et l’opération humaine. Il n’y en a pas une qui exclurait les deux, ni une autre en plus des deux ce qui donnerait trois opérations et trois volontés75.

Il envisage l’acceptation de la Passion à partir de la volonté humaine du Christ. Dans les paroles de Jésus : Père, si tu le veux, éloigne de moi cette coupe ; cependant, que soit faite non pas ma volonté, mais la tienne (Lc. 22, 42), saint Maxime ne voit ni résistance, ni peur ni désaccord mais plutôt obéissance, courage et accord parfait.

Ce que le Père veut, c’est que le Fils boive le calice de la Passion pour nous sauver. Cela, le Fils le veut également avec la même et unique volonté divine commune ; il le veut aussi avec la volonté humaine qui lui appartient en propre. Pour Maxime le Confesseur, l’œuvre de salut ne provient pas seulement de la volonté divine du Christ mais aussi de sa volonté humaine.

Le Concile de Constantinople III, convoqué par l’empereur Constantin VI, dure du 7 septembre 680 au 16 septembre 681. Il comporte 18 sessions. Il condamne le monothélisme. Il élabore une formule de foi. Il confirme l’enseignement de Maxime le Confesseur qui affirmait que s’il y avait deux natures dans le Christ, il y avait par conséquent deux volontés.

L’existence des deux volontés ne signifie en aucune manière opposition ou désaccord. Dans le Christ, comme le dit le Concile de Chalcédoine, nature divine et nature humaine sont unis dans l’unique personne du Christ sans confusion, sans changement, sans division, sans séparation. De même, Constantinople III, utilisant ces mêmes termes négatifs, affirme-t-il que le Christ, en assumant notre nature humaine, âme et corps, assume une volonté humaine qu’il unit à la volonté divine. Elles sont unies mais non confondues, distinctes, mais non séparés. La volonté humaine s’ajuste librement à la volonté divine. Le concile souligne qu’en Jésus, la volonté humaine est en parfait accord avec la volonté divine, puisque comme homme Jésus accepte et accomplit la volonté du Père, qui est aussi la sienne en tant que Verbe.

Constantinople III est avant tout une interprétation décisive de Chalcédoine. On y affirme que la volonté humaine du Verbe fait chair et son acceptation libre de sa Passion rédemptrice en pleine harmonie avec la volonté divine. Elle met en lumière l’importance de l’humanité de Jésus. Il a tout accompli dans l’obéissance à la volonté du Père Si, à Chalcédoine, on a affirmé la perfection de l’humanité du Verbe, Constantinople III, en insistant sur la perfection de l’humanité du Christ qui inclut la volonté humaine, approfondit d’une manière nouvelle ce que signifie l’absence de péché dans le Christ. Autrement dit, la volonté du Fils est identique à celle du Père. En sa volonté humaine, distincte de la volonté divine mais qui lui est parfaitement soumise en tout moment, Jésus obéit au Père. Il peut ainsi se livrer pleinement au Père pour nous, pour notre salut.

## Pistes de réflexion :

1) Dans cette Table, nous avons découvert comment deux natures existent en une seule personne. Dans notre couple, comment faisons-nous pour que cohabitent ensemble notre spiritualité individuelle et notre spiritualité conjugale ?

2) Sommes-nous deux personnes marchant vers la sainteté ?

3) Comment marchons-nous ensemble sur ce chemin, et nous appuyons-nous l’un sur l’autre ?

4) Les définitions conciliaires ont transmis l’enseignement de Jésus mais ont été aussi cause de polémiques et de désaccords entre chrétiens. Quelle est notre attitude face à ceux qui critiquent et attaquent l’Eglise Catholique ?

5) Quelles actions comptons-nous mener pour évangéliser ceux qui nous sont les plus proches ?

## Notes

58 GRESHMAN, J. L., Jesus 101 : God and Man, first edition, Liguori Publications.
59 NEUMAN, M., Cristologia : Verdadero Dios, verdadero hombre, Fundamentos de la fe catolica, Series Ministerio Pastoral, Loyola Press, 2005.
61 CEC, n° 465.
62 STUDER, B., Dios Salvador en los Padres de la Iglesia. Trinidad-Cristologia-Soteriologia, Salamanca, 1993, p. 145.
63 Ibid., p. 151.
64 GREISHMAN, J. L., op.cit.
65 NEUMAN, M., op.cit.
66 AMATO, A., Jesus, el Senor, Biblioteca de autores cristianos, Madrid, 2002.
67 SESBOÜE, B., « Cristologia y Soteriologia. Efeso y Calcedonia-siglos IV y V ». in SESBOÜE, B., y WOLINSKI, J., El Dios de la Salvacion, I, Historia de los Dogmas, Salamanca, 1995, p. 272.
68 CEC, n° 470.
69 GREISHMAN, J. L., op. cit..
70 CEC, n° 466.
71 SESBOÛE, op.cit., vol. I, p. 316.
72 Ibid., p. 322.
73 Ibid., p. 323.
74 Cf. SESBOÜE, op. cit., p. 341.
75 MAXIME LE CONFESSEUR, Ad catholicos per Siciliam constitutos : PG 91, 117 D.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('6d134c17-ea08-5047-aae3-735b721701bd:8', '6d134c17-ea08-5047-aae3-735b721701bd', 8, $bl$TABLE 7 — LES RELATIONS DE JESUS76$bl$, $bl$Le NT nous présente les diverses relations de Jésus. Ses parents, lorsqu’il était enfant. Sa mère, le cercle des Douze, avec lesquels il entretient une relation de confiance, lorsqu’il est adulte. Son amitié particulière avec la fratrie de Béthanie, notamment avec Marie. Une autre relation très proche, c’est Marie-Madeleine qui vient à son tombeau après sa résurrection.

Il y a aussi les foules : un peuple avec ses doutes, son désir de salut et de pardon. S’en détachent ceux que le Christ secourt : le sourd-muet, le paralytique, l’aveugle, le lépreux reconnaissant, l’hémorroïsse, les possédés. Il y a aussi ses nombreux adversaires et parmi eux le pharisien peu hospitalier, ceux qui lui tendent un piège, le disciple qui le trahit… Jésus les aime tous également, y compris ses ennemis. Et il les aime jusqu’à la mort. Son amour n’est pas un sentiment passager mais charité qui porte en elle de riches et précieuses caractéristiques77. Il s’adresse aux gens avec un cœur ouvert, sans se défiler ; il va à la rencontre de tous ceux qu’il aime (Mt. 11, 28) :

➢ Il guérit, console, pardonne, nourrit, fait prendre du repos à ses intimes, compatit avec ceux qui en ont besoin (Mt. 9, 36).

➢ Il ne se dispute pas avec ses amis ; il les corrige mais ne choque pas par des propos blessants (Mt. 20, 20-28).

➢ Il se réjouit avec eux lors des moments heureux (Lc. 10, 21).

➢ Il rejette leurs intentions peu ajustées (Mt. 16, 23).

➢ Il n’attend rien des hommes ; il ne cherche pas à recevoir. Et, lorsqu’il cherche de la consolation lors de l’agonie, il ne la trouve pas (Mt. 26, 40).

➢ Il n’est pas compris par eux, mais c’est l’un des aspects de sa croix car l’Esprit Saint qui leur ferait comprendre les choses n’est pas encore venu (Jn. 12, 24).

➢ Il les aime d’un amour surnaturel et pas pour leurs qualités humaines (Jn. 13, 14).

➢ Il maintient de la distance avec ses amis car son monde est beaucoup plus loin que le leur (Jn. 2, 25).

## 7.1. Jésus et les Apôtres

Pour accomplir sa mission, Jésus a voulu s’entourer d’un groupe d’amis. Il en avait besoin. Il vit avec eux, mange avec eux, les forme, les éduque. D’un point de vue humain, il y a entre Jésus et les Apôtres un beau compagnonnage, une belle fraternité. D’un point de vue divin, il y a toutefois une distance, marquée par le mystère de sa divinité. A ces disciples, il partage ses secrets, son amitié, sa mission.

Jésus, lors de sa venue sur terre, a voulu former une communauté grâce à laquelle son Royaume, son Eglise commencerait. Il choisit ceux qu’il voulut. Pour le suivre, les disciples abandonnèrent tout et se lancèrent dans le monde en faisant confiance au chef et maître qui les invite. Ils vivront en plein air. Ils dormiront là où la nuit les surprendra.

Jésus les choisit un à un, tels qu’ils sont, avec leurs qualités et leurs défauts. Chacun est différent, différent par son village, sa condition sociale et son idéologie. Les uns étaient riches, les autres pauvres. Les uns révolutionnaires, d’autres collaborateurs, d’autres encore opportunistes. Certains étaient célibataires, d’autres mariés. Les uns intègres moralement, d’autres pas tant que cela…Tous, Jésus les a appelés librement. Non pas parce qu’ils avaient fait quelque chose de particulier mais parce qu’il l’a voulu. Et ce, pour former un groupe choisi.

Il leur apprend à ouvrir leur cœur. Il leur explique en profondeur son message. Il leur révèle qui est le Père du Ciel. Il devient leur ami intime, partage avec eux la même table et dort à leur côté. Il devient le compagnon de leur mission. Il les convie à aller deux par deux annoncer ce Royaume qu’il est venu établir ici sur terre et qui trouvera son accomplissement au ciel. Pour cette tâche, il promet son assistance. Cela ne leur évitera ni les difficultés, ni les épines du chemin. Ils lutteront, souffriront, seront persécutés (Mt. 10, 22). Il ne leur cache pas la Croix. Au contraire, il les invite à la porter tous les jours.

Il leur a confié la mission :

➢ D’être avec lui, de vivre avec lui, de l’avoir comme ami intime au point de penser comme lui, sentir les choses comme lui, aimer comme lui.

➢ De prêcher l’Evangile au monde entier pour que tous les hommes parviennent à connaître Jésus-Christ.

➢ D’être la lumière du monde, cette lumière qui illumine tous les recoins de la société.

➢ D’être le sel de la terre, un sel qui donne de la saveur à la vie.

➢ De chasser les démons du corps et de l’âme.

➢ De guérir les malades du corps et de l’âme.

➢ D’enseigner à garder tout ce qu’il leur a commandé, d’être fidèles à son message.

➢ De baptiser au nom du Père et du Fils et du Saint Esprit pour faire de tous les hommes des fils de Dieu.

## 7.2. Jésus et les pécheurs

S’il y a quelqu’un pour qui Jésus est venu sur terre, ce sont les pécheurs. Il déteste le péché mais cherche et aime avec grande miséricorde le pécheur : il est venu chercher ce qui était perdu. Telle était la mission que le Père lui avait confiée lors de l’Incarnation. Personne mieux que Jésus n’a compris la malice du péché comme offense à la grandeur et à l’amour de Dieu.

Jésus, péché : deux mots opposés et contradictoires. Le péché, c’est le contraire de l’idée de Dieu. Dieu est force, le péché est faiblesse. Dieu est unité, le péché est dispersion. Dieu est alliance, le péché est rupture. Dieu est profondeur, le péché est frivolité. Dieu est éternel, le péché est provisoire, fugitif.

Et cependant, le péché est quelque chose de fondamental dans la vie de Jésus. Il ne serait probablement pas devenu homme s’il n’y avait pas eu le péché. La lutte contre le mal, contre tout ce qui est obstacle à la venue du Royaume est ce qui a constitué le cœur de sa vie terrestre. Jésus n’a pas péché mais personne n’a compris comme lui la gravité du péché : Fils du Père, il pouvait mesurer ce qu’est l’offense à son amour.

Jésus fait une distinction nette entre péché et pécheur. Envers le péché, il est exigeant, intransigeant. Envers le pécheur, il est tendre et miséricordieux. En tout pécheur, il voit un fils de Dieu qui s’est égaré. Ses paroles s’adoucissent, son ton de voix s’apaise, il pardonne même avant que le pécheur ait donné des signes évidents de repentir.

Il a une attention toute particulière envers les pécheurs (Lc. 4, 18-19 ; 7, 22-23 ; Mt. 15, 24 ; 9, 35-36 ; Mc. 2, 17). Qu’ils soient riches, publicains ou pauvres. Ils se préoccupent d’eux avec une sollicitude toute particulière. Il mange avec eux et manger est signe de communion mutuelle. Il mange avec eux pour qu’ils puissent s’approcher du banquet de Dieu. Jésus aime d’abord le pécheur. C’est ensuite qu’il l’invite à la conversion.

Jésus clarifie sa position par rapport aux pécheurs en affirmant :

➢ Que tous les hommes pèchent et qu’il faut tous les accueillir (Jn. 8, 7).

➢ Qu’il incarne la miséricorde de Dieu, et Dieu est le Dieu de tous (Mt. 5, 45).

➢ Que les pécheurs ont besoin d’être accueillis pour être sauvés (Lc. 19, 10). Mais l’attitude de Jésus envers les pécheurs va plus loin :

➢ Tous doivent se reconnaître pécheurs pour qu’il puisse s’en approcher et leur apporter le salut (Mt. 9, 13).

➢ Il n’a pas de ressentiment envers les puissants et ne fait pas de discrimination, mais de l’intérêt pour les déshérités, d’où sa tendance à s’en préoccuper davantage.

➢ Jésus s’approche du pécheur mais n’approuve pas la faute commise. Il reconnaît qu’on ne doit pas accepter le péché (Jn. 8, 11) aussi invite-t-il le pécheur à la conversion.

➢ Jésus ne préfère pas certains à d’autres. Il est venu chercher ce qui était perdu. Son objectif, c’est l’homme quel qu’il soit et son salut (Lc. 7, 50). Sa mort mène son attitude à son accomplissement : Ceci est mon sang, le sang de l’Alliance, versé pour la multitude en rémission des péchés (Mt 26, 28).

## 7.3. Jésus et les malades

En lisant les évangiles, on découvre le monde de la douleur qui entoure Jésus. Il se qualifie d’ailleurs lui-même de médecin qui vient guérir ceux qui sont malades. L’amour que Jésus a pour les hommes se portent à ceux qui souffrent et qui sont opprimés. La Bonne Nouvelle qu’il prêche atteint, dans une grande mesure, les malades.

Douleur et souffrance ne sont pas une malédiction. La souffrance humaine suscite compassion, respect mais terrorise aussi. La souffrance est un mystère que l’homme ne peut comprendre parfaitement grâce à son intelligence. Ce n’est qu’à la lumière du Christ que le mystère s’éclaire. A partir du moment où le Christ a assumer la douleur avec toutes ses composantes, la souffrance a acquis une valeur salvifique et rédemptrice, si on l’offre par amour. De plus toute souffrance peut donner une plus grande maturité humaine, expier les péchés et unir au sacrifice rédempteur du Christ.

Les Juifs croyaient que la maladie était un péché qui se matérialisait. Autrement dit, ils pensaient que c’était la conséquence de quelque péché commis contre Dieu. Aussi, guérir les malades était une tâche exclusivement sacerdotale : il fallait recourir au prêtre qui par des rites, des exorcismes, des prières et des amulettes obligeait le maléfice à abandonner le corps malade ; De toutes les maladies, la plus fréquente et la plus dramatique était la lèpre qui affectait non seulement le plan physique et corporel mais aussi le plan psychologique et affectif. Le lépreux se sentait marginalisé, rejeté par la société. Tous se maintenaient loin des lépreux. On en venait même à leur jeter des pierres pour les tenir à distance.

Jésus a de la compassion pour la personne malade. La guérison du corps va avec le salut de l’âme. Jésus partage la mentalité de la communauté chrétienne qui voyait dans la maladie une conséquence du péché. Aussi, son rôle de médecin des corps fait partie et est le symbole de sa mission de rédempteur des âmes. La guérison physique est symbole d’une vie nouvelle intérieure.

Face aux malades, Jésus :

➢ Ressent de la compassion. Il accueille le malade et ne le rejette pas. S’il s’approche, il s’en occupe. Il a toujours le cœur ouvert pour n’importe quel malade (Lc. 7, 13).

➢ Il voit plus loin. Derrière la douleur, il voit le péché, le mal, l’absence de Dieu. La maladie et la douleur sont la conséquence du péché. Aussi, Jésus, lorsqu’il guérit les malades, veut surtout guérir la blessure profonde du péché. La guérison qu’il apporte procure au malade la proximité de Dieu : c’est la venue du Royaume de Dieu dans le cœur du malade (Lc. 4, 18).

➢ Il guérit si c’est la volonté du Père et si le malade s’approche de lui avec humilité, confiance et foi. En le guérissant, il désire son bien intégral, physique et spirituel.

➢ Jésus ne reste pas à la frontière de la douleur. Il a voulu aussi prendre sur lui la douleur, prendre sur lui nos souffrances. A ceux qui souffrent, il donne l’exemple en souffrant avec eux.

Ainsi, Jésus allait et venait guérissant des hommes, guérissant des âmes, guérissant des maladies et prêchant lorsqu’il guérissait. Les gens le suivaient en partie parce qu’ils croyaient en lui, en partie parce qu’ils en espéraient la guérison. Lui ne demandait rien d’autres qu’un changement de vie.

## 7.4. Les amis de Jésus

L’amitié est une belle expérience humaine, enrichissante, humanisante et digne d’éloges. C’est une richesse de la vie des hommes et un des dons les plus excellents de Dieu. Dieu lui-même se présente comme l’ami des hommes. Il scelle un pacte d’amitié avec Abraham (Gn. 18, 17), avec Moïse (Ex. 33, 11), avec les prophètes (Am. 3, 7).

Grâce aux évangiles, nous savons que Jésus a donné à cette amitié de Dieu un visage humain, en devenant lui-même ami des hommes. Mais il a eu aussi, bien évidemment, des amis plus proches. Il a vécu l’expérience gratifiante de l’amitié, lui qui est vraiment homme ; Jésus aime tous les hommes et les considère comme ses amis. Cet amour n’est pas passager ou apparent. C’est un amour de charité, de don, d’ouverture, de désintérêt et de joie partagés.

Mais il est vrai aussi que le Christ a eu des amis plus proches :

➢ Jean, le disciple bien-aimé. Nous découvrons qu’avec cette amitié, Jésus a partagé avec quelqu’un de manière spéciale, ses expériences intimes et secrètes. C’est une amitié intime. La manifestation de cette amitié intime, c’est l’Evangile écrit par Jean.

➢ Trois de ses disciples : Pierre, Jacques et Jean. Avec cette amitié, nous découvrons que Jésus cherche de la compagnie pour partager des évènements, joyeux comme la Transfiguration (Mt. 17, 1-13) ou tristes comme Gethsémani (Mt. 26, 37). C’est une amitié partagée.

➢ La fratrie de Béthanie : Lazare, Marthe et Marie. Béthanie était un de ces endroits où Jésus pouvait se reposer, où il ouvrait son cœur d'ami. Là, la porte lui était toujours ouverte ; il se sentait à l'aise au milieu de gens qu'il aimait et qui l'estimait. Avec eux, nous découvrons l'amitié de Jésus qui répond à celle qu’on lui offre. Amitié marquée par la reconnaissance. Jésus a eu des amis dans toutes les classes sociales et dans toutes les professions ; des personnes bien situées socialement comme Nicodème ou Joseph d’Arimathie et des mendiants comme Bartimée. Dans la plupart des villes et des villages, il trouvait des personnes qui l’aimaient et que lui aimait aussi. Amis dont l’Evangile ne mentionne pas toujours les noms mais dont l’existence se laisse entrevoir.

Dans les Evangiles, on mentionne ce qui est nécessaire pour être ami de Jésus : Vous êtes mes amis si vous faites ce que je vous commande (Jn. 15, 14). Et ce qu’il nous demande, c’est de nous aimer les uns les autres comme lui nous aime (Jn. 13, 14), de prier et de veiller (Lc. 21, 36), d’être doux et humble de cœur (Mt. 11, 29), de prendre son joug (Mt. 11, 29), d’être parfaits comme le Père céleste est parfait (Mt. 5, 48). Si nous mettons en pratique ses commandements, nous serons ses amis.

Jésus ne veut pas d’amitiés de convenance, d’amis qui restent avec lui jusqu’à la Cène, mais qui ensuite le laissent seul et fuient lorsque se profile l’ombre de la Croix (Mt. 26, 50). Il ne veut pas non plus d’amis qui profitent de lui pour avoir les meilleures places au ciel (Mt. 20, 20-28). Il veut des amis humbles, pacifiques, au cœur pur et libre de toute attache sensuelle. Il faut aimer Jésus avec un amour marqué par le don, le sacrifice, la fidélité. Avec un amour qui se manifeste concrètement. Son divin Cœur s’approchera de ceux qui pratiquent cet amour.

## 7. 5. Jésus devant ses ennemis

Durant sa vie terrestre, Jésus rencontra des gens qui ne voulaient pas accepter sa mission de Sauveur. Il essaya toutefois de les convertir et de les attirer vers son divin cœur, parfois avec des paroles douces, d’autres fois avec des paroles plus exigeantes. Parfois, il a préféré le silence respectueux. Il est arrivé aussi qu’il leur réponde de manière fine et intelligente. Il n’a pas pu mener tout le monde au Père car il a respecté leur liberté. Mais il est venu pour le salut de tous. Jésus n’a considéré personne comme son ennemi. Il a aimé tous ses ennemis et c’est aussi pour eux qu’il a versé son sang précieux. Ce sont eux qui ne l’ont pas accepté, qui se sont considérés comme ses ennemis.

D’un point de vue religieux, l’ont considéré comme un ennemi et comme un danger la plupart des scribes, des pharisiens et des grands-prêtres – mais pas tous -. Ce, parce qu’il prétendait mener la loi à son accomplissement, parce qu’il rejetait certaines interprétations qu’on en faisait, parce qu’il démasquait le légalisme et l’hypocrisie dans leurs relations avec Dieu et avec les hommes.

Dans son chapitre 23, saint Matthieu note que les accusations du Christ sont dirigées non contre les pharisiens en tant que tels, héritiers des prophètes ni contre leur doctrine, vraiment élevée, mais contre leurs attitudes hypocrites et contre les formalités extérieures auxquelles ils avaient réduit la religion.

D’un point de vue civil, le considéraient comme un ennemi Hérode le Grand, parce qu’il croyait que le nouveau-né mettait son pouvoir en péril, et Pilate, à partir du moment où Jésus lui fut présenté comme un rebelle, ennemi de l’empereur.

Certes, Jésus fustigea le légalisme et l’hypocrisie des scribes, des pharisiens et des grands-prêtres. Il démasqua leur fausse religiosité et leur dureté de cœur. Il mit en lumière la manière qu’ils avaient de déformer la volonté de Dieu, leur vanité et leur amour des richesses. Il défendit sa mission divine etc. ils ne supportaient pas que Jésus dise : Moi, je suis la vérité. Leur rejet du Christ ne fut pas honnête. Ils le rejetèrent à cause de ce qu’il était, de son mode de vie singulier, de son enseignement spécifique et nouveau, d’un enseignement inconnu jusque-là. C’est pourquoi Jésus leur a dit : Je suis venu au nom de mon Père et vous ne m’avez pas reçu. Mais Jésus a accueilli celui qui s’est approché humblement de lui, comme ce fut le cas pour Nicodème (Jn. 3, 1-15). Il a aussi fait l’éloge du scribe qui avait répondu correctement (Lc. 10, 28).

La confiance du Christ en son Père attirait l’attention sur sa prétention. La vérité du Christ contestait leur hypocrisie. Le désintéressement du Christ choquait les pharisiens avares. L’humilité du Christ était quelque chose de difficile pour leur superbe et leur orgueil. Beaucoup de choses dérangeait les pharisiens : sa sûreté, son amour des pauvres et des pécheurs, son autorité, son aura, sa simplicité, sa distinction, sa sérénité, la clarté de son regard… Jésus respecte les responsables politiques. Il leur fait comprendre quelle est sa mission, qu’il l’a reçue d’En-Haut. Il les met à leur place : César, à la place de César (Mc. 12, 17). Il tente de les ouvrir à la vérité de son message. Il arrive qu’il les excuse, comme dans le cas de Pilate. Il ne se rabaisse pas en satisfaisant la curiosité malsaine d’Hérode.

Le véritable, l’unique ennemi de Jésus, c’est Satan. Il le combat fermement ainsi que ses plans (Mc. 1, 12-13) car il cherche à le vaincre (Lc. 4, 1-13). La lutte contre Satan, c’est la lutte contre le mal et les tentations de ce monde.

En général, Jésus a su affronter ses ennemis sans peur. Il a une position bien définie, même si elle est incommode pour eux (Jn. 11, 14-16), polarisé qu’il est par la mission que le Père lui a confiée et qui est de type surnaturel.

## 7.6. Jésus et les enfants

Il est bon d’entrer dans les évangiles pour voir comment Jésus se comportait avec les enfants. Bien que vivant à une époque où la vieillesse était honorée et l’enfance méprisée, Jésus portait un grand amour aux enfants. Il osa même présenter les tout-petits comme des modèles.

Jésus ressent une grande prédilection pour les enfants. Il les présente comme des exemples d’innocence, de simplicité et de pureté de cœur. Plus : lui-même s’identifie à eux lorsqu’il dit que quiconque reçoit un de ses petits le reçoit, lui-, Jésus. Pour entrer au ciel, il faut devenir comme un petit enfant.

Comment Jésus se situe-t-il face aux enfants

➢ Jésus connaît les enfants. Il connaît leurs jeux, leur charme. Il parle d’eux avec joie. Il sait le plaisir qu’ils ont de courir, d’être espiègle, de crier (Mt. 11, 16).

➢ Il les met en valeur. Il dit que, de la bouche des enfants jaillit la louange qui plaît à Dieu (Mt. 21, 16). Il les propose comme modèles de pureté et d’innocence. Ce sont eux qui savent, qui comprennent car Dieu leur a livré sa parole et les secrets de ses mystères (Mt. 11, 25).

➢ Jésus les aime. Il caresse les enfants (Mc. 9, 35-36 ; Mt. 18, 1-5).

➢ Il en a le souci. Il reprend ceux qui les regardent avec mépris (Mt. 18, 10). Il promet les châtiments les plus sévères à ceux qui scandaliseront un enfant (Mt. 18, 6).

➢ Jésus les guérit. Il guérit une fillette de douze ans (Mc. 5, 369) qu’il appelle affectueusement Talitha, c’est-à-dire Ma petite fille. Il guérit la fille possédée d’une femme païenne (Mt. 15, 21-28). Il guérit le fils unique d’une veuve (Lc. 7, 11-15). Il guérit le fils d’un officier royal (Jn. 4, 46-54).

Les enfants, de leur côté, aiment aussi Jésus. Ils courent derrière lui. Les enfants ont un sixième sens : ils ne courraient pas derrière quelqu’un s’ils ne percevaient cette mystérieuse attirance qu’est l’amour.

Aussi, Jésus demandera-t-il à tous de relever ce grand défi d’être fidèles à leur enfance, de continuer à être comme des enfants (Mt. 18, 2-5). L’esprit d’enfance proposé par Jésus n’est pas de l’infantilisme – synonyme d’immaturité, d’égoïsme et de caprice -. C’est plutôt recouvrer l’innocence, la pureté intérieure, la limpidité du regard sur les personnes et les choses, ce sourire sincère et cristallin, cette capacité de partage de ses biens et de son temps.

## 7.7. Jésus et les femmes

La femme, à l’époque de Jésus, se consacrait aux tâches domestiques. Elle ne pouvait sortir de chez elle que pour ce qui était nécessaire et convenablement voilée. Elle ne pouvait parler seule à aucun homme, sous peine d’être considérée comme une femme indigne, voire même comme une adultère. Le rejet, en cas d’adultère, était radical. Cette situation humiliante provoquait, dans certains cas, notamment dans le domaine religieux des situations incroyables.

Jésus sut considérer les femmes avec grand respect et dignité. Il sut mettre en valeur toute la richesse spirituelle qu’elles portent en elles, dans l’ordre de l’éducation humaine et morale des enfants et de la constitution d’un foyer où règnent compréhension, affection et tranquillité, d’un foyer dont Dieu soit le centre.

Pour Jésus, les femmes se caractérisaient :

➢ Par leur travail. Il compare le Royaume de Dieu à une femme qui travaille chez elle, qui met du levain dans la pâte et qui prépare le pain pour toute la famille (Lc. 13, 20-21).

➢ Par leur soin, leur attention, leur zèle. Comme une femme qui balaie la maison, qui cherche partout pour retrouver la pièce perdue, ainsi Dieu agitil envers nous, jusqu’à nous retrouver (Lc. 15, 8-10).

➢ Par leur affection et leur sens de la communication. La femme se réjouit de retrouver la pièce perdue. Elle fait participer ses voisins à sa joie. Ainsi du Père : il nous fait participer à sa joie lorsqu’il retrouve un fils perdu (Lc. 15, 8-10).

➢ En étant des épouses prévoyantes. La femme sort à la rencontre de son époux avec l’huile de son amour et de la foi. Ainsi devons-nous agir envers Dieu.

➢ Par leur insistance. La femme est un modèle de foi : elle insiste jusqu’à obtenir ce qu’elle veut (Lc. 18, 1-8).

➢ Par son sens du service et sa générosité. Marthe et les saintes femmes qui le suivaient, servaient Jésus avec délicatesse et amour, en mettant leurs biens au service du Christ (Lc. 10, 38-42 ; 8, 1-3).

➢ Par leur joie dans le sacrifice. Comme la mère qui donne le jour à son fils (Jn. 16, 21).

➢ Par leur humilité et leur discrétion. Comme la veuve qui met, dans le tronc du Temple, tout ce qu’elle a pour vivre (Mc. 12, 41-44 ; Lc. 21, 1-4).

➢ Par leur fine sensibilité. Marie répand le parfum le plus pur et de grande valeur sur les pieds de Jésus (Jn. 12, 3).

➢ Par leur fidélité dans les moments difficiles. Les femmes se trouvaient au pied de la croix quand Jésus mourait (Jn. 19, 25).

A travers la condition féminine, on perçoit un reflet de l’Esprit de Dieu et sa force comme force d’amour, lien de communion, foyer de vie, dynamisme de l’espérance, certitude du triomphe de la vie sur la mort et de l’esprit sur la matière.

La femme est essentielle dans le Corps mystique du Christ à cause de sa féminité, reflet de la nature sponsale de ce Corps par rapport au Christ sa Tête. L’Eglise est l’épouse du Christ. Pour présenter l’Eglise, il nous faut d’abord regarder la femme, source de tendresse féminine. On peut appliquer cela, de manière analogique, à l’Eglise du Christ.

Pistes de réflexion :

1. Jésus a choisi comme apôtres des hommes modestes avec leurs qualités et leurs défauts. Il leur a confié la mission de transmettre sa vie, son enseignement et la foi. Il nous a choisis, nous aussi, tels que nous sommes. Comment vivons-nous la mission qu’il nous a confiée ? Comme chrétiens, époux, pères, frères, travailleurs ?

2. Jésus nous demande de rester fidèle à notre enfance. Non pour demeurer dans l’immaturité mais pour cultiver l’innocence, la clarté du regard, la sincérité du sourire ? Avons-nous réellement ce cœur d’enfant ? En quoi pouvons-nous nous améliorer pour vivre l’esprit d’enfance ?

## Notes

76 Cf. RIVERO, A. Jesucristo.
77 Publication du P. Antonio Rivero sur Catholic.net.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('6d134c17-ea08-5047-aae3-735b721701bd:9', '6d134c17-ea08-5047-aae3-735b721701bd', 9, $bl$TABLE 8 — MARIE, MERE DU FILS DE DIEU ET MERE DES HOMMES$bl$, $bl$Jusqu’à présent, nous avons parlé de Jésus. Mais ce Jésus avait une mère comme chacun de nous. Et cette mère, c’est Marie.

La Vierge Marie est née à Nazareth. D’après la tradition, ses parents furent les saints Joachim et Anne. Marie était de famille sacerdotale, descendante d’Aaron, puisqu’Elisabeth, mère du Baptiste et épouse du prêtre Zacharie, était sa cousine (Lc. 1, 5. 36). Marie et Joseph étaient de condition modeste, mais riches en sainteté, en vertu. Ils accomplissaient la Loi comme le prouve l’Evangile de Luc (1, 22-24).

On ne peut séparer Marie de Jésus. Il faut toujours la considérer en relation avec Jésus. Tout ce que l’Eglise dit de Marie dépend, en dernière analyse, du fait qu’elle est la mère de Jésus-Christ, vrai Dieu et vrai homme. Cela dépend aussi de la réflexion de l’Eglise. Aussi, doit-on comprendre la Vierge Marie à partir de Jésus et de la vie de l’Eglise.

La Sainte Ecriture met en lumière les vérités les plus fondamentales que l’Eglise reprend au sujet de Marie : le fait qu’elle soit Mère de Jésus et aussi Vierge ; le fait d’être pleine de grâce et d’être une disciple qui a suivi son Fils. Et, comme telle, elle est pour l’Eglise, mère et modèle.

En méditant un peu l’évangile, on peut voir les traits et la physionomie spirituelle de Marie. C’est par le cœur que l’on peut comprendre cette femme et cette mère.

## 8.1. La bonne nouvelle inespérée de l’Annonciation

Dieu a parlé à Marie. Et comme Marie avait une âme particulièrement pure, claire et cristalline, libérée du péché originel par la grâce rédemptrice de son Fils dont Dieu l’a fait bénéficier dès le premier instant de sa conception, elle a perçu la lumière de Dieu, la volonté de Dieu dans sa vie.

Marie est bienheureuse non pas tant parce qu’elle est Mère de Dieu mais surtout parce qu’elle a écouté la Parole de Dieu et qu’elle l’a gardée. C’est ce que dit Jésus-Christ, son Fils, à une femme qui faisait l’éloge de sa mère (Lc. 8, 21).

Ecouter la Parole de Dieu est l’attitude primordiale de celui qui a la foi. La foi n’est pas, par conséquent, d’abord une pensée personnelle, une création de l’intelligence humaine mais l’accueil dans son cœur de la pensée de Dieu, exprimée concrètement par une parole.

Ecouter, c’est s’ouvrir à cette parole, c’est recevoir toute la pensée et la profondeur qu’elle porte en elle. C’est ce que fit Marie. Elle écouta le plan de Dieu exposé par l’ange ou par cette voix intérieure. Elle ne présenta pas d’abord son propre projet ni sa propre décision. Elle n’écouta pas des sirènes qui l’invitaient à une vie plus facile et moins compliquée.

Mais elle fit confiance à Dieu. Elle crut en lui. Marie avait un projet : garder la virginité toute sa vie. Dieu, de son côté, avait le sien : que Marie soit la Mère de Dieu. Comment unir l’un et l’autre ? Ce qui va les unir, c’est la foi de Marie. La foi de Marie a uni ces deux pôles qui, humainement, était incompatibles. Elle serait en même temps vierge et mère.

Cette étape est celle de l’amour. Comme l’écoute est primordiale pour la foi, l’amour est la condition pour nous livrer à Dieu sans réserve. Il n’est pas vrai que l’amour naisse toujours de la foi. Ce qui arrive le plus souvent, c’est que la foi trouve une plus grande clarté dans un cœur qui aime déjà.

Marie n’a pas tout compris, mais elle a préféré s’abandonner humblement et totalement au mystère proposé par Dieu, car il ne peut pas la décevoir, encore moins la tromper : Je crois en toi qui est la Vérité suprême répandue dans le monde par les cinq plaies sanglantes de ton Fils.

Aussi, devient-elle une créature libre et disponible pour que Dieu fasse son œuvre merveilleuse. Comme le jardin d’Eden avait été le paradis de la création, la Vierge devientelle le paradis, le nouveau jardin d’Eden de l’Incarnation.

## 8.2. La joie profonde de Bethléem (Lc. 2, 1-7)

Marie a été vraiment la Mère du Fils de Dieu. Une mère n’engendre pas des natures mais des personnes. Aussi, Marie a-t-elle engendrée la véritable personne du Fils. C’est ce qu’a défini le Concile d’Ephèse s’opposant à Nestorius qui disait que Marie n’était que la mère du Christ homme, c’est-à-dire de la nature humaine. Une mère donne le jour à une personne, non à une nature. Une nature ne se soutient pas par elle-même ni en elle-même.

L’amour de Marie a le privilège d’être à la fois maternel et virginal. La virginité a donné une incroyable beauté à l’amour de Marie pour son Fils. Cette virginité a marqué d’une éternelle jeunesse l’amour maternel de Marie.

Le cœur de la Vierge est une source toujours pure, limpide, pleine de tendresse et d’affection sincère et claire. Le cœur de la Vierge n’est pas un cœur sec, froid, narcissique…mais tout le contraire : il est rempli de compréhension, de bonté et de douceur.

D’ordinaire, l’amour d’une mère est possessif. Marie, par contre, a aimé son Fils, s’est consacré à son Fils sans chercher en lui les compensations que toute mère recherche d’ordinaire. Elle s’est consacrée à son Fils sans ces imperfections propres à certains tempéraments par lesquelles une mère manifeste son irritation, son impatience ou un amour trop possessif. L’harmonie intérieure qui régnait dans l’âme de Marie était telle que jamais Jésus ne s’est senti contrarié ou déçu par la conduite de sa mère.

L’amour de Marie pour le Christ fut pur et désintéressé. Elle ne profita jamais de la position privilégiée de son Fils comme voulurent le faire les disciples qui se disputaient les meilleures places, au côté de ce roi. Elle savait que son Fils était venu pour les hommes et elle ne garda pas cela jalousement pour elle seule. Certes, elle se sacrifiait pour lui, mais de manière désintéressée, consciente que, bien que ce soit son Fils, il ne lui appartenait pas. Il serait le Sauveur du peuple.

Tout ce dont nous avons parlé jusqu’à présent – du fait que son amour n’était pas égoïste, possessif ou intéressé – ne veut pas dire qu’elle n’ait pas aimé Jésus d’un amour réel. Autrement dit : elle a tout donné à son Fils – sa foi, sa confiance, son amour, son corps -. L’hérédité physique lui venait de sa mère. Jésus avait les traits physiques de Marie.

La grâce avait transformé l’amour maternel de Marie en charité théologale car le terme de son amour, c’était directement Dieu en la personne de son Fils. Nous aussi nous devons aimer Dieu à travers le prochain. Au point que Dieu considère que ce que nous faisons pour le prochain, c’est à lui que nous le faisons.

Bien évidemment, Dieu accorde la charité à tous ceux qui lui ouvrent librement leur âme. Mais, pour Marie, ça a été sous la forme de l’amour maternel. Son amour maternel s’identifiait avec la charité théologale. Les autres mères aiment Dieu et leurs enfants avec des amours différents. Marie aimait Dieu et son Fils d’un amour unique et identique.

## 8.3. L’offrande de Marie au Temple (Lc. 2, 22-39)

La troisième caractéristique de l’âme de Marie est le détachement. Après avoir médité sur la foi et l’amour de la Vierge, réfléchissons sur cette admirable qualité de la Mère du Christ qu’est son détachement.

Marie et Joseph étaient heureux avec leur fils à Bethléem. Il semblait que ce bonheur ne se terminerait pas. Il n’en fut pas ainsi. Cette joie était menacée par des forces de mort. Il en fut bien ainsi. Un mois plus tard Marie et Joseph se mirent en route vers Jérusalem pour offrir à Dieu cet enfant premier-né. Les premiers-nés appartenaient à Dieu. En rigueur de termes, ils auraient du consacrer toute leur vie au service de Dieu. Mais, en réalité, ce sont les membres de la tribu de Lévi qui assureront ce service en représentant les premiers-nés de toutes les tribus. Aussi, fallait-il racheter ces derniers.

Marie savait que bien qu’elle ait racheté son Fils avec une paire de tourterelles, son Fils continuerait à appartenir totalement et absolument à Dieu. Il lui avait été confié, mais il ne serait jamais à elle. Marie se détacha de cet enfant chéri. Le détachement n’est pas chose facile. C’est très dur.

Le détachement ne consiste pas en une séparation matérielle, effective des choses et des créatures. L’essence du détachement, c’est la séparation affective de tout ce dont on se sert. Le détachement spirituel maintient le cœur libre de tout attachement. Aussi, l’essence du détachement se trouve-t-il dans le détachement de ce que chacun de nous est, de nos ambitions légitimes, de nos saints désirs, de nos préférences.

Jusqu’alors, tout a été jubilation, chant des anges, joie des bergers. Un enfant est toujours une joie pour une mère, pour une famille, pour un foyer. Marie aurait aimé retarder cette montée vers le Temple. Elle se mit toutefois en route. Elle prit avec elle son trésor, son Fils bien-aimé, celui qui était tout pour elle, l’objet de sa joie profonde…Elle l’amenait pour l’offrir à Dieu le Père et aux hommes. Il n’est pas à elle, il n’est pas pour elle, il n’est pas là pour qu’elle en profite personnellement.

Marie l’amène au Temple. Son cœur saignait. Tout détachement est douloureux. C’est comme enlever un pansement qui adhère à une blessure. Le détachement de la Vierge fut douloureux. Comme avait été douloureux, pour Abraham, de se détacher d’Isaac, son fils chéri.

Le détachement de Marie fut libre et motivé. Marie, conduite au Temple par inspiration de l’Esprit pour y accomplir les prescriptions de la Loi, s’y rendit librement, sans y être forcée. Elle montrait qu’elle était l’Immaculée, qu’elle n’était pas l’esclave de passions, de l’égoïsme.

Lors de la Présentation au Temple, Marie livra totalement son Fils et s’en détacha radicalement pour un motif théologal : elle le donnait au Père du Ciel dont elle l’avait reçu. Elle le mettait à la disposition de tous les hommes, que les hommes apprécient ou non cette offrande si onéreuse pour son cœur maternel.

Le vieillard Syméon fut prophétiquement cruel envers Marie. Pourquoi lui annonce-t-il à l’avance ce qu’elle serait : la mère de quelqu’un qui serait pierre d’achoppement qui ferait trébucher beaucoup d’égoïsmes, de plaisirs, d’orgueils, de superbes, de potentats, de rois. Son Fils serait signe de contradiction ! Son Fils serait objet de scandale ! Pourquoi une épée ? Tout cela était dur à accepter. Et cette épée commença petit à petit à transpercer le cœur de Marie. Au Calvaire, cette épée aura transpercé totalement son cœur.

## 8.4. Marie, formatrice et disciple à Nazareth (Lc. 2, 51-52)

Marie, avec cette épée bien fixée dans son cœur, sort du Temple éprouvée. Jamais elle n’aurait pensé qu’il serait si dur d’être la Mère de Dieu. Elle dut revoir certaines de ses pensées. Cette sainte fierté qu’elle avait ressentie à Bethléem d’être la Mère de Dieu, de tenir entre ses bras le Fils même de Dieu, cette fierté vient d’être purifiée par le glaive de la douleur.

Et maintenant, elle revient à Nazareth, avec son enfant dans les bras. Elle pesait un peu plus parce qu’elle commençait à porter la croix de son Fils et la croix de son Fils pèse beaucoup parce qu’elle est taillée avec les péchés de tous les hommes. Marie commence à être co-rédemptrice. Sur la croix, son Fils confirmera cette vocation.

A Nazareth, Marie a formé son Fils, elle l’a éduqué. Il nous paraît peut-être étonnant qu’une femme, même sainte, ait pu exercer réellement une influence sur Dieu, qu’elle ait pu l’éduquer, le former. Et pourtant, c’est la réalité : le Christ a été authentiquement éduqué par Marie, comme il a été d’ailleurs engendré par elle. La divinité de Jésus, loin d’amoindrir l’influence maternelle de Marie, l’a renforcée. Jésus, à cause de son abaissement et de son humilité, s’est laissé former et éduqué comme le meilleur des enfants. Il a voulu être d’ailleurs un enfant parfait, sans défense, ayant besoin de la protection, des soins et de l’éducation de ses parents.

Marie a contribué à la formation de l’âme de Jésus. Elle lui a appris à prier. Elle a appris à son Fils les prières traditionnelles du Judaïsme. Elle a aussi influencé la formation du cœur de son Fils. Elle a formé le cœur de Jésus à l’humilité pour qu’il soit tourné seulement vers son Père et vers les hommes, ses frères. Elle oriente le cœur de son Fils à ne pas chercher les honneurs, les ambitions, à ne pas se laisser attirer par les désirs terrestres. Elle l’invite à chercher l’humilité : Apprenez de moi que je suis doux et humble de cœur.

Elle a éduqué le cœur de son Fils à pratiquer la charité et l’amour du prochain. Pourquoi Jésus ressentait-il de la compassion pour la multitude ? Pourquoi sa sensibilité ressentait-elle les sentiments des cœurs des hommes ? Pourquoi avait-il de la bonté de la tendresse pour tous ? Pourquoi était-il proche des gens ? Marie a beaucoup contribué à cela.

Marie a formé la fine sensibilité et les nobles sentiments de Jésus. D’où est venu au Christ cette fine sensibilité, sensible à la beauté de la nature, aux lys des champs, aux oiseaux du ciel ? De sa Mère. Quand ils se promenaient, Marie a sûrement attiré son attention sur les merveilles de la nature. Elle a dû s’arrêter et lui faire apprécier la beauté de la création.

D’elle, il a appris la gratitude. Le Je te rends grâces, Père n’est-il pas l’écho de l’hymne d’action de grâces que Marie entonnait chez elle à Nazareth ?

Et sa volonté, son endurance. D’elle Jésus a appris à accepter joyeusement le plan de Dieu, cette force de caractère face au sacrifice : longue marche, exil, fuite en Egypte, longue attente à Nazareth, commencement de son apostolat. D’elle il a appris à supporter la pauvreté qui régnait à Nazareth, la ténacité face aux contradictions. Viennent à l’esprit les souffrances et les injures supportées sur la croix, supportées avec la fermeté d’un fils dont le cœur de la mère a été transpercé par le glaive de la douleur ! Le même glaive devait transpercer mère et fils.

Par ailleurs Marie, tout comme la sœur de Marthe, s’asseyait aux pieds de son Fils, remplissait son cœur du suc spirituel de ses paroles, approfondissait la connaissance de son Fils, sans se laisser prendre par la monotonie de la vie. La routine a voulu aussi l’affecter. Mais elle n’a jamais voulu s’accrocher à son Fils. Elle s’est ouverte à la splendeur divine dont son Fils rayonnait. Elle reprenait tout ce qu’elle voyait et tout ce qu’elle entendait de la part de son Fils. Son Fils était pour elle un Maître.

## 8.5. L’épreuve déchirante du Calvaire

Le Pape François dans son exhortation apostolique Evangelii gaudium-La joie de l’Evangile présente Marie au Calvaire comme le cadeau de Jésus à son peuple (EG , n° 285). Il écrit : En ce moment crucial, avant de proclamer que l’œuvre que le Père lui a confiée est accomplie, Jésus dit à Marie : « Femme, voici ton fils ». Puis il dit à l’ami bienaimé : « Voici ta mère » (Jn 19, 26-27). Ces paroles de Jésus au seuil de la mort n’expriment pas d’abord une préoccupation compatissante pour sa mère, elles sont plutôt une formule de révélation qui manifeste le mystère d’une mission salvifique spéciale. Jésus nous a laissé sa mère comme notre mère. […] Au pied de la croix, en cette grande heure de la nouvelle création, le Christ nous conduit à Marie (EG , n° 285).

Marie, à Bethléem, a donné le jour à son Fils dans une joie et une allégresse profondes. Sur le Calvaire elle donne le jour, dans une douleur immense, à l’humanité tout entière. Dans le premier cas, elle a été la Mère du Rédempteur, dans le second, la Mère de l’Eglise rachetée. Dans le premier cas, l’amour de Marie fleurissait, dans le second, il se purifiait, s’affinait, mûrissait et se dilatait pour accueillir en son sein toute l’humanité souffrante.

L’Annonciation unit la Divinité à Marie, avant la venue de son Fils ; le Calvaire unit Marie à l’humanité rachetée jusqu’à la seconde venue de son propre Fils. Ainsi est-elle devenue co-rédemptrice, unie à son Fils le Rédempteur.

Tous nous connaissons un Calvaire personnel, incommunicable, fécond, donné par Dieu pour être co-rédempteur avec le Christ car s’il n’y a pas de sang versé, il n’y a pas de rédemption (Hbx. 9, 22).

Les dernières caresses, lors de ce terrible jour du Vendredi Saint, furent celles de Marie. Une fois descendu de la croix, avant d’être mis dans le tombeau, le corps inanimé du Fils reposa sur le sein de sa Mère. C’est sûrement elle qui a dû terminer de clore ses yeux entrouverts, qui a caressé ses blessures, qui a dû lisser et mettre la barbe en ordre et essayer d’arranger ses cheveux enchevêtrés. Elle a contemplé, pour terminer, une de ses blessures : celle de son côté.

Elle inclina la tête et ses lèvres se posèrent sur la poitrine de Jésus. Elle embrassa le cœur de son Fils. Elle s’arrêta un moment pour l’entendre battre. C’était inutile. Le cœur s’était arrêté. Elle continua à l’embrasser tandis qu’elle répétait ce qu’elle savait, ce qu’elle avait toujours dit, ce qui constituait l’idéal de sa vie : Voici la servante du Seigneur…. Car elle savait que si les lèvres et le cœur de son Fils étaient muets, sa Parole, elle demeurait vivante.

Lorsque l’on perd un être cher, on souffre de solitude. Marie a connu la solitude physique, cette absence de compagnie humaine à cause de la mort de son Fils. Comment, avec quoi pourra-t-elle combler ce vide laissé par l’absence de son Fils ? Elle a connu la solitude psychologique : elle a senti ou perçu que les personnes de son entourage n’étaient pas d’accord avec elle, ne l’accompagnaient pas spirituellement, étaient loin d’elle, ne partageaient ni sa foi ni son amour. Elle a vécu la solitude spirituelle : cette solitude que l’âme expérimente face à Dieu, lorsqu’il semble que Dieu nous abandonne et nous laisse seuls face à nos problèmes et à nos angoisses ; la solitude de celui qui sait que lui seul et personne d’autre que lui ne doit répondre librement à Dieu. Elle a vécu la solitude ascétique : ce climat intérieur qu’obtient l’âme comme fruit de l’effort personnel pour prendre de la distance par rapport aux personnes, aux évènements, aux choses, grâce au détachement, au recueillement et au sacrifice.

Pour conclure cette Table concernant Marie, il faut rappeler ce que le Concile Vatican II recommande à tous les fidèles catholiques pour qu’ils puissent vivre une authentique spiritualité mariale : Que les fidèles se souviennent en outre qu’une véritable dévotion ne consiste nullement dans un mouvement stérile et éphémère de la sensibilité, pas plus que dans une vaine crédulité ; la vraie dévotion procède de la vraie foi, qui nous conduit à reconnaître la dignité éminente de la Mère de Dieu, et nous pousse à aimer cette Mère d’un amour filial, et à poursuivre l’imitation de ses vertus78. L’imitation des vertus de la Vierge est la véritable pierre de touche de la dévotion mariale. Il ne servirait à rien, en effet, de visiter ses sanctuaires, de réciter des chapelets, de lui allumer des cierges, de lui faire des promesses, de lui apporter des fleurs si on n’en venait pas à lui ressembler.

De son côté, le Pape François rappelle à nouveau que Marie est l’étoile de l’évangélisation en ce moment crucial de l’histoire de l’humanité. Il y a – note-t-il - un style marial dans l’activité évangélisatrice de l’Église. Car, chaque fois que nous regardons Marie nous voulons croire en la force révolutionnaire de la tendresse et de l’affection. En elle, nous voyons que l’humilité et la tendresse ne sont pas les vertus des faibles, mais des forts, qui n’ont pas besoin de maltraiter les autres pour se sentir importants. En la regardant, nous découvrons que celle qui louait Dieu parce qu’« il a renversé les potentats de leurs trônes » et « a renvoyé les riches les mains vides » (Lc 1, 52.53) est la même qui nous donne de la chaleur maternelle dans notre quête de justice. C’est aussi elle qui « conservait avec soi toutes ces choses, les méditant en son cœur » (Lc 2, 19). Marie sait reconnaître les empreintes de l’Esprit de Dieu aussi bien dans les grands événements que dans ceux qui apparaissent imperceptibles. Elle contemple le mystère de Dieu dans le monde, dans l’histoire et dans la vie quotidienne de chacun de nous et de tous. Elle est aussi bien la femme orante et laborieuse à Nazareth, que notre Notre-Dame de la promptitude, celle qui part de son village pour aider les autres « en hâte » (cf. Lc 1, 39-45). Cette dynamique de justice et de tendresse, de contemplation et de marche vers les autres, est ce qui fait d’elle un modèle ecclésial pour l’évangélisation. Nous la supplions afin que, par sa prière maternelle, elle nous aide pour que l’Église devienne une maison pour beaucoup, une mère pour tous les peuples, et rende possible la naissance d’un monde nouveau (EG. , n° 288).

## Pistes de réflexion :

1. Marie a écouté et accepté le plan de Dieu humblement et sans se poser de question. Sommes-nous prêts à écouter ce que Dieu demande de nous ? Sommes-nous toujours disposés à accepter sa volonté L’avons-nous questionné ? quelle attitude améliorer en ce sens ?

2. Marie a orienté le cœur de son Fils à ne pas chercher les honneurs, les ambitions, à ne pas se laisser attirer par les désirs terrestres. Elle l’a invité à chercher l’humilité…Agissons-nous avec la même humilité, la même compassion, la même sensibilité ? Notre cœur est-il tourné vers notre couple ? Que nous proposons-nous pour suivre fidèlement l’enseignement de Marie ?

## CONCLUSION CONNAÎTRE ET SUIVRE LE CHRIST

Comme nous l’avons vu, la structure de notre foi chrétienne se base sur l’évènement-Jésus-Christ. C’est sur la mémoire de Jésus de Nazareth que se base la vie chrétienne.

Tel est le chemin que nous avons pu parcourir lors de ce cours/auberge de Christologie. Cela a été un chemin de retour vers le Christ, qui recouvre des lieux, des faits et des activités essentielles de sa vie.

En revenant sur les chemins de Jésus, nous pouvons, sans doute, mieux le connaître et réfléchir à la manière de mener notre vie pour être considérés comme des disciples missionnaires de Jésus.

Dans cette brève conclusion, nous allons utiliser comme base de réflexion ce que le Père Manuel Hurtado écrit sur Croire en Jésus-Christ, aujourd’hui79.

## 1- Revenir à Jésus

Paul nous invite à accomplir une tâche fondamentale : Souviens-toi de Jésus Christ, ressuscité d’entre les morts (2 Tm. 2, 8). Donc, y-a-t-il une vie chrétienne sans se souvenir de Jésus ? Pouvons-nous croire en Jésus-Christ sans faire mémoire chaque jour de l’homme de Nazareth ?

Cette mémoire passe par le souvenir d’un chemin : le chemin emprunté par Jésus avec ceux qui le suivaient avant Pâques. Si nous désirons revenir à Jésus, nous devons emprunter ce chemin suivi par Jésus et ses disciples.

Comme communauté chrétienne, nous avons la responsabilité de maintenir vivante la mémoire de Jésus-Christ. Cette mémoire inclut aussi la vie de l’Eglise.

## 2 – Croire en Jésus Christ, c’est croire à la manière de Jésus

Pour mettre cela en pratique, nous devons tout d’abord comprendre comme croyait Jésus. Jésus a tracé un chemin où les actes de foi imprègnent la réalité quotidienne, notamment les moments de difficulté et de crise. C’est précisément lors de ces moments que la confiance au Père se transforme en un appui qui lui est nécessaire lors de l’évènement le plus difficile de son existence : celui de sa Passion et de sa mort. Croire à la manière de Jésus, c’est croire à partir de notre intimité la plus profonde.

Croire à la manière de Jésus c’est se confier au Père qui nous guide lors des moments de tentation, de souffrance et de Passion. Cette confiance au Père doit être particulièrement présente lors des longs moments de notre prière personnelle où nous reprendrons ces paroles d’abandon et de confiance : Père, entre tes mains je remets mon esprit (Lc. 23, 46).

## 3 – Croire en Jésus-Christ, c’est croire au Dieu de Jésus

Nous connaissons Dieu parce que Jésus nous révèle son identité. Nous ne le connaissons d’ailleurs qu’à partir des œuvres et des paroles de Jésus. Jésus est celui qui nous montre ce qu’est la divinité, comment la divinité doit être comprise. En contemplant Jésus, nous pouvons connaître la véritable image de Dieu.

Jésus nous enseigne que le Père ne désire pas être servi, mais servir. Dans les béatitudes, nous découvrons que Dieu ne désire pas être craint et obéi, mais reconnu dans la douleur et la souffrance. Croire en Jésus-Christ, c’est croire au Dieu des hommes et pour les hommes.

## 4 – Croire en Jésus-Christ, c’est suivre Jésus

Nous savons que suivre Jésus dit bien ce qu’est la vie chrétienne. Suivre Jésus, c’est vivre à la manière de Jésus. L’Esprit nous donne de croire que Jésus est le Christ. Le même Esprit nous fait dire que Jésus est Seigneur (1 Cor. 12, 13). Désormais, il faudra reconnaître le Ressuscité sur le chemin (Lc. 24, 13-35).

## 5 – Croire en Jésus-Christ, c’est porter en nos corps les marques de Jésus

Tout comme Paul, croire en Jésus-Christ implique de porter les marques de Jésus sur son propre corps. Ces marques de Jésus sur notre corps signifient que nous portons le sceau de Jésus. Ce sceau est la garantie que nous lui appartenons totalement. C’est la marque de l’Esprit Saint que nous recevons lors du baptême.

Mais que signifie porter les marques de Jésus-Christ ? Porter les marques de Jésus équivaut à vivre à la manière de Jésus. Ces marques que nous portons apparaîtront lorsque nous lutterons pour la justice, lorsque nous chercherons la fraternité et l’égalité, lorsque nous nous dévouerons pour les petits et les déshérités, lorsque les affamés et ceux qui sont marginalisés occuperont une place centrale dans notre vie.

## 6 – Croire en Jésus-Christ, c’est croire qu’il est vivant, que Jésus est le Vivant

L’affirmation que Jésus vit est fondamentale pour notre foi chrétienne. Il n’est pas possible de croire en Jésus-Christ sans affirmer qu’il est le Vivant, qu’il vit pour toujours. Telle est la raison de notre espérance. Le sens de cette affirmation, c’est que toute inhumanité sera vaincue par la Vie de Jésus.

Grâce à l’évènement de la Résurrection, Jésus-Christ nous pousse à réaliser quelles sont les possibilités de notre humanité et à ne pas regarder seulement nos blessures. Nous ne pouvons pas chercher le Vivant parmi les morts, parmi les débris de notre vie personnelle ou communautaire. Au contraire, nous devons marcher résolument sur ce chemin privilégié, en compagnie de celui qui Vit avec et en nous.

En conclusion, la foi en Jésus-Christ ne se limite pas à la simple confession doctrinale de sa divinité, ni non plus à la connaissance rationnelle et extérieure de sa personne. Croire en Jésus-Christ aujourd’hui est une manière concrète de vivre comme croyant, une manière concrète de suivre Jésus. C’est une façon d’être homme ou femme à la manière de Jésus, en faisant nôtres les exigences de l’Evangile de Jésus-Christ. Telle est notre foi, la foi fondamentale en Jésus-Christ.

## BIBLIOGRAPHIE

AMATO, A., Jesus el Senor, Biblioteca de Autores Cristianos, Madrid, 2002.

## FORTE, B., Gesu di Nazaret, storia di Dio, Dio della storia. Saggio di una cristologia

comme storia, San Paolo Edizioni, 2007.

## STUDER, B., Dios Salvador en los Padres de la Iglesia. Trinidad-Cristologia-

Soteriologia, Salamanca, 1993.

CATÉCHISME DE L’EGLISE CATHOLIQUE.

CHAMPLIN, R. N., Enciclopedia de Biblia, Teologia e Filosofia, vol. 1, Sao Paulo, Editorial Hagnos, 2002.

CONSTITUTION LUMEN GENTIUM SUR L’EGLISE.

COMISION TEOLOGICA INTERNACIONAL, Cuestiones selectas de Cristologia. COLLINS, G. O. :

- La Encarnacion, Editorial Sal Terrae, 2002.

- Christology : A Biblical, Historical and Systematic Study of Jesus. Second Edition, Ebook, 2009.

LOHFINK, G., Jesus of Nazareth : What He wanted, Who he was, Paperback, 2015. BORKMAN, G., Jesus de Nazareth, Ediciones Sigueme, Salamanca, 1975. KESSLER, H., Manual de Cristologia, Barcelona, Editorial Herder, 2003. HURTADO, M., « Créer en Jesucristo hoy », Revista Vida Pastoral, mayo-junio 2012, Ano 53, n° 284.

GRESHMAN, J. L., Jesus 101 : God and Man, First edition, Liguori Publications. BUSTO SAIZ, J. R., Cristologia para empezar, 4a edicion, Editorial Sal Terrae, Santander, 1995.

RAZINGER, J.-BENEDICTO XVI :

- Jesus de Nazaret : La infancia de Jesus, Editorial Encuentro, 2013.

- Jesus de Nazaret I : Del Bautismo en el Jordan a la transfiguracion, Editorial Encuentro, 2011.

- Jesus de Nazaret : Desde la entrada en Jerusalén hasta la Resurreccion, Editorial Encuentro, 2011.

NEUMAN, M., Cristologia : Verdadero Dios, verdadero hombre, Loyola Press, 2005. GONZALEZ de CARDEDAL, O., Cristologia, Biblioteca de Autores Cristianos, Madrid,

RIVERO, A., Jesucristo – El mas hermoso de los hijos de los hombres, Credo Ediciones, 2013.

KASPER, W., Jesus, el Cristo, 4a edicion, Ediciones Sigueme, Salamanca, 1982.

## Notes

78 Lumen Gentium, n° 67.
79 HURTADO, M., « Crer em Jesus Cristo hoje », Revista Vida Pastoral, maio-junho de 2012, Ano 53, n° 284.$bl$);

insert into public.manual_books (id, title, author, category, description, published, sort) values ('b35cc87c-3c9f-5674-b264-1ea900092908', $bl$Pneumatologie — résumé de l’œuvre de John Owen$bl$, $bl$John Owen (résumé)$bl$, 'course', null, true, 1160)
  on conflict (id) do update set title = excluded.title, author = excluded.author, category = excluded.category, description = excluded.description, published = excluded.published, sort = excluded.sort;
delete from public.manual_chapters where book_id = 'b35cc87c-3c9f-5674-b264-1ea900092908';
insert into public.manual_chapters (id, book_id, number, title, content) values ('b35cc87c-3c9f-5674-b264-1ea900092908:1', 'b35cc87c-3c9f-5674-b264-1ea900092908', 1, $bl$Chapitre 1 Résumé : L'œuvre du Saint-Esprit dans l'illumination des esprits des hommes$bl$, $bl$Section Résumé Titre du Chapitre L'Œuvre du Saint-Esprit dans l'Illumination des Esprits des Hommes Aperçu du Sujet Discute du rôle du Saint-Esprit dans l'illumination des esprits, en se concentrant sur la grâce divine à travers Lui, et aborde les croyances concernant les Écritures en tant que parole de Dieu et la compréhension de l'esprit de Dieu dans les Écritures.

Section Résumé Les croyants doivent accepter les Écritures comme révélation divine. La compréhension des Écritures est essentielle, aidée par le Saint-Esprit.

Interrogations sur l'Œuvre du Saint-Esprit Le Saint-Esprit permet de reconnaître les Écritures comme parole de Dieu. La compréhension spirituelle des Écritures nécessite souvent l'aide du Saint-Esprit.

## Chapitre I : L'œuvre du Saint-Esprit dans l'illumination des esprits des hommes

## Aperçu du sujet

Ce chapitre aborde le rôle du Saint-Esprit dans l'illumination des esprits des individus, en soulignant l'importance de la grâce divine qui lui est impartie. Le discours tourne autour de deux principales questions : les raisons de croire que les Écritures sont la parole de Dieu et les moyens par lesquels on comprend correctement l'esprit de Dieu dans les Écritures.

## Définitions et principes

## Illumination définie

: L'illumination se réfère à une connaissance surnaturelle accordée aux individus concernant la volonté et l'esprit de Dieu par des moyens révélés divinement.

## Cause objective de l'illumination

: La révélation surnaturelle est considérée comme la seule source d'illumination, nécessitant une efficacité surnaturelle par l'Esprit de Dieu.

## Contexte historique de la révélation

## Révélations divines directes

: Dieu a initialement fourni des révélations directes à des individus clés (par exemple, Énoch, Noé, Abraham) pour une guidance personnelle et un enseignement communautaire.

## Pouvoir divin

: Ces premières révélations étaient accompagnées d'un pouvoir divin évident, ce qui a convaincu les récipiendaires de leur origine divine, malgré l'existence de fausses inspirations.

## Suffisance pour la guidance

: Les révélations accordées étaient suffisantes pour la connaissance du devoir envers Dieu à travers les âges, guidant le culte et la conduite morale depuis le début des temps.

## Préservation du savoir

: L'Église a historiquement bénéficié à la fois de l'instruction parentale et des révélations additionnelles de Dieu jusqu'à ce que les Écritures soient entièrement compilées.

## Transition vers les Écritures comme seul moyen d'illumination

## Écriture sacrée

: Toutes les révélations divines ont finalement été compilées dans les Écritures pour assurer un accès universel et une guidance pour l'Église.

## Clôture de la révélation

: Les Écritures sont closes avec des avertissements contre toute addition, signifiant leur complétude.

## Portée de l'illumination

: Les Écritures se tiennent désormais comme le seul réservoir des révélations divines, nécessitant la foi en leur origine divine pour l'illumination.

## Conditions pour une illumination efficace

## Foi dans les Écritures

: Il est essentiel que les croyants acceptent les Écritures comme une révélation divine pour bénéficier de ses enseignements.

## Compréhension du texte

: La compréhension des contenus scripturaires est également nécessaire ; l'œuvre du Saint-Esprit est cruciale tant pour établir la foi dans les Écritures que pour aider à la compréhension.

## Enquêtes sur l'œuvre du Saint-Esprit

## Croyance dans les Écritures

: Le Saint-Esprit permet aux croyants de reconnaître les Écritures comme la véritable parole de Dieu, au-delà du simple raisonnement humain ou des suggestions.

## Compréhension des Écritures

: Bien que beaucoup possèdent les Écritures, une compréhension spirituelle de son message nécessite souvent l'aide du Saint-Esprit.

En résumé, ce chapitre établit une fondation théologique concernant la manière dont le Saint-Esprit facilite l'illumination dans les esprits des croyants, soulignant l'importance des Écritures et de l'œuvre divine derrière la compréhension de la volonté de Dieu.

## Exemple

Point clé:Illumination divine à travers le Saint-Esprit

Exemple:Imaginez lire un passage de la Scripture et ressentir soudainement une clarté profonde ; c'est comme si les mots prenaient vie, révélant des aperçus que vous n'aviez jamais remarqués auparavant. Cette expérience illustre le rôle du Saint-Esprit dans l'illumination divine, vous aidant à saisir les intentions de Dieu avec une compréhension plus profonde et une foi inébranlable.

## Pensée critique

Point clé:Le Rôle du Saint-Esprit dans l'Illumination

Interprétation critique:Owen avance que la véritable compréhension des Écritures et de la volonté de Dieu est exclusivement médiée par l'illumination du Saint-Esprit. Cependant, ce point de vue implique une perspective étroite, car il peut négliger les diverses méthodologies par lesquelles les individus peuvent interpréter et comprendre les textes spirituels. De nombreux chercheurs soutiennent que les contextes personnels, historiques et communautaires façonnent également de manière significative la compréhension (voir "Critique Historique de la Bible" par Richard N. Soulen et R. Keneth Soulen). Ainsi, bien que l'affirmation d'Owen souligne un point théologique profond, les lecteurs sont encouragés à envisager des interprétations alternatives qui enrichissent le dialogue autour de la compréhension scripturaire.

## Notes

Définitions et Principes L'illumination est une connaissance surnaturelle provenant de la volonté de Dieu ; la révélation surnaturelle est la seule source nécessitant l'efficacité de l'Esprit. Contexte Historique de la Révélation Dieu a fourni des révélations directes à des individus clés pour les guider. Les révélations comprenaient un pouvoir divin pour confirmer leur origine. Les révélations suffisaient pour la connaissance du devoir de Dieu à travers les âges. L'église a bénéficié d'instructions et de révélations supplémentaires jusqu'à ce que les Écritures soient compilées. Transition vers les Écritures comme Unique Moyen d'Illumination Toutes les révélations ont été compilées dans les Écritures pour un accès universel. Les Écritures sont complètes et ne doivent pas être ajoutées. Les Écritures sont le seul réservoir des révélations divines nécessitant la foi en leur origine pour l'illumination. Conditions pour une Illumination Efficace$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('b35cc87c-3c9f-5674-b264-1ea900092908:2', 'b35cc87c-3c9f-5674-b264-1ea900092908', 2, $bl$Chapitre 2 Résumé : Ce que signifie croire infailliblement que l'Écriture est la Parole de Dieu$bl$, $bl$Section Résumé Vue d'ensemble Le chapitre aborde la croyance infaillible en Écriture en tant que Parole de Dieu, y compris son essence, ses raisons et ses exigences pour une foi divine.

1. Définir la croyance Clarifie que la croyance infaillible implique la compréhension des vérités de l'Écriture et des infaillible raisons de les croire.

## Chapitre II : La Signification de Croire Infailliblement que l'Écriture est la Parole de Dieu

## Vue d'ensemble

Ce chapitre décrit la nature de la croyance infaillible en l'Écriture en tant que Parole de Dieu. Il est divisé en diverses enquêtes concernant l'essence de cette croyance, ses raisons et les exigences de la foi divine.

## 1. Définir la Croyance Infaillible

- Le discours cherche d'abord à clarifier ce que signifie croire que l'Écriture est la Parole de Dieu.

- Cela implique deux composants : l'objet matériel (les vérités révélées dans l'Écriture) et l'objet formel (les raisons de croire à ces vérités).

## 2. Fondements de la Croyance

- Il existe des arguments externes qui soutiennent l'origine divine de l'Écriture, persuadant les individus à l'accepter avec un assentiment sincère.

- Les croyants sont censés tenir l'Écriture dans une foi divine, surnaturelle et infaillible.

## 3. Nature de la Véritable Foi

- La foi infaillible n'est pas une caractéristique inhérente mais est définie par son objet : la révélation divine.

- La véritable foi ne peut pas se fonder uniquement sur des témoignages humains ou des traditions acceptables ; elle doit reposer sur la vérité divine.

## 4. Distinction entre Foi Divine et Foi Humaine

- Une distinction est faite entre différents types de croyance : la foi infaillible, qui repose sur des preuves divines, et la croyance humaine, qui peut reconnaître la vérité mais manque de la même assurance.

- Même si quelqu'un a de vraies croyances, sa foi pourrait rester faillible en fonction de la qualité de ses preuves.

## 5. Autorité et Véracité de Dieu

- Les fondements de la foi reposent sur l'autorité de Dieu et la vérité de Ses révélations telles qu'exprimées dans l'Écriture.

- L'autorité de Dieu doit être la seule base sur laquelle les croyances sont construites, sans interposer d'autres autorités.

## 6. Le Rôle de l'Écriture

- L'Écriture est présentée comme la seule expression formelle et immédiate de la vérité divine, qui doit toucher l'esprit et la conscience.

- Elle encapsule la source ultime de la révélation divine qui appelle à la croyance.

## 7. Preuve de l'Écriture en tant que Révélation Divine

- La croyance en l'Écriture comme la Parole de Dieu est fondée sur l'évidence interne fournie par le Saint-Esprit dans l'Écriture elle-même.

- Cette croyance repose sur l'autorité et la vérité de Dieu attestées dans l'Écriture, établissant ainsi celle-ci comme la parole infaillible de Dieu.

## Conclusion

Le chapitre se termine en soulignant que la croyance en la nature divine de l'Écriture doit découler de l'évidence et de l'autorité inhérentes de l'Écriture, formant ainsi la base d'une foi infaillible qui se distingue de la simple compréhension humaine ou de l'accord.

## Exemple

Point clé:Compréhension de la Foi Infaillible dans les Écritures

Exemple:Lorsque vous lisez les Écritures, imaginez ressentir une assurance inébranlable, reconnaissant ses vérités comme la parole directe de Dieu, sans aucun doute.

## Notes

2. Fondements de la Des arguments externes soutiennent l'origine divine de l'Écriture, amenant les croyants à croyance l'accepter avec un assentiment sincère et une foi surnaturelle.
3. Nature de la vraie foi La foi infaillible dépend de la révélation divine plutôt que du témoignage humain ou des traditions.
4. Distinction entre foi Distingue la foi infaillible, fondée sur des preuves divines, de la croyance humaine, qui peut divine et foi humaine reconnaître la vérité mais manque d'assurance.
5. Autorité et véracité de Le fondement de la foi est l'autorité et la vérité de Dieu, qui devraient être la seule base de la Dieu croyance.
6. Le rôle de l'Écriture L'Écriture est l'expression immédiate de la vérité divine, cruciale pour influencer l'esprit et la conscience des croyants.
7. Preuves de l'Écriture La croyance dans l'Écriture en tant que Parole de Dieu est soutenue par des preuves internes de comme révélation divine l'Esprit Saint et affirmée par l'autorité de Dieu. Conclusion Soulève que la croyance en la nature divine de l'Écriture devrait découler de ses preuves intrinsèques, formant une foi infaillible distincte de la compréhension humaine.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('b35cc87c-3c9f-5674-b264-1ea900092908:3', 'b35cc87c-3c9f-5674-b264-1ea900092908', 3, $bl$Chapitre 3 Résumé : Arguments externes convaincants pour la révélation divine.$bl$, $bl$Section Contenu Titre du Chapitre Différents arguments externes convaincants pour la révélation divine Aperçu Le chapitre aborde les arguments externes suggérant que les Écritures sont divinement inspirées, renforçant la foi contre les objections sans constituer la fondation de la foi elle-même. Arguments soutenant l'origine divine Antiquité des Textes : Des origines plus anciennes confèrent de la crédibilité ; les Écritures précèdent d'autres textes, renforçant leur autorité divine.

Préservation Divine : Les soins de Dieu ont préservé les Écritures malgré les persécutions, montrant leur pureté durable et la providence divine.

Design Divin : Les Écritures offrent des vérités essentielles sur Dieu, guidant la vie morale et répondant aux préoccupations humaines de manière unique.

Témoignage de l'Église : L'Église soutient l'autorité scripturaire mais ne la concède pas, agissant comme un dépôt de vérité divine.

Preuves provenant du Témoignage : L'intégrité des écrivains et des croyants constitue une preuve forte d'inspiration divine sans fabrication des enseignements.

Défis à Les arguments rationnels peuvent créer une certitude morale mais manquent de la foi surnaturelle l'assentiment nécessaire pour une véritable croyance ; la foi naît de la révélation divine par le Saint-Esprit. rationnel Conclusion Les arguments externes peuvent persuader un esprit non biaisé des origines divines des Écritures, mais la véritable foi repose uniquement sur la révélation divine à travers le Saint-Esprit.

## Chapitre III : Divers arguments externes convaincants pour la révélation divine

Ce chapitre aborde plusieurs arguments externes qui suggèrent que les Écritures sont divinement inspirées et fournissent des raisons aux croyants de les considérer comme crédibles. Ces arguments ne constituent pas le fondement de la foi divine, qui repose sur des preuves intérieures, mais ils renforcent la foi face à des objections et des doutes.

## Arguments soutenant l'origine divine des Écritures

## Antiquité des textes

: Les origines anciennes des Écritures confèrent de la crédibilité, car les écrits plus anciens détiennent souvent une vérité. Les Écritures précèdent d'autres textes spirituels, offrant un avantage concurrentiel dans l'établissement de l'autorité divine. Leur achèvement et leur perfection ne sont pas dus à des interventions humaines ultérieures, ce qui souligne leur statut unique.

## Préservation divine

: Le soin constant de Dieu pour les Écritures et leur préservation à travers l'histoire servent de preuve de leur origine divine. Malgré la persécution et les efforts pour les supprimer, les Écritures sont restées intactes et pures — témoignant de la providence divine et de l'incapacité de l'opposition humaine à les éteindre.

## Conception divine

## Chapitre 4 Résumé : La certitude morale, résultant d'arguments externes, est insuffisante.

Section Résumé

1. La Nature de la Foi La révélation divine est essentielle pour une foi authentique ; la croyance doit être ancrée dans l'autorité de Dieu telle qu'elle est reflétée dans les Écritures.

2. Les Limites de la La certitude morale, basée sur le raisonnement humain, est insuffisante pour une vraie foi et Certitude Morale manque de la certitude divine requise pour une croyance authentique.

3. Le Rôle du Une véritable croyance dans les Écritures en tant que parole de Dieu nécessite l'intervention du Saint-Esprit Saint-Esprit, car le discernement naturel est limité.

4. Les Obstacles à la La cécité naturelle, le péché, et les préjugés externes entravent l'acceptation des révélations divines, Croyance qui ne peuvent être surmontées par des arguments seuls.

5. L'Importance du La foi doit s'appuyer sur des preuves externes, mais le travail intérieur du Saint-Esprit confirme la Témoignage Intérieur vérité des Écritures.

6. Critique des Points Ce chapitre critique la dépendance à l'égard des sentiments personnels pour la foi, affirmant que la de Vue Alternatifs véritable croyance doit être fondée sur des vérités divines connues.

7. Conclusion Une foi authentique nécessite le travail du Saint-Esprit en plus des preuves externes, soulignant le besoin d'une illumination spirituelle pour comprendre les Écritures.

## Résumé du Chapitre IV : Certitude morale et foi divine

## 1. La Nature de la Foi

- La révélation divine est l'objet approprie de la foi divine. La foi doit être divine pour croire ce qui est révélé ; autrement, une telle croyance est invalide.

- L'autorité de Dieu est le fondement pour croire aux Écritures, qui sont présentées comme Sa parole.

## 2. Limitations de la Certitude Morale

- La certitude morale découle du raisonnement humain et est insuffisante pour une véritable foi. Elle ne conduit qu'à une opinion ou une persuasion ferme qui manque de la certitude divine requise pour une croyance authentique.

- Le consentement ordinaire basé sur des arguments externes ne nécessite pas l'opération de l'Esprit Saint et n'est donc pas une vraie foi.

## 3. Le Rôle de l'Esprit Saint

- La véritable croyance que les Écritures sont la parole de Dieu nécessite une intervention divine de l'Esprit Saint, menant à une foi surnaturelle.

- Sans cette illumination spirituelle, le discernement des vérités divines reste inaccessible, car l'esprit naturel est limité et souvent résistant.

## 4. Obstructions à la Croyance

- Des facteurs tels que l'aveuglement naturel, le péché et les préjugés externes entravent la capacité d'accepter les révélations divines.

- Les arguments seuls ne peuvent pas surmonter les obstacles internes inhérents à la nature humaine.

## 5. L'Importance du Témoignage Interne

- Bien que la foi doive être basée sur des preuves externes, il existe également un travail interne vital de l'Esprit Saint qui assure aux croyants la vérité des Écritures.

- Ce témoignage interne agit comme une confirmation de la foi plutôt que la source de la croyance, qui doit finalement être ancrée dans l'autorité externe des Écritures.

## 6. Critique des Points de Vue Alternatifs

- Le chapitre critique la notion selon laquelle des sentiments personnels ou internes pourraient servir de base à la foi, indiquant que cela sape l'uniformité et la responsabilité de la croyance entre les individus.

- Le texte affirme que la véritable croyance doit être enracinée dans des vérités externes proposées comme révélées divinement, et non simplement dans des expériences personnelles ou des émotions.

## 7. Conclusion

- Le chapitre souligne que la foi authentique dans les Écritures est soutenue par l'œuvre de l'Esprit Saint, qui complète les preuves externes et confirme l'autorité divine de la parole de Dieu.

- L'analyse se termine par une réaffirmation de la nécessité d'une illumination spirituelle pour parvenir à une compréhension juste et fidèle des Écritures.

## Exemple

Point clé:La Nécessité du Saint-Esprit dans la Foi

Exemple:Imaginez lire un beau passage de l'Écriture ; malgré la compréhension des mots sur la page, sans l'illumination du Saint-Esprit, la véritable essence et la signification divine vous échappent. Cette expérience illustre comment le raisonnement humain seul est insuffisant pour saisir la profondeur de la foi, qui nécessite un éclaircissement spirituel pour une croyance authentique.

## Pensée critique

Point clé:Le rôle du Saint-Esprit dans la vraie foi

Interprétation critique:Ce chapitre souligne la distinction cruciale entre la foi basée sur la révélation divine et le simple raisonnement humain, suggérant que la vraie foi nécessite l'œuvre surnaturelle du Saint-Esprit. Cependant, il peut être utile de considérer que toutes les interprétations de la foi ne nécessitent pas une telle intervention divine, comme le montrent les diverses perspectives théologiques sur la nature de la croyance. Des érudits comme William James dans 'Les variétés de l'expérience religieuse' soutiennent que l'expérience personnelle peut conduire à une foi profonde sans besoin d'une révélation divine spécifique, soulevant des questions sur l'exclusivité de l'argument d'Owen.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('b35cc87c-3c9f-5674-b264-1ea900092908:4', 'b35cc87c-3c9f-5674-b264-1ea900092908', 4, $bl$Chapitre 5 Résumé : La révélation divine elle-même est le seul fondement et la seule raison de la foi.$bl$, $bl$Section Résumé La Révélation Divine comme La foi repose uniquement sur la révélation divine, soulignant le rôle du Saint-Esprit dans la Fondement de la Foi confirmation que les Écritures sont la parole de Dieu.

Comprendre la Foi dans les La foi se caractérise par la confiance dans l'autorité de Dieu telle qu'elle est exprimée dans les Écritures Écritures, justifiée uniquement par l'autorité manifeste de Dieu.

La Nature de la Foi et Ses Dieu n'est pas l'objet formel de la foi ; plutôt, la vérité de Dieu révélée dans les Écritures est le Objets fondement de la foi.

L'Autorité des Écritures Les Écritures s'affirment comme une révélation divine, où la croyance provient de la foi surnaturelle et non de preuves rationnelles, avec le Saint-Esprit affirmant son autorité. Utilisation des Arguments Des arguments externes peuvent soutenir la foi, mais ne sont pas la base pour croire en la pour la Crédibilité divinité des Écritures ; la foi naît généralement sans argumentation extensive. Rôle de l'Église dans la Foi L'église facilite le ministère qui déclare la vérité de Dieu, mais la croyance repose sur l'autorité de Dieu dans les Écritures plutôt que sur des témoignages externes. Témoin de la Nature des La croyance dans les Écritures doit provenir des Écritures elles-mêmes, en adhérant au Écritures commandement de Dieu pour obéir à Sa parole écrite.

Conclusion : La Foi dans La foi est établie seulement dans les Écritures, soutenue par la révélation divine, l'Autorité Divine des indépendamment de l'autorité humaine ou des arguments rationnels. Écritures

## Chapitre V : Le Fondement de la Foi

## La Révélation Divine comme Base de la Foi

La révélation divine est présentée comme le seul fondement et la seule raison de la foi, en particulier en ce qui concerne la croyance selon laquelle les Écritures sont la parole de Dieu. L'enquête se concentre sur la compréhension du rôle du Saint-Esprit dans la fourniture de preuves objectives que les Écritures sont effectivement divines.

## Comprendre la Foi dans les Écritures

La foi dans les Écritures se caractérise par son caractère divin et se résout dans l'autorité et la vérité de Dieu telles que révélées dans Sa parole. Cette affirmation soulève la question de savoir pourquoi les croyants considèrent les Écritures comme la parole de Dieu. La justification de cette croyance repose uniquement sur l'autorité de Dieu se manifestant à travers les Écritures, et non sur des arguments externes ou le témoignage de l'église.

## Nature de la Foi et de ses Objets

Dieu Lui-même n’est pas l’objet formel de la foi ; plutôt, la vérité de Dieu qui révèle Sa volonté à travers les Écritures sert de seule raison pour notre foi. L'acte de foi consiste à attribuer une autorité divine aux Écritures simplement parce qu'elles sont déclarées par Dieu.

## L'Autorité des Écritures

Le chapitre soutient que les Écritures se présentent comme une révélation divine. La croyance en son autorité ne repose pas sur une preuve rationnelle ou scientifique mais est une question de foi divine et surnaturelle. Le Saint-Esprit joue un rôle crucial en témoignant au cœur que les Écritures sont la parole de Dieu.

## Utilisation d'Arguments pour la Crédibilité

Bien qu'il existe des motifs et des arguments externes qui peuvent renforcer la foi, le chapitre souligne que ceux-ci ne sont pas la base pour croire que les Écritures sont divines. La plupart des croyants arrivent à la foi sans argumentation extensive, et la foi est accordée à travers le ministère de l'église, qui sert à déclarer la vérité divine des Écritures.

## Rôle de l'Église dans la Foi

L'église agit comme un pilier de vérité, facilitant le ministère par lequel les individus entendent la parole de Dieu. Bien que les témoignages externes puissent être utiles, ils ne remplacent pas la raison principale de croire, qui repose sur l'autorité et la vérité de Dieu manifestées dans les Écritures.

## Témoignage sur la Nature des Écritures

Le chapitre affirme que la raison formelle de croire aux Écritures doit venir des Écritures elles-mêmes, étant donné que Dieu commande l'obéissance à Sa parole écrite. La vérité divine transmet l'obligation d'accepter les Écritures comme la parole de Dieu sans dépendre de preuves externes.

## Conclusion : La Foi dans l'Autorité Divine des Écritures

En fin de compte, la foi est affirmée comme étant uniquement ancrée dans les Écritures elles-mêmes, qui possèdent intrinsèquement la preuve de la révélation divine. La croyance ne découle pas de l'autorité humaine ou d'arguments rationnels mais est principalement centrée sur la vérité et l'autorité de Dieu exprimées dans Sa parole.

## Exemple

Point clé:La Révélation Divine comme Fondement Unique de la Foi

Exemple:Imaginez-vous assis dans une pièce calme, votre cœur aspirant à la vérité. En lisant les Écritures, vous réalisez que ce que vous découvrez n'est pas simplement un texte, mais une communication de la révélation divine. Vous sentez le poids de l'autorité de Dieu dans chaque mot, transformant votre compréhension et votre croyance. Le Saint-Esprit résonne en vous, confirmant que ces écrits ne sont pas de simples documents historiques, mais bien la parole de Dieu. En ce moment, la raison passe au second plan, car votre foi n'est plus ancrée dans des arguments humains, mais dans la vérité inébranlable révélée à travers les Écritures, allumant une profonde assurance dans l'autorité et l'authenticité du message de Dieu.

## Pensée critique

Point clé:La dépendance à la révélation divine pour la foi soulève des questions sur les interprétations de l'autorité.

Interprétation critique:Alors qu'Owen défend l'autorité divine des Écritures ancrée dans la conviction personnelle via le Saint-Esprit, ce point de vue peut être critiqué pour son éventuelle négligence de la diversité des systèmes de croyance qui existent. De nombreuses traditions soulignent l'importance de la raison et du contexte dans la compréhension de la foi, suggérant que la foi n'est pas uniquement une question d'expérience subjective ou de révélation, mais est également profondément informée par des facteurs culturels, historiques et philosophiques. Des chercheurs tels que Paul Tillich et Søren Kierkegaard ont examiné la foi à travers différentes lentilles, soulignant l'interaction entre la raison et la foi, révélant que l'expérience de la foi peut varier considérablement d'un individu à l'autre et d'une communauté à l'autre. Cette interprétation plus large encourage un dialogue sur les raisons fondamentales de la foi, incitant les lecteurs à considérer que l'interprétation d'Owen peut ne pas englober toute la complexité de la foi telle qu'elle est comprise dans divers contextes.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('b35cc87c-3c9f-5674-b264-1ea900092908:5', 'b35cc87c-3c9f-5674-b264-1ea900092908', 5, $bl$Chapitre 6 Résumé : La nature des révélations divines$bl$, $bl$Section Résumé

Auto-évidence divine Aborde la nature auto-évidente des Écritures en tant que Parole de Dieu et répond à l'objection des et Écritures croyances divergentes parmi les gens due aux facultés mentales variées.

Modes de L'esprit embrasse la vérité de trois manières : consentement à la vérité Lumière naturelle et principes rationnels Considération rationnelle Foi

Manières dont Dieu se La révélation de Dieu se produit à travers : révèle Principes innés Création et Providence Foi et Écritures

Caractéristiques de la La révélation par la lumière naturelle, la création et les Écritures ne doit pas contredire. La révélation divine compréhension de la vérité divine est basée sur des principes innés.

Preuves de l'autorité Comprend : divine Preuve innée Témoignage de la création Autorité scripturaire

## Chapitre VI : La Nature des Révélations Divines

## Auto-évidence Divine et Écritures

Ce chapitre aborde la nature auto-évidente des révélations

divines, en se concentrant spécifiquement sur les Écritures en

tant que Parole de Dieu. L'auteur reconnaît une objection

commune : si les Écritures s'auto-évident comme la Parole de

Dieu, pourquoi toutes les personnes n'y croient-elles pas

instinctivement ? L'auteur explique que la croyance engage

différentes facultés de l'esprit et que l'auto-évidence des

Écritures opère à travers ces facultés.

## Modes d'Acceptation de la Vérité

L'esprit accepte la vérité de trois manières distinctes :

## Lumière Naturelle et Principes Raisonnables

: L'esprit possède des principes innés qui mènent à

l'acceptation automatique de certaines vérités sans

raisonnement conscient.

## Considération Rationnelle

: Cela implique une approche plus consciente et

argumentative de la vérité, où les individus évaluent les

## Notes

Témoignage du Détaille le rôle du Saint-Esprit dans la confirmation de l'autorité des Écritures à travers : Saint-Esprit Impressions internes Puissance en action Soutien à travers la conviction Conclusion Met l'accent sur l'aide du Saint-Esprit pour reconnaître les Écritures comme vérité divine, offrant aux croyants la confiance dans leur foi face aux défis.

## Chapitre 7 Résumé : Inferences de l'ensemble — Quelques objections répondues.

Section Résumé

1. Accord des croyants Agréés par les croyants érudits comme par les ignorants, les Écritures sont reconnues comme la sur les Écritures en tant parole de Dieu, avec une assurance fondée sur des caractéristiques divines accessibles à tous, que parole divine indépendamment de la capacité intellectuelle.

2. Assurance de la foi vs La foi offre une assurance supérieure à celle des conclusions scientifiques, engageant tous les Certitude scientifique aspects du croyant et soutenue par des sacrifices historiques pour la foi, en contraste avec la nature spéculative de la science.

3. Le rôle du Saint-Esprit Le travail du Saint-Esprit est essentiel pour une croyance authentique dans les Écritures ; séparer dans la foi et la croyance cette opération de la croyance affaiblit la vraie foi.

Objection 1 Les préoccupations concernant la suppression des fondements rationnels de la foi sont abordées, en soulignant que la preuve est nécessaire pour la foi, mais ne constitue pas l'autorité divine des Écritures.

Objection 2 Les questions sur la nature des preuves de la parole divine des Écritures sont répondues en distinguant la nécessité de la foi de la simple déduction rationnelle, mettant en évidence une assurance interne unique.

Objection 3 Les réponses précisent que bien que la foi soit aidée par l'Esprit, des preuves suffisantes de l'autorité scripturaire doivent être reconnues par tous les croyants.

Conclusion Le chapitre conclut que la reconnaissance de l'autorité divine des Écritures est intrinsèquement

## Chapitre VII : Inferences et objections traitées

## 1. Consentement des croyants à l'Écriture en tant que parole divine

Cette section envisage comment les croyants, tant les instruits que les non-instruits, affirment avec une grande certitude que les Écritures sont la parole de Dieu. La preuve de cette croyance doit être claire pour tous les croyants, indépendamment de leurs capacités intellectuelles, enracinée dans les caractéristiques divines que l'on trouve dans les Écritures, rendant cela accessible à la foi de chacun, peu importe la compréhension d'arguments complexes.

## 2. Assurance de la foi contre certitude scientifique

Il est avancé que l'affirmation de la foi procure une assurance supérieure aux conclusions scientifiques, en raison de la nature intuitive de la foi et de sa dépendance aux expériences internes fournies par le Saint-Esprit. L'ensemble de l'être, y compris la volonté et les affections, s'engage dans l'assurance de la foi, ce qui contraste avec la nature spéculative de la certitude scientifique. Des exemples historiques de sacrifices faits pour la foi soutiennent cette affirmation d'une plus grande assurance.

## 3. Le rôle du Saint-Esprit dans la foi et la croyance

Cette section souligne la nécessité de l'œuvre du Saint-Esprit pour une croyance authentique dans les Écritures en tant que parole de Dieu. L'opération interne de l'Esprit est cruciale, et tous arguments visant à séparer cela de l'acte de croire cherchent à miner la véritable foi.

## Objections traitées

## Objection 1 :

On s'inquiète que le retrait des fondements rationnels de la foi undermine le christianisme. La réponse affirme que bien que des arguments puissent prouver la doctrine du Christ, ils n'établissent pas l'autorité divine des Écritures ; cette preuve est nécessaire pour une foi solide dans les doctrines.

## Objection 2 :

Des questions se posent sur la nature de la preuve des Écritures en tant que parole de Dieu et si elle devrait être évidente par elle-même comme les vérités mathématiques. La réponse distingue entre l'évidence de propositions rationnelles et la foi nécessaire pour accepter les Écritures, notant que la foi fonctionne distinctement de la simple déduction rationnelle et est marquée par une assurance interne unique.

## Objection 3 :

Certains soutiennent que la foi est exclusive à ceux qui sont touchés par l'Esprit. La réponse met en lumière la distinction entre le pouvoir d'habilitation de l'Esprit et la cause objective de la croyance qui doit être satisfaite par des preuves suffisantes pour que chacun reconnaisse l'autorité des Écritures.

En conclusion, le chapitre rassure que la reconnaissance de l'autorité divine des Écritures possède les preuves intrinsèques requises qui obligent les individus à croire, tant que Dieu fournit cette révélation par le Saint-Esprit, garantissant qu'elle soit compréhensible et applicable aux croyants d'égale compréhension.

## Notes

prouvée et accessible aux croyants par le biais du Saint-Esprit.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('b35cc87c-3c9f-5674-b264-1ea900092908:6', 'b35cc87c-3c9f-5674-b264-1ea900092908', 6, $bl$Chapitre 8 Résumé : Appendice au Livre VI — Partie I.$bl$, $bl$Section Résumé

I. Introduction et enquête Ce chapitre souligne que la foi repose sur la conviction que l'Écriture est la parole de Dieu, sur l'Écriture en tant que affirmant l'existence de Dieu, la dépendance humaine, la nécessité de la révélation surnaturelle, et Parole de Dieu la révélation divine donnée à des individus choisis.

II. Raisons de croire que l'Écriture est la Parole de Dieu Obligation de croire que l'Écriture contient une révélation divine pour vivre selon la volonté de Dieu.

La révélation divine nécessite la connaissance de la volonté de Dieu pour une vie authentique.

La croyance en l'Écriture nécessite des preuves suffisantes de sa nature divine. Des arguments convaincants existent qui affirment les attributs divins de l'Écriture et la relation de l'humanité avec Dieu.

Une foi ferme en l'Écriture est sage et nécessaire pour suivre la volonté de Dieu. La croyance doit découler d'une foi divine, illuminée par le Saint-Esprit. Une véritable foi nécessite l'illumination du Saint-Esprit, excluant toute enquête en dehors de la doctrine chrétienne.

La foi est renforcée par le Saint-Esprit mais repose sur une illumination divine initiale. L'illumination se produit par des arguments externes ou le ministère de l'église. La foi ne peut pas découler uniquement des arguments mais nécessite le témoignage de l'Esprit de Dieu.

Les sceptiques et les chercheurs impartiaux reçoivent des enseignements divins par l'intermédiaire de l'église.

La croyance découle finalement de l'autorité de Dieu manifeste dans l'Écriture.

## Résumé du Chapitre 8 de "Pneumatologie" de John

## Owen

## I. Introduction et Analyse des Écritures en tant que Parole de Dieu

- Le chapitre se termine par un résumé de la foi et de son fondement dans la croyance que les Écritures sont la parole de Dieu.

- Il affirme plusieurs postulats acceptés, y compris l’existence de Dieu, notre dépendance envers Lui, la nécessité d’une révélation surnaturelle, et l’assurance d’une révélation divine donnée à des individus choisis.

## II. Raisons de Croire que les Écritures sont la Parole de Dieu

1. Tout individu confronté aux Écritures est tenu de croire qu'elles contiennent une révélation divine nécessaire pour vivre selon la volonté de Dieu.

2. Ce devoir découle de la nature de la révélation divine et de l’ordre de Dieu, car la connaissance de Sa volonté est essentielle pour une vie véritable et pour jouir de Lui.

3. Une croyance dans les Écritures doit être basée sur des preuves suffisantes et des témoignages solides affirmant sa nature divine.

4. De nombreux arguments convaincants et témoignages existent qui établissent les Écritures comme la parole de Dieu, faisant appel aux attributs inhérents de Dieu et à la relation de l'humanité avec Lui.

5. Une ferme croyance dans les Écritures peut être atteinte par de tels arguments, affirmant qu’il est sage et nécessaire de suivre la volonté révélée de Dieu.

6. Cependant, cette croyance ne doit pas être simplement humaine mais doit venir d'une foi divine et surnaturelle, nécessitant l’illumination du Saint-Esprit.

7. Une véritable foi dans les Écritures ne peut se produire sans l’illumination par le Saint-Esprit ; toute enquête excluant cet aspect est en dehors de la doctrine chrétienne.

8. Bien que le Saint-Esprit renforce la foi contre le doute, ce travail n'est pas la base de la croyance mais nécessite une illumination divine initiale.

9. Ceux qui croient doivent être éclairés, soit en étant persuadés par des arguments externes, soit par le ministère de l'Église.

10. La foi ne peut être atteinte simplement par des arguments ou de l'autorité mais nécessite le témoignage intrinsèque de l'Esprit de Dieu pour valider les Écritures comme divines.

11. Les sceptiques opposés et les enquêteurs sans préjugés rencontrent des enseignements divins par l'intermédiaire de l'Église et des arguments moraux qui l'accompagnent.

12. En fin de compte, une telle croyance découle de l’autorité de Dieu manifestée à travers les Écritures elles-mêmes.

## III. La Nature de la Foi en Relation avec les Écritures

- Le fondement de la foi réside dans l'autorité de Dieu confirmée par un témoignage divin interne au sein des Écritures.

- Ce témoignage divin est démontré par les attributs de Dieu et le pouvoir des Écritures influençant les cœurs et les esprits.

- Bien que des arguments externes puissent suggérer l’autorité divine des Écritures, l'essence de la croyance doit provenir des Écritures elles-mêmes.

## IV. Affirmations de Écrivains Historiques

- En citant des théologiens anciens et contemporains, Owen souligne la nécessité d’une confirmation divine interne pour valider la foi.

- Les affirmations historiques clés incluent :

- Clément d'Alexandrie souligne que la compréhension de la vérité divine passe par les Écritures.

- Basile indique que la foi dépasse le simple raisonnement ; elle découle de l’efficacité de l'Esprit.

- Augustin réfléchit à la nécessité de l'Esprit pour une véritable croyance, reconnaissant que la familiarité avec la vérité divine est inhérente.

## V. Réflexions Conclusives

- La nécessité de la grâce interne du Saint-Esprit est réitérée, soulignant son rôle dans l’obtention d’une véritable foi et compréhension.

- Le chapitre se termine en notant que la reconnaissance de l'inspiration divine des Écritures est essentielle, s'opposant aux objections soulevées contre les croyances protestantes concernant la nécessité de l'œuvre du Saint-Esprit pour une foi authentique.

Globalement, le chapitre souligne que la croyance dans les Écritures en tant que Parole de Dieu est conditionnée par l'illumination divine via le Saint-Esprit, ainsi que par l'autorité intrinsèque des Écritures elles-mêmes, qui se tient indépendante de toute validation externe ou raisonnement humain.

## Exemple

Point clé:La nécessité de l'illumination divine pour une foi véritable

Exemple:Imaginez que vous êtes prêt à entreprendre un voyage pour comprendre les vérités profondes de la vie. Vous prenez un livre qui prétend être un guide du Créateur. Pourtant, à mesure que vous lisez, les mots semblent lointains et complexes, vous laissant avec plus de questions que de réponses. Vous ressentez le poids de votre existence peser sur vous, et un sentiment de désespoir s'installe. Mais alors, dans un moment de réflexion silencieuse et de prière, vous demandez de l'aide, espérant une illumination. Soudain, les mots commencent à éclairer votre esprit et votre cœur, résonnant avec une vérité qui change votre perspective—c'est ce dont parle John Owen ; la foi en l'Écriture ne s'acquiert pas seulement par l'étude ou le raisonnement logique, mais par la lumière transformative du Saint-Esprit. C'est un éveil qui vous amène à vivre l'Écriture comme plus qu'un texte, mais comme une connexion vibrante à la sagesse divine, guidant vos pas dans la foi.

## Notes

III. La nature de la foi en Le fondement de la foi repose sur l'autorité de Dieu et le témoignage divin intérieur démontré à relation avec l'Écriture travers les attributs et le pouvoir transformateur de l'Écriture. IV. Affirmations des écrivains historiques Clemens Alexandrinus souligne la compréhension de la vérité divine à travers l'Écriture. Basilic déclare que la foi vient de l'efficacité de l'Esprit, transcendant la simple raison. Augustin reconnaît la nécessité de l'Esprit pour une véritable croyance et la familiarité inhérente avec la vérité divine. V. Réflexions finales Souligne la nécessité de la grâce interne du Saint-Esprit pour une foi et une compréhension véritables, affirmant l'inspiration divine de l'Écriture face aux objections aux croyances protestantes.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('b35cc87c-3c9f-5674-b264-1ea900092908:7', 'b35cc87c-3c9f-5674-b264-1ea900092908', 7, $bl$Chapitre 9 Résumé : Usurpation par Rome de l'interprétation des Écritures$bl$, $bl$Section Résumé Aperçu de Ce chapitre critique la revendication de l'Église romaine sur l'interprétation des Écritures, soulignant la l'Usurpation nécessité pour les individus de comprendre la Bible indépendamment de l'autorité de l'Église. Romaine Importance des Il met en avant que les Écritures sont fondamentales pour la foi chrétienne et que les croyants doivent Écritures protéger leur accès direct à ses vérités contre la monopolisation romaine.

Droit des Les croyants ont le droit de comprendre les Écritures, avec la guidance du Saint-Esprit étant cruciale pour Croyants la compréhension et la croissance spirituelle.

Le Rôle du Le Saint-Esprit fournit la sagesse nécessaire à une véritable compréhension des Écritures, contrecarrant Saint-Esprit l'idée que la raison ou les interprétations de l'Église soient suffisantes.

Compréhension et Interprétation Cause Efficiente: Le Saint-Esprit est essentiel à la compréhension des Écritures. Moyens de Compréhension: La prière et les aides externes sont nécessaires pour l'interprétation. Assurance de Compréhension: L'assurance provient de l'œuvre intérieure du Saint-Esprit, et non de l'autorité externe.

Objectifs du L'objectif est de donner aux croyants la certitude dans la compréhension des Écritures par le Saint-Esprit, Discours favorisant une dépendance envers Lui plutôt qu'envers la faillibilité de l'Église ou l'émotionnel. Conclusion Le chapitre souligne l'auto-instruction par le Saint-Esprit pour que les croyants comprennent avec confiance la volonté de Dieu dans les Écritures, libre de l'autorité de l'Église romaine.

## Résumé du Chapitre 9 : Usurpation par Rome de l'interprétation des Écritures

## Aperçu de l'Usurpation Romane

Ce chapitre aborde la revendication de l'Église romaine sur l'interprétation des Écritures, affirmant que la compréhension de l'esprit de Dieu tel qu'il est révélé dans la Bible est cruciale pour tous les croyants. Il souligne la nécessité pour les individus de reprendre leurs droits de comprendre les Écritures sans être dépendants de l'autorité de l'Église, qui a historiquement obstrué les voies de la compréhension.

## Importance des Écritures

La croyance en les Écritures comme la parole de Dieu est fondamental pour la foi chrétienne, servant de source de nourriture spirituelle. Puisque Rome a cherché à monopoliser cette compréhension en affirmant que les Écritures ne peuvent être interprétées que par leur autorité, le chapitre insiste sur la nécessité pour les croyants de protéger leur accès à cette vérité.

## Droit des Croyants

Le chapitre articule les droits de tous les croyants à comprendre les Écritures. Il soutient qu'ils peuvent atteindre une pleine assurance de leur compréhension de la volonté de Dieu grâce à la guidance du Saint-Esprit, qui est essentielle pour la croissance spirituelle et pour satisfaire les exigences

## Chapitre 10 Résumé : L'assertion générale confirmée par des témoignages des Écritures

Section Résumé Résumé du Chapitre Le chapitre aborde la nécessité d'une illumination divine pour comprendre les Écritures, soulignant l'importance de demander à Dieu de nous éclairer.

L'Assertion Générale Met en avant la nécessité d'une assistance divine pour comprendre les Écritures, basée sur la prière du Psaume 119:18 demandant à Dieu d'ouvrir les yeux sur sa loi. Comprendre 'La Loi' Définition de 'Loi': Représente les instructions de Dieu dans les Écritures, y compris l'Ancien Testament.

'Choses Merveilleuses' dans la Loi: Se réfère aux mystères divins contenus dans les Écritures, révélant la sagesse de Dieu et des vérités sur Christ.

Le Rôle de l'Aide Divine Limitations Humaines Inhérentes: La compréhension humaine sans le Saint-Esprit est insuffisante pour saisir les vérités divines.

La Nécessité de la Diligence dans la Prière: Rechercher l'aide de Dieu pour la compréhension est un devoir et un privilège pour les fidèles.

## Résumé du Chapitre : La Nécessité de l'Illumination Divine pour Comprendre l'Écriture

## L'Assertion Générale

Ce chapitre affirme la nécessité de l'assistance divine pour comprendre les Écritures, notamment comme le souligne le Psaume 119:18, où le psalmiste prie Dieu d'ouvrir ses yeux pour contempler les merveilles de Sa loi. Cette prière reflète la compréhension que le véritable discernement vient de Dieu et n'est pas intrinsèquement possédé par les humains.

## Comprendre 'La Loi'

## Définition de 'Loi'

: Le terme "loi" se réfère à l'ensemble des instructions de Dieu, encapsulées dans les Écritures, qui incluent les textes de l'Ancien Testament et fournissent un cadre pour la foi et l'obéissance.

## 'Choses Merveilleuses' dans la Loi

: Ces "choses merveilleuses" sont des mystères divins qui dépassent le raisonnement et la compréhension humains, destinés à signifier la sagesse et la puissance de Dieu dans l'Écriture. Elles sont non seulement le reflet de la loi mais contiennent également de profondes vérités sur le Christ.

## Le Rôle de l'Aide Divine

## Limitations Inhérentes de l'Homme

: Le texte souligne que la perspicacité humaine est insuffisante pour comprendre les vérités divines sans l'aide du Saint-Esprit, établissant des parallèles avec l'aveuglement des Israélites sous Moïse.

## La Nécessité de Prendre la Prise de Conscience dans la Prière

: Les prières fréquentes du psalmiste mettent en avant le devoir et le privilège de chercher l'aide de Dieu pour comprendre les vérités spirituelles, soulignant que cela se reflète dans la vie des fidèles.

## Affirmation du Nouveau Testament

## Exemples du Nouveau Testament

: L'auteur cite des passages de 2 Corinthiens et d'Éphésiens, illustrant que le travail du Saint-Esprit est essentiel pour l'illumination dans la compréhension des profondes vérités des Écritures.

## La Nécessité Persistante de l'Illumination

: Même après la révélation du Christ, il reste nécessaire que chaque croyant ait sa compréhension ouverte, car c'est par l'intervention divine qu'il peut saisir la signification de l'évangile.

## La Nature de la Révélation Divine

## Révélation Interne vs. Externe

: Le chapitre affirme que les croyants n'attendent pas de nouvelles révélations mais cherchent plutôt la clarté sur les vérités déjà révélées à travers le Saint-Esprit. Cette illumination est un travail spirituel qui aide les croyants à comprendre efficacement la parole de Dieu.

## Le Spirit de Sagesse

: Le Saint-Esprit, qualifié de "Spirit de sagesse", est présenté comme nécessaire pour discerner et comprendre les mystères de l'évangile, luttant contre la fierté naturelle de la sagesse humaine qui rejette souvent les vérités spirituelles.

## Conclusion : La Nécessité de la Prière pour Comprendre

L'auteur conclut qu'il est crucial pour les croyants de reconnaître leur besoin de lumière divine. La prière pour l'illumination signifie à la fois humilité et dépendance à la grâce de Dieu, établissant la croyance que comprendre les Écritures n'est pas seulement le produit de l'effort humain mais un don de Dieu.

## Exemple

Point clé:La Nécessité de l'Illumination Divine pour Comprendre les Écritures

Exemple:Imaginez que vous êtes assis à un bureau, la Bible ouverte, en train de lutter pour saisir un passage qui ressemble à une énigme. Vous relisez les mots encore et encore, mais ils restent insaisissables, juste hors de portée. Réalisant le défi qui s'offre à vous, vous faites une pause et priez, cherchant l'aide de Dieu pour ouvrir vos yeux. À ce moment-là, vous reconnaissez vos limitations et demandez une illumination divine. Le Saint-Esprit agit dans votre cœur, apportant soudainement clarté et compréhension plus profonde, révélant des vérités qui semblaient autrefois cachées. Cette expérience reflète la nécessité essentielle de se fier à l'assistance de Dieu pour réellement discerner et apprécier la profondeur des Écritures, renforçant ainsi l'affirmation de John Owen selon laquelle notre compréhension de la sagesse divine est un don qui exige humilité et prière.

## Notes

Affirmation du Nouveau Testament Exemples du Nouveau Testament: Cites 2 Corinthiens et Éphésiens, soulignant le rôle essentiel du Saint-Esprit dans la compréhension des Écritures. La Nécessité Continue d'Illumination: Une intervention divine continue est nécessaire pour que les croyants saisissent la signification de l'évangile. La Nature de la Révélation Divine Révélation Interne vs. Externe: Les croyants recherchent la clarté sur les vérités révélées plutôt que de nouvelles révélations, facilitées par le Saint-Esprit. L'Esprit de Sagesse: Le Saint-Esprit est essentiel pour comprendre les mystères de l'évangile et surmonter l'orgueil humain en matière de sagesse. Conclusion : La Nécessité de Comprendre les Écritures est un don divin qui nécessite humilité et dépendance de la grâce la Prière pour Comprendre de Dieu, comme le souligne la nécessité de la prière.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('b35cc87c-3c9f-5674-b264-1ea900092908:8', 'b35cc87c-3c9f-5674-b264-1ea900092908', 8, $bl$Chapitre 11 Résumé : D'autres témoignages plaidant en confirmation de la même vérité.$bl$, $bl$Points Clés Résumé Promesse de Guidance Divine Le Saint-Esprit guide les croyants vers des vérités essentielles liées à l'évangile et au salut (Jean 16:13).

Nature de la Vérité et Assurance Les croyants sont éclairés selon leurs conditions spirituelles spécifiques ; le Saint-Esprit fournit la compréhension nécessaire pour la foi et l'obéissance (Éphésiens 4:7). Mécanisme de l'Enseignement du Le Saint-Esprit enseigne de manière intérieure, aidant les croyants à saisir l'esprit de Dieu Saint-Esprit à travers les Écritures au-delà des instructions humaines.

La Connaissance Intérieure Les croyants reçoivent une "onction" du Saint-Esprit pour connaître la vérité (1 Jean 2:20, 27), bénéficiant de l'enseignement ministériel pour une compréhension plus profonde. Le Rôle de l'Évidence et de L'assurance dans la compréhension de la vérité est renforcée par la communication l'Assurance intérieure du Saint-Esprit et des expériences transformantes. Distinction Entre la Véritable La véritable compréhension implique la reconnaissance et l'application de la vérité de Connaissance et l'Acuité Dieu, menant à une foi transformative (Colossiens 2:2).

Intellectuelle Avertissement Contre la La dépendance à l'autorité humaine peut mener à des erreurs spirituelles ; la véritable Dépendance à l'Autorité Humaine assurance vient du Saint-Esprit et des Écritures.

Appel à la Prière Assidue pour la La prière fervente pour l'illumination du Saint-Esprit est essentielle pour recevoir la Compréhension révélation divine et la compréhension.

## Résumé du Chapitre 11 : Guidance infaillible vers la vérité par le Saint-Esprit

## Points Clés

## Promesse de Guidance Divine

Le Saint-Esprit est promis comme le « Esprit de vérité », guidant les croyants vers toutes les vérités essentielles liées à l'évangile et au salut de l'église (Jean 16:13). Cette guidance concerne spécifiquement les vérités divines et surnaturelles, plutôt que les connaissances naturelles ou civiles.

## Nature de la Vérité et Assurance

Tous les croyants ne reçoivent pas un éclairage égal ; les individus sont conduits vers une connaissance appropriée à leurs conditions spirituelles et responsabilités spécifiques. Le Saint-Esprit fournit la compréhension essentielle nécessaire à la foi et à l'obéissance, soulignant l'importance de l'enseignement divin (Éphésiens 4:7).

## Mécanisme de l'Enseignement du Saint-Esprit

L'enseignement du Saint-Esprit est interne plutôt qu'externe ; il inclut la capacité d’amener les croyants à saisir l'esprit de Dieu à travers les Écritures, sans se fier uniquement à l'instruction humaine. Cet enseignement interne est une promesse étendue au-delà des apôtres à tous les croyants.

## L'Onction Interne

Les croyants possèdent une « onction » ou une onction du Saint-Esprit, qui leur confère la connaissance de la vérité (1 Jean 2:20, 27). Bien que les croyants reçoivent les vérités nécessaires pour le salut et la persévérance dans la foi, ils bénéficient toujours de l'enseignement ministériel pour une compréhension plus profonde.

## Le Rôle de la Preuve et de l'Assurance

Les croyants peuvent avoir l’assurance dans leur compréhension de la vérité telle qu’elle est enseignée par le Saint-Esprit, qui communique avec eux intérieurement. Cette assurance est renforcée par les expériences et les effets transformateurs des vérités divines dans leur vie.

## Distinction Entre la Véritable Connaissance et l'Acuité Intellectuelle

Une simple compréhension intellectuelle des Écritures ne s'égale pas à connaître la volonté de Dieu. La véritable compréhension implique la reconnaissance et l'application de la vérité de Dieu et conduit à une foi et une obéissance transformantes (Colossiens 2:2).

## Avertissement Contre la Dépendance à l'Autorité Humaine

Les enseignements de substitution ou la dépendance à l'autorité des institutions humaines peuvent mener à des erreurs spirituelles. La véritable compréhension et assurance proviennent de la dépendance au Saint-Esprit et aux Écritures, et non pas uniquement de l'interprétation humaine ou des croyances traditionnelles.

## Appel à la Prière Sincère pour Compréhension

S'engager dans une prière fervente pour l’illumination du Saint-Esprit est crucial pour les croyants. Cela cultive un environnement propice à la réception de la révélation divine et de la compréhension, renforçant la relation du croyant avec Dieu.

En résumé, le chapitre souligne le rôle indispensable du Saint-Esprit dans la conduite des croyants vers la vérité et la compréhension, affirmant que la véritable connaissance de Dieu ne peut être saisie sans Son assistance divine. Les croyants sont encouragés à se fier à la compréhension guidée par l'Esprit des Écritures tout en cherchant activement des perspectives plus profondes par la prière.

## Pensée critique

Point clé:La guidance divine au-delà de l'interprétation humaine

Interprétation critique:Bien que John Owen affirme le rôle indispensable du Saint-Esprit dans l'enseignement de la vérité et l'offre de l'assurance aux croyants, il est crucial de considérer les limites potentielles de ce point de vue. L'accent mis sur la révélation personnelle, par opposition à la tradition théologique, peut susciter du scepticisme. La confiance dans des expériences subjectives peut-elle réellement garantir l'absence d'erreur dans la compréhension spirituelle ? Les critiques, comme celles que l'on trouve dans les discussions de Karl Barth sur la révélation et les Écritures, peuvent faire valoir que si l'illumination personnelle est précieuse, elle doit compléter et non remplacer les interprétations communautaires et historiques. Ainsi, les lecteurs doivent reconnaître que la revendication d'une guidance infaillible par le Saint-Esprit, bien que convaincante, est sujette à débat et nécessite une exploration équilibrée des compréhensions personnelles et collectives de la foi.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('b35cc87c-3c9f-5674-b264-1ea900092908:9', 'b35cc87c-3c9f-5674-b264-1ea900092908', 9, $bl$Chapitre 12 Résumé : L'œuvre du Saint-Esprit dans l'illumination de notre esprit$bl$, $bl$## Résumé du Chapitre : L'œuvre du Saint-Esprit dans l'illumination de nos esprits

## Introduction

Ce chapitre aborde l'œuvre essentielle du Saint-Esprit dans l'illumination de notre compréhension des Écritures, en soulignant la nécessité d'une assistance divine pour une bonne compréhension.

## La Nature de l'Œuvre du Saint-Esprit

Le texte s'oppose à l'objection selon laquelle l'œuvre du Saint-Esprit diminuerait l'importance de la raison et de l'étude diligente dans l'interprétation des Écritures. Il affirme que la reconnaissance du rôle de l'Esprit renforce la nécessité d'utiliser des moyens comme l'étude et la raison plutôt que de les diminuer.

## Afirmations Scripturaires

Le chapitre fait référence à plusieurs Écritures (par exemple, Psaumes 119:18, Éphésiens 1:18, Luc 24:45) pour illustrer la nature de l'œuvre illuminatrice du Saint-Esprit, qui comprend :

## Ouverture de nos Yeux

: Cette métaphore signifie l'éclairage de notre compréhension à travers l'Esprit, nous permettant de percevoir des vérités spirituelles.

## Transition de l'Obscurité à la Lumière

: Cette transformation symbolise l'illumination intérieure nécessaire pour saisir l'évangile.

## Accorder la Compréhension

: Le Saint-Esprit accorde la capacité de comprendre les vérités divines essentielles pour connaître Dieu et Ses desseins.

## Gestion des Objections

## Chapitre 13 Résumé : Causes de l'ignorance de l'esprit de Dieu

## Chapitre V : Les causes de l'ignorance concernant l'esprit de Dieu

## Introduction

Ce chapitre traite des causes de l'ignorance et des malentendus concernant l'esprit de Dieu tel qu'il est révélé dans l'Écriture, en soulignant l'aide fournie par le Saint-Esprit pour surmonter ces erreurs. L'hypothèse fondamentale est que Dieu a clairement révélé Sa volonté dans les Écritures pour notre adoration, notre foi et notre obéissance.

## Comprendre le problème de l'ignorance

- L'ignorance généralisée et les erreurs concernant l'esprit de Dieu conduisent à des divisions, à un culte erroné et même à l'indifférence envers la religion.

- De nombreuses personnes recherchent des conseils auprès de l'Église, en affirmant que les Écritures sont difficiles et obscures, ce qui déplace la responsabilité de la mauvaise interprétation humaine vers la révélation divine.

## Causes profondes de l'ignorance

## Vanité naturelle et obscurité

: La dépravation naturelle des esprits humains empêche la compréhension de la vérité divine. L'illumination ne se réalise que par le Saint-Esprit.

- L'obscurité empêche les individus de percevoir la beauté et la vérité spirituelles, conduisant à une tendance vers des intérêts vains et charnels.

## Affectations corrompues

: Certaines affectations corrompues entravent la compréhension :

## Orgueil

: La confiance en soi aveugle les individus à la nécessité de guidance divine, conduisant à des erreurs.

## Désir d'honneur

: La recherche d'approbation des autres peut entraver l'acceptation de la vérité spirituelle.

## Adhésion à la tradition

: Un attachement fort aux erreurs traditionnelles diminue la capacité à saisir la vérité biblique.

## Paresse spirituelle

: Le fait de négliger la recherche assidue de la vérité entraîne l'ignorance.

## Amour du péché

: Une préférence pour le péché crée une hostilité envers la vérité de l'Évangile.

## Influence de Satan

: Les tentations et tromperies extérieures distordent la compréhension.

## Responsabilité humaine et aide divine

- Ce chapitre souligne que malgré l'obscurité profonde, la responsabilité incombe aux individus de chercher l'illumination.

- Le Saint-Esprit est essentiel pour :

1. Fournir la lumière spirituelle.

2. Purger les affectations corrompues et établir des dispositions réceptives.

3. Cultiver l'humilité, la douceur et la disposition à accepter les enseignements de Dieu.

## Conclusion

L'élimination de l'ignorance concernant l'esprit de Dieu dans l'Écriture nécessite la reconnaissance de la dépravation personnelle et une confiance dans le Saint-Esprit pour l'illumination. La véritable compréhension est un don divin nécessitant humilité et un esprit enseignant. Ce n'est que par la grâce du Saint-Esprit qu'on peut saisir la véritable essence de la révélation divine, conduisant à la croissance spirituelle et à la compréhension.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('b35cc87c-3c9f-5674-b264-1ea900092908:10', 'b35cc87c-3c9f-5674-b264-1ea900092908', 10, $bl$Chapitre 14 Résumé : Les Écritures comme moyen d'illumination sacrée$bl$, $bl$## Résumé du Chapitre 14 : Les Écritures comme moyen d'illumination sacrée

## Le Rôle du Saint-Esprit dans les Écritures

- Le Saint-Esprit a orchestré la composition et l'agencement des Écritures pour éclairer les esprits avec des révélations divines.

- Les Écritures servent de moyen parfait pour comprendre la volonté de Dieu et la connaissance nécessaire pour vivre une vie en accord avec Lui.

## Organisation des Doctrines

## Absence d'Ordre Systématique

: Les Écritures ne présentent pas les doctrines de manière systématique ; au contraire, les vérités sont interconnectées et peuvent être organisées en enseignements systématiques par les croyants.

## Objection de L'obscurité

: Les critiques soutiennent que l'absence d'un système cohérent rend les Écritures difficiles, mais cette critique échoue car la sagesse de Dieu nécessite une révélation qui favorise une foi authentique plutôt qu'une simple connaissance systématique.

## Applicabilité Universelle des Écritures

- L'Esprit a tenu compte des différents états et conditions de l'Église, rendant les Écritures applicables à travers les générations.

- Le dessein de Dieu implique une révélation progressive de la vérité plutôt qu'une connaissance immédiate et exhaustive, ce qui sert à cultiver la foi et l'obéissance.

## Objectifs des Écritures

## Foi Réelle et Obéissance

: Plutôt que de développer une compétence en disputation doctrinale, les Écritures visent à produire la sainteté et une relation juste avec Dieu.

## Orientation Holistique

: Chaque partie des Écritures contribue à la force spirituelle, au réconfort et à l'orientation des croyants face aux diverses circonstances de la vie.

## Sagesse Divine dans la Révélation

## Illumination Spirituelle Nécessaire

: Une compréhension claire des Écritures nécessite l'assistance du Saint-Esprit ; sans illumination divine, le texte reste obscur.

## Clarté et Profondeur des Écritures

: Bien que les Écritures soient claires pour le croyant, elles contiennent des vérités profondes qui échappent à la compréhension humaine, s'alignant sur l'infinie sagesse de Dieu.

## Faire Face aux Difficultés d'Interprétation

- Certains passages sont inhérament difficiles ou obscurs en raison de leur nature ou de la manière dont ils sont exprimés.

- Le Saint-Esprit veille à ce que les vérités essentielles pour la foi soient clairement présentées ailleurs dans les Écritures, même si certains passages nécessitent un effort diligent pour être compris.

## But de l'Obscurité dans les Écritures

- Les expressions obscures servent à la fois à susciter l'humilité chez les croyants et à fournir à l'Église un moyen d'exercer sa foi et sa diligence dans la recherche des vérités de Dieu.

- Les passages difficiles peuvent renforcer la détermination et encourager une enquête plus approfondie dans les Écritures.

## Orientation pour l'Interprétation

## Analogie de la Foi

: S'en tenir aux vérités globales des Écritures aide les croyants à interpréter les passages obscurs sans s'égarer dans l'erreur.

## Éviter les Spéculations Dangereuses

: L'accent doit rester sur la compréhension des Écritures selon ce qui est clairement exprimé, plutôt que de poursuivre des interprétations spéculatives.

## Conclusion

- L'œuvre du Saint-Esprit est cruciale tant pour éclairer les esprits des croyants que pour préparer les Écritures à la compréhension. S'engager avec les Écritures à travers la prière et la dépendance au Saint-Esprit conduit à une compréhension plus riche et plus claire de la volonté et des vérités de Dieu nécessaires pour la foi et l'obéissance.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('b35cc87c-3c9f-5674-b264-1ea900092908:11', 'b35cc87c-3c9f-5674-b264-1ea900092908', 11, $bl$Chapitre 15 Résumé : La juste compréhension de l'esprit de Dieu dans les Écritures$bl$, $bl$## Résumé du Chapitre 15 : Comprendre l'Esprit de Dieu dans les Écritures

## I. Introduction aux Moyens de Compréhension des Écritures

- Comprendre l'esprit de Dieu dans les Écritures nécessite une approche diligente et des moyens spécifiques.

- Deux types de moyens sont identifiés : les moyens généraux et nécessaires, et ceux qui améliorent cette compréhension.

## II. Moyens Généraux de Compréhension des Écritures

## A. Lecture Diligente

- Une lecture régulière et réfléchie des Écritures est essentielle.

- Le 119ème Psaume souligne ce devoir et ses bienfaits.

- Exemple : L'eunuque lisant Ésaïe illustre la nécessité de la contemplation.

- Les avantages clés incluent la familiarité avec les Écritures, une connaissance plus profonde des passages, un engagement spirituel, et une préparation contre les interprétations erronées.

## III. Exigences pour une Interprétation Sereuse

- L'étude doit se concentrer sur l'ensemble des Écritures ainsi que sur des passages spécifiques.

- Plusieurs facteurs à considérer :

1. Conserver l'analogie de la foi.

2. Examiner la portée du passage.

3. Observer le contexte de manière approfondie.

## IV. Amélioration de la Compréhension : Catégories de Moyens

## Chapitre 16 Résumé : Moyens disciplinaires pour l'interprétation des Écritures

## Chapitre 16 : Moyens disciplinaires pour l'interprétation des Écritures

## Introduction aux Moyens Disciplinaires

Ce chapitre aborde une deuxième catégorie de moyens interprétatifs pour comprendre les Écritures, que Owen qualifie de "disciplinaires." Ces moyens englobent l'utilisation efficace des arts et sciences courants dans l'étude des Écritures.

## Nature et Importance des Moyens Disciplinaires

- Ces moyens n'ont pas de bonté morale inhérente ; leur valeur découle de l'intention et de la manière de leur application.

- Une utilisation appropriée conduit à des bénédictions divines, tandis qu'un usage abusif peut mener à la folie et à la mauvaise interprétation.

## Importance des Compétences Linguistiques

- La maîtrise des langues originales (hébreu et grec) des Écritures est soulignée comme essentielle pour l'interprétation.

- La signification de la langue réside dans son inspiration divine, qui est vitale pour préserver la pureté et l'intégrité des Écritures.

- Les contextes historiques, tels que la communication de la parole de Dieu dans une langue compréhensible pour le public cible, sont explorés.

## Contexte Historique des Écritures

- L'Ancien Testament a été donné à la nation hébraïque, tandis que le Nouveau Testament a été écrit en grec, reflétant la diffusion et la compréhension de la parole de Dieu.

- Le chapitre met en lumière l'intersection des développements culturels et linguistiques, comme l'influence des Grecs et des Romains, qui ont facilité la propagation de l'Évangile.

## Avantages de la Connaissance des Langues Originales

- La connaissance des langues originales augmente la compréhension des significations uniques dans les textes sacrés.

- Elle est essentielle pour discerner les vérités divines souvent obscurcies ou perdues dans les traductions.

## Rôle de l'Histoire et de la Géographie

- La compréhension des événements historiques et du contexte géographique aide à saisir la chronologie et la signification des récits bibliques.

- Le chapitre souligne l'importance de voir comment les événements passés se rapportent aux promesses et aux prophéties contenues dans les Écritures.

## Méthodologies de Raisonnement

- Owen discute de l'importance des compétences en raisonnement pour analyser et interpréter la logique et l'intention derrière les textes bibliques.

- Il met en garde contre des méthodes de raisonnement trop rigides qui peuvent ne pas tenir compte de la sagesse spirituelle et du raisonnement divin présents dans les Écritures.

## Mises en Garde Contre les Mauvaises Utilisations

- Owen avertit que la connaissance et les compétences peuvent conduire à l'orgueil et à une mauvaise utilisation si elles ne sont pas accompagnées d'humilité et de révérence.

- Il critique ceux qui manipulent la langue ou les Écritures pour un gain personnel, ce qui peut aboutir à des erreurs théologiques et à des idées fausses.

## Conclusion sur les Pratiques d'Interprétation

- Une approche équilibrée de l'interprétation des Écritures implique des compétences linguistiques, un contexte historique, et un raisonnement méthodologique combiné à une dépendance sur le Saint-Esprit pour une vraie compréhension.

- L'interprétation des Écritures ne repose pas uniquement sur le raisonnement humain, mais nécessite une assistance divine pour saisir sa profondeur et son sens correctement.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('b35cc87c-3c9f-5674-b264-1ea900092908:12', 'b35cc87c-3c9f-5674-b264-1ea900092908', 12, $bl$Chapitre 17 Résumé : Aides Ecclésiastiques à l'Interprétation des Écritures.$bl$, $bl$## Aides Ecclésiastiques à l'Interprétation des Écritures

## Introduction aux Aides Ecclésiastiques

Le chapitre 17 aborde les moyens ecclésiastiques disponibles pour interpréter les Écritures, classés en trois grandes catégories : 1) la tradition catholique, 2) le consentement des Pères de l'Église, et 3) les contributions d'individus érudits à travers l'histoire.

## 1. Tradition Catholique

Le chapitre s'oppose à l'idée que les Écritures doivent être interprétées uniquement selon la tradition catholique. Tout en reconnaissant la valeur de la tradition, il affirme qu'aucune preuve ne peut garantir des interprétations basées sur celles-ci, notamment sur des questions allant au-delà de ce qui est intrinsèquement compris par la nature. Les Écritures, en tant que parole de Dieu, doivent être interprétées directement plutôt qu'à travers des traditions humaines qui pourraient en déformer le sens.

## 2. Consentement des Pères

Le texte critique la dépendance au consentement unanime des premiers Pères de l'Église pour interpréter les Écritures. Les désaccords des Pères sur les interprétations les empêchent de servir de guide autoritaire fiable. Bien que leurs réflexions soient respectées, le texte souligne la nécessité pour chacun d'exercer son propre jugement plutôt que d'accepter aveuglément les opinions des Pères.

## 3. Contributions des Indiens Érudits

Le chapitre célèbre les contributions écrites de divers théologiens à travers l'histoire, mettant en lumière les œuvres significatives de figures telles qu'Origène, Chrysostome, Jérôme, et des réformateurs comme Calvin. Leurs réalisations sont considérées comme des aides critiques à la compréhension des Écritures. S'engager avec leur travail, ainsi qu'avec des interprétations contemporaines, permet une compréhension plus riche du texte biblique.

## Répondre aux Objections concernant les Aides Ecclésiastiques

Le texte présente deux objections principales :

1) Certains soutiennent que sans la guidance du Saint-Esprit, comprendre les Écritures est impossible.

2) Il y a une inquiétude que les croyants puissent encore se tromper malgré l'influence de l'Esprit.

Les réponses soulignent que :

- Certains éléments des Écritures peuvent être compris par la raison et le contexte sans intervention divine.

- Les croyants peuvent atteindre la connaissance des vérités bibliques essentielles nécessaires à l'obéissance sans avoir besoin d'une compréhension exhaustive de chaque passage des Écritures, en reconnaissant que les imperfections humaines peuvent conduire à des erreurs mais n'annulent pas la guidance et la clarté générales fournies par le Saint-Esprit.

## Conclusion

Le message global insiste sur l'importance d'utiliser les aides ecclésiastiques—tradition, contributions des Pères de l'Église, et aperçus d'individus érudits—pour enrichir la compréhension des Écritures tout en encourageant le jugement personnel et le discernement dans l'interprétation. Il se conclut en affirmant le rôle de l'Esprit dans la guidance des croyants vers la vérité et l'unité dans la foi.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('b35cc87c-3c9f-5674-b264-1ea900092908:13', 'b35cc87c-3c9f-5674-b264-1ea900092908', 13, $bl$Chapitre 18 Résumé : La Préservation de la Parole de Dieu$bl$, $bl$## Résumé du Chapitre 18 de "Pneumatologie" par John Owen

## Œuvre du Saint-Esprit dans la préservation des Écritures

Le Saint-Esprit joue un rôle crucial en éclairant les croyants grâce à la cause objective des Écritures. De plus, Il préserve activement l'intégrité de la Parole de Dieu des corruption et destruction à travers l'histoire. Cette protection divine n'est pas simplement accidentelle, mais constitue un acte délibéré garantissant que les Écritures restent intactes malgré les diverses tentatives pour les abolir ou les altérer.

## Assurance divine

Jésus a affirmé la préservation de l'Ancien Testament, suggérant que même la moindre partie de la loi ne disparaîtrait pas sans Son intervention. Cela démontre l'engagement de Dieu à maintenir la pureté des Écritures, contrecarrant toute croyance en une préservation accidentelle.

## Défis à l'intégrité scripturaire

Malgré les soins de Dieu, certaines théories suggèrent que des parties des Écritures sont perdues ou corrompues. Certains avancent que la langue originale de l'Ancien Testament était différente et que le texte a subi des altérations significatives au fil du temps, citant le texte massorétique et des traductions comme la LXX comme plus fiables. Cependant, Owen critique ces points de vue, affirmant qu'ils minent la gloire de Dieu et la profonde révérence due aux Écritures.

## Critique des théories alternatives

Owen remet en question la crédibilité de ceux qui préfèrent les traductions au texte hébreu original, s'interrogeant sur les motivations derrière de telles préférences. Il souligne que tout changement ou différence dans les traductions bibliques ne devrait ni dévaluer l'original ni susciter la confusion parmi les croyants.

## Chapitre 19 Résumé : L'utilisation de la prière et le travail du Saint-Esprit en elle.

## Chapitre 19 : Le Rôle du Saint-Esprit dans la Prière

## Vue d'ensemble de la Prière dans la Religion

La prière est présentée comme un élément fondamental de la pratique religieuse, englobant des aspects tels que la méditation, la supplication, la louange et la gratitude. Elle est reconnue comme essentielle à l'exercice de la religion, avec la tendance naturelle des êtres humains à prier en tant que reconnaissance d'un Être Divin.

## Importance de la Prière

Owen souligne que la prière est le moyen principal d'interaction avec Dieu, servant de reconnaissance nécessaire de la puissance Divine. La négligence de la prière est perçue comme indicative d'un athéisme pratique. Bien que les mérites de la prière puissent être développés, Owen se concentre sur l'influence du Saint-Esprit dans la prière.

## L'Assistance du Saint-Esprit

Les œuvres du Saint-Esprit sont mises en avant comme cruciaux pour les croyants durant la prière. L'Écriture souligne souvent le rôle de l'Esprit, suggérant que la dépendance à l'assistance divine est essentielle pour une prière efficace. Owen soutient qu'il existe une opposition significative à la reconnaissance du travail de l'Esprit dans la prière, un sentiment qui semble plus prononcé dans les discussions contemporaines par rapport aux époques précédentes.

## Controverses Entourant l'Esprit dans la Prière

Owen note que bien que beaucoup valorisent l'assistance du Saint-Esprit dans la prière comme un don inestimable, certaines factions la rejettent comme étant simplement une compétence triviale. Il prédit une exploration approfondie des Écritures pour clarifier ces malentendus concernant l'implication de l'Esprit.

## Objectifs de la Discussion

Owen propose d'explorer deux domaines principaux :

1. La promesse et l'octroi réel du travail spécial du Saint-Esprit dans la prière dans le contexte du Nouveau Testament.

2. La nature et la manière d'opération du Saint-Esprit pour aider les croyants durant la prière.

## Conclusion

La discussion vise à clarifier le rôle inestimable du Saint-Esprit dans la prière, appelant les croyants sincères à s'engager avec ces enseignements pour enrichir leur vie spirituelle.

## Exemple

Point clé:Accueillir le rôle du Saint-Esprit

Exemple:Imaginez que vous êtes sur le point de prier, ressentant le poids de vos préoccupations peser sur vous. À ce moment-là, pensez à la façon dont inviter le Saint-Esprit dans votre prière peut transformer cette expérience. Au lieu d'essayer seul d'exprimer vos besoins les plus profonds et votre gratitude, l'Esprit intercède pour vous, murmurant les bons mots dans votre cœur et guidant vos pensées. Cette assistance divine vous permet de vous connecter plus profondément avec Dieu, vous rappelant que vous n'êtes jamais seul dans vos prières. Reconnaître l'influence du Saint-Esprit enrichit votre communication avec le Divin, enrichissant votre parcours spirituel et offrant un réconfort qui dépasse l'effort humain.

## Pensée critique

Point clé:Importance du rôle du Saint-Esprit dans la prière

Interprétation critique:Owen souligne que le Saint-Esprit est essentiel à une prière efficace, suggérant que sans cette aide divine, la prière peut manquer de profondeur et de sincérité. Cependant, il est crucial que les lecteurs évaluent de manière critique le point de vue d'Owen, car tout le monde ne peut pas partager la même conviction quant à la nécessité de l'implication de l'Esprit. Des perspectives théologiques alternatives, comme celles que l'on trouve dans 'La Confession de foi de Westminster', proposent que bien que l'Esprit aide dans la prière, la responsabilité personnelle et l'intention jouent également des rôles significatifs. Par conséquent, les lecteurs sont encouragés à considérer diverses interprétations et cadres théologiques entourant la prière pour comprendre pleinement sa nature multifacette.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('b35cc87c-3c9f-5674-b264-1ea900092908:14', 'b35cc87c-3c9f-5674-b264-1ea900092908', 14, $bl$Chapitre 20 Résumé : Za 12.10 expliqué et justifié.$bl$, $bl$## Résumé du Chapitre 20 - Pneumatologie par John Owen

## Introduction à Za 12.10 et la Promesse du Saint-Esprit

- L'essence de ce chapitre tourne autour de la promesse biblique dans Zacharie 12:10, qui met en exergue l'intention de Dieu de donner l'Esprit de grâce et de supplications à la maison de David et aux habitants de Jérusalem.

- Cette promesse indique un déversement significatif et abondant du Saint-Esprit, différent des méthodes de dispensation précédentes mentionnées dans d'autres Écritures telles qu'Ézéchiel 39:29 et Joël 2:28.

## Comprendre le But du Déversement de l'Esprit

1. La promesse spécifie une distribution généreuse de l'Esprit visant à produire des résultats spirituels évidents parmi les croyants.

2. Elle concerne particulièrement l'ère du Nouveau Testament, signifiant une relation transformative avec Christ en tant qu'objet de leur foi.

## Les Destinataires de la Promesse

- La "maison de David" symbolise le leadership de l'Église, en particulier à travers Zorobabel, qui est crucial dans la lignée du Messie, tandis que "les habitants de Jérusalem" englobent largement l'ensemble de la congregation de l'Église.

## Nature de l'Esprit Promis

## Esprit de Grâce

:

- L'expression désigne le Saint-Esprit comme l'origine des actions gracieuses de Dieu envers l'humanité.

- Cette grâce s'étend à la régénération, à la sanctification et à la capacité des croyants d'avoir faveur aux yeux de Dieu.

## Esprit de Supplications

:

- L'Esprit inspire également une prière sincère, agissant au sein des croyants pour cultiver une disposition à prier et les permettant de le faire efficacement.

- Cette capacité spirituelle indique que l'inclination et la capacité des croyants à prier proviennent de l'œuvre du Saint-Esprit.

## Aborder les Interprétations et Applications Erronées

- Certains critiques suggèrent que la promesse était uniquement destinée au peuple juif et non applicable aux croyants chrétiens. Owen conteste cela en affirmant que toutes les promesses liées au covenant d'Abraham s'appliquent également aux croyants gentils.

- Le chapitre souligne que ces grâces, particulièrement en ce qui concerne la prière et la supplication, sont destinées à être reçues activement et sont intégrales pour tous les croyants.

## Distinction Entre les Expériences de l'Ancien et du

## Nouveau Testament

- La nature de la grâce et l'esprit de prière auraient été différents pour les croyants de l'Ancien Testament. Dans le Nouveau Testament, le déversement de l'Esprit signifie non seulement une portée plus large mais également une augmentation de l'efficacité spirituelle des prières.

- Owen défend la supériorité et l'applicabilité directe des promesses du Nouveau Testament, soutenant que la grâce a été plus largement accessible après le sacrifice du Christ.

## Conclusion

- Le chapitre se termine en renforçant que le rôle du Saint-Esprit en tant qu'Esprit de grâce et de supplication est une promesse essentielle pour les croyants du Nouveau Testament, leur permettant de prier selon la volonté de Dieu. Cette promesse ne doit pas être négligée ou reléguée au passé, car sa pertinence et sa nécessité persistent dans la vie de l'Église aujourd'hui.

## Exemple

Point clé:La nature transformative du déversement de l'Esprit

Exemple:Imaginez que vous traversez un moment de détresse, vous vous sentez perdu et sans repères. Soudain, vous vous rappelez la promesse de Zacharie 12:10, qui vous assure que vous n'êtes pas seul ; le Saint-Esprit a été déversé pour vous aider, vous guider et renforcer vos prières. Alors que vous prenez une profonde inspiration et priez, vous ressentez une grâce écrasante vous envelopper, transformant votre cœur et votre esprit. Cette expérience illustre comment le Saint-Esprit agit en tant qu'Esprit de grâce, vous fournissant non seulement de la force dans vos supplications, mais aussi une connexion directe avec Dieu, vous assurant que vos prières comptent et sont entendues.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('b35cc87c-3c9f-5674-b264-1ea900092908:15', 'b35cc87c-3c9f-5674-b264-1ea900092908', 15, $bl$Chapitre 21 Résumé : Gal 4.6 expliqué et justifié.$bl$, $bl$## Résumé du Chapitre 21 : L'Oeuvre du Saint-Esprit dans les Croyants

## Accomplissement de la Promesse

- Le chapitre commence par une explication de Galates 4:6, soulignant que, puisque les croyants sont considérés comme des enfants adoptifs de Dieu, Il a infusé le Saint-Esprit dans leurs cœurs, affirmant ainsi leur nouvelle identité.

- Les croyants reçoivent cet Esprit par la foi en Christ, ce qui leur permet d'être reconnus comme des enfants de Dieu.

## Nature du Saint-Esprit

- Le Saint-Esprit est décrit comme l'"Esprit du Fils", reflétant sa relation éternelle avec Christ. Ce titre signifie à la fois l'origine de l'Esprit du Fils et son rôle actif dans la vie des croyants.

- Le travail de l'Esprit se caractérise par deux manifestations :

1. Son don initial à Christ pour l'autonomisation de sa nature humaine.

2. L'autorité donnée à Christ de distribuer l'Esprit selon son dessein.

## Oeuvre du Saint-Esprit dans les Croyants

- L'Esprit permet aux croyants d'incarner leur nouvelle identité en tant qu'enfants de Dieu, leur enseignant à vivre conformément à leur statut.

- Il agit comme un Esprit de puissance, d'amour et d'un esprit sain, aidant les croyants à surmonter la peur et à s'acquitter de leurs devoirs envers Dieu.

- L'Esprit favorise une disposition du cœur vers la sainteté et l'obéissance, et permet aux croyants de prier avec confiance.

## Esprit dans la Prière

- La présence de l'Esprit donne du pouvoir aux croyants dans leur vie de prière, les encourageant à s'adresser à Dieu comme à leur Père ("Abba, Père").

- Les liens partagés entre croyants et leur accès intime à Dieu

## Chapitre 22 Résumé : La nature de la prière — Rom 8.26 expliqué et justifié.

## Résumé du Chapitre IV : La Nature de la Prière

## Définition de la Prière

La prière est décrite comme un don spirituel qui permet aux individus d'exercer leur foi, leur amour et diverses autres grâces à travers des demandes vocales et des louanges à Dieu. Il est souligné que la prière doit s'aligner sur les conseils du Saint-Esprit pour être efficace.

## Rôle du Saint-Esprit

Le chapitre affirme que sans l'assistance du Saint-Esprit, les individus ne savent pas quoi prier, comme indiqué dans Romains 8:26. Le Saint-Esprit apporte compréhension et guidance concernant nos besoins, les promesses de Dieu, et les objectifs appropriés de nos prières.

## Trois Défauts dans la Prière

## Connaissance des Besoins

: Les gens ont du mal à identifier leurs véritables besoins, notamment en ce qui concerne les affaires temporelles. Bien qu'ils puissent ressentir leurs désirs, ils manquent de la sagesse pour prier correctement à leur sujet selon la volonté de Dieu.

## Compréhension des Promesses de Dieu

: La prière doit être ancrée dans les promesses faites par Dieu. Sans l'aide de l'Esprit, les individus ne peuvent pas comprendre ces promesses ni la grâce qu'elles contiennent.

## Objectifs Corrects dans la Prière

: Les intentions derrière les prières doivent s'aligner avec la volonté de Dieu. De nombreuses demandes peuvent être mal orientées si elles ne sont pas dirigées par l'Esprit, ce qui conduit à des prières qui manquent de véritable but.

## Conséquences de l'Ignorance de l'Aide Spirituelle

Le texte met en garde contre le fait de s'appuyer sur des formes de prière préparées, car cela peut diminuer la nécessité de chercher une compréhension sincère à la fois de sa propre condition et des promesses de Dieu. L'absence d'illumination spirituelle peut mener à des prières inefficaces ou mal orientées.

## Dépendance Ultime au Saint-Esprit

Pour prier correctement, il faut dépendre du Saint-Esprit pour obtenir un aperçu de ses désirs, une compréhension des promesses de Dieu et une clarté d'objectif dans la prière. Le chapitre conclut que la vraie prière nécessite la présence active du Saint-Esprit pour garantir l'alignement avec la volonté de Dieu et éviter de prier "à la légère."

## Pensée critique

Point clé:La nécessité du Saint-Esprit dans la prière

Interprétation critique:Owen soutient que la capacité d'un individu à prier efficacement dépend de l’orientation du Saint-Esprit, une affirmation qui mérite d'être examinée. Bien que son cadre théologique mette en exergue le pouvoir transformateur de l'intervention spirituelle, les critiques peuvent soutenir que cette perspective engendre une dépendance excessive à une force invisible, plutôt que de s'engager dans les dimensions pratiques de la prière qui peuvent être cultivées sans se fier à une assistance spirituelle. Par exemple, des théologiens comme Jean Calvin ont souligné l'importance de l'agence humaine dans la prière, suggérant que bien que l'assistance divine soit précieuse, la compréhension et l'intention personnelles sont des éléments critiques qui ne devraient pas être éclipsés par la nécessité de l'influence spirituelle. Ainsi, bien que l'accent mis par Owen sur le rôle du Saint-Esprit dans la prière soit convaincant, les lecteurs sont encouragés à envisager des interprétations alternatives qui reconnaissent l’efficacité de l’effort humain en parallèle du soutien divin, comme l'aborde des textes tels que « Prière : Trouver la véritable maison du cœur » de Richard Foster.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('b35cc87c-3c9f-5674-b264-1ea900092908:16', 'b35cc87c-3c9f-5674-b264-1ea900092908', 16, $bl$Chapitre 23 Résumé : L'œuvre du Saint-Esprit concernant la prière.$bl$, $bl$## Résumé du Chapitre 23 : L’Œuvre du Saint-Esprit dans la Prière

## Introduction

Dans ce chapitre, John Owen aborde le rôle essentiel du Saint-Esprit dans l'accompagnement des croyants dans la prière. Il souligne qu’en l'absence de l'assistance de l'Esprit, les individus manquent de compréhension de leurs véritables besoins et de la manière d'approcher Dieu dans la prière.

## Le Rôle de l'Esprit dans la Compréhension de Nos Besoins

## Conscience des Besoins :

Le Saint-Esprit aide les croyants à reconnaître leurs besoins spirituels et la grâce disponible à travers les promesses de Dieu. Cette compréhension est essentielle pour une prière efficace.

## Conviction de Péché :

Un des axes fondamentaux de la prière devrait être la reconnaissance de l'incrédulité et le désir d'une foi renforcée. L'Esprit convainc les individus de leur péché, notamment l'incrédulité, qui est perçue comme contraire à l'Évangile.

## Connaissance de la Dépravation

## Corruption de la Nature :

Owen note que la nature humaine est intrinsèquement corrompue, ce qui conduit à l'ignorance des réalités spirituelles. Le Saint-Esprit est nécessaire pour la conscience de soi et la reconnaissance de la dépravation personnelle.

## Confession et Supplication :

Sans comprendre leur propre condition pécheresse, les individus ne peuvent pas prier de manière appropriée. L'Esprit aide les croyants à reconnaître leurs besoins spirituels, conduisant à une confession et une supplication authentiques.

## Compréhension et Prière pour les Promesses de Dieu

## Nature des Promesses de Dieu :

Le Saint-Esprit révèle la grâce et la miséricorde contenues dans les promesses de Dieu, cruciales pour orienter la prière efficacement.

## Besoins Spécifiques dans la Prière :

Un échec à saisir les promesses de Dieu entraîne des prières vagues et sans concentration. L'Esprit fournit l'intuition nécessaire pour aider les croyants à comprendre ce qu'ils doivent demander selon la volonté de Dieu.

## Importance de la Prière Dirigée

## Direction dans la Prière :

Le Saint-Esprit guide les croyants non seulement dans le contenu de leurs prières mais aussi pour s'assurer que leurs demandes s'alignent avec la gloire de Dieu et leur croissance spirituelle.

## Soif de Sainteté :

Une prière efficace devrait viser la gloire de Dieu et la sainteté personnelle, plutôt que le simple gain ou la satisfaction personnels.

## Conclusion

Owen affirme que l'œuvre du Saint-Esprit est vitale pour permettre aux croyants de prier correctement, en se concentrant sur leurs besoins spirituels, en comprenant les promesses de Dieu et en visant des fins divines dans leurs supplications. Sans cette direction divine, la prière devient déconnectée de son sens et de son efficacité escomptés.

## Pensée critique

Point clé:Le Rôle du Saint-Esprit dans la Prière

Interprétation critique:Bien qu'Owen mette en avant le rôle essentiel du Saint-Esprit dans la guidée de la prière en révélant les besoins spirituels et en comprenant les promesses de Dieu, il est crucial de reconnaître que cette perspective peut refléter une vision chrétienne traditionnelle que toutes les croyances ne partagent pas. Les croyants d'autres traditions, ou ceux qui adhèrent à une interprétation plus séculière de la prière, pourraient soutenir que la conscience de soi et la conviction personnelle peuvent également être atteintes par la méditation ou la réflexion rationnelle, indépendamment de toute influence divine. C.S. Lewis, dans ses œuvres, suggère que bien que la prière soit d'une grande importance, son efficacité ne repose pas uniquement sur l'intercession divine du Saint-Esprit, mais peut également découler du désir inné de l'esprit humain pour la connexion et la compréhension (Lewis,

Point clé:La Nature Humaine et la Conscience Spirituelle

Interprétation critique:Owen souligne la nature corrompue de l'humanité et la nécessité du Saint-Esprit pour la conscience spirituelle ; cependant, les critiques pourraient proposer des visions alternatives sur la conscience de soi à travers des aperçus psychologiques, mettant l'accent sur la croissance personnelle et l'autonomie plutôt que de se fier uniquement à l'assistance divine. Par exemple, l'exploration du soi et de l'inconscient par Carl Jung pourrait fournir un cadre pour comprendre ses besoins spirituels sans attribuer cette compréhension uniquement à l'influence du Saint-Esprit.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('b35cc87c-3c9f-5674-b264-1ea900092908:17', 'b35cc87c-3c9f-5674-b264-1ea900092908', 17, $bl$Chapitre 24 Résumé : En quoi consiste la bonne manière de prier.$bl$, $bl$## Résumé du Chapitre 24 de "Pneumatologie" par John Owen

## La Nature de la Prière sous l'Influence du Saint-Esprit

Ce chapitre explore les éléments essentiels et la bonne manière de prier, en soulignant le rôle du Saint-Esprit qui permet aux croyants de prier efficacement. Owen aborde la manière dont l'Esprit donne la compréhension de ce qu'il convient de prier et stimule la volonté et les affections des croyants, montrant que la prière authentique implique l'obéissance de toute l'âme à Dieu.

## Séparation de l'Esprit et de l'Âme dans la Prière

Bien que l'esprit puisse comprendre les sujets de prière, l'âme peut rester indifférente, menant à une prière stérile sans véritable engagement. Owen met en garde contre un don superficiel de prière qui manque de profondeur spirituelle, soulignant que la vraie prière est un acte de l'esprit dirigé vers Dieu.

## L'Œuvre du Saint-Esprit

Le Saint-Esprit assiste les croyants de plusieurs manières :

## Inspiration du Désir

: Il développe un désir et une peine profonds pour les choses spirituelles, suscitant des désirs fervents qui dépassent de simples affections naturelles.

## Activation du Verre Intérieur

: L'Esprit cultive chez les croyants un désir intense et surnaturel de communion avec Dieu, qui est souvent inexprimable par des mots.

## Délice en Dieu

: Un aspect essentiel de la prière appropriée est le délice en Dieu en tant que Père aimant, que l'Esprit aide à développer chez les croyants. Sans cette joie, la prière peut sembler pesante plutôt qu'une communion joyeuse avec Dieu.

## Chapitre 25 Résumé : La nature de la prière en général ; ses formes — Éph

## Résumé du Chapitre 25 : La Nature de la Prière

## Nature et Devoir de la Prière

Ce chapitre aborde la nature et le devoir de la prière tel que souligné dans Éphésiens 6:18, qui insiste sur la nécessité pour tous les croyants de prier "toujours avec toute prière et supplication dans l'Esprit." Cette directive ne se limite pas à ceux qui possèdent des dons extraordinaires mais s'applique à tous les chrétiens, indépendamment des circonstances spécifiques ou exceptionnelles.

## Formes de Prière

Owen s'oppose à la notion selon laquelle "prier dans l'Esprit" se réfère uniquement à une prière miraculeuse, affirmant plutôt qu'il s'agit d'un devoir constant pour tous les croyants. Il promeut l'idée que la prière doit varier selon les besoins et les situations des individus, plutôt que d'être confinée à des phrases ou des formes fixes.

## Importance de la Variété dans la Prière

Les croyants sont encouragés à s'engager activement dans une gamme de prières qui reflètent leurs conditions spirituelles et leurs circonstances, indiquant une relation dynamique avec Dieu plutôt qu'une récitation mécanique de mots. Owen critique l'utilisation de prières fixes, en particulier dans des traditions comme la Papauté, arguant qu'elles manquent souvent d'engagement spirituel sincère.

## Rôle du Saint-Esprit

Le chapitre souligne que le Saint-Esprit permet aux croyants de prier efficacement, en répondant de manière appropriée à leurs circonstances. Owen suggère que, bien que les prières formelles puissent être acceptables, elles ne devraient pas être considérées comme nécessaires pour les véritables croyants. Au contraire, il souligne que la véritable prière découle naturellement de l'état spirituel d'un croyant et de sa relation avec le Saint-Esprit.

## Défis des Prières Fixes

Owen note qu'une dépendance excessive aux formes de prière établies peut inhiber la croissance spirituelle personnelle et diminuer l'expression naturelle de la foi. Il avertit que cette dépendance peut mener à la stagnation, car elle peut entraver la connexion du croyant avec Dieu.

## Conclusion

En conclusion, Owen appelle les croyants à embrasser la liberté et la variété dans la prière, soulignant que la communication équitable avec Dieu n'est pas définie par des mots ou des formes spécifiques, mais par l'état du cœur et l'influence du Saint-Esprit. Il encourage les individus à cultiver leur capacité à s'exprimer de manière authentique dans la prière, plutôt que de se reposer uniquement sur des formes préécrites.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('b35cc87c-3c9f-5674-b264-1ea900092908:18', 'b35cc87c-3c9f-5674-b264-1ea900092908', 18, $bl$Chapitre 26 Résumé : Le devoir de la prière extérieure en vertu d'un don spirituel, expliqué et justifié.$bl$, $bl$## Résumé du chapitre 26 : Le devoir de la prière extérieure

## Introduction à la prière et à la capacité spirituelle

- Ce chapitre souligne que la prière efficace n'est pas simplement un exercice verbal, mais résulte du travail intérieur du Saint-Esprit, permettant aux croyants d'exprimer une supplication sincère.

- Il aborde l'importance de la prière vocale lors des rassemblements collectifs, tels que les églises et les familles, affirmant que les croyants devraient diriger des prières pour eux-mêmes et pour les autres.

## La nature de la prière

- La prière est définie comme une expression vocale qui exprime ses pensées et ses désirs à Dieu. Cet élément vocal est essentiel et intrinsèquement lié à l'essence de la prière.

- Les adversaires de la prière vocale assimilent à tort celle-ci à de la simple éloquence, suggérant que la prière intérieure peut suffire sans expressions extérieures.

## Preuves scripturales de la prière

- Des exemples issus de l'Ancien et du Nouveau Testament montrent que les prières des figures saintes étaient des expressions de leur cœur, inspirées par le Saint-Esprit sans dépendance à des formes prescrites.

- L'utilisation de formes spécifiques est critiquée, affirmant que la véritable prière émerge d'une authenticité personnelle plutôt que d'une récitation mécanique.

## Responsabilités et commandements de la prière

- Les croyants sont censés prier en fonction de leurs circonstances, capacités et relations. Chacun, peu importe son statut, est obligé de prier avec ses propres mots.

- Le chapitre insiste sur le fait que tous les commandements de prière dans les Écritures mettent l'accent sur l'expression individuelle plutôt que sur le respect de formules fixes.

## Encouragement à la recherche spirituelle personnelle

- Il est crucial pour les croyants d'explorer leur cœur pour comprendre leur état spirituel, car cette prise de conscience informe leurs prières.

- La familiarité avec les Écritures fournit le contenu nécessaire pour des prières significatives et des articulations appropriées de ses désirs envers Dieu.

## Les dons spirituels et leur rôle dans la prière

- Les dons spirituels sont divisés en deux catégories : capacités distinctes et celles qui dépendent d'autres dons. Le don de prière est classé comme un accessoire, nécessitant une culture par une pratique assidue.

- La capacité de prier est une contribution distincte du Saint-Esprit, interconnectée avec la compréhension et la prise de conscience éclairée des besoins de prière.

## La singularité du don de prière

- La capacité vocale de prier est unique et ne peut émerger uniquement de talents naturels ; c'est un don accordé par le Saint-Esprit, nécessitant une assistance divine pour son exercice.

- Le chapitre soutient que l'énonciation dans les prières sert à l'édification de l'église, affirmant son importance spirituelle.

## Conclusion

- L'accent est mis sur le fait que la prière, sous sa forme vocale, est vitale pour la vie spirituelle et l'engagement communautaire dans les pratiques de foi. C'est un don, influencé par la disposition spirituelle et la nécessité, intégral pour remplir son devoir envers Dieu et favoriser le culte communautaire.

- L'œuvre du Saint-Esprit est essentielle pour permettre aux croyants d'approcher Dieu dans la prière, combinant à la fois les désirs intérieurs et les expressions extérieures de ces désirs dans des prières vocales.

## Pensée critique

Point clé:L'Expression Vocale de la Prière

Interprétation critique:Ce chapitre soutient que la prière vocale est essentielle pour son rôle dans le culte communautaire et l'expression personnelle ; cependant, les lecteurs peuvent souhaiter critiquer ce point de vue à la lumière des diverses pratiques spirituelles qui mettent l'accent sur le silence ou la méditation plutôt que sur la vocalisation, suggérant que la véritable spiritualité ne dépend pas nécessairement des prières vocales mais peut se manifester par l'introspection et la communion silencieuse avec le divin (voir des sources comme "Le Pouvoir d'une Femme qui Prie" de Stormie Omartian et "Célébration de la Discipline" de Richard Foster pour des perspectives alternatives). Cela invite à une exploration plus profonde de la manière dont différentes traditions de foi s'engagent avec la prière au-delà de la simple articulation, remettant en question les affirmations d'Owen et élargissant la compréhension de ce que la prière authentique peut englober.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('b35cc87c-3c9f-5674-b264-1ea900092908:19', 'b35cc87c-3c9f-5674-b264-1ea900092908', 19, $bl$Chapitre 27 Résumé : Devoirs dérivés du discours précédent.$bl$, $bl$## Chapitre IX : Devoirs Dérivés du Discours Précédent

Le principal objectif de ce chapitre est d'améliorer les devoirs d'obéissance dans la vie de Dieu, en particulier à travers la prière et la glorification de Dieu. Il souligne que le véritable bonheur provient de la connaissance et de l'accomplissement de la volonté de Dieu et s'organise autour de deux thèmes principaux :

## 1. Un Retour Dû et Constant de Gloire à Dieu

## Bénédiction Continue

: Les individus devraient constamment glorifier Dieu pour le don de l'Esprit de grâce. Cela est essentiel pour maintenir une relation sainte avec Dieu et pour comprendre le privilège de la prière, un don dont le monde est dépourvu, car il ne reconnaît pas ou ne sait pas interagir avec Dieu de manière appropriée.

## Importance de la Prière

: La prière offre d'énormes avantages en tant que moyen d'approcher Dieu, étant fondée sur l'Esprit de grâce et de supplication. Le chapitre met en avant les appels prophétiques à invoquer le nom de Dieu et l'importance de la prière comme signe de la foi salvatrice, liant invocation et obéissance ainsi qu'adoration.

## 2. Une Présence Constante au Devoir pour Lequel Nous Sommes Gracieusement Capacités

## Usage du Don de l'Esprit

: Il est crucial de reconnaître et de s'engager activement avec le don de prière de l'Esprit, en évitant la négligence due à l'incroyance ou à la dépendance à des alternatives plus faciles. Cette négligence peut empêcher les individus de remplir leur devoir de prier comme habilités par le Saint-Esprit.

## Valorisation de la Prière

: Les croyants devraient faire preuve de ferveur en exerçant

## Chapitre 28 Résumé : De la prière mentale prétendue par certains dans l'Église de Rome.

## Résumé du Chapitre 28 : De la prière mentale prétendue par certains dans l'Église de Rome

## Introduction à la prière mentale

Ce chapitre critique le concept de prière mentale tel qu'élevé par certains penseurs catholiques romains. La prière mentale est décrite comme une "prière spirituelle pure" qui repose sur un état de contemplation, dénué d'imagination ou d'engagement cognitif. L'auteur exprime une forte aversion pour cette pratique, la contrastant avec le don de la prière et les œuvres du Saint-Esprit.

## Critique des formes externes de prière

L'auteur méprise ouvertement les prières formalisées dans l'Église romaine, arguant qu'elles peuvent indiquer un mépris pour la sainteté de Dieu. Il critique également la répétition de prières sans compréhension, décrivant de telles pratiques comme inefficaces et contraires à la véritable communion avec Dieu.

## Deux mises en garde essentielles pour une prière authentique

## Affirmations basées sur l'expérience

: L'auteur exhorte les croyants à s'appuyer sur des expériences validées par les Écritures, mettant en garde contre les conjectures sur ce que les autres ont ou n'ont pas vécu.

## Directive pour des expressions authentiques

: La prière doit être guidée par la compréhension et la raison, plutôt que par des affirmations non soutenues d'états émotionnels ou spirituels.

## La valeur de la prière vocale

La prière vocale reste essentielle pour sa nécessité et son efficacité, car elle non seulement respecte les mandats scripturaires mais facilite également l'édification collective parmi les croyants. L'auteur note que la prière vocale, comme le démontre Jésus et d'autres figures bibliques, reflète un appel fervent à Dieu.

## Dénonciation de la prière mentale exécutée

Le chapitre soutient que la prétendue prière mentale manque de soutien scripturaire et de fondements rationnels. Il critique la notion selon laquelle la communion spirituelle peut se produire sans engagement mental, la catégorisant comme une illusion fantaisiste plutôt que comme une véritable prière.

## Le rôle de la compréhension dans la prière

La véritable prière se caractérise par la participation active de l'esprit—reconnaissant les attributs de Dieu, exprimant la dépendance et offrant des louanges et des demandes. Tout ce qui néglige cet engagement mental est considéré comme non-prière.

## Examen scripturaire de la prière

L'auteur insiste sur le fait que tant la raison naturelle que les Écritures s'opposent à la notion de prière mentale telle que décrite par certains. Les enseignements scripturaires présentent la prière à travers le prisme de l'engagement avec Dieu par le Christ, mettant en avant le sérieux et l'aide du Saint-Esprit.

## Mises en garde contre les revendications spirituelles égarées

Le chapitre met en garde contre la recherche d'expériences spirituelles extraordinaires qui ne correspondent pas aux Écritures, considérant ces tendances comme trompeuses et potentiellement nuisibles à la communauté ecclésiale.

## Conclusion

En résumé, l'auteur soutient que la prière mentale, dans sa forme revendiquée, détourne de l'essence de la prière telle qu'intendue par Dieu. La véritable prière doit incorporer l'engagement de l'esprit et de l'âme, reconnaissant Christ comme central à la communication du croyant avec Dieu. Ce chapitre sert de défense résolue de la prière vocale contre l'élévation perçue d'une forme contemplative qui manque de fondements bibliques et expérimentaux.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('b35cc87c-3c9f-5674-b264-1ea900092908:20', 'b35cc87c-3c9f-5674-b264-1ea900092908', 20, $bl$Chapitre 29 Résumé : Capacité spirituelle dans la prière, en opposition aux formes de prière prescrites$bl$, $bl$Chapitre 29 : Capacité spirituelle dans la prière vs.

## Formes de prière prescrites

## Introduction

Ce chapitre aborde le contraste entre la capacité spirituelle dans la prière, considérée comme un don du Saint-Esprit, et l'utilisation de formes de prière prescrites. L'auteur vise à clarifier les idées fausses concernant la nécessité de ces formes et leurs implications pour les pratiques de prière des croyants.

## Rôle du Saint-Esprit dans la prière

- Le Saint-Esprit ne promet pas d'assistance pour composer des prières pour les autres, ni l'invocation à cette fin n'est justifiée.

- Une assistance est promise aux croyants dans leur prière, mais cela ne s'étend pas à la composition de prières à l'usage d'autrui.

## Nature et origines des formes de prière

- Les formes de prière sont créées par l'homme et manquent d'institution ou de commandement divin.

- Le chapitre souligne l'importance de la prière personnelle, ancrée dans l'expérience spirituelle propre à chacun plutôt que dans des structures imposées de l'extérieur.

## Avantages des formes de prière

- Deux groupes principaux sont considérés : ceux qui ont la capacité de prier librement et ceux qui ne possèdent pas cette capacité.

- L'utilisation des formes est argumentée comme bénéfique pour ce dernier groupe. Cependant, l'auteur remet en question la nécessité et l'efficacité de cette approche.

## Critique des prières prescrites

- L'auteur soutient que la dépendance aux formes peut étouffer le développement spirituel et ne répond pas réellement aux besoins des croyants.

- Une prière authentique devrait émerger de la relation personnelle d'un individu avec Dieu et être façonnée par son état spirituel et sa compréhension.

## Arguments expérimentaux

- Certaines personnes affirment avoir expérimenté des bienfaits spirituels grâce à l'utilisation de formes ; cependant, l'auteur avertit que ces bienfaits pourraient provenir d'une dévotion naturelle et non d'un engagement spirituel authentique.

- Le chapitre suggère que la prière authentique implique un engagement actif avec son état spirituel, plutôt que de simplement réciter des mots prescrits.

## Conclusions sur la légalité des formes

1. Composer des formes de prière pour l'enseignement peut être légal mais ne sera pas toujours bénéfique.

2. Lire et réfléchir sur des prières écrites peut aider certains mais ne devrait pas remplacer la prière personnelle.

3. Prescrire des formes de manière universelle, en excluant la prière spontanée, contredit les intentions divines pour une communion personnelle avec Dieu.

4. Historiquement, les formes de prière fournies dans les Écritures servent des purposes et des contextes spécifiques mais ne justifient pas la création de prescriptions générales.

## Dernière pensée

Le chapitre conclut qu'il n'y a pas d'intrinsèque mal dans les formes de prière, mais leur utilisation peut détourner de la véritable finalité de la prière : une interaction sincère et sans entrave avec Dieu, soulignant l'importance de la prière libre dans la vie d'un croyant.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('b35cc87c-3c9f-5674-b264-1ea900092908:21', 'b35cc87c-3c9f-5674-b264-1ea900092908', 21, $bl$Chapitre 30 Résumé : Le Saint-Esprit, le consolateur de l'Église par voie d'office$bl$, $bl$## Résumé du chapitre : Le Saint-Esprit comme Consolateur de l'Église

## I. Introduction au rôle du Saint-Esprit

Le chapitre discute de l'office du Saint-Esprit en tant que consolateur de l'Église, en mettant l'accent sur trois aspects principaux : (1) Son rôle de consolateur par un office spécial,

(2) La nature de cet office, et (3) Les effets de son œuvre sur les croyants.

## II. Caractéristiques de l'office

Pour définir l'office du Saint-Esprit, quatre éléments sont nécessaires :

1. Confiance spéciale

2. Mission ou commission spéciale

3. Nom spécial

4. Œuvre spéciale

## III. Chargé de l'œuvre de consolation

- Le Saint-Esprit est chargé de réconforter les croyants, une tâche assignée par le Christ. Sa présence fait en sorte que les croyants ne soient pas laissés sans soutien au milieu de la tristesse et des problèmes.

## IV. La mission du Saint-Esprit

- Le Saint-Esprit a été envoyé avec une commission spécifique du Père et du Fils pour accomplir son rôle de consolateur. Cette mission souligne le soin divin pour l'Église.

## V. Nomination spéciale et office

- Le terme "Paraclet," utilisé principalement par Jean, désigne le Saint-Esprit comme consolateur ou avocat, mettant en lumière son rôle spécifique par rapport aux croyants.

## VI. Double fonction : Consolateur et Avocat

## Chapitre 31 Résumé : Propriétés générales de l'office d'un consolateur.

## Résumé du Chapitre 31 : Les Propriétés Générales de l'Office d'un Consolateur

## Propriétés Générales de l'Office d'un Consolateur

Le rôle du Saint-Esprit en tant que consolateur englobe plusieurs attributs clés, mettant en lumière Sa condescendance, Son amour, Sa puissance et Sa nature immuable.

## Condescendance Infinie

La première propriété est la condescendance infinie, un mystère divin montrant comment Dieu s'abaisse pour interagir avec Sa création. Cet Être céleste, élevé au-dessus de tout, choisit d'agir en réponse aux besoins de l'humanité, démontrant une sagesse et une bonté incompréhensibles. L'exemple ultime de cela se voit dans l'incarnation du Christ, qui a pris la nature humaine et a subi d'immenses épreuves, culminant dans Sa mort sacrificielle. La condescendance du Saint-Esprit souligne encore plus Son rôle de consolateur pour l'humanité, servant de source de réconfort et de soutien.

## Amour Inexprimable

Deuxièmement, il y a l'amour inexprimable qui accompagne l'œuvre du Saint-Esprit. Il incarne l'amour divin partagé entre le Père et le Fils, agissant avec tendresse et compassion. Cet amour se manifeste dans le soutien aux croyants, renforçant leur foi. À travers Ses actions, le Saint-Esprit incarne un amour infini, essentiel à tout réconfort reçu. Cet amour est palpable dans les efforts du Saint-Esprit pour consoler l'église, ce qui sert à encourager des réponses positives et l'obéissance des croyants.

## Puissance Infinie

La troisième propriété est la puissance infinie, sans laquelle un véritable réconfort ne peut être offert. Le rôle du Saint-Esprit exige une capacité divine pour combattre les angoisses et les afflictions auxquelles les croyants font face. Malgré les diverses peines que traversent les croyants, le Saint-Esprit possède l'autorité pour apporter un réconfort et une paix durables. Son omnipotence est essentielle, surtout lorsque les croyants ressentent le doute, la peur ou le découragement. La victoire sur ces défis est assurée par la foi dans la puissance du Saint-Esprit.

## Nature Immuable

Enfin, cette dispensation de l'Esprit en tant que consolateur est immuable. La promesse de Sa présence perpétuelle a été confirmée par Jésus, assurant que le Saint-Esprit reste avec les croyants pour toujours. Malgré les défis et les désillusions que les croyants peuvent rencontrer, l'assurance du soutien constant du Saint-Esprit est un rappel de l'engagement indéfectible de Dieu. La présence du consolateur devrait encourager la fidélité et la dépendance envers Dieu, car Son ministère ne faiblit pas en fonction des sentiments ou des circonstances humaines.

En résumé, les attributs du Saint-Esprit en tant que consolateur — Sa condescendance infinie, Son amour inexprimable, Sa puissance infinie et Sa présence immuable — sont essentiels pour établir et maintenir le réconfort dans la vie des croyants, les consolant au milieu des épreuves et renforçant leur foi et leur obéissance.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('b35cc87c-3c9f-5674-b264-1ea900092908:22', 'b35cc87c-3c9f-5674-b264-1ea900092908', 22, $bl$Chapitre 32 Résumé : À qui le Saint-Esprit est promis et donné comme consolateur$bl$, $bl$## Résumé du Chapitre 32 de "Pneumatologie" par John Owen

## Promesse et Rôle du Saint-Esprit

Ce chapitre traite de la promesse du Christ d'envoyer le Saint-Esprit comme consolateur à l'Église, soulignant que cette promesse est spécifiquement faite aux croyants réels. Le rôle du Saint-Esprit est mis en avant, notant que Son œuvre consiste à réconforter les croyants au milieu de leurs défis et de leurs peines, qui découlent particulièrement de leur foi.

## Qui reçoit le Saint-Esprit ?

Le Saint-Esprit est promis et reçu par ceux qui ont une foi salvatrice. Bien que tous les individus connaissent des épreuves, seuls les croyants se voient offrir le réconfort spécifique du Saint-Esprit. Le chapitre insiste sur le fait que ce réconfort est exclusif aux croyants, les distinguant du monde, qui ne peut recevoir l'Esprit.

## Expérience humaine des troubles

Owen reconnaît que tous les humains sont soumis à des troubles et cherchent du réconfort. Il critique les tentatives philosophiques de fournir du soulagement, affirmant que de telles approches sont insuffisantes par rapport au réconfort disponible par le Saint-Esprit pour les croyants. Il souligne que la véritable consolation provient de la provision divine, qui est méconnue et inaccessible à ceux qui ne sont pas de la foi.

## Importance des croyants

Le chapitre réfléchit au privilège des croyants de recevoir le Saint-Esprit en tant que consolateur, notant que ce statut les élève au-dessus des autres. Il souligne que la régénération et la sanctification doivent précéder ce réconfort.

## Négligence et compréhension de l'œuvre du Saint-Esprit

Owen argue que de nombreux chrétiens négligent l'œuvre du Saint-Esprit en tant que consolateur en raison d'un manque de compréhension de la sanctification préalable. Il avertit que sans reconnaître cet ordre, les individus privilégieront les conforts naturels au détriment de la consolation divine qui leur est accessible par l'Esprit.

## Conclusion

Le chapitre se conclut par un rappel de l'importance de l'œuvre du Saint-Esprit dans la vie des croyants, invitant à explorer plus avant Ses actes et les privilèges qui leur sont accordés. Owen suggère que bien que certains mystères puissent être complexes, ils sont essentiels pour comprendre l'étendue du rôle du Saint-Esprit en tant que consolateur pour les fidèles.

## Chapitre 33 Résumé : L'Habitation de l'Esprit est la première chose promise.

## Résumé du Chapitre IV : L'Habitation de l'Esprit

## Introduction à l'Habitation

La promesse de l'habitation du Saint-Esprit est un privilège fondamental pour les croyants, servant de base à tous les autres bénéfices spirituels. Il est important de distinguer l'habitation personnelle du Saint-Esprit de son omniprésence essentielle.

## Différencier la Présence

## Omniprésence Essentielle vs. Habitation Personnelle

:

- L'omniprésence fait référence à l'essence de Dieu étant partout, tandis que l'habitation personnelle s'applique spécifiquement au Saint-Esprit en tant que personne distincte au sein de la Trinité.

- L'habitation est un acte volontaire, dépendant de la volonté du Saint-Esprit.

## Nature de la Promesse

:

- La promesse que "L'Esprit habitera en vous" indique la présence du Saint-Esprit lui-même, et non seulement ses effets ou sa grâce.

## Aucune Union Personnelle

:

- L'habitation du Saint-Esprit ne crée pas d'union personnelle entre l'Esprit et le croyant. L'union personnelle concerne des natures distinctes au sein d'une seule personne, ce qui ne s'applique pas ici.

## Union avec Christ

- La relation formée par l'habitation du Saint-Esprit établit une union entre les croyants et Christ, et non directement avec l'Esprit lui-même. L'Esprit agit comme un lien connectant les croyants à Christ.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('b35cc87c-3c9f-5674-b264-1ea900092908:23', 'b35cc87c-3c9f-5674-b264-1ea900092908', 23, $bl$Chapitre 34 Résumé : Comment le Saint-Esprit agit comme une Onction$bl$, $bl$## Résumé du Chapitre V : Comment le Saint-Esprit agit comme une onction

## Introduction

Dans ce chapitre, John Owen explore le rôle du Saint-Esprit en tant que consolateur à travers le concept de l'onction donnée aux croyants. Il vise à clarifier la nature de cette onction, ses implications pour les croyants, et à réfuter les idées reçues concernant son importance.

## Comprendre l'Onction

- L'onction (chrisma) reçue par les croyants est essentielle à leur bien-être spirituel et se distingue de la simple connaissance doctrinale ou des influences extérieures.

- Ces idées reçues incluent l'idée que l'onction est simplement la doctrine de l'Évangile ou un témoignage miraculeux, aucun de ces éléments ne représente fidèlement l'expérience intérieure des croyants.

- La véritable essence de cette onction est vue comme une profonde bénédiction spirituelle qui permet aux croyants de connaître et d'engager avec la vérité de l'Évangile.

## Types et Signification de l'Onction dans l'Ancien Testament

- Owen note que l'onction dans l'Ancien Testament symbolisait la dédiation à Dieu et l'empowerment d'individus comme les rois, les prêtres et les prophètes.

- L'accomplissement de ces types se trouve en Jésus-Christ, identifié comme le "Messie". Son onction signifie la communication complète du Saint-Esprit.

## La Nature de l'Onction des Croyants

- Les croyants reçoivent leur onction directement de Christ, ce qui signifie leur empowerment par le Saint-Esprit.

- Cette onction différencie les croyants, en faisant d'eux des "rois et prêtres" et en sécurisant leur identité spirituelle liée à Dieu.

## Effets de l'Onction

## Enseignement

: L'effet principal de l'onction est le rôle du Saint-Esprit en tant qu'enseignant, accordant aux croyants une compréhension profonde de la vérité et illuminant leur esprit.

## Stabilité dans la Foi

: L'onction procure aux croyants l'assurance et la force nécessaires pour faire face aux épreuves et aux enseignements trompeurs.

## Amour et Affection pour la Vérité

: Le Saint-Esprit instille aux croyants un amour pour les vérités de l'Évangile, qui motive la pratique et l'obéissance.

## Le Rôle du Saint-Esprit en tant que Consolateur

- L'onction apporte confort et joie à travers une compréhension accrue des vérités spirituelles, menant à un profond sentiment de paix même au milieu de la persécution et des épreuves.

- Owen souligne que les véritables croyants, indépendamment de leur souffrance matérielle, trouvent dignité et satisfaction dans leur relation avec Dieu comme rendu possible par le Saint-Esprit.

## Conclusion

Owen conclut que l'onction que les croyants reçoivent du Saint-Esprit est cruciale pour la croissance spirituelle, la compréhension et la stabilité dans la foi. Cette onction divine est à la fois un privilège et une source de force dans la vie chrétienne, appelant les croyants à reconnaître et à rechercher son expérience plus complète pour leur empowerment et leur réconfort continus.

## Exemple

Point clé:L'onction de l'Esprit Saint permet aux croyants de progresser significativement dans leur cheminement de foi.

Exemple:Imaginez que vous naviguez à travers une mer orageuse dans une petite barque, ressentant les vagues s'abattre autour de vous. Tout à coup, alors que vous saisissez le gouvernail, une voix confiante remplit votre esprit de sagesse et de force, apaisant vos craintes et guidant vos mains. Cette unction intérieure, à l'image de l'habilitation de l'Esprit Saint, transforme votre expérience de la simple survie à une navigation discernante, vous comblant de paix au milieu du chaos. C'est cette communion profonde et personnelle avec l'Esprit Saint qui ancre non seulement votre foi, mais aussi allume un amour passionné pour les vérités spirituelles qui vous pousse à vivre vos croyances avec ferveur.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('b35cc87c-3c9f-5674-b264-1ea900092908:24', 'b35cc87c-3c9f-5674-b264-1ea900092908', 24, $bl$Chapitre 35 Résumé : L'Esprit est un sceau, et comment.$bl$, $bl$## Résumé du Chapitre VI : L'Esprit comme Sceau

## Introduction au Sceau des Croyants

Le Saint-Esprit fonctionne comme un sceau pour les croyants en Christ, indiquant leur acceptation par Dieu. Ce sceau est décrit dans plusieurs références bibliques, soulignant que le Saint-Esprit lui-même est le sceau, plutôt que des actions ou des effets spécifiques qu'il produit.

## Compréhension du Sceau

Le sceau peut être vu de deux manières :

## Nature du Sceau :

Cela implique le transfert du caractère ou de l'image du sceau à celui qui est scellé, suggérant que les croyants reçoivent la nature spirituelle du Saint-Esprit, semblable à la sanctification.

## But du Sceau :

Le sceau sert deux objectifs principaux : fournir la sécurité (comme la confirmation des promesses de Dieu aux croyants) et assurer la préservation (protéger les croyants jusqu'à la rédemption).

## Critique des Expositions Communes

L'auteur exprime son mécontentement vis-à-vis des interprétations courantes du sceau, notant qu'elles conduisent souvent à l'ambiguïté concernant l'acte spécifique désigné par le terme "sceau" lorsqu'il s'applique au Saint-Esprit. Une compréhension claire est cruciale pour différencier les divers actes et leurs intentions.

## Sceau de Christ par Dieu

Le chapitre explique comment Dieu le Père a scellé Christ pour l'habiliter en tant que dispensateur de la nourriture spirituelle. Le sceau implique :

## Autorité et Capacité :

Dieu a conféré une autorité à Christ, lui permettant de distribuer la vie éternelle.

## Évidence :

Ce sceau devait être démontré au peuple, souvent à travers les miracles de Christ, affirmant son habilitation divine.

## Implications pour les Croyants

Lorsque les croyants sont scellés par le Saint-Esprit :

## Appartenance à Dieu :

Ils deviennent marqués comme les enfants de Dieu et sont assurés de leur relation avec Lui.

## Qualifiés pour les Devoirs :

L'Esprit les équipe pour leurs nouveaux rôles au sein de la communauté de foi et leur fournit l'assurance du salut.

## Évident pour le Monde :

Les dons et les grâces accordés aux croyants par l'Esprit les distinguent du monde, offrant ainsi un témoignage visible de leur identité en Christ.

## Conclusion

Le sceau des croyants par le Saint-Esprit sert plusieurs objectifs : il confirme leur acceptation par Dieu, les habilite pour leur vocation sainte et assure leur préservation jusqu'à la rédemption. Le Saint-Esprit agit à la fois comme un témoignage de leur relation avec Dieu et comme un moyen leur permettant d'accomplir leur but divin. Ce sceau est fondamental pour l’assurance et l'identité des croyants en Christ.

## Chapitre 36 Résumé : L'Esprit est un arrhes, et comment.

## Résumé du Chapitre 36 : L'Esprit comme un Arrhes

## Introduction au Concept d'Arrhes

L'Esprit Saint est décrit comme un "arrhes" dans le Nouveau Testament (plus précisément dans 2 Corinthiens et Éphésiens). En termes bibliques, "arrhes" désigne une part de quelque chose de plus grand, un engagement de Dieu assurant aux croyants leur héritage futur avec Lui.

## La Nature des Arrhes

## Définition

: Le terme "arrhes" (grec : arrhabon) est distinct d'un "gage". Un gage est une sécurité donnée pour un prêt, tandis qu'un arrhes est une promesse de réalisation future.

## Cadeau de Dieu

: Le passage souligne que c'est l'Esprit Saint lui-même qui est les arrhes, et non seulement ses œuvres. Il est donné aux croyants par Dieu comme garantie de l'héritage futur.

## Relation entre l'Esprit et l'Héritage

## Enraciné en Christ

: Les croyants reçoivent l'Esprit Saint par leur foi en Jésus-Christ. L'Esprit les aide à se conformer à Christ et à participer à ses dons.

## L'Héritage

: L'héritage appartient à Christ, qui est l'héritier désigné. Grâce à Christ, les croyants deviennent cohéritiers par l'Esprit.

## Le Rôle de la Rédemption

: L’héritage a été perdu à cause du péché d'Adam mais est racheté par l'œuvre du Christ, permettant aux croyants d'y accéder.

## Faire l'Expérience de l'Esprit comme Arrhes$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('b35cc87c-3c9f-5674-b264-1ea900092908:25', 'b35cc87c-3c9f-5674-b264-1ea900092908', 25, $bl$Chapitre 37 Résumé : L'Application du Discours Précédent.$bl$, $bl$## Résumé du Chapitre 37 : L'Application des Opérations de l'Esprit envers les Croyants

## Vue d'ensemble des Devoirs envers le Saint-Esprit

Dans ce chapitre, John Owen aborde les responsabilités des croyants concernant leur relation avec le Saint-Esprit. Ces responsabilités incluent l'évitement des actions qui pourraient attrister l'Esprit et l'engagement actif dans des comportements qui s'alignent avec Ses opérations.

## Types de Devoirs

## Préceptes Négatifs

: Les croyants sont avertis de ne pas attrister le Saint-Esprit. Ce chagrin provient de l'inattention et du péché, reflétant un manque d'amour en retour pour Sa bonté et Sa grâce. Paul insiste sur ce point en citant la référence d'Ésaïe au rébellion d'Israël contre l'Esprit.

## Relation Affectueuse

: Le chagrin du Saint-Esprit reflète celui d'un parent inquiet envers un enfant. Les soins de l'Esprit provoquent une connexion émotionnelle plus profonde, rendant les péchés des croyants particulièrement douloureux pour Lui.

## Raisons de Ne Pas Attrister le Saint-Esprit

## Inattention du Péché

: Le péché conduit à des actions inconsidérées envers l'Esprit, qui incarne l'amour et attend un retour de la part des croyants.

## Déception

: Lorsque les actions des croyants ne répondent pas aux attentes de l'Esprit, cela cause une déception divine semblable à la tristesse d'un parent pour un enfant égaré.

## Préoccupation Intime

: La relation unique de l'Esprit avec les croyants amplifie le chagrin ressenti à cause de leurs péchés.

## Conséquences d'Attrister le Saint-Esprit

- Des actes continus qui causent du chagrin peuvent entraîner une irritation de Sa part, suggérant une transition de la tristesse à l'indignation, accompagnée d'une déconnexion croissante.

- Cette irritation peut mener à un retrait de la grâce de Dieu et à l'arrêt de Ses bénédictions, laissant les individus spirituellement appauvris.

- En cas d'obstination dans le péché, Dieu peut retirer complètement Son Esprit, entraînant de graves conséquences spirituelles, y compris la perte des dons et de la compréhension précédemment reçus.

## Appels à l'Action pour les Croyants

## Servir avec Révérence

: Les croyants sont exhortés à agir avec crainte et prudence, reconnaissant les dangers d'attrister le Saint-Esprit.

## Éviter le Péché

: Des mesures immédiates doivent être prises pour rectifier tout comportement pécheur que l'Esprit pourrait trouver offensant.

## Comprendre la Ruine Spirituelle

: La prise de conscience des résultats d'une relation abandonnée avec le Saint-Esprit devrait inspirer un engagement envers la sainteté et la responsabilité, atténuant les risques de déclin spirituel.

## Conclusion

Owen souligne la valeur intrinsèque du rôle du Saint-Esprit dans la vie des croyants et les graves conséquences de la négligence de cette relation, appelant à un engagement et à une révérence continus pour éviter à la fois d'attrister et d'irriter l'Esprit.

## Chapitre 38 Résumé : Les dons spirituels, leurs noms et leur signification.

## Chapitre 38 : Les dons spirituels, leurs noms et leur signification

## Aperçu des dons spirituels

Ce chapitre aborde le rôle des dons spirituels dans l'église, en soulignant leur nécessité tant pour les membres individuels que pour le corps collectif du Christ. Ces dons contribuent à perfectionner la nouvelle création et à édifier l'église.

## Nature des dons spirituels

Les dons spirituels sont perçus comme distincts des grâces salvatrices. Bien que chaque croyant participe à l'essence du Christ par la grâce, leurs fonctions varient en fonction des dons spécifiques qu'ils reçoivent. Ces dons permettent aux croyants de contribuer au corps du Christ, chacun remplissant un rôle unique.

## Importance des dons spirituels

Bien qu'ils ne soient pas salvateurs, les dons spirituels sont essentiels au fonctionnement et à la croissance de l'église. Le chapitre met en lumière leur importance pour maintenir la vitalité spirituelle de l'église et pour offrir un culte efficace.

## Distinction des grâces salvatrices

Le texte distingue les dons spirituels comme des puissances du monde à venir, en soulignant que leur présence est cruciale pour l'église du Nouveau Testament par rapport aux ordonnances de l'Ancien Testament. Le culte et les ordonnances manquent d'efficacité sans ces dons.

## Mandat biblique pour les dons

Les références scripturaires soulignent l'appel à rechercher et à utiliser ces dons pour l'édification mutuelle et pour glorifier le Christ. Ignorer ces dons peut mener à un culte superficiel et à une vie d'église inefficace.

## Terminologie et description des dons

Les dons sont classés en

## domata

(dons) et

## charismata

(dons gracieusement offerts). Ils sont gratuits et immérités, soulignant l'origine divine et la nature de ces dons.

## Types et répartition des dons

Ces dons sont répartis de manière diversifiée pour répondre aux besoins de l’église, contribuant ainsi à son organisation et à sa santé. Le chapitre décrit les différents types de dons et leurs fonctions spécifiques, mettant en évidence leur importance communautaire.

## Conclusion

Les dons spirituels sont essentiels pour la vie et l'ordre de l'église. Leur mention fréquente dans les Écritures indique que s'engager avec eux est au cœur de l'expérience et de la pratique chrétiennes authentiques. Ignorer leur importance compromet l'essence de l'évangile et l'efficacité de l'église.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('b35cc87c-3c9f-5674-b264-1ea900092908:26', 'b35cc87c-3c9f-5674-b264-1ea900092908', 26, $bl$Chapitre 39 Résumé : Différences entre les dons spirituels et la grâce salvatrice.$bl$, $bl$## Résumé du Chapitre II : Différences entre les dons spirituels et la grâce salvatrice

## I. Introduction

- Ce chapitre explore les distinctions et les similitudes entre les dons spirituels et la grâce salvatrice.

- Il souligne la nature et le rôle des dons accordés à l'église par le Christ.

## II. Accords entre les dons spirituels et les grâces salvatrices

## Origine

: Les deux proviennent du Christ en tant que médiateur et sont des dons pour l'église.

## Source

: Le Saint-Esprit est la cause efficace à la fois des dons spirituels et de la grâce salvatrice.

## Objectif

: Les deux visent le bien de l'église, manifestant la gloire du Christ et édifiant la communauté.

## Générosité Divine

: Les dons et les grâces sont considérés comme des expressions de la grâce de Dieu, destinées au bénéfice du croyant.

## III. Différences entre les dons spirituels et les grâces salvatrices

## Nature des Fruits

: Les grâces salvatrices sont des fruits de l'Esprit étroitement liés à une présence intérieure et durable, tandis que les dons spirituels ne sont pas considérés comme des fruits, mais comme des effets de l'opération de l'Esprit sur les individus.

## Source de Communication

## Chapitre 40 Résumé : Des dons et des offices extraordinaires ; d'abord, des offices.

## Chapitre III : Dons et offices extraordinaires

## Vue d'ensemble des offices extraordinaires et ordinaires

John Owen aborde les dons spirituels liés aux pouvoirs et devoirs ecclésiastiques, en faisant la distinction entre les offices extraordinaires et ordinaires. Les offices extraordinaires impliquent des pouvoirs uniques accordés par le Christ pour des fonctions spécifiques essentielles à l'édification de l'Église.

## Constitution des agents extraordinaires

Un agent extraordinaire est défini par quatre attributs clés :

1. Un appel extraordinaire qui n'a d'égal dans aucune loi humaine.

2. Un pouvoir extraordinaire leur permettant de remplir leur office.

3. Des dons extraordinaires pour exercer ce pouvoir.

4. Des tâches extraordinaires nécessitant un dévouement et un sacrifice intenses.

## Autorité et commission apostoliques

Owen souligne le double appel des apôtres. Leur commission initiale, liée au ministère de Jésus auprès des Juifs, a évolué après la résurrection pour englober toutes les nations. Les apôtres ont reçu une promesse de pouvoir, le droit d'accomplir leurs devoirs, et finalement le Saint-Esprit lors de la Pentecôte, leur accordant les dons nécessaires pour leur ministère.

## Le rôle des évangélistes

Les évangélistes, distincts des apôtres, étaient chargés de prêcher et de confirmer l'évangile, dotés de dons extraordinaires. Leur ministère était vital mais subordonné aux apôtres, avec un pouvoir s'étendant sur toutes les Églises sans être confiné à un seul endroit.

## Continuité et fonction des agents extraordinaires

Owen argue contre la notion d'un office continu des évangélistes, citant l'absence d'un processus formel pour appeler de tels agents après l'âge apostolique. Il soutient que les Églises établies ont le pouvoir de se gouverner et de maintenir l'ordre par elles-mêmes.

## Prophètes dans l'Église primitive

Le rôle des prophètes, un autre office extraordinaire, consistait à délivrer des révélations immédiates du Saint-Esprit et à affirmer la direction de l'Église. Comme les évangélistes, leurs offices étaient temporaires et n'avaient pas de successeurs dans l'Église.

## Distinction des dons extraordinaires

Owen catégorise les dons en trois types :

1. Dons accompagnés d'un office spécifique, comme les prophètes.

2. Dons extraordinaires sans office formel, démontrés par des croyants dans des affaires occasionnelles.

3. Dons ordinaires liés à l'enseignement et à la prédication, garantissant la continuité de l'orientation de l'Église.

## Conclusion : Autorité vs. Pouvoir

Owen conclut que la quête d'autorité sur les Églises par des individus manquant d'appels, de dons ou de devoirs extraordinaires mine la conception originale et l'intégrité de la structure de l'Église et la croissance spirituelle facilitée par les agents extraordinaires de l'Église primitive.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('b35cc87c-3c9f-5674-b264-1ea900092908:27', 'b35cc87c-3c9f-5674-b264-1ea900092908', 27, $bl$Chapitre 41 Résumé : Dons spirituels extraordinaires, 1Cor 12.4-11.$bl$, $bl$## Résumé du Chapitre 41 : Les Dons Spirituels Extraordinaires

## Types de Dons Spirituels Extraordinaires

Les dons spirituels extraordinaires peuvent être classés en deux catégories principales :

1. Dons qui dépassent les capacités humaines naturelles, tels que les miracles et la guérison. Ces dons sont transitoires, offerts aux individus par le Saint-Esprit pour des occasions spécifiques selon la volonté divine.

2. Dons qui améliorent les facultés mentales existantes, tels que la sagesse et la connaissance. Ce sont des attribuations extraordinaires, bien qu'elles ressemblent fondamentalement à des dons ordinaires qui continuent d'être présents au sein de l'église.

## Fondement Scriptural

L'Apôtre Paul détaille ces dons dans 1 Corinthiens 12:7-11, soulignant neuf dons spécifiques, dont la sagesse, la connaissance, la foi, la guérison, les miracles, la prophétie, le discernement des esprits, le parler en langues et l'interprétation des langues. Ces dons sont distribués par le Saint-Esprit selon sa volonté.

## Dons Spécifiques Expliqués

## Parole de Sagesse

: Une capacité divine à défendre la vérité de l'évangile, souvent démontrée par les apôtres face à l'opposition. Cela sert de compétence spirituelle pour une défense efficace de l'évangile.

## Parole de Connaissance

: Une compréhension particulière des mystères de l'évangile, permettant aux ministres d'enseigner l'église et d'édifier les croyants efficacement.

## Foi

: Une assurance audacieuse dans la foi, permettant aux individus de rester fermes dans les épreuves et les défis. Cette confiance est cruciale, surtout en période de persécution.

## Dons de Guérison

: Pouvoirs miraculeux de guérir les malades, considérés comme des signes du royaume de Dieu. Ce don a fourni une preuve tangible de l'autorité et de la compassion du Christ.

## Miracles

: Actes extraordinaires qui servent de signes divins, affirmant le ministère des apôtres et validant leurs enseignements dans un contexte de scepticisme ou d'opposition.

## Prophétie

: À la fois prédictive et révélatrice, ce don permet aux individus de transmettre des messages de Dieu à l'église, contribuant à l'édification spirituelle et à la conversion.

## Discernement des Esprits

: La capacité d'évaluer et de juger la véritable source des messages ou phénomènes spirituels, un don nécessaire pour prévenir la tromperie au sein de l'église.

## Parler en Langues

: Une forme de communication miraculeuse qui a d'abord signifié l'universalité du message évangélique, permettant que des louanges soient déclarées dans diverses langues.

## Interprétation des Langues

: Cela accompagne le don de langues, permettant à l'église de bénéficier des messages transmis par cette parole miraculeuse.

## Conclusion sur les Dons Spirituels

Ces dons extraordinaires ont joué un rôle significatif dans l'église primitive, fournissant à la fois un moyen de confirmer la vérité de l'évangile et une méthode pour édifier les croyants. Bien que ces dons aient été vitaux à leur époque, l'église actuelle s'appuie sur les vérités fondamentales des Écritures et l'orientation continue du Saint-Esprit pour le leadership spirituel et l'édification.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('b35cc87c-3c9f-5674-b264-1ea900092908:28', 'b35cc87c-3c9f-5674-b264-1ea900092908', 28, $bl$Chapitre 42 Résumé : L'origine, la durée, l'utilisation et la fin des dons spirituels extraordinaires.$bl$, $bl$Résumé du Chapitre 42 : L'origine, la durée,

## l'utilisation et la fin des dons spirituels extraordinaires

## Introduction

Le chapitre 42 aborde les dons spirituels extraordinaires accordés par le Saint-Esprit, qui étaient essentiels pour l'église primitive et son ministère, comme le souligne 1 Corinthiens 14. Ces dons ont servi de démonstration de l'exaltation et du ministère du Christ.

## Origines et Durée des Dons Extraordinaires

- Les dons extraordinaires ont été donnés aux apôtres et aux premiers dirigeants de l'église par le Christ lors de Son ascension, en tant que moyen de réaliser la mission de l'Église (Actes 1:8, Éph 4:10).

- Ces dons ont cessé avec la mort des apôtres et des évangélistes originaux, signalant une transition entre le miraculeux et des moyens de ministère plus ordinaires.

## Observations Modernes

- Bien que des dons miraculeux puissent apparaître de temps à autre dans l'histoire, la prolifération de faux miracles au fil du temps a sapé leur crédibilité et nuit à l'évangile.

- Les dons spirituels sont essentiels à l'édification de l'église ; sans eux, les tentatives d'embellir l'église par des cérémonies, des richesses ou du pouvoir mènent à la décadence spirituelle.

## La Nature du Pouvoir de l'Église

- Le pouvoir spirituel doit rester centré sur les âmes et les consciences des croyants, plutôt que sur une autorité externe coercitive.

- L'usage abusif du pouvoir évangélique pour contrôler les comportements par des moyens externes est incompatible avec la mission de Jésus et entraîne une corruption significative de l'église.

## Chapitre 43 Résumé : Des dons ordinaires de l'Esprit

## Chapitre VI : Des dons ordinaires de l'Esprit

## Introduction aux dons ordinaires

Ce chapitre traite des dons ordinaires du Saint-Esprit qui sont associés aux pouvoirs et aux responsabilités de l'Église. Ces dons sont qualifiés d'"ordinaires" pour les différencier des dons extraordinaires tels que la guérison et les miracles. Ils sont significatifs pour le ministère, qui est établi pour le travail de l'Église et qui persistera jusqu'à la fin des temps.

## Le ministère comme un don du Christ

- Le ministère de l'Église est décrit comme un don fondamental du Christ, basé sur Éphésiens 4:7-16, qui décrit les rôles et les objectifs du ministère au sein de l'Église.

- Le don et la fonction du ministère découlent du pouvoir médiateur du Christ et de son souci pour l'Église.

- La grâce mentionnée dans les Écritures se réfère spécifiquement à la faveur ministérielle, et non à la grâce salvatrice.

## La nature et l'importance du ministère

- Le ministère est initié et octroyé par le Christ, soulignant son autorité et sa présidence sur l'Église.

- Les différentes formes de ministère (apôtres, prophètes, évangélistes, pasteurs, enseignants) reflètent la structure de Dieu pour équiper l'Église.

- Le texte critique toute structure ou tout officier ecclésiastique manquant l'approbation du Christ, arguant qu'ils contredisent son autorité.

## L'ascension du Christ et le don de ministère

- L'ascension du Christ est mise en avant comme le moment charnière pour accorder des rôles ministériels et des dons spirituels, symbolisant sa victoire et son autorité.

- Les dons accordés à l'Église par le ministère sont enracinés dans l'humiliation et la résurrection du Christ.

## La continuité du ministère

- Le ministère conserve son autorité à travers les directives du Christ, comme l'illustre l'établissement de l'Église primitive et l'octroi continu de dons spirituels.

- L'Église doit rester fidèle au dessein du Christ dans la nomination des ministres, assurant un lien avec l'autorité divine plutôt qu'avec des institutions humaines.

## Le rôle de l'Église dans la nomination des ministres

- L'Église détient l'autorité de nommer des ministres, mais uniquement sous la direction du Christ et avec son approbation.

- Elle souligne l'importance des dons spirituels et des qualifications, rejetant toute nomination extérieure détachée de l'autonomisation divine.

## Réflexions finales sur les dons ministériels

- L'objectif final du ministère est décrit, en insistant sur l'importance d'aménager l'Église dans l'ordre du Christ et d'éviter la tromperie par des enseignements faux.

- Le chapitre se conclut par des implications pour la vision de l'Église concernant le ministère en tant que don divin qui doit être valorisé et poursuivi avec diligence et piété.

## Corollaires

1. Les ministères non fondés sur le Christ sont invalides.

2. Un manque de dons spirituels entraîne le désordre.

3. L'Église doit apprécier et utiliser le ministère comme un précieux don du Christ.

4. Les ministres doivent prouver leur validité par leur croissance spirituelle personnelle et leur engagement envers leur appel.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('b35cc87c-3c9f-5674-b264-1ea900092908:29', 'b35cc87c-3c9f-5674-b264-1ea900092908', 29, $bl$Chapitre 44 Résumé : Des dons spirituels permettant le ministère$bl$, $bl$## Chapitre 44 : Des dons spirituels permettant le ministère

## Vue d'ensemble des dons spirituels dans le ministère

Ce chapitre aborde le rôle des dons spirituels accordés par le Saint-Esprit aux ministres de l'Église, leur permettant de remplir efficacement leurs responsabilités. Il existe un point de discorde concernant la question de savoir si ces dons sont donnés divinement ou s'ils sont simplement des capacités naturelles développées par l'effort humain.

## Affirmations clés

## Rôle du Saint-Esprit

: Le Saint-Esprit est essentiel pour fournir aux ministres les dons spirituels nécessaires à leur ministère, contribuant à la durabilité et à l'ordre approprié de l'Église.

## Présence du Christ

: La promesse de la présence du Christ est fondamental à l'identité de l'Église, la distinguant des autres assemblées humaines. Sans cette présence, aucune réunion ne peut être véritablement appelée Église.

## Covenant de l'Esprit

: Dieu a établi un pacte garantissant la présence de l'Esprit avec l'Église, essentielle à son existence et à l'efficacité de son culte et de son administration.

## Ministère de l'Esprit

: L'Évangile est caractérisé comme la "ministration de l'Esprit", signifiant que l'administration efficace de l'Évangile repose sur l'habilitation de l'Esprit.

## Continuation promise de l'Église

: L'existence continue de l'Église dépend de l'œuvre de l'Esprit, garantissant sa préservation à travers les générations.

## Soutien scripturaire pour les dons spirituels

## Parabole des talents

: Cette parabole illustre que Dieu confie aux ministres des dons nécessaires au service et à l'édification au sein de l'Église. Il est attendu qu'ils utilisent ces dons avec sagesse.

## Enseignements bibliques

: Divers écrits du Nouveau Testament soulignent que les dons spirituels sont essentiels à la continuité de l'Église et doivent être exercés avec diligence.

## Nécessité et efficacité des dons spirituels

Les dons spirituels ne sont pas optionnels mais cruciaux pour un ministère authentique. Ils permettent aux ministres de fonctionner correctement dans leurs rôles et sont directement liés à la santé et à la croissance de l'Église. Un déclin dans l'utilisation ou la reconnaissance de ces dons conduit à une décadence spirituelle et à un éloignement de la véritable pratique chrétienne.

## Application contemporaine

Aujourd'hui, le Saint-Esprit continue de distribuer des dons parmi les ministres, ce qui est évident à travers leurs diverses expériences et leur efficacité dans le ministère. Toute dépendance uniquement sur les capacités personnelles sans reconnaître le don de l'Esprit est une mécompréhension fondamentale de la dynamique du ministère.

## Conclusion

Les dons spirituels sont une partie indispensable du ministère de l'Église, ancrés dans l'œuvre du Saint-Esprit, et vitaux pour l'existence et le fonctionnement de l'Église. Le chapitre affirme que la présence de ces dons garantit que l'Église reste alignée avec les intentions et les objectifs du Christ.

## Chapitre 45 Résumé : Des dons de l'Esprit en ce qui concerne la doctrine, le culte et la gouvernance.

## Résumé du Chapitre 45 : Les dons de l'Esprit dans la doctrine, le culte et la gouvernance

## Aperçu

Ce chapitre explore les dons spirituels accordés par le Saint-Esprit aux ministres de l'Évangile, mettant l'accent sur leur importance dans la formation d'un véritable ministère et l'accomplissement de ses devoirs essentiels. Il aborde la nature de ces dons et la manière dont ils sont reçus et développés.

## I. Les Dons de l'Esprit

## Nature des Dons

: Les dons spirituels sont des capacités qui permettent de gérer efficacement les administrations de l'Évangile. Contrairement à la grâce sanctifiante, ces dons sont essentiels à l'existence du ministère. Sans dons spirituels, il n'y a pas de ministère.

## Catégories Principales

:

## Doctrine

: Le devoir principal des ministres est la bonne gestion des enseignements de l'Évangile.

1. *Sagesse et Compréhension* : Essentielles pour comprendre et communiquer les vérités bibliques.

2. *Capacité à Interpréter la Parole* : Les ministres doivent interpréter correctement les Écritures, en répondant aux divers besoins de leur congrégation.

3. *Élocution* : La capacité de transmettre l'Évangile avec audace et clarté, sans distractions et fondée sur une compréhension profonde de la vérité de Dieu.

## Culte

: Cela implique des actes de pétition, de confession et de louange dirigés vers Dieu. Cela inclut la manière dont la prière et d'autres formes de culte sont réalisées.$bl$);
