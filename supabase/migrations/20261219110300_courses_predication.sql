-- Cours « Comprendre la Bible » : catégorie course, visibles uniquement dans les disciplines.

insert into public.manual_books (id, title, author, category, description, published, sort) values ('c38ff2a9-6608-50bb-992e-880764e9506f', $bl$L’art de prêcher$bl$, $bl$Ernst Dominique — Institut biblique Logos$bl$, 'course', null, true, 1230)
  on conflict (id) do update set title = excluded.title, author = excluded.author, category = excluded.category, description = excluded.description, published = excluded.published, sort = excluded.sort;
delete from public.manual_chapters where book_id = 'c38ff2a9-6608-50bb-992e-880764e9506f';
insert into public.manual_chapters (id, book_id, number, title, content) values ('c38ff2a9-6608-50bb-992e-880764e9506f:1', 'c38ff2a9-6608-50bb-992e-880764e9506f', 1, $bl$Leçon 1$bl$, $bl$## INTRODUCTION

L'Homilétique est la science et l'art qui gouvernent la préparation et la prédication des sermons. La racine du mot est « HOMELIE » qui signifie discours ou instruction familière sur la religion.

Ce sujet comprend une étude sur les qualités essentielles du Prédicateur; la nécessité urgente de la prédication; l'importance de la préparation particulière de la matière à prêcher; la classification des différents types de sermons, et la présentation effective du sermon.

L'importance du bénéfice réel et permanent que les étudiants recevions de l'étude de ce sujet dépendra de chacun d'eux. Ces principes qui gouvernent l'homilétique seront une aide dans la mesure où on les étudiera et les mettra en application et en pratique. Les mémoriser dans le seul but de passer un examen est une erreur. Une des lois fondamentales de l'enseignement c'est, qu'il n'y a pas d'impression réelle sans une expression correspondante de la part de celui qui enseigne. (Ce qui ne touche pas l'esprit du prédicateur, ne touchera pas non plus le cœur des auditeurs.

Il va sans dire qu'on va chercher, lire et méditer avec prière.

## LES QUALIFICATIONS ESSENTIELLES DU PREDICATEUR

Dans un certain sens, le prédicateur, est son sermon; l'homme est son message: la condition spirituelle du prédicateur détermine, en grande partie, la valeur spirituelle du message chez celui qui écoute. Voir I Thes. 2:3-12 clé Matt. 23:1-12

Un jour on a demandé à un grand Pasteur célèbre, combien de temps il lui a fallu pour préparer le message qu'il venait de donner. Il leur a répondu, 40 ans. » Le message ce n'est pas le travail de quelques heures, mais l'ensemble d'une vie vécue.

I. IL DOIT ETRE REGENERE. Jean 3:3-7.

Oh, que l'on puisse dire que ceci est vrai à l'égard de tous les prédicateurs, mais malheureusement ce n'est pas ainsi. Des centaines de prédicateurs ou de « Pasteurs » proprement dit, bien qu'ils soient intelligents, moraux, éloquents; éduqués, aimables, sincères, et avec inclinations religieuses, ne sont pas nés de nouveau. Par conséquent ils ne peuvent recevoir, comprendre ou impartir les choses spirituelles. I Cor. 2:14*; clé Phil. 4:3; Luc 10:20.

II. II DOIT AIMER LE SEIGNEUR JESUS II Cor. 5:14.*

En dehors de son Amour qui nous presse, notre prédication sera sans profit I Cor. 13:1-3*; Jean 2:15-17. Voyez l'exemple de Christ, Jean 1:31. Psaume 40:8-9. Son amour pour nous le pressait de se donner Lui-même, pour mourir à notre place. Gal. 2:21; clé I Jean 4:19; Romains 5:5.

## III. IL DOIT AIMER LES AMES

Il est possible d'aimer prêcher, sans aimer ceux à qui nous prêchons. Il y a toujours le danger subtil de chercher la publicité, de désirer la louange des hommes qui a détourné plusieurs prédicateurs de leur vocation. Voyez l'exemple de Christ et sa compassion Matt. 15:32; 20:34; Marc 1:41; 6:34. Il faut que nous estimions les hommes à cause de l'estime que Christ leur a accordée. Voir Romains 9:3; I Cor. 9:19-22.

IV. IL DOIT ETUDIER ASSIDUMENT LA BIBLE.

Pour « prêcher la Parole » II Tim. 4:2 il faut que nous la connaissions et ceci ne peut venir qu'en lisant et en étudiant avec soin la Bible. Il nous faut connaître toute la Bible. On peut lire la Bible du commencement à la fin en 54 heures. En lisant 3 chapitres de l'Ancien Testament chaque matin et 2 chapitres du Nouveau Testament chaque soir, on peut lire l'Ancien Testament une fois chaque année et le Nouveau Testament deux fois chaque année

V. IL DOIT ETRE UN HOMME DE PRIERE.

« Celui qui voudrait beaucoup parler aux hommes de la part de Dieu doit parler beaucoup des hommes à Dieu ». Un ministère sans prière est en même temps sans puissance et sans profit. Notez l'exemple de Christ, qu'il nous donne concernant la prière: Luc 9:37-38; Matt. 6:6-15; Jean 17:14-16. Voyez l'insistance de Paul quand il parle de la prière Eph. 1:16-23; 3:14-19; Phil. 1:4; Col. 1:12; I Thes. 1:2. etc....

VI. IL DOIT ETRE PUR QUANT A SA VIE Esaïe 52:11.

II Tim. 2:19-21. La prééminence demande la prudence. Le prédicateur doit donner un bon témoignage dans le milieu domestique, social, commercial et ecclésiastique dans lequel il vit. « Prenez garde à votre caractère, et Dieu gardera votre « réputation ». Phil. 2:15-16; I Pierre 2:11-12; I Thess. 5:22.

VII. IL DOIT ETRE CAPABLE POUR CE TRAVAIL.

1. Du point de vue spirituel, Il doit être appelé et préparé par le Seigneur pour ce travail. Tous les prédicateur n'ont pas les dons examinés plus haut voir Eph. 4:8-13. On doit désirer le don, et lorsqu’on le reçoit il faut que Dieu le développe pour le service I Cor. 12:31; II Tim. 1:6. Il y a une conséquence tragique à négliger ce don et ainsi perdre la capacité donnée par Dieu I Tim. 4:4; Col. 4:17; Actes 20:24. Ceux que nous n'employons pas nous les perdons.

2. Du point de vue physique. La prédication demande un grand effort de la part du prédicateur d'où la nécessité d'avoir une bonne santé. III Jean 2. Dieu nous a donné un corps et il nous faut soigner ce corps veiller à ce que nous faisons de notre corps, à ce dont nous nourrissons notre corps, à la façon dont nous nous vêtons et aux lieux ou nous menons notre corps. Il faut éviter deux extrêmes: d'une part craindre de nous en servir et d'autre part en abuser.

3. Du point de vue mental: Un « esprit de force » est nécessaire. II Tim. 1:7. On a décrit un fanatique comme une personne qui accorde trop de valeur aux choses de second ordre au lieu d'insister sur les plus importantes. La vigilance mentale est essentielle pour le prédicateur.

4. Du point de vue de l'instruction: Ne pas avoir beaucoup d'instruction au temps de la conversion n'est pas une disgrâce, mais rester délibérément à ce niveau est inexcusable. Le prédicateur doit chercher à s'éduquer autant que possible. Il doit lire beaucoup de bonne littérature, écrire autant qu'il peut, et accueillir les critiques concernant son emploi de la grammaire de se propre langue, sa prononciation et ses expressions. L'œuvre du Seigneur ne souffre pas la médiocrité. Cherchons donc la sagesse qui vient du Seigneur, de la part de Dieu, et n'employons les moyens que Dieu nous a donnés pour augmenter notre connaissance, et nous préparer mieux pour l'œuvre à laquelle il nous a appelés II Tim. 2:15; Jér. 48:10; Jacques 1:5-7 ; 3:17.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('c38ff2a9-6608-50bb-992e-880764e9506f:2', 'c38ff2a9-6608-50bb-992e-880764e9506f', 2, $bl$Leçon 2$bl$, $bl$## LA NECESITE DE LA PREDICATION

Voyons pourquoi la Bible attache une telle importance à la prédication de la Parole de Dieu.

I. La Prédication est le moyen ordonné par Dieu pour répandre l'Evangile. Lisez soigneusement et avec prière Romains 10:9-17. Notez l 'ordre: il invoque le Seigneur, parce qu'il a cru. II a cru parce qu'il a entendu la Parole, il a entendu parce qu’il y avait un prédicateur, et le prédicateur a prêché parce qu'il a été envoyé. Notez aussi l'exhortation de Christ Matt. 28:18-20. Remarquez les quatre « tout », toutes, tout, tous clé Marc 16:15-16. Observez dans les Actes comment les disciples ont pris à la lettre la Parole de Christ Actes 8:1; 11:14, 19-21; 13:2; etc...

Voici quatre mots traduits par « prêcher ».

1. Keruso - de proclamer comme un hérault. Le mot a été employé pour la proclamation publique de l'Evangile Matt. 11:1; Marc 1:4; 3:14; 16:20; Romains 10:15. I Pierre 3:19.

2. Euaggelizo - de raconter la bonne nouvelle Matt. 11:5; Luc 4:18; 7:22; I Cor. 1:17; Gal. 1:8; Héb. 4:2 etc...

3. Kataggello - annoncer parfaitement Actes 4:2; 13:38; 15:56; Col. 1:28.

4. Laleo - parler Marc 2:2; Actes 11:19; 14:25.

Par tous ces moyens nous pouvons « prêcher » la Parole.

## II La prédication est un témoignage des faits de l'Evangile

Dieu veut que les gens sachent ce que Son Fils a fait I Jean 1:9; Actes 1:8 clé Jean 15:27. Un témoin est celui qui raconte ce qu'il a vu, entendu, ce qu'il sait au sujet d'un fait.

L’Evangile est aussi un témoignage pour tous ceux qui l'entendent Matt. 24:14. Il peut témoigner pour ou contre une personne. Voyez Jean 12:47-48 clé II Cor. 2:15-17. Devant le Grand Tribunal de Dieu il n'y aura pas un manque de connaissance Matt. 12:41-42.

L'Evangile n'est pas une offre de la part de Dieu mais une révélation de la part de Dieu, qu 'on doit croire et à laquelle on doit obéir II Cor. 4:2; l Cor. 15:1-3. Ce ne sont pas de bons conseils mais c'est la bonne nouvelle. Etudiez les sermons qui se trouvent dans les Actes comme preuve de ceci Actes 2:14-36 voyez v. 32 Actes 4:8-12 notez vv. 12; 10:34-43.

III. La prédication de la Parole de Dieu est ce qui suscite la foi chez celui qui écoute.

Romains 10:17 La foi présuppose toujours une révélation antérieure. Voyez le langage de la foi Actes 27:25. La foi n'a aucune vertu en elle-même. Elle doit avoir un objet. Nous ne sommes pas sauvés à cause de la foi mais par la foi. I Thes. 2:13; Rom. 1:5; Héb. 4:2. Le devoir du prédicateur est de prêcher la Parole de Dieu en s'appuyant sur Dieu et sur la puissance du Saint-Esprit, puis de laisser le soin des résultats à Dieu. Ezech. 3

## IV. La prédication de la Parole, selon le plan de Dieu est le moyen offert pour la régénération de

tous ceux qui croient. I Pierre 1:23-25

Les Ecritures sont vivantes, elles donnent la vie et la soutiennent. Héb. 4:12; Eph. 1:13; Jac. 1:18; Actes 15:7-8. Il est merveilleux de penser que vos lèvres et les miennes peuvent être l’instrument honoré par Dieu pour gagner les âmes à Christ!

V. La prédication est le moyen par lequel celui qui écoute est fortifié dans foi. Col. 1:28-29 clé II Tim. 3:16-17. Remarquez les sept buts de la Parole de Dieu. Notez aussi les quatre buts du ministère donné par Dieu: La croissance des saints; l'œuvre du ministère et de l'édification du corps ce Christ. Eph. 4:12; II Tim. 2:2.

## VI. La prédication est la responsabilité solennelle de tous ceux qui en ont reçu le don. Tous les

enfants de Dieu sont des témoins (I Pierre 3:15) mais tous n'ont pas été appelés à prêcher en public. Pour ceux qui ont reçu ce don, la prédication devient une nécessité à laquelle il faut obéir. (I Cor. 9:16), un devoir sacré qu'il faut remplir. (I Tim. 1:11) et une dette qu'il faut payer (Rom. 1:14). Il est tristement possible pour une personne de faillir à son devoir solennel de remplir son ministère. (Actes 20:24). Notons plusieurs raisons pour lesquelles on peut faillir...

a. La crainte des hommes Proverbes 29:25. Celui qui prêche la vérité n'est pas toujours populaire, donc, plusieurs l'évitent, recherchent la faveur des hommes et se complaisent en eux-mêmes. Gal. 1:10; Rom.15:1-3 clé I Thes. 4:1.

b. La paresse. Ce que l'étude peut coûter: de « sang, transpiration et larmes » en amène beaucoup à prendre le chemin le plus facile et ils cachent leur lumière sous un boisseau Matt. 5:15. Mais comparez avec les paroles de Christ, Jean 9:4; Jean 15:20; I Cor. 15:58.

c. L'ambition personnelle. On est si occupé à chercher ses propres intérêts que l'on néglige l'affaire la plus importante qui soit au monde voyez Luc 2:49; Rom. 12:11. William Carey a dit « Mon affaire est de prêcher l'Evangile et je fais mon métier pour payer les frais ».

d. L'excuse « Je n'ai pas de don ». Ces personnes ne réalisent pas qu'elles doivent développer leur don, si elles veulent s'en servir. Elles peuvent parler de leurs affaires, de leurs automobiles, etc.. mais ne peuvent parler de Christ et de son oeuvre. Voyez Matt. 12:34.

e. Le péché non confessé dans la vie. Celui-ci empêche la prière, Psaumes 66:18, mais c'est aussi un empêchement au service effectif Ps. 51:11-15.

## VII. La prédication afin d'être effective, doit toucher la personnalité entière de l'homme. L'homme

manifeste sa personnalité au moyen de ...

a. Son intelligence ou son intellect: C’est l'élément qui permet à l'homme d'acquérir, de retenir et ce faire part de sa connaissance.

b. Ses émotions: Par lesquelles il réagit devant ce qu'il sait.

c. Sa volonté: Qui l'aide à préciser et à accomplir sa détermination. Le prédicateur doit avoir comme but; d'abord d'éclairer l'intelligence de son auditeur par une présentation claire de la vérité. Il doit chercher ensuite à stimuler ses émotions en montrant la personne et le sacrifice substitutif de Christ, ainsi que son atrocité et les conséquences du péché. Il faut enfin faire appel à sa volonté en lui demandant, au nom de Christ: une soumission sans condition aux exigences de Christ, une acceptation de Christ comme son propre Sauveur, et une reconnaissance de Christ comme le Seigneur de sa vie.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('c38ff2a9-6608-50bb-992e-880764e9506f:3', 'c38ff2a9-6608-50bb-992e-880764e9506f', 3, $bl$Leçon 3$bl$, $bl$## DEFINITION D'UN SERMON

« C'est une forme de discours sur une vérité biblique, destinée à sauver ou à édifier celui qui écoute ». « Un discours qui est dit en faveur de, et au nom de Dieu ». « Ce qui est le résultat d'une union de le vérité avec la connaissance, amenée à la perfection par la méditation et présentée dans la beauté de la diction ». Peut-être la meilleure définition est celle du Dr. Phelps qui l’exprime ainsi: « Un sermon est une prédication adressée à l'esprit populaire, basé sur une vérité biblique et traitée avec soin en vue de persuader ». Examinons ces cinq points:

I. La prédication est adressée oralement. C'est-à-dire qu'elle n'est pas lue par le prédicateur mais qu'elle doit être prononcée. Ceci demande alors un accent distinct et une énonciation claire, afin que tous puissent entendre et comprendre. Voyez Néhémie 8:8.

II. La prédication est adressée à l'esprit populaire. C'est-à-dire qu'elle doit être compréhensible au commun des gens. Les paroles doivent être faciles à comprendre. On a souvent (dit « 'Les mots profonds et difficiles à comprendre ne sont que des sépulcres dans lesquels les hommes cachent leurs pensées médiocres.

III. La prédication doit être fondée sur la vérité contenue dans la Bible, et non sur la plus récente découverte scientifique ou sur une phrase politique ou un roman sensationnel ou un caractère national célèbre.. le prédicateur doit annoncer « tout conseil de Dieu » Actes 20:27; Jér. 23:28; I Cor. 2:1-5. Le prédicateur n'est pas un conférencier qui parle sur des sujets profanes mais un héraut qui annonce les richesses incompréhensibles de Christ, Eph. 3:8. Il n'est pas envoyé pour reconstruire la société mais pour la régénérer La prédication dans sa relation avec la Parole de Dieu est comme la plume avec la flèches; c'est la prédication qui dirige la Parole vers son but.

IV. La prédication doit être préparée avec soin. Le passage de l'Ecriture choisi doit être soigneusement examiné, complètement analysé, expliqué, illustré et appliqué d'une façon méthodique, intelligente et édifiante. Ceci demande le concours de trois choses: la rhétorique, la grammaire et la logique. La rhétorique s'occupe de l'utilisation de la matière, du choix, de l'adaptation et de l'arrangement des expressions. La grammaire concerne l'emploi des mots avec lesquels le message est transmis. La logique nous apprend à raisonner juste et à rassembler des arguments dans leur suite normale.

V. La prédication a pour but de persuader. Le but de chaque sermon est de persuader celui qui écoute afin qu’il accepte et obéisse à la vérité présentée. On a dit que le sermon est comme un pont qui traverse le gouffre qui sépare l'ignorance de la connaissance, L'indifférence de l'intérêt, la quiétude de l'anxiété, l'incrédulité de la foi et l'inaction de la décision. Le but du prédicateur est de permettre à ses auditeurs de traverser ce gouffre par le moyen de son sermon et de les amener de l'autre côté. L'approche du pont est l'introduction du sermon, le pont lui-même est le sermon, ses points principaux jouant le rôle des piliers qui soutiennent le pont, et la conclusion du sermon qui doit amener l'auditeur de l'autre côté du gouffre.

## LA STRUCTURE DU SERMON

Il y a cinq parties proprement dites dans un sermon: le texte, le thème, l’introduction, la discussion avec les divisions et les points différents constituant le corps de la prédication, la conclusion ou l'application.

Nous allons, maintenant considérer ces cinq points séparément.

1. Le Texte. La racine de ce mot est « Textus » qui signifie quelque chose tissé. Voyez le mot « contexture ». Toute partie de la Bible choisie comme sujet de la prédication est appelée le « Texte ». elle peut consister en une partie d'un verset, tout le verset ou plusieurs versets. La prédication se compose de l'exposé du texte: La nécessité du texte:

a. Il donne l'autorité au message et honore la Parole de Dieu.

b. Il limite le prédicateur à son sujet.

c. Il donne l'unité au sermon, en présentant une pensée complète.

d. Il prépare l'auditeur à la discussion. Il joue le rôle du dossier d'un avocat.

e. Il assure la variété dans la prédication. Ce ne sont sans doute jamais les textes qui font défaut.

2. Le Choix d'un Texte.

a. Soyez sûr que le récit du texte est inspiré. Par exemple l'auteur de la Genèse nous a donné un récit inspiré de ce que Satan a dit dans Gen. 3:4; « Vous ne mourrez point ». Malgré que les paroles de Satan ne l'étaient pas. Une grande partie des affirmations des amis de Job se trouve dans la même catégorie Job 42:7. De même nous voyons que beaucoup de paroles du livre de l'Ecclésiaste, qui regarde toutes choses « sous le soleil » sont du même ordre. N'attirez jamais l'attention des auditeurs inconvertis sur les soi-disant erreurs provenant des copistes en disant « On devrait traduire ce texte ainsi ». Cela provoque des doutes dans l'esprit des auditeurs.

b. Le texte doit présenter une pensée complète. Il doit avoir un verbe et un sens complet par luimême.

c. Evitez les textes étranges. Un prédicateur qui prêchait à l'enterrement d’un garçon mordu par un chien enragé prit la première partie de Phil. 3:2 « Prenez garde aux chiens ».

d. Faites attention de ne pas choisir des textes difficiles à exposer, si vous n'en êtes pas capable. Gardez-vous de telles difficultés.

e. N'ayez pas peur de choisir des textes familiers et bien connus « Le puits est profond », et on n'a pas dit le dernier mot concernant ces textes.

f. Evitez un texte dont l'interprétation ne vous est pas claire parce qu'il vous sera difficile d'éclairer les auditeurs si vous ne voyez pas la lumière vous-même à son sujet.

g. Choisissez seulement les textes qui constituent un vrai appel à votre cœur.

h. Il faut penser à l'auditoire aussi en choisissant un texte.

3. L'interprétation du texte. Par là, on veut dire « La façon de saisir la pensée de l'écrivain ».

Lorsqu'on la possède, l'interprétation est claire. Voici quelques règles pour l'interprétation. Il faut interpréter honnêtement. Il ne faut pas changer le texte pour l'accorder avec notre point de vue. Faites attention à vos « donc » et à vos « c'est pourquoi ». Il faut interpréter texte selon le contexte. Un texte sans contexte est un prétexte. Interprétez le texte selon la lumière et les renseignements des langues originales. Employez une concordance. Souvenez-vous des problèmes des coutumes, de la géographie et de l'histoire de la Bible. Interprétez le texte selon l'enseignement de toute la Bible. Aucune doctrine ne repose sur un texte isolé mais s'appuie sur tous les textes de la Parole de Dieu concernant ce sujet II Pierre 1:20-21. Interprétez le texte selon son enseignement typique I Cor. 10:1-11; Rom. 15:4. Selon sa signification à l'égard de toutes les dispensations Phil. 1:10; II Tim. 2:15. En résumé, il faut interpréter le texte sur la base des méthodes de Dieu en le considérant avec ses hommes à travers tous les siècles de l'histoire.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('c38ff2a9-6608-50bb-992e-880764e9506f:4', 'c38ff2a9-6608-50bb-992e-880764e9506f', 4, $bl$Leçon 4$bl$, $bl$## I. LE THEME OU PROPOSITION DECLARATIVE

1. La définition. On appelle thème d'un sermon la vérité le plus frappante du texte. Il y a peut-être d'autres vérités contenues dans le texte ou le passage choisi, mais le thème représente celle que vous voulez exploiter pour laisser impression sur vos auditeurs. Le thème apparaît ainsi comme une condensation du sermon, tandis que le sermon est le développement du thème. Le thème, proprement dit, doit limiter l'ampleur du sermon, quant au nombre des idées mises en valeur.

2. Les méthodes pour découvrir le thème: Deux méthodes principales sont employées.

a. La logique. Avec cette méthode la pensée complète du texte est exprimée dans une phrase qui contient un verbe, réel ou sous-entendu. Voyez les exemples donnés. Ses avantages sont évidents: parce qu'elle donne une unité à la pensée et elle aide à penser clairement et d'une façon suivie. Elle donne de la liberté et de la variété dans la manière de traiter le sujet.

b. La rhétorique. Par cette méthode la pensée principale du texte est exprimée sans pour cela prendre la phrase complète.

II. L'INTRODUCTION: C'est la partie du sermon qui conduit à la discussion.

1. Son But: Ses avantages sont évidents.

a. Elle réveille l'intérêt. Il est maladroit d'aborder brutalement le sujet. II est plus logique et naturel de gagner premièrement l'attention de l'auditoire.

b. Elle prépare l'auditoire à une meilleure compréhension du message. Elle joue le rôle. d'une échelle par laquelle l'auditoire s'élève au niveau de réflexion le plus élevé.

c. Elle dispose favorablement l'auditoire. L'introduction, permet de créer une impression favorable chez celui qui écoute et de gagner sa confiance et sa bienveillance.

2. Son Importance. Votre introduction gagnera ou éloignera votre auditoire. Si elle ne peut le gagner voue serez comme « celui qui parle en l'air ». I Cor. 14:9 et votre sermon sera vain.

3. Quelques suggestions à l'égard de l'introduction. Elle doit être directe et conduire naturellement à la discussion.

a. Elle ne doit pas promettre plus que le prédicateur peut donner.

b. Elle doit être simple; sans affectation, sans ostentation et sans formalisme. c Elle doit être variée; l'emploi du même type d'introduction pour chaque sermon deviendrait monotone.

d. Elle doit être courte, Venez-en au sujet aussi vite que possible.

4. Les sources de l'introduction. Où peut-on trouver la matière et les illustrations pour cette partie du sermon? On peut l'obtenir des mots du texte ou du livre dans lequel celui-ci est puisé, ou par une comparaison avec les autres versets qui font allusion au même thème ou encore utilisant une comparaison ou un contraste. On peut faire appel aux coutumes bibliques ou a une image qui illustre le texte. Parfois on se servira d'une histoire profane ou de l'histoire locale. Ou bien encore se sont les citations d'un poète ou d'un cantique ou une question essentielle qui seront employées. La variété évite la monotonie.

III. LE DEVELOPPEMENT ET LES DIVISIONS DU SERMON.

1. Définition: Le développement est cette partie du sermon qui présente la vérité contenue dans le texte et exprimée dans le thème. Il y a en général plusieurs points par lesquels le développement progresse. Ces points sont pour le texte ce qu'est le squelette pour le corps. Le sermon est comme un édifice que le prédicateur désire construire dans l'esprit de ses auditeurs. Il doit premièrement en dessiner le plan et ensuite développer et compléter celui-ci.

2. L’avantage de ces divisions est évident. Dieu est un Dieu d'ordre. Il a fait en ordre l'esprit des homes, donc, une présentation nette est indispensable pour aider celui qui écoute à mieux comprendre le sermon.

3. Les règles qui gouvernent ces différentes parties. Chacune doit être distincte et non une répétition de la première. Il doit y avoir du mouvement et une progression. Le grand danger est d'avoir plusieurs petits sermons dans un seul sermon au lieu de préciser par chaque point un aspect du thème.. Allez du négatif au positif, de l’abstraction au concret en épuisant progressivement le thème.

4. Les méthodes pour préciser ces différents points. Il y a au moine trois moyens. La distinction des propositions c'est la forme logique. L'étude des phrases c'est la méthode rhétorique et enfin par les questions, c' est la forme interrogative.

a. Une proposition est une constatation claire du fait rapporté par le texte. Ainsi chaque point a un rôle important à jouer. Il doit donc y avoir, une progression dans les idées, des moins important et des moine frappantes au plus importantes et aux plus frappantes, chaque point cherchant à ajouter sa contribution à l’exploitation du thème afin de convaincre celui qui écoute.

b. Une phrase. Qui peut n'être pas tout a fait complète avec verbe; etc...L’exemple: l'Amour de Dieu.

c. Une question. Chaque méthode pour préciser ces différents points a sa valeur, mais la première est la meilleure, parce qu'elle permet au prédicateur de mettre clairement son thème en valeur.

5. Comment conduire un développement ! Il y a deux façons: expliquer ou observer. Toutes les deux possèdent une valeur et doivent être employées

6. La conclusion ou l'application. On doit le préparer très soigneusement comme l’introduction parce que le message est efficace dans la mesure seulement ou la conscience et le cœur sont touchés.

## IV. LA MANIERE DE PRESENTER LE SERMON

1. On peut le lire. C’est une méthode pauvre qui manque de spontanéité, mais c'est mieux que rien.

2. On peut le mémoriser et le donner de mémoire. Cela demande un grand effort de la mémoire et devient trop facilement quelque chose d’artificiel.

3. Il peut, et il doit être donné sous l’impulsion du moment. Il doit être soigneusement préparé mais on ne doit pas faire l'effort de répéter mot à mot du manuscrit. Cette méthode laisse le prédicateur libre d'employer les idées qui lui viennent alors qu'il proclame le message que Dieu lui a inspiré.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('c38ff2a9-6608-50bb-992e-880764e9506f:5', 'c38ff2a9-6608-50bb-992e-880764e9506f', 5, $bl$Leçon 5$bl$, $bl$## LES TYPES DE SERMONS

Il y a plusieurs méthodes pour prêcher et chacune a ses avantages. Paul se servait de méthodes variées. Actes 17:3 « il expliquait » les Ecritures. Actes 17:3 « il formulait », c'est-à-dire qu'il présentait une démonstration claire de la vérité offerte comme argument. Actes 17:2 « il discutait », c'est-à-dire qu'il employait la logique qui est la base de la connaissance des faits; Actes 26:28; 28:31 « il persuadait », c'est-à-dire qu'il portait ses auditeurs à croire et il convainquait leur volonté. Actes 28:31 « il enseignait ». Jésus-Christ employait de nombreuses méthodes pour donner à ses auditeurs les leçons qu'il voulait leur apprendre: des paraboles, des leçons de choses, des histoires, des questions, des miracles et aussi son propre exemple et déclarations précises. Beaucoup de méthodes mais un seul but: gagner celui qui écoute la vérité.

## I. LE TEMOIGNAGE PERSONNEL

Cette méthode est la plus facile pour le jeune chrétien qui débute dans le travail de prédication et Christ Lui-même l'utilisait. Voir Marc 5:19. Cette méthode est importante car personne ne peut contre dire l'expérience personnelle concernant la grâce de Dieu et la réalité de la puissance de régénération. On peut douter de la vérité des doctrines de la Parole de Dieu mais on ne peut douter de l'expérience personnelle.

Paul se servait beaucoup de ses expériences personnelles et cinq fois il s'est référé à son expérience Actes 9, 22, 26; Galates 1; Philippiens 3 et I Tim. 1:12-17. Chaque prédicateur doit rendre témoignage personnel quand il se tient devant un auditoire pour la première fois; il doit au moins témoigner que Christ est pour lui une réalité.

Le monde reconnaît la valeur d'un témoignage personnel; par exemple, les journaux sont remplis de témoignages qui attestent de l'efficacité de tel ou tel médicament ou parlent de ses avantages.

Quand on rend témoignage on doit éviter toute exagération ! On doit rendre témoignage d'une façon simple, humble et sincère et donner les circonstances dans lesquelles on s'est converti. Par son témoignage la personne doit montrer comment elle a réalisé son besoin, comment elle s'est confiée dans le Seigneur et comment elle l'a accepté par la foi.

Soyez prudent et ne pensez pas que chaque personne doit faire exactement la même expérience que vous. Nous sommes tous différents les uns des autres. Notez les quatre moyens pour venir à Christ dans Jean 1. Chaque homme doit faire l'expérience particulière de la puissance salvatrice de Christ. Il va sans dire que notre témoignage doit toujours être approprié et dynamique. Si Christ ne fait rien pour nous aujourd'hui, il est inutile de raconter ce qu'il a fait pour nous il y a 40 ans. Le témoignage a plus de valeur lorsqu'on marche en communion avec Dieu et que l'on fait l'expérience de la joie que reçoivent ceux qui font Sa volonté.

## II. LE SERMON D'EXPOSITION

Par ce terme on désigne l'exposé clair d'un passage ou d'un texte de la Parole de Dieu. En général on choisit un passage qui contient une pensée centrale ou un thème. Tous les versets de ce passage sont exposés par rapport au thème, afin de présenter un exposé complet et cohérent. Il est facile de voir les avantages de cette méthode car elle permet d'exposer ainsi l'ensemble de la Parole de Dieu. Des versets qui en général seraient négligés et des sujets qui autrement seraient évités sont ainsi mis en lumière et on peut comprendre leur relation exacte avec l'ensemble de la Parole de Dieu.

Prenons un passage et voyons comment on peut le considérer du point de vue de l'exposé. Lisez avec soin Hébreux 13:20-21. Après avoir lu ce passage plusieurs fois en nous posant la question « quelle est la pensée centrale du passage? » nous arrivons à la conclusion que « le désir suprême de Dieu est que son peuple vienne à la maturité spirituelle ». Ceci semblé être la signification de ces versets.

Maintenant, résumons cette pensée centrale afin de choisir un titre du sermon. (Plusieurs viennent à l'esprit) « La Bénédiction Divine », « Le Désir du Dieu de Paix », « La Vie Qui Plaît à Dieu », etc...

Maintenant étudions les principales divisions de ce passage. Elles ne doivent pas être forcées ni artificielles. Chaque passage a ses divisions naturelles; plus nous l'examinerons, plus les divisions nous deviendront claires, Quand on a bien noté les divisions, on découvre qu'a son tour chaque division peut être divisée jusqu'à ce qu'on obtienne le plan du sermon; ensuite il ne reste qu'a paraphraser.

Maintenant recherchons ces divisions dans nos propres mots, sous la forme d'une série de propositions ou de constatations des faits. Par exemple, si on choisit le titre du passage (Hébreux 13:20-21) « Le Dieu de Paix » on peut commencer en disant ....

1. Il est le Dieu qui désire la paix.

2. Il est le Dieu qui a fait la paix.

3. Il est le Dieu qui proclame la paix.

4. Il est le Dieu qui donne la paix.

5. Il est le Dieu qui maintient la paix.

Employez cette méthode pour chaque division principale et vous découvrirez que vous avez assez de matière pour le sermon. Aussitôt que vous avez le plan vous pouvez commencer à préparer le sermon. Ainsi vous pouvez être sûr que votre sermon sera vivant et cohérent. Employez le temps que vous avez pour préparer de tels plans. L'expérience apporte la perfection.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('c38ff2a9-6608-50bb-992e-880764e9506f:6', 'c38ff2a9-6608-50bb-992e-880764e9506f', 6, $bl$Leçon 6$bl$, $bl$## LES TYPES DE SERMONS (continué) III. LE SERMON « TEXTUEL »

Ce type de sermon, comme son nom l'indique, est basé sur un verset ou une série de versets, ou simplement sur une partie de verset. Le texte ou les textes doivent être examinés soigneusement, et une fois le thème découvert, ils doivent être analysés et exposés en rapport avec le contexte. C. H. Spurgeon avait cette méthode en faveur; il faut lire ses sermons pour être éclairé sur cette méthode particulière. Le sermon textuel a beaucoup d'avantages. Premièrement, il met l'auditoire en contact direct avec les Ecritures, et ceci donne de l'autorité au message I Cor. 2:13. Si le texte est alors bien développé, le prédicateur est obligé de se concentrer sur la vérité importante et principale du thème, et ainsi il ne s'égarera pas. L'auditoire peut retenir un texte ou un verset de la Bible plus facilement qu'un long passage. Un des dangers du sermon textuel est de manquer d'unité. On peut éviter cela par une préparation soigneuse du message; mais le principal danger est, pourtant, d'interpréter le texte sans aucune référence à son contexte; une fausse conclusion en est souvent le résultat, et l'auditoire est ainsi trompé quant à l'enseignement du verset. Comme une pierre précieuse est mise en valeur par sa monture, ainsi un texte de la Bible, vu en relation avec sa monture, brille et étincelle de la lumière divine.

Supposons que nous prenions comme texte Actes 13:38-39. Après l'avoir examiné soigneusement, nous pouvons énoncer le thème de la façon suivante: « la prédication du pardon des péchés, par Christ, est le résultat de la justification de tous ceux qui croient ». Le titre, alors, peut être « Le Pardon des Péchés ». Dans l'introduction nous pourrons dire quelques mots au sujet des circonstances dans lesquelles Paul a prononcé cette phrase. Les principales divisions de ce texte sont assez facilement trouver. En effet, plus on se concentre sur les mots du texte, plus ces divisions deviennent claires.

1. Le pardon des péchés est proclamé « sachez donc, hommes frères ». On peut parler du désir qui est dans le cœur de Dieu de faire connaître 1'Evangilé aux hommes. Clé Rom 10:14,15; Marc 16:15; Esaïe 45:19; Actes 26:15-19

2. Le pardon du péché a été procuré. « C'est par Lui (Christ) ». Dans cette division plusieurs idées sont suggérées:

1) C'est dans ce but que Christ est venu dans le monde. Matt. 1:21; Marc 10:45.

2) C'est dans ce but que Christ est mort. Esaïe 53:5,6; I Pierre 2:24; II Cor. 5:21.

3) C'est dans ce but que Christ est ressuscité et que Christ est monté au ciel. Actés 3:24

3. Le pardon du péché est proposé. « Le pardon...vous est annoncé ». Non seulement ce pardon sans prix a été procuré par la Personne et par l'Oeuvre de Christ, mais Dieu, en effet, commande à ses serviteurs de l'offrir à tous les hommes, partout.

4. Le pardon du péché est personnel. « vous » à tous, à chaque individu. Nous pouvons constater ici que:

1) tout péché est personnel, car il est commis contre Dieu. Ps. 51:6 « J'ai péché contré TOI seul »; Osée 7:2; Amos 5:12.

2) le salut est personnel. Dieu ne sauve pas en série! Il sauve l'individu: Luc 7:48 « TES péchés te sont pardonnes.

5. Le pardon du péché est conditionnel « quiconque croit » il y a certaines conditions attaché à cette offre du salut.

1) quiconque croit à son état de perdition

2) quiconque croit que le sacrifice de Christ est suffisant pour lui

3) quiconque croit en Christ, en le recevant définitivement, comme son Sauveur personnel et en le reconnaissant comme son Seigneur.

6. Le pardon du péché est pour le présent. « est justifié » ou déclaré juste. Sous cette division on pourra ajouter d'autres textes qui éclaireront le salut du croyant. I Jean 2:12; Eph. 2:8-11; I Cor. 6:11; I Jean 5:13; Jean 5:24; etc. . . Voila la nécessité d'une bonne mémoire!

7. Le pardon du péché est total « de toutes les choses »!

1) le passé - le pardon total

2) le présent - la paix

3) le futur - la gloire

En conclusion ces faits peuvent être résumés et appliqués à chaque personne de l'auditoire. Prenez un texte comme Jean 3:16, voyez si vous pouvez trouver le thème, donner un titre et le diviser et subdiviser dans Ses divisions naturelles.

Il est possible de prendre plusieurs textes, contenant chacun une référence au même sujet, et ou peut être répété le même mot ou la même phrase. Maintenant ces textes peuvent être combinés pour présenter un message qui enseignera l'Evangile ou édifiera les croyants.

Prenez par exemple les versets des Psaumes, qui contiennent des références sur l'homme dit « béni » de Dieu. Nous pouvons donner comme titre au sermon « l'homme béni » et voir qu'il est (1) un homme choisi. Psaume 65:5 (2) un homme qui craint Dieu. Psaume 128:1 (3) un homme pardonné Psaume 32:1-2 (4) un homme obéissant Psaume 119:1-2 (5) un homme discipliné. Psaume 94:12. Ou bien, prenons le mot « venez » comme Christ l'a employé et donnons au sermon le titre « les appels de Christ » (1) l'appel au salut Matt. 11:28 (2) l'appel de révélation Jean 1:39 (3) l'appel de satisfaction Jean 7:32 (4) l'appel de communion Jean 21:11 (5) l'appel de renonciation Marc 10:21 (6) l'appel de restauration Marc 6:31 (7) l'appel de glorification Matt. 25:34.

Maintenant prenons la phrase « l'amour de Christ » qui se répète cinq fois dans le Nouveau Testament. Il se manifeste sous les aspects suivants: (1) c'est un amour qui nous presse II Cor. 5:14;

(2) c'est un amour qui se sacrifie; (3) c'est un amour qui nous laisse un exemple; (4) c'est un amour qui nous éduque; Eph. 3:19; (5) c'est un amour qui est infini Romains 8:35

Cette méthode aide beaucoup le débutant, qui peut-être, ne pourrait pas prêcher avec un seul texte, mais qui peut en employer plusieurs à la fois. C'est avec cette méthode que l'évangéliste D. D. Moody a commencé son ministère.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('c38ff2a9-6608-50bb-992e-880764e9506f:7', 'c38ff2a9-6608-50bb-992e-880764e9506f', 7, $bl$Leçon 7$bl$, $bl$## LES TYPES DE SERMONS (continué) IV. LE SERMON « TOPIQUE »

Une fois encore le nom explique le genre. Avec cette méthode on choisit un topique de la Bible et tous les textes bibliques qui aident à éclairer le sujet sont recherchés. On les examine dans leur suite logique en relation avec le topique. Le topique est comme un fleuve dans lequel se jettent toutes les petites rivières. L'avantage de ce mode de prédication réside dans le fait que le prédicateur et ses auditeurs peuvent saisir le sujet biblique dans son ensemble. L'auditoire est impressionné par l'unité et l'harmonie de la révélation divine, et le sujet est examiné à fond en faisant appel aux différentes parties de la Bible. Cela va sans dire, cette méthode nécessite une pleine connaissance des Ecritures. L'inconvénient de cette méthode c'est que le nombre de sujets est plus ou moins limité, et tôt ou tard, le prédicateur se trouve dépourvu de topiques! Il y a aussi le danger de prendre un texte hors de son contexte ou de l'employer comme un modèle. Pourtant, ce procédé est très utile car il permet la variété dans la prédication. La façon de préparer le plan est très simple. Il suffit de poser certaines questions et d'y répondre dans l'ordre. Quand on pose ces questions en relation avec le topique on obtient un plan logique et correct. Voici les questions:

« Quoi? » qui donne la matière pour l'introduction « Comment? » qui permet d'expliquer la nature du topique « Où? » qui permet de donner l'origine où on peut retrouver le sujet. « Quand? » par laquelle on traite de l'époque et du temps « Quoi donc? » qui amène la conclusion et l'application personnelle

Un sujet, qu'il soit biblique ou qu'il soit profane, peut être traité par ce procédé. Essayez de prendre un sujet, et de préparer un plan en suivant la listé des questions ci-dessus - vous serez sûrement encouragé. Par exemple, prenez comme sujet « la Prière ». Posez les questions:

1) Qu'est-ce la prière? Expliquez alors ce que vous pensez de la prière ce sera l'introduction de votre sujet.

2) Pourquoi prier? Donnez les raisons en employant les exemples et les préceptes de la Bible.

3) Comment prier? La Bible nous enseigne comment il faut prier. Il y a aussi de bons livres écrit sur ce sujet. Mentionnez votre propre expérience à cet égard.

4) « Où allons-nous prier? » Pensez aux endroits où les hommes ont prié dans le passé.

5) « Quand prierons-nous? » A une certaine heur ou a un certain moment.

6) « Que demanderons-nous? » Appliquez le sujet à l'auditoire. Faites un appel.

## V. LES ÉVÉNEMENTS HISTORIQUES

Cette méthode offre une foule de sujets pour les sermons. L'Ancien Testament et le Nouveau Testament sont, tous les deux, remplis d'histoires riches du point de vue de l'Evangile et de celui de l'enseignement de la vérité. En effet, toute l'histoire d'Israël a une signification spirituelle. Lisez soigneusement I Cor. 10:11; Romains 15:4. Avec cette méthode l'évènement ou l'histoire tirée de la Bible constitue le sujet et les leçons spirituelles sont découvertes et appliquées alors que l'histoire se développe. C'est la méthode adoptée par la plus-part des moniteurs de l'Ecole du Dimanche. En effet, l'Ecole du Dimanche et l'Ecole du Jeudi constituent le terrain sur lequel le prédicateur peut s'entraîner en vue de son travail, et de sa vocation. Celui qui peut capter l'attention d'un groupe d'enfants espiègles n'aura pas beaucoup de difficulté à obtenir celle des adultes et à les instruire. Quelqu'un a dit que l'Ancien Testament est le livre d'images du Nouveau Testament. Lorsque Christ a voulu enseigner à Nicodème comment une personne pouvait naître d'en haut, c'est-à-dire de nouveau, il s'est servi de l'image du serpent élevé par Moïse, et il en a donné la signification spirituelle à ce moment-là. Ainsi, Christ se servait souvent de cette méthode dans son enseignement. Dans l'Ancien Testament le Nouveau Testament est enveloppé et dans le Nouveau Testament l'Ancien est développé.

## VI. LE SERMON BIOGRAPHIQUE

Avec cette méthode on étudie la vie d'un personnage biblique et on en tire les leçons spirituelles, soit pour l'avertissement, soit pour l'encouragement. Cette méthode offre aussi un grand choix de sujets de sermon, parce qu'il y a un grand nombre de grands caractères dans la Parole de Dieu et on peut étudier chacun d'eux avec beaucoup de profit, pour le prédicateur et pour l'auditoire également. Une série de conférences peut être donnée: par exemple, sûr Abraham, Joseph, Jacob, David, Elie, etc… Voyez dans le livre de Hébreux au chapitre 11 cette longue liste d'hommes de foi qui sont dignes de notre étude. Lisez les biographies bibliques qu'on peut trouver dans la plupart des bibliothèques. Nous avons noté six différents typés de sermons. Chacun a ses propres avantages qui permettent de le recommander, mais la méthode d'exposition est, sans doute, la meilleure parce qu'elle exige une étude soigneuse et une grande variété de matériel. Elle permet d'ailleurs d'instruire l'auditoire dans la Parole de Dieu tout entière.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('c38ff2a9-6608-50bb-992e-880764e9506f:8', 'c38ff2a9-6608-50bb-992e-880764e9506f', 8, $bl$Leçon 8$bl$, $bl$## LA PREPARATION DU SERMON

Nous avons sans doute appris maintenant que la prédication efficace n'est pas quelque chose de facile comme nous l'avions peut-être imaginé. Le don de prêcher et d'enseigner que Dieu donne, doit être développé par une étude et une application persistante et consciencieuse, il faut de plus exercer fidèlement ce don, si nous voulons être « des serviteurs utiles dans le ministère » auquel Dieu nous a appelés.

Ce besoin constant d'étudier et de s'exercer dans la prière n'est pas très agréable à la chair. Salomon savait bien ce qu'il voulait dire quand il a écrit, il y a plus de 3.000 ans « on ne finirait pas, si l'on voulait faire un grand nombre de livres, et beaucoup d'étude est une fatigue pour le corps » Ecclésiaste 12:14. Il est encore vrai qu'une présentation du message est féconde selon la préparation sincère qu'on en a fait.

Médites et mémorisez le contenu des versets qui se trouvent dans le livre de l'Ecclésiaste 12:7-10 parce qu'ils sont remplis de profit spirituel et de sagesse pour l'âme.

## I. LE CHOIX DU SUJET

Après que vous avez accepté une invitation à prêcher, le problème qui se pose est le suivant : « De quoi est-ce que je parlerai? » « Quel texte faut-il choisir ? » « Quel genre de sermon me faut-il donner? ». Ce problème ne devient pas moins facile ou important selon que les années passent, car Dieu désire que nous soyons continuellement attentifs devant lui dans la prière au sujet de ces choses, et nous ne pouvons pas être efficaces pour lui sans lui. Jean 15:5 comparez Phil. 4:13 »

La puissance du message est influencée par la prière qui l'enveloppe. Dieu veut que ses serviteurs soient absolument dépendant de lui. Pourtant ils ne doivent pas être négligents à l'égard de la préparation. La question de la direction du Saint-Esprit est une réalité que chacun doit expérimenter pour lui-même, quel que soit son âge, qu'il soit jeune ou qu'il soit vieux. Il n'est rien ni aucune personne qui puisse prendre sa place ou devenir son substitut, « Ce n'est ni par la puissance, ni par la force, mais c'est par mon esprit, dit l'Eternel des armées:- Zacharie 4:6

## II. LA PREPARATION DU PLAN

Nous allons supposer que vous vous êtes décidé quant au sujet ou au texte de votre message. Quelle est la façon de commencer la préparation?

On a besoin de beaucoup de temps pour la préparation. Il est beaucoup plus facile de se dire et de se promettre que de se donner assez de temps alors qu'on commence, plutôt que de le faire effectivement! Asseyez-vous à votre table ou bureau qui doit être assez large pour que vous puissiez y poser votre Bible, votre concordance, votre dictionnaire biblique et beaucoup de papier. Choisissez une chaise confortable, mais pas trop! On ne doit pas s'endormir! Ayez beaucoup de lumière afin que vos yeux ne souffrent pas.

Il est important de comprendre le contexte du passage, donc, lisez soigneusement tout le chapitre d'où il est tiré, plusieurs fois si c'est nécessaire. Lisez à haute voix parce que cela aide quelque fois à lire avec attention, En faisant ainsi, nous découvrons beaucoup de mots importants qui seraient peut-être passés inaperçus si nous lisons le chapitre trop vite. Parfois il sera nécessaire de lire les chapitres précédents et les chapitres qui suivent afin de bien comprendre le contexte du passage. Faites attention! aux mots précis que vous avez choisis comme texte et mémorisez-les bien. Lisez-le même passage dans une autre version de la Bible et voyez s'il y a des changements et si ces variantes aident dans l'interprétation du texte ou le rendent plus clair. Si vous savez lire d'autres langues, surtout les langues originelles, employez-les. Avec l'aide d'une concordance cherches les mots de votre texte dans les autres passages de la Bible. Cela aide aussi à mieux comprendre la signification des mots bibliques.

Concentrez maintenant sur le thème. Si le sermon est exposé ou textuel, écrivez-le dans votre propre style. Quand vous avez fait cela, distinguez vos principales divisions en examinant la syntaxe du texte. Disposez ces divisions dans leur ordre logique en relation avec le thème. Voyez les règles concernant les divisions qui se trouvent dans la 4ième leçon.

Mais maintenant, notez vos idées sans réfléchir trop à leur suite logique. On peut faire cela plus tard. Ces idées viennent lentement en général, mais une concentration persistante avec prière, apportera enfin une riche récompense. D'autres citations de l’Ecriture vous viendront à la pensée et « en comparant les choses spirituelles avec les choses spirituelles » vous aurez bientôt plusieurs pages de manuscrit. Le papier n'est pas trop cher, et l'effort pour écrire vos pensées vous aidera à fixer votre méditation d'une façon définitive dans votre esprit et dans votre mémoire. En rédigeant votre sermon laissez une marge assez large car plus tard, si c'est nécessaire, vous pourrez ajouter d'autres pensées ou notes pour compléter votre manuscrit. Tous ces matériaux doivent être classés, rédigés de nouveau, chaque pensée étant placée dans sa division propre: introduction, développement, conclusion. Les subdivisions, à leur tour, doivent être classées dans leur ordre logique. Quand vous avez fini cela, vous devez avoir plusieurs pages qui représentent les efforts de votre étude individuelle. Votre âme sera enrichie en découvrant les bénédictions réelles qui sont le fruit d'une telle recherche.

Maintenant, on se trouve devant la tâche délicate de condenser toutes ces notes en une seule page qui pourra être placée dans la Bible. En un mot, si le sujet a été bien étudié en détail, le prédicateur n'aura besoin que d'un simple plan devant lui pour prêcher. Soulignez les principales divisions d'un double trait à l'encre rouge, les subdivisions d'un seul, cela les rendra évidentes et faciles à lira pendent la conférence.

C'est un bon exercice de réviser et de répéter à haute voix tout le sermon, dans sa chambre ou en plein aire ci possible. Confiez-vous au Seigneur dans le prière et, en comptant humblement sur Lui, prêches le message qu'il vous a donné. Quelqu'un a dit: Priez comme si toute chose dépendait de Dieu, prêchez comme si toute chose dépendait de vous. C'est là un bon conseil.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('c38ff2a9-6608-50bb-992e-880764e9506f:9', 'c38ff2a9-6608-50bb-992e-880764e9506f', 9, $bl$Leçon 9$bl$, $bl$## LE RASSEMBLEMENT DE LA MATIERE

Comme l'abeille qui travaille tout le temps que le soleil brille, ainsi le prédicateur doit toujours être prêt à rassembler la matière nécessaire à ses sermons. La Bible nous enseigne que « la fourmi est sage et prépare sa nourriture en été ». Ce petit insecte donne au prédicateur un bon exemple à suivre.

Premièrement, une bonne bibliothèque est indispensable au prédicateur afin qu'il puisse entrer la matière nécessaire à ses sermons. Les livres sont les meilleurs amis du prédicateur. Certains conseillent de ne pas lire de livre en dehors de la Bible; pourtant la lecture de sermons laisse très souvent une impression permanente qu'on ne reçoit pas en les écoutants, parce que, on peut lire souvent et plusieurs fois le même message, jusqu'à ce qu'on en ait compris la signification. Chaque prédicateur doit essayer d'avoir une bibliothèque bien choisie. Ce n'est pas la quantité de livres qui compte mais la qualité. Cherchez toujours des livres de bonne qualité et de valeur.

C'est une bonne idée de faire une liste de bons livres et de les acheter dès que cela est possible. Ajoutez tout le temps à votre bibliothèque. Ne soyez jamais satisfait avec le nombre de livres que vous possédez. Par ce moyen, votre bibliothèque deviendra un véritable trésor de connaissance et d'information biblique duquel vous pourrez toujours tirer lorsque vous aurez besoin.

Il serait bon de classer les livres de votre bibliothèque selon leur usage. Tout article et sujet qui vous donne des idées devrait être noté sur une fiche et être catalogué ou placé dans un classeur. Chaque livre pourrait être numéroté sur la couverture extérieure; employez pour ceci une petite étiquette. De cette manière, au lieu de vous référer au titre du livre, un numéro avec la mention de la page serait suffisant. Vous vous épargnerez ainsi plusieurs heures de recherches fatigantes. Il serait bon que ces notes soient inscrites en chiffres arabes, en indiquant le numéro de la page entre parenthèses par exemple 14 (62) signifierait le livre no 14, page 62.

Le classeur devrait être composé de deux ou trois tiroirs organisés de la manière suivante: l'un des tiroirs contiendrait les sujets catalogués et l'autre les différents livres de la Bible. Dans le premier, des sujets tels que: Expiation, Intercession, Athéisme, Assurance, etc.. pourraient être rangés alphabétiquement. Dans l'autre il pourrait y avoir un dossier pour: Genèse, Exode, etc... Tout bon article lu dans un journal pourrait être découpé et classé selon son sujet et ainsi il serait à votre disposition quand vous en auriez besoin. Tout passage qui vous semble de quelque intérêt, se trouvant dans un des livres de votre bibliothèque, pourrait être noté sur une feuille de papier et inséré à sa propre place dans le classeur. Toutes ces précautions vous permettront de rassembler en quelques minutes tout ce que vous avez lu sur le sujet spécial que vous désirez étudier.

Le prédicateur doit être une personne qui élargit sa connaissance par les lectures. « Celui qui ne lit jamais, ne sera jamais lu, et celui qui ne cite jamais ne sera jamais cité ». Il nous faudrait lire: l'histoire ancienne et moderne, les biographies ainsi que la poésie pour développer notre imagination, augmenter notre vocabulaire et améliorer notre expression. lisez les sermons de C.H. Spurgeon, Moody, Js. Hamilton, MacLaren et Jowet, etc.. Veuillez noter leur style et leur vocabulaire. Vous pourrez aussi trouver beaucoup d'illustration dans les journaux.

Veuillez noter soigneusement d'où vous avez tiré ces renseignements, les noms et dates, car cela vous aidera efficacement lorsque vous les mentionnerez. Abonnez-vous à une ou deux bonnes revues contenant des articles bien édités et de bonne information, découpez et gardez les articles qui vous sont utiles ou qui vous inspirent.

Plusieurs bons livres peuvent être achetés d'occasion à bon compte et très souvent, ils sont alors imprimés sur un meilleur papier et reliés d'une façon plus solide que les livres modernes. Vous pouvez parfois conclure de bons marchés en faisant un tour dans les magasins d'occasions. Inutile de vous dire que rien ne devrait prendre la place de la Bible. Ces livres ne sont qu'en supplément.

Il est également bon d'avoir un livre de pensées qui puisse être mis dans la poche, ainsi lorsque vous serez en conversation avec un chrétien, celui-ci vous donnera peut-être une nouvelle idée ou une révélation sur un passage des Ecritures ou même une pensée pour un sermon. Prenez note avant de l'oublier et ensuite inscrivez ces pensées sur une feuille et mettez-la dans le dossier marqué « Suggestions et idées ». De temps à autre, regardez ce dossier et ajoutez-y des pensées. Ainsi petit à petit, votre sermon grandira. La question fut un jour posée à un prédicateur: « Combien de tempe vous a pris la préparation de votre sermon ? » « 25 ans! » répondit-il. Pendant cette longue période il avait rassemblé la matériel pour ce sermon.

Prenez des notes de tout sermon que vous entendrez. Parfois un mauvais orateur peut vous donner une nouvelle pensée ou un texte ou un sujet ou même vous suggérer un sujet tout nouveau. S'il s'agit d’une épigramme originale ou d'une phrase qui apporte de la lumière. Transcrivez-la intégralement, avec le nom de l'orateur. Ceci ajoutera de l'intérêt à votre citation. Il vaut la peine de se souvenir d'un message enrichissant. Ce sera un aide-mémoire inestimable, que de prendre des notes. Un proverbe chinois dit très justement: « Une goutte d'encre vaut mieux qu'une bonne mémoire. » Si ces notes sont bien prises, on pourra se rappeler un message des années après. Le fait de l'écrire le fixera dans votre esprit. Apprenez à abréger. Par exemple « G » pour Genèse, « Ex » pour Exode, etc.. Ceci vous gagnera du tempe en écrivant. Il faudrait transcrire ces notes aussitôt après avoir écouté le prédicateur, tandis que le message est encore frais à votre mémoire. Ensuite, classez ces notes afin de pouvoir vous y référer plus tard.

Veuillez également noter soigneusement les méthodes des autres prédicateurs et voyez Si vous pouvez apprendre d'eux quelque chose qui puisse améliorer votre propre style. Peut-être pourriez-- vous également apprendre ce qu'il faut éviter en remarquant leurs excentricités et leurs gestes étranges. Soyez bien attentif et prêt à noter tout ce qui pourrait vous aider afin d'être mieux préparé pour prêcher la Parole.

Pour terminer, tachez de cultiver la pratique de l'homilétique. Prenez quelques textes qui ne sont pas trop faciles et analysez-les avec soin, classez ensuite les résultats de vos recherches afin de pouvoir vous y référer le cas échéant. Un prédicateur bien connu, avancé en age, me confia qu'il prêchait actuellement sur des analyses préparées alors qu'il était encore jeune homme, à ses débuts dans la prédication de l'Evangile. Vous ne serez jamais jeune une deuxième fois. Alors employez votre temps à bon escient et soyez vigilant, consacrez-vous à la meilleure affaire qui soit au monde!$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('c38ff2a9-6608-50bb-992e-880764e9506f:10', 'c38ff2a9-6608-50bb-992e-880764e9506f', 10, $bl$Leçon 10$bl$, $bl$## LA PRESENTATION DU SERMON

La présentation du sermon préparé avec soins et prières est le problème auquel le prédicateur doit faire face maintenant, de telle façon que le Seigneur puisse le bénir pour les auditeurs. C'est une chose de préparer la matière, mais c'en est une autre que de la présenter à l'auditoire.

Peut-être que quelques conseils pratiques et bibliques seraient utiles à cet égard afin que le sermon qui a été soigneusement préparé ne soit pas perdu parce que le prédicateur a négligé d'observer quelques règles simples concernant la présentation. « Car ce n'est pas un esprit de timidité que Dieu nous a donné, mais un esprit de force, d'amour et de sagesse. » II Tim. 1:7. Nous allons découvrir qui c'est cet esprit de force, qui nous sera si nécessaire pour présenter le message, au même titre d'ailleurs que l'esprit d'amour et de sagesse'.. Paul, écrivant à un jeune prédicateur nommé Timothée, le conseillait ainsi: « .. Sois sobre en toutes choses ». II Tim. 4:5. Il y a au moins sept choses auxquelles le prédicateur doit bien prendre garde.

I. IL DOIT FAIRE ATTENTION A SON COMPORTEMENT.

Beaucoup de bons messages ont été sans influence sur l'auditoire, à cause de l'attitude du prédicateur et de la façon dont il s'est comporté. Il faut bien se souvenir d'un vieux proverbe qui dit a « Ce sont les « manières » qui font l'homme ».

Quelque fois le prédicateur manifeste une grande confiance en lui qui indispose l'auditoire à son égard. Il peut ainsi donner l'impression à ses auditeurs que c'est un privilège pour eux de l'écouter, et qu'il les honore par sa présence illustre! Evitez autant que possible l'emploi de pronoms personnels: « Je », « moi ». L'abus de ce pronom peut donner l'impression que le prédicateur souffre d'un complexe de supériorité, ce qui anéantit l'effet de sont message en provoquant le ressentiment des auditeurs.

Chaque prédicateur aurait intérêt à apprendre par cœur ce que Dieu dit dans sa Parole à cet égard « Voici sur qui je porterai mes regards, sur celui qui souffre et qui a l'esprit abattu sur celui qui craint Ma Parole » Esaïe 66:2. Paul pouvait témoigner: « Moi-même j'étais auprès de vous dans un état de faiblesse, de crainte et de grand tremblement » I Cor. 2:3. C'est-à-dire il était conscient de son impuissance à susciter dans l’esprit de ses auditeurs une seule pensée inquiète. Il se rendait compte du commencement à la fin que « Le salut vient du Seigneur » et que, si le Seigneur n'est Pas à l’œuvre, rien ne peut se faire. Cette certitude le rendit humble et le contraignit à ne reposer que sur la puissance et sur la sagesse que Dieu se plaît à donner à de telle personne.

Pourtant, nous devons faire attention à ne pas tomber dans l'autre extrême et à ne pas faire des excuses à l'auditoire pour notre présence dans la chaire, et pour la médiocrité de notre message. Les chinois ont fait de cette attitude d'excuses continuelles un art raffiné! Quand les auditeurs entendent une excuse de la part du prédicateur avant que celui-ci n'ait donné le message, ils ont le droit de penser que l'excuse ne révèle que de l'orgueil dissimulé sous une fausse humilité.

Ainsi le prédicateur ne doit être ni servile ni flatteur, tout on restant humble. Il a un message à délivrer de le part de Dieu, qu'il le donne donc, d'une manière énergique qui soit digne de sa vocation d'Ambassadeur de Christ ».

## II. IL DOIT VEILLER SUR SON EXPRESSION

Lorsque le prédicateur se lève pour parler aux fidèles, il devrait se souvenir des paroles que Corneille adressait à Pierre: Maintenant donc, nous sommes tous devant Dieu pour entendre ce que le Seigneur t'a ordonné de nous dire » Actes 10:33. Comment les auditeurs peuvent-ils entendre ces choses. Par le moyen des paroles qui sortant de votre bouche. Voilà la raison essentielle pour laquelle il faut employer les mots justes afin de délivrer clairement le message que Dieu vous a inspiré.

C'est par des mots dictés par l'inspiration divine que le message des Ecritures nous a été donné. C'est également par des mots que ce message est porté aux autres. Les mots sont les instruments au moyen desquels le prédicateur travaille pour Dieu; donc, il est indispensable de veiller attentivement sur nos paroles parce que, si elles peuvent exprimer clairement la signification de notre message, elles peuvent aussi l'obscurcir.

Le langage que nous employons doit être simple, afin que même les jeunes garçons et filles de l'auditoire puissent comprendre ce que nous voulons dire. Si les enfants peuvent saisir la signification du message, les adultes, pourront la comprendre à plus forte raison. Après tout, les adultes ne sont que de grands enfants!

Les mots doivent être employés selon les règles de la grammaire. Chaque prédicateur devrait y faire attention, car nombre de bons sermons n'ont porté aucun fruit parce que le prédicateur ignorait les règles essentielles de la grammaire. Souvent les gens se souviennent des erreurs de grammaire, alors qu'ils ont oublié le sermon depuis longtemps. Tout ce qui enlève de l'efficace au message de la Parole de Dieu doit être corrigée, parce que l’œuvre du Seigneur demande vraiment le meilleur de ce que nous pouvons donner. C'est bien de s'entendre avec une personne de l'auditoire qui notera les fautes de grammaire et vous les dira après la réunion.

Les mots doivent avoir de la force et pour cela, il est nécessaire d'employer les mots justes qui exprimeront exactement ce que le prédicateur a dans l'esprit. Apprenez à peindre les images par les mots. Essayez de décrire une scène comme vous la voyez mentalement, à l'aide d'un petit nombre de mots bien choisis, qui suggèrent la même image dans l'esprit de l'auditeur. Ceci nécessite une étude approfondie et beaucoup de pratique.

Tachez d'ajouter chaque jour un nouveau mot à votre vocabulaire. Cherchez sa signification exacte et sa prononciation correcte. Ecrivez-le dix fois et employez-le dix fois dans la conversation; par ce procédé ce mot deviendra la votre pour toujours! Etudiez les synonymes et les antonymes et apprenez ainsi la signification précise, la valeur et la manière d'employer les mots, Lisez les sermons de prédicateurs célèbres et soulignes les mots qui vous semblent être en particulier descriptifs et vigoureux. Cherchez la signification des mots que vous ne comprenez pas, dans le dictionnaire qui doit toujours être prêt sur la table quand vous étudiez ou lisez.

Evites la répétition de certaines phrases comme « Chers amis » « écoutez maintenant » « je suis ici pour vous dire » « comme je vous ai déjà dit » etc... Heureux est celui qui, à la fin de son sermon peut dire: « Car je leur donne les paroles que tu m'as données ». Jean 17:8$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('c38ff2a9-6608-50bb-992e-880764e9506f:11', 'c38ff2a9-6608-50bb-992e-880764e9506f', 11, $bl$Leçon 11$bl$, $bl$## LA PRESENTATION DU SERMON III. IL FAUT FAIRE ATTENTION A SA VOIX

La voix humaine contrôlée par Dieu est un instrument merveilleux et les Ecritures insistent assez sur ce sujet. Quand on posa la question à Jean-Baptiste : « Que dis-tu de toi-même? » Il répondit : « Je mis la voix de celui qui crie dans le désert... » Jean 1:23. Le plus grand de tous les prophète était satisfait d'être regardé comme le porte-parole de Dieu, et la n'y a sans doute aucun honneur plus grand qu'un être humain puisse recevoir. Voilà le désire de Dieu à l'égard de chaque prédicateur et ceci doit être l'ambition suprême de chacun d'eux.

S'il est possible pour une personne d'améliorer le ton et le volume de sa voix, elle doit le faire. Cela nécessite une pratique soutenue qui apportera des résultats merveilleux. On doit éviter tout genre d'affectation. Celui qui adopte dans la chaire un ton de voix différent de celui qui lui est habituel dans la conversation ordinaire ne fera que révéler à ses auditeurs sa nature artificielle, et cela bien entendu nuira à son message. On doit être aussi naturel dans la chaire que dans la conversation quotidienne. La prédication n'est qu'une conversation soutenue. C'est une conversation à sens unique sans aucune réponse de la part de l'Assemblée. Il doit donc prévoir ses objections et ses questions et chercher à y répondre au cours de son message.

Il y a plusieurs genres de prédicateurs. Celui qui marmotte, celui qui cris, celui qui parle sur un ton monotone, celui qui laisse tomber sa voir à la fin de chaque phrase, celui qui est toujours en train de se racler la gorge, celui qui répète sans cesse, celui qui erre à l'aventure, etc... prenez la résolution, par la grâce de Dieu, d’éviter tous ces défauts et ces faiblesses, de ne pas vous en rendre coupable afin que vos auditeurs ne puissent pas vous ranger dans une de ces catégories.

Lire à haute voix aux autres, an faisant attention à la ponctuation et aux mots qui doivent être accentués, est un excellent exercice. Lisez de la poésie cela vous aidera à cet égard.

Quelques prédicateurs auront profit à consulter un spécialiste de la voix qui leur donnera quelques instructions sur la façon de surveiller le volume et de contrôler la voix. Beaucoup de prédicateurs parlent de la gorge au lieu de faire agir leur diaphragme. Une voix faible peut être fortifiée par des exercice appropriés. Toute chose qui nous aidera dans notre ministère pour le Seigneur est digne de notre attention. Charles Spurgeon a dit : « Si je puis être une trompe faite d'une corne de bélier, c'est bien, mais si je puis être une trompette d'argent, c'est beaucoup mieux ».

Quant à la question de lire les Ecritures en public et de prier en public, elle demande une voix forte et claire afin que tout le monde entende bien. La voix joue un rôle vraiment important dans le ministère du Seigneur et de sa Parole.

IV. IL DOIT FAIRE ATTENTION A SON AUDITOIRE.

Cela peut paraître secondaire, mais c'est au contraire très important. Les auditeurs regardent directement celui qui parle, et le moins que le prédicateur puisse faire c'est ce leur rendre la même politesse en les regardant également. Ceci est bien vrai, en particulier quand on s'adresse aux enfants; si le prédicateur ne regarde pas son auditoire; il n'aura pas d'auditoire pour le suivre et l'écouter.

Les sentiments des auditeurs se lisent sur leur visage, et si nous ne les regardons pas nous n'aurons aucun moyen de savoir s'ils sont touchés ou non. Il y avait un prédicateur qui disait à son auditoire: « Si vous voyez quelqu'un qui s'endort dans l'auditoire, venez à la chaire pour me réveiller » Parlons face à face à l'auditoire, Spurgeon disait que quelquefois il pouvait voir la lumière du salut briller sur le visage d'une personne pendant qu'il prêchait l'Evangile.

## V. IL DOIT FAIRE ATTENTION A SON THEME

Le monde, le Diable et la chair se ligueront contre le prédicateur pour le distraire du thème ou des thèmes: L'Evangile, et pour le pousser à se consacrer à des sujets secondaires. Le Diable aime beaucoup voir un prédicateur s'occuper d'un sujet familier et instituer sur ce qui n'a guère d'importance, au lieu de mettre l'accent sur ce qui est essentiel; le prédicateur est ainsi distrait de la raison même de son ministère qui est de gagner les âmes à Christ par la prédication de l'Evangile, et d'édifier le peuple de Dieu par l'exposé de tout le conseil de Dieu.

Analysez soigneusement ces vérités fondamentales de l'Evangile... Quant au besoin de l'homme à l’égard de l’Evangile. Mettez en valeur le fait que l'homme est pécheur, né dans ce monde comme pécheur; qu'il possède une nature pécheresse diamétralement opposée à Dieu. Ainsi un individu ne devient pas pécheur parce qu'il pêche mais il pèche parce qu'il est pécheur par naissance. (Voir Romains 8:7-8) Parlez beaucoup de sa ruine complète conséquence de la Chute Rom. 5:12 et de son grand besoin du salut de Dieu. Ne craignez pas de lui parler du péché. La conscience de vos auditeurs est de votre côté, même ni leur volonté est contre vous. Sondez profondément, et « crie à plein gosier, ne te retiens pas » Esaïe 58:1.

Quant à la promesse de l'Evangile. Parlez beaucoup du sacrifie; substitutif de Christ et insistez sur sa suffisance absolue pour le salut de chaque pécheur qui se confie en lui. Christ veut gagner tous les hommes à Lui. « Révélez-le et les âmes seront attirés à Lui. Jean 12:24

Ne manquez pas d'exiger la repentance, car personne ne changera son attitude et sa manière de vivre s'il ne change pas son esprit, c'est-à-dire son opinion. Le pécheur doit changer son opinion au sujet du péché, de lui-même, du Sauveur et du Salut; et le Saint-Esprit rend ceci possible en donnant à la parole prêchée la puissance qui convainc du péché.

Quant aux conditions du Salut; expliquez avec soin ce que veut dire le mot « Croire » c'est-àdire expliquez sa signification et tout ce qu'il sous-entend. Précisez-le clairement, et alors, montrez tout ce que comporta l'acceptation de Christ comme Sauveur, comme Seigneur et comme Maître de la vie. Montrez que c'est une nécessité de renoncer à la vieille vie d'égoïsme, d'ambitions et de satisfactions personnelles et que, maintenant et pour toujours, Christ doit être le Seigneur et le Maître.

Les fruits de l'Evangile peuvent être mûris seulement par Dieu. Ne provoquez pas une décision prématurée dans l'impatience de voir des résultats plutôt que « les véritables fruits de l'Evangile ».

Toutes les méthodes humaines modernes qui n'ont pas la bénédiction du Saint-Esprit ne procèdent que d'une foule de recherches vaines. Cherchez la réalité divine. Insistez beaucoup sur la responsabilité personnelle de l'auditeur, et sur les conséquences sérieuses et dangereuses d'un refus du Sauveur. Cela doit être fait avec des larmes dans le cœur, et en « même temps, avec une fidélité sincère.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('c38ff2a9-6608-50bb-992e-880764e9506f:12', 'c38ff2a9-6608-50bb-992e-880764e9506f', 12, $bl$Leçon 12$bl$, $bl$## LA PRESENTATION DU SERMON VI. IL DOIT FAIRE ATTENTION AU TEMPS DONT IL DISPOSE

Beaucoup de prédicateurs gagnent et tiennent en éveil l'intérêt de leur auditoire jusqu'à un certain point, et ils le perdent alors parce qu'ils continuent à parler trop longtemps après que leur message est donné. Gardez-vous vous-même de ce défaut. Quand vous avez terminé votre message, cessez de parler. Le conseil de Charles Spurgeon est très à propos. « Il vaut mieux laisser l'auditoire non rassasié plutôt que lassé ».

Il est judicieux de savoir à quelle heure la réunion doit se terminer, et de s'arranger pour conclure à l'heure. Si vous avez préparé une conférence plus longue qu'il ne faut pour le temps dont vous disposez, laissez de côté quelques subdivisions, et personne ne s'en apercevra.

S'il y a plusieurs orateurs, tenez-vous scrupuleusement au temps qui vous est réservé surtout si vous êtes le premier à parler. Il est évidemment injuste à dérober le temps à la personne qui parlera après vous, et en agissant ainsi vous l'empêchez de donner un message qu'elle ne pourra peut-être jamais remplacer. D'autant plus que l'auditoire garde souvent une mauvaise impression d'un prédicateur dépourvu de courtoisie. Sa conférence est sûrement aussi importante que la vôtre, alors laissiez l'occasion de le donner.

En règle générale, il est sage de commencer la réunion à l'heure fixée même si l’auditoire est réduit. C'est une marque de respect envers ceux qui sont venue à l'heure, et peut-être que ceux qui arrivent en retard seront incitée à être à l'heure la prochaine fois que vous prêcherez.

## VII. IL DOIT FAIRE ATTENTION AUX RESULTATS

Le but de la prédication de l'EVangile est de gagner les âmes à Christ. Donc, le prédicateur doit prendre garde et rechercher les signes d'intérêt et d’anxiété de la part de ceux qui sont présents.

Aucune réunion d'évangélisation ne doit se conclure sans donner à tous ceux qui le désirent, l'occasion de recevoir après la réunion un éclaircissement au sujet d'un besoin spirituel, ou toute autre explication. Si le prédicateur a vu l'anxiété de l’âme manifestée sur le visage d’une personne de l'auditoire, à l'issue de la réunion, il s’approchera d'elle avec tact et avec courtoisie et lui demandera si elle a le désir d'être sauvé. Si la personne exprime ce désir, il la conduira dans une pièce à part, loin du bruit et du mouvement, et là ils pourront parler ensemble avec sagesse et fidélité.

Il y a deux extrêmes à éviter. Le premier, ne pas donner à ceux qui écoutent l'occasion de prendre une décision pour Christ; le second, provoquer une profession de foi qui n'est pas réelle et qui est donnée involontairement.

Heureux le prédicateur qui a dans son auditoire des bonnes volontés toujours prêtes h chercher et à parler à ceux qui sont intéressés, et qui savent s'approcher d'une personne sans lui donner une occasion de chute; Les contacts brutaux et dépourvus de tacts font peur à beaucoup de personnes. C'est en de telle circonstance qu'on a besoin de la sagesse que Dieu seul peut donner, et qu'il se plaît à donner à ceux qui la cherchent dans la prière Jacques 1:5.

Le Saint-Esprit est toujours prêt à faire son œuvre en produisant la conviction du péché et en révèlent Christ à l'âme qui écoute avec les « oreilles » de le foi. Quelle bénédiction de savoir que nous sommes « Ouvriers avec lui » et que le Père, le Fils et le Saint-Esprit sont si profondément en cause dans le salut des perdus et dans l'édification des croyants dans leur sainte foi. Il Cor. 6:1

Vraiment aucun honneur plus grand ne peut être accordé au pécheur sauvé par la grâce, que de se voir confier le trésor de l'Evangile, et d'avoir le privilège de proclamer « cet Evangile glorieux du Dieu béni » I Tim. 1:11.

Ces études ont été nécessairement brèves. Les principes qui gouvernent l'homilétique peuvent être étudiés en peu de temps, mais la vie entière est nécessaire pour les mettre en pratique et démontrer leur efficacité dans le ministère. C'est seulement quand on les applique personnellement qu'on peut en tirer tout le bénéfice.

Si l'étude de ces cours vous aide dans la préparation et la présentation du message de l'Evangile, le labeur qu'a demandé ces leçons est récompensé. La meilleure chose que vous puissiez faire, c'est de partager avec les autres, qui ont été appelés par Dieu à la prédication de l'Evangile, cette aide que vous avez reçue. Ainsi eux, à leur tour, seront peut-être aidés par vos conseils. Par ce moyen nous pouvons devenir « ouvriers avec eux pour la vérité » III Jean 8.

Nous ne pouvons mieux conclure qu’en citant les derniers mots de Paul, le grand combattant de Christ: « Prêche la Parole, insiste en toute occasion favorable ou non, reprend, censure, exhorte avec toute douceur et en instruisant... sois sobre en toutes choses, supporte les souffrances, fais l'œuvre d'un Evangéliste, remplis bien ton ministère ». II Tim. 4:2-5.

Que ceci soit vrai pour chaque étudiant, car Dieu ne peut nous accorder un plus grand honneur que d'être les instruments dont Il se sert pour présenter Christ par la Parole, afin que ceux qui nous écoutent soient amenés à être lumière et soient conduits sur le chemin de la vérité afin de croître dans sa grâce et dans sa connaissance.

## « Le connaître, c'est la vie éternelle. »

## PLAN PREPARATIF DU PRINCIPE HOMILETIQUE

D’

## TITRE TEXTE

## INTRODUCTION SUJET PHRASE INTERROGATIVE PHRASE DE TRANSITION

## DEVELOPPEMENT PREMIERE DIVISION LES SUB-DIVISIONS DISCUSSION TRANSITION

## APPLICATION

_______________________________________________________

_______________________________________________________

_______________________________________________________

_______________________________________________________

_______________________________________________________

_______________________________________________________

_______________________________________________________

## PLAN PREPARATIF DU PRINCIPE HOMILETIQUE

D’

## TITRE TEXTE

## INTRODUCTION SUJET PHRASE INTERROGATIVE PHRASE DE TRANSITION

## DEVELOPPEMENT PREMIERE DIVISION LES SUB-DIVISIONS DISCUSSION TRANSITION

## APPLICATION

_______________________________________________________

_______________________________________________________

_______________________________________________________

_______________________________________________________

_______________________________________________________

_______________________________________________________

_______________________________________________________

## PLAN PREPARATIF DU PRINCIPE HOMILETIQUE

D’

## TITRE TEXTE

## INTRODUCTION SUJET PHRASE INTERROGATIVE PHRASE DE TRANSITION

## DEVELOPPEMENT PREMIERE DIVISION LES SUB-DIVISIONS DISCUSSION TRANSITION

## APPLICATION

_______________________________________________________

_______________________________________________________

_______________________________________________________

_______________________________________________________

_______________________________________________________

_______________________________________________________

_______________________________________________________

## PLAN PREPARATIF DU PRINCIPE HOMILETIQUE

D’

## TITRE TEXTE

## INTRODUCTION SUJET PHRASE INTERROGATIVE PHRASE DE TRANSITION

## DEVELOPPEMENT PREMIERE DIVISION LES SUB-DIVISIONS DISCUSSION TRANSITION

## APPLICATION

_______________________________________________________

_______________________________________________________

_______________________________________________________

_______________________________________________________

_______________________________________________________

_______________________________________________________

_______________________________________________________$bl$);

insert into public.manual_books (id, title, author, category, description, published, sort) values ('0b795cf6-e5f0-5c68-9a36-010e0bfc3711', $bl$Introduction aux paraboles$bl$, $bl$Aaron Kayayan$bl$, 'course', null, true, 1240)
  on conflict (id) do update set title = excluded.title, author = excluded.author, category = excluded.category, description = excluded.description, published = excluded.published, sort = excluded.sort;
delete from public.manual_chapters where book_id = '0b795cf6-e5f0-5c68-9a36-010e0bfc3711';
insert into public.manual_chapters (id, book_id, number, title, content) values ('0b795cf6-e5f0-5c68-9a36-010e0bfc3711:1', '0b795cf6-e5f0-5c68-9a36-010e0bfc3711', 1, $bl$Introduction aux paraboles · 1. L’enseignement de Jésus$bl$, $bl$## L’Évangile en paraboles

1. L’enseignement de Jésus

2. « Avec autorité »

3. Les sources de son enseignement

4. Parabole vivante

5. Notre prédication

6. La parabole

7. Analyse des paraboles

8. Le but des paraboles

9. La diversité des paraboles

10. Le thème des paraboles

11. Lire les paraboles

12. Classification des paraboles

13. L’exégèse des paraboles

14. La question herméneutique

15. Prêcher les paraboles

16. Le message des paraboles

17. Liste des paraboles

## 1. L’enseignement de Jésus

Le ministère de Jésus fut en grande partie consacré à la prédication. À Pierre, qui le cherche parce que les foules l’attendent, le Seigneur répond : « Allons ailleurs, dans les bourgades voisines, afin que j’y prêche aussi; car c’est pour cela que je suis sorti » (Mc 1.38). Cela indique clairement sa mission divine. Sa vocation est de prêcher. Cette vocation, l’exercice de ce ministère, lui confère le titre de Rabbi, c’est-à-dire Maître, bien que son mode d’enseignement soit différent de celui des scribes professionnels. On s’étonnait d’ailleurs qu’il enseigne, puisque, apparemment, il n’avait pas reçu de formation à cet effet. Cependant, il le fait « avec autorité » (Mc 1.22).

Jésus prêche partout; tout d’abord dans les synagogues, où il y a toujours un auditoire pour entendre la Parole de Dieu. On sait que tout mâle israélite pouvait prendre la parole dans une synagogue s’il y était invité par le président de celle-ci. Mais il prêche aussi à partir d’une barque ou sur les bords du lac, pour mieux se faire entendre de la foule. Il parlera dans la rue, dans des maisons et en plein air. Il s’adresse aux foules ou à des particuliers, de manière simple, se servant d’images empruntées à la nature ou puisées dans les coutumes populaires. Il serait facile de reconstituer bien des paysages palestiniens de l’époque à partir des prédications du Seigneur, et de comprendre nombre de traditions locales ou contemporaines.

Le thème général de ses discours est le Royaume de Dieu; lui-même se présente comme le messager de celui-ci. Cette révélation se fera progressivement et, à partir de la confession de Simon Pierre en Césarée de Philippe (Mt 16.15-16), aucune ambiguïté, aucun doute ne pourra plus planer sur son identité. Tout le reste, activités ou discours, évoluera désormais autour de ce fait central. Pour enseigner, Jésus se sert de toute forme littéraire et de toute figure de discours : conversations familières, interrogations, exposés, bénédictions et malédictions, invectives et encouragements, reproches cinglants, voire actes symboliques, pareils à ceux des prophètes de l’Ancien Testament, par exemple celui d’expulser les vendeurs au Temple (Jn 2.14-16), ou encore son geste d’écrire sur le sol (Jn 8.8).

Nous connaissons l’essentiel de son enseignement : les thèmes dans leurs grandes lignes, un grand nombre de détails et, bien entendu, son style pittoresque tout à fait exceptionnel et inimitable.

Certains théologiens l’ont inventorié d’un bout à l’autre pour le réduire souvent, hélas!, avec (ou sans) la meilleure intention, en formules et en classifications figées dans lesquelles fait défaut, hélas!, la grande Parole de vie. Certains se sont livrés même à de véritables fouilles pour y « découvrir », entre plusieurs « couches successives », des fragments considérés comme originaux et d’autres, tenus pour des adjonctions ultérieures, afin d’embellir (ou falsifier) la tradition. Ces spécialistes veulent distinguer entre ce qui, à leurs yeux, est authentique et ce qui échapperait à la recherche historique, donc à jamais invérifiable.

Le message de vie et de salut apporté par celui qui parla comme « nul autre » a été ainsi littéralement manipulé, trafiqué. Même la technique moderne a été appelée à la rescousse comme auxiliaire à certaines manipulations herméneutiques, et les services d’un ordinateur ont été requis pour déterminer quels mots on peut attribuer au discours « originel » de Jésus, et quels autres auraient été prêtés au Maître par la communauté chrétienne naissante.

Toutefois, nous pouvons dire, en paraphrasant une célèbre expression, que « le plus bel ordinateur du monde ne peut donner… que ce qu’il reçoit ». Si nous lui demandons une information sur tel ou tel sujet, il nous rendra des résultats en accord avec le code que nous lui aurons imposé. C’est chose facile que de décider ce qui est valable dans l’enseignement de Jésus-Christ d’après les présuppositions philosophiques et religieuses de quelqu’un, et de jeter dans les poubelles théologiques ce qu’il tient pour superflu… Faudrait-il opter pour la « Formegeschichtliche Schule » ou choisir la plus récente « Redaktiongeschichtliche Methode »? À moins que le vent délirant qui souffle actuellement chez nombre de théologiens ne vous précipite dans les labyrinthes du structuralisme…

Toute manipulation de textes anciens, qu’ils soient bibliques ou profanes, nous répugne. Non seulement parce qu’elle trafique la Parole de Dieu, mais encore parce qu’elle n’offre aucune garantie d’objectivité scientifique, même de la part de ceux qui font profession de rendre ces textes intelligibles à l’esprit des profanes. S’agissant des textes du Nouveau Testament, nous devrions crier halte à tous ces dépeçages de la Parole de vie, à toutes ces aberrantes « décompositionsrecompositions » de l’Évangile. Ils finissent par démolir la foi, même si, heureusement, ils ne peuvent atteindre et annuler le message qui fonde la foi. Rien ne s’oppose à une lecture et à une étude scientifiques des textes des Évangiles. Mais de là à fonder des écoles qui, elles-mêmes, sont fondées sur des hypothèses aux multiples a priori philosophico-religieux, il y a tout un monde vis-à-vis duquel il conviendrait non seulement d’être prudent, mais même réfractaire.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('0b795cf6-e5f0-5c68-9a36-010e0bfc3711:2', '0b795cf6-e5f0-5c68-9a36-010e0bfc3711', 2, $bl$2. « Avec autorité »$bl$, $bl$Comprendre le contenu des discours de Jésus-Christ pose une condition préalable : celle de reconnaître son autorité (voir Mc 1.22). Le mot, j’en conviens, n’est pas populaire de nos jours. Il est tombé en désuétude; il est même en pleine « érosion », ainsi qu’on le dirait aujourd’hui. Le terme « autorité » évoque la restriction des libertés individuelles, l’obstacle à l’émancipation de l’homme… Il est plus que probable que si Jésus se présentait actuellement au milieu de nous pour nous parler avec la même autorité que jadis, il trouverait un accueil froid, si ce n’est franchement hostile. Il s’aliénerait même ses plus enthousiastes admirateurs. Ceux qui crient à la face de l’Église « rendez-nous Jésus! » risqueraient de vociférer « nous ne voulons pas de cet homme et de son autorité! » Il y eut, on s’en souvient, un triste précédent, lorsque, un jour inoubliable, une foule déchaînée, menée par des démagogues, demanda la mort du Fils de Dieu.

Ainsi, paradoxalement, ceux qui évoquent son nom et s’abritent derrière « l’autorité morale » de l’enseignement de Jésus pour justifier et fonder leur violence et leurs excès, en le tenant pour le prototype du révolutionnaire, font complètement abstraction de l’ensemble de l’enseignement de Jésus et de l’autorité réelle avec laquelle il prononça ses discours sur la pureté sexuelle, sur l’indissolubilité du mariage, sur le pardon des offenses et sur l’annonce d’un Royaume transcendant et éternel.

Que Jésus ait parlé avec autorité sur la providence comme sur la création, sur Dieu en tant qu’être vivant et personnel, comme le Père de ses enfants, son propre Père, aucun lecteur, même le plus candide, ne pourrait l’ignorer. L’autorité morale de Jésus a dressé parmi nous une échelle de valeurs unique et universelle, tant pour servir aux grands et aux forts que pour guider les pauvres et enseigner les ignorants. L’enseignement « autoritaire » de Jésus ne supporte pas deux sortes d’accueil : enthousiaste lorsqu’il conforte nos opinions, réfractaire, voire farouchement hostile lorsqu’il incommode nos élucubrations insensées.

Accepter l’autorité de l’enseignement de Jésus exige la conversion de nos intelligences, une véritable repentance ou « métanoia », le terme d’intelligence pris au sens de notre esprit, voire de toute notre personne. La chute a produit des effets négatifs sur notre intelligence. Elle en est affectée autant que nos sentiments et notre volonté. Mais lorsque nous nous plaçons par la foi au bénéfice de sa rédemption et que nous nous fions au témoignage intérieur que son Esprit rend à nos esprits, lui, sa personne et son œuvre, ses discours et sa seigneurie seront pour nous le chemin, la vérité, la vie.

L’Évangile selon Marc rapporte l’une des premières scènes de son ministère public. La foule qui l’écoutait, étonnée, avait constaté aussitôt une différence essentielle entre lui et les scribes. Pourtant, ces derniers étaient les interprètes attitrés de la synagogue et des experts compétents. Ils jouissaient d’une réputation justifiée, non seulement en tant que théologiens, mais encore en tant que juristes. Plusieurs centaines d’années de tradition faisaient d’eux des maîtres d’une compétence incontestée. Mais ce qu’ils appelaient dans leur enseignement « les affaires de Dieu » n’était, en réalité, qu’ergotage juridique et disputes au sujet de vétilles. Ils déclaraient, expliquaient, appliquaient, mais n’auraient jamais osé crier à la manière des prophètes : « Ainsi parle le Seigneur ».

À vrai dire, dans son enseignement, Jésus n’apportait aucun élément religieux inédit ou révolutionnaire. Lui aussi s’inspirait directement de la révélation de l’Ancien Testament. D’où lui venait son autorité? S’agissait-il d’un pouvoir séducteur subjuguant ses auditeurs? Ce pouvoir-là ne manque pas dans l’arsenal de nombre de prédicateurs-charlatans, rompus aux mille ressources des artifices du langage. Mais l’autorité de Jésus et la nature de sa personne sont intimement et indissolublement liées. L’une découle de l’autre. La seconde seule explique la première. Ceux qui jadis le rencontrèrent sur les chemins de la Judée ou en territoire syro-phénicien comprirent cela, comme le comprennent de nos jours ceux qui, nombreux encore dans l’Église chrétienne, déclarent dans la confession universelle de la foi chrétienne : « Jésus-Christ Dieu et homme ». Lorsque Jésus de Nazareth, le prophète de Galilée, parlait, Dieu en personne, et pour être plus précis, la deuxième personne de la Trinité s’adressait aux hommes.

Aussi, il est absolument insensé de chercher dans les Évangiles les traces d’un Jésus de l’histoire qui ne serait pas simultanément le Christ de la foi. Une telle schizophrénie intellectuelle et spirituelle sied parfaitement aux spécialistes de la négation, mais répugne aux disciples, témoins du seul nom donné sous le ciel (Ac 4.12). « Celui qui m’a vu a vu le Père », déclarait Jésus (Jn 14.9). Et cette formule à laquelle il a constamment recours, n’est-elle pas une preuve supplémentaire de ce qu’il affirme être? « En vérité, en vérité je vous le dis… »

Ce Rabbi (maître) juif du 1er siècle de notre ère est la Parole de Dieu, son Logos, la Raison divine devenue chair, « pour nous et pour notre salut ». Jésus s’est servi de son autorité pour éclairer, approfondir et appliquer le contenu de l’Ancien Testament. Juge universel, il annonce le pardon des offenses à quiconque croit et se repent. Au brigand mourant sur la croix à l’heure même où il agonise, l’autorité de sa Parole promettait déjà l’accès au Royaume.

Ses phrases redoutables (anathèmes?) contre les hypocrites sont revêtues d’autant d’autorité que ses paroles consolatrices : au « retirez-vous de moi, vous qui commettez l’iniquité » (Mt 7.23) succède l’autorité divine et humaine de celui qui, par sa seule parole, expulsa des démons, apaisa les éléments déchaînés de la nature, guérit les malades, redonna la vie aux cadavres…

Parler de l’autorité de l’enseignement de Jésus c’est poser la question essentielle : « Qui dites-vous que je suis? » (Mt 16.15). L’Évangile selon Marc introduit son livre par les mots suivants : « Commencement de l’Évangile de Jésus-Christ, Fils de Dieu » (Mc 1.1). Le Christ est non seulement l’annonciateur de la Bonne Nouvelle, il est la Bonne Nouvelle en personne.

Nous avons reconnu son autorité contre toute autorité usurpatrice; celle des pouvoirs publics, celle d’une culture aliénée de Dieu, voire celle d’une fausse Église et de théologies ventriloques. À présent, comme jadis à Capernaüm, comme lors de la Réforme du 16e siècle, comme depuis vingt siècles, ne compte pour nous que l’autorité de la Parole du Fils unique incarné de Dieu. Elle réclame pour lui notre personne tout entière. Elle a droit à notre acquiescement. Nous avons le choix entre lui et le mensonge aux multiples visages et aux multiples facettes qui peuple notre monde et qui le sape, le corrompt et le détruit…$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('0b795cf6-e5f0-5c68-9a36-010e0bfc3711:3', '0b795cf6-e5f0-5c68-9a36-010e0bfc3711', 3, $bl$3. Les sources de son enseignement · 4. Parabole vivante$bl$, $bl$Nous signalerons en passant les diverses « sources » d’où Jésus a puisé son inspiration, et nous rappellerons les années obscures que Jésus avait passées dans une ville insignifiante de la Galilée; insignifiante pour les historiens de métier, mais pas pour celui qui était venu mener parmi les hommes, dans sa bourgade grouillante de monde, la vie de l’homme total. La plupart des images qu’il a utilisées sont empruntées à ses souvenirs d’enfance et d’adolescence. L’atelier dans lequel il a travaillé de ses mains a influencé sans doute sa mentalité d’homme. Les troupeaux qui paissaient dans les champs et leurs bergers l’ont certainement beaucoup intéressé. Enfant de la campagne, il a observé les champs s’étendant autour de Nazareth, ou remarqué encore sur un coteau une maison éclairée durant la nuit.

Les personnes humaines ont été pour lui un autre vaste champ d’observation. Mais il n’a pas été un simple observateur, un « psychologue », au sens courant du terme. Il a surtout été, suprêmement, le connaisseur par excellence de l’homme. Selon le témoignage de Jean, « il n’avait pas besoin qu’on lui rende témoignage de quelqu’un; il savait de lui-même ce qui était dans l’homme » (Jn 2.25).

Il a parlé d’enfants jouant sur la place publique, rappelé la manière dont une femme moud le blé ou comment telle autre ira importuner, avec une ténacité opiniâtre, le magistrat de la ville, jusqu’à ce qu’elle obtienne gain de cause. Même les paresseux ont été cités, car il avait dû les voir vagabonder nonchalamment dans les ruelles de sa ville; des chômeurs aussi, tirant le diable par la queue, victimes des problèmes économiques du moment. Sans doute, il s’est ému à la vue des mendiants étendus à même le sol, couverts d’ulcères nauséabonds, et il s’est indigné en voyant de riches bourgeois fermant les portes de leur cœur et de leur bourse face à la misère.

Peut-être rencontra-t-il personnellement un homme content de lui et propre juste, le pharisien de la parabole bien connue, et fit-il la connaissance d’un grand pécheur repenti obtenant miséricorde, lui qui n’était qu’un marginal. Enfin, peut-être aussi eut-il connaissance de l’aventure malheureuse de ce jeune écervelé qui, atteint de la folie des grandeurs et contaminé par la fureur de vivre, ramassa un jour tout son héritage et partit à l’étranger pour s’y vautrer, loin de toute entrave parentale, dans la déchéance morale, pour se retrouver, à la fin, dans un dénuement indescriptible et déshonorant.

La tragédie du sort, l’ironie des circonstances, la solitude des uns, le désespoir des autres, la valeur d’une seule personne, une sagesse à toute épreuve, ont tissé le canevas de ses inoubliables histoires appelées paraboles, utilisées comme des véhicules pour transmettre le message, des cartes d’invitation pour entrer dans le festin du Royaume.

Mais plus que de la vie vécue, il a puisé son inspiration dans le Livre de la vie : la Loi, les Prophètes et les Psaumes, auxquels il aura constamment eu recours comme à la Parole écrite de Dieu.

## 4. Parabole vivante

Examinons maintenant les raisons pour lesquelles ces paraboles elles-mêmes produisent si souvent l’effet contraire de ce qu’on aurait pu attendre.

« Simple comme l’Évangile », dit-on pour expliquer une vérité évidente, claire et rudimentaire. C’est de cette manière simple que Dieu s’est révélé aux hommes, dans l’extrême simplicité des discours de Jésus. Mais c’est aussi la raison pour laquelle la prédication de Jésus l’a conduit sur une croix. Il avait pourtant connu un début prometteur. Les gens ordinaires l’écoutaient avec plaisir et émerveillement. La foule le suivait d’une bourgade à l’autre afin de l’entendre et s’accrochait à chacune de ses paroles. Mais la popularité de Jésus n’a pas duré et, en moins de quatre ans, celui-ci connaissait, à vue humaine, un échec et une fin vraiment misérables.

Les responsables de sa condamnation n’étaient pas seulement les chefs et les adversaires haineux du Sauveur. Le peuple, autrefois enthousiaste, avait consenti et pris part à ce délire criminel. Déjà un jour, au début de son ministère, ses concitoyens de Nazareth avaient voulu l’éliminer physiquement.

« Ils furent tous remplis de fureur dans la synagogue, lorsqu’ils entendirent cela. Ils se levèrent, le poussèrent hors de la ville et le menèrent jusqu’à un escarpement de la montagne sur laquelle leur ville était bâtie afin de le précipiter en bas » (Lc 4.28-29).

La popularité de Jésus n’a pas duré même auprès de ceux qui semblaient sincères. Parmi eux, il y avait ceux qui pensaient avoir trouvé enfin le grand Prophète. Intéressés par ses discours, impressionnés par ses miracles, reconnaissants pour la guérison de leurs malades, le jour où ils l’ont entendu se déclarer Fils de Dieu, Sauveur des pécheurs, ils lui ont tourné le dos, « ils cessèrent d’aller avec lui » (Jn 6.66). Ce fut le commencement de la fin d’un prédicateur de talent et de succès. Jamais le rocher tarpéen n’avait été aussi proche du Capitole…

Quelles furent les raisons véritables de ce retournement? Les contemporains de Jésus ne l’auraient-ils pas compris? Comment un ministère aussi brillant avait-il pu aboutir à la crucifixion? Personne ne parlait avec autant de simplicité et de clarté, de manière aussi directe. « Il parlait en paraboles »; des histoires et des illustrations surprenantes, des images frappantes prises sur le vif. Jésus a prêché de manière à ce que tous, grands et petits, gens cultivés ou ignorants, puissent le comprendre. Il a résumé le grand Évangile du salut en des mots d’une extrême simplicité. Or, si étrange que cela puisse paraître, cet Évangile ne pénétrait pas leur cœur. Peut-être certains l’ont-ils critiqué pour cette simplicité même, pour utiliser des illustrations aussi ordinaires, de son propre cru et ne se référant à d’autres autorités que la sienne… Singulier prédicateur! Mais qui pourrait évaluer le prix et mesurer la peine que cette extrême simplicité a coûtés à Jésus-Christ, le Fils de Dieu, la Parole éternelle, en qui sont cachés tous les trésors de la sagesse divine? Qui ne pourra jamais comprendre ce qu’il en a coûté au Fils de Dieu de s’exprimer avec un langage accessible même aux jeunes enfants?

Or, la grande parabole, ce fut sa propre personne, Dieu venant au monde en forme humaine. Ceux qui entouraient Jésus n’entendaient pas simplement des paraboles, ils voyaient la plus grande des paraboles, une parabole vivante : le grand Dieu du ciel et de la terre quittant son éternité, enfermé dans nos limitations, enveloppé dans une forme terrestre… Ne pourrons-nous jamais mesurer la distance qui le séparait des hommes? Pourtant, il l’a parcourue; il a voulu atteindre chacun d’entre nous, descendre du niveau le plus élevé de la vérité à l’échelle la plus basse de la communication. Quel chemin étrange et douloureux a-t-il dû parcourir pour permettre à chaque pécheur d’entendre le message du salut! Car il ne suffisait pas de leur parler en paraboles, il fallait encore vivre au milieu d’eux, être leur Sauveur…

Le Christ en personne est l’Évangile vivant. Il vint non seulement prêcher l’Évangile, mais surtout pour qu’il y ait un Évangile. Sa personne constituait la substance de ses sermons. Sa chaire de prédicateur fut dressée non seulement dans la rue et les synagogues, sur les collines ou au bord de la mer, mais surtout sur le bois maudit du Calvaire et dans un tombeau qui resta vide. La mort et la résurrection de Jésus-Christ sont le cœur de tout l’Évangile. Et c’est là l’unique explication de sa venue parmi les hommes. Ce qu’il a prononcé était la grande vérité, la vérité qu’il fallait entendre d’urgence. Mais en dépit de ce contact direct, les uns ne l’ont pas compris et les autres l’ont ouvertement refusé.

Il en est ainsi depuis vingt siècles. Depuis deux mille ans, les convertis de Jésus-Christ sont bien peu nombreux. L’Église véritable est constituée par une infime minorité. Il faut dire que l’Évangile contraint un bon nombre de desseins et de pulsions qui existent dans le cœur de l’homme et repousse celui-ci plus qu’il ne le séduit. Deux mille ans de prédication simple et claire que les hommes ne tiennent pas à comprendre! Et lorsqu’ils la comprennent, c’est souvent pour la refuser…

Un jour, les disciples demandaient à Jésus de leur expliquer une certaine parabole. Jésus leur répondit qu’il leur était donné de comprendre le mystère du Royaume, mais « pas à ceux du dehors ». Pourtant, rien ne devait rester mystérieux, car en lui la révélation de Dieu est pleine, totale. Aucune ambiguïté sophiste, nulle complication théologique. Comment expliquer la différence entre ceux qui désirent comprendre et ceux qui résistent? « C’est à vous qu’a été donné le mystère du Royaume de Dieu, mais pour ceux du dehors, tout se passe en paraboles… » (Mc 4.11). Malgré la simplicité des discours et la clarté des paraboles, il fallait autre chose pour croire en lui. Leurs yeux, leurs oreilles et surtout leurs cœurs devaient s’ouvrir sous le miracle du Saint-Esprit avant de répondre par la foi. Car, autrement, la Parole allait produire l’effet contraire, « afin que tout en regardant bien, ils ne voient pas et qu’en entendant bien, ils ne comprennent pas, de peur qu’ils ne se convertissent et qu’il ne leur soit pardonné » (Mc 4.12). En d’autres mots, les auditeurs de Jésus n’étaient nullement disposés à se convertir et à être pardonnés, car tout leur être, tout leur orgueil et toute leur propre justice se dressaient contre l’Évangile et contre le Fils de Dieu. Seul le miracle de la grâce pouvait les rendre accessibles et réceptifs. C’est exactement ce qui s’était produit avec les disciples. Pourquoi eux et non pas les autres? Dieu seul le sait!

Il reste une question troublante. Pourquoi Jésus continue-t-il à prêcher? Pourquoi ne change-t-il pas de méthode? Ce n’est pas une question à laquelle il est facile de répondre. Mais qu’auriez-vous fait, vous, devant un enfant sourd et muet, qui ne parle ni n’entend? N’auriez-vous pas tout essayé pour l’atteindre? Car vous l’aimez; il est sorti de vos flancs; il est chair de votre chair et votre sang circule dans ses veines. Il en est ainsi avec Jésus. Certes, dans ce cas, les auditeurs seuls sont responsables, et mon illustration ne convient pas parfaitement. Ce que je veux dire, c’est que Jésus ne les abandonne pas parce qu’ils sont ses créatures, parce qu’ils portent l’image de Dieu. Il ira jusqu’au bout pour se faire comprendre, mais ce sera de leur faute s’ils ne le comprennent pas. Jésus-Christ n’abandonne jamais personne. Ce sont les hommes qui se détournent de lui. Ainsi, sont-ils inexcusables.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('0b795cf6-e5f0-5c68-9a36-010e0bfc3711:4', '0b795cf6-e5f0-5c68-9a36-010e0bfc3711', 4, $bl$5. Notre prédication · 6. La parabole$bl$, $bl$Chaque prédicateur sait que son message produit un double effet : Ou bien ses auditeurs l’entendent et l’accueillent, ou bien ils le rejettent. C’est pourquoi il prie avant chaque sermon pour demander le miracle du Saint-Esprit. Le prédicateur le plus éloquent et le plus doué sait que le meilleur de ses sermons ne convertira personne si Dieu n’ouvre pas les cœurs. Il y a des miracles de conversion parce que Dieu, par son Esprit, agit par la prédication. C’est pourquoi aucun véritable prédicateur de l’Évangile n’abandonnera jamais son ministère.

Oui, quelle parole étrange que celle qui produit la vie ou la mort, le salut ou le jugement. L’Église et le monde, les hommes qui sont dedans et ceux qui restent dehors sont séparés par un fossé infranchissable. Ils entendent une histoire dont le sens littéral leur est accessible, mais dont la signification véritable, captée par les uns, est refusée par les autres.

Le problème de l’Évangile n’est jamais celui de la communication. Dieu parle simplement, avec toute la clarté requise. Il nous dit ce que nous devons faire pour être sauvés. Si nous refusons de confesser nos fautes et de croire en Jésus-Christ, nous ne connaîtrons jamais le mystère du Royaume.

Mais remarquons l’attitude de Jésus envers ses disciples. Il leur explique en tête-à-tête ce qu’ils n’ont pas compris. Toute la vérité est explorée et exposée au grand jour. Il les aide à poser des questions et à exposer leurs problèmes. Il s’occupe de leurs doutes et de leurs craintes, et alors tout devient clair et lumineux : le sens de l’Évangile, l’importance de la foi. Certes, Jésus n’a pas répondu à toutes leurs questions. Sans doute, ils en avaient chaque jour de nouvelles, et chaque jour ils devaient s’adresser à lui de nouveau, car ils en avaient besoin. Mais la vraie, l’ultime réponse était sa personne même. Si nous le connaissons comme Sauveur, il résout la question essentielle : « Que dois-je faire pour être sauvé? » Le Christ a donné sa chair et son sang pour répondre à cette question.

## 6. La parabole

L’enseignement de Jésus a revêtu des formes diverses; elles étaient si vivantes, si frappantes qu’elles saisissaient l’imagination de son auditoire et l’émerveillaient. S’il est vrai que le Christ n’a pas innové — car ses discours se réfèrent constamment à l’Ancien Testament et notamment au sommaire de la Loi, au Lévitique et au Deutéronome — cependant, un vent nouveau et frais les parcourt d’un bout à l’autre : le souffle puissant de l’Esprit vivifiant.

Parmi les formes les plus familières de ses discours, les plus prisées aussi, se trouvent les paraboles. Le mot vient du grec et, étymologiquement, signifie « placer à côté » et, par extension, « comparer » ou « illustrer ». Son équivalent hébreu est « machal », qui signifie « énigme » et aussi « proverbe ». L’un des livres du groupe des écrits dits de sagesse de l’Ancien Testament porte le titre de Proverbes, en hébreu : « mechalim » (au pluriel).

Nous nous occuperons spécialement des paraboles du Nouveau Testament, celles rapportées dans les quatre Évangiles. Cependant, il nous faut distinguer entre parabole, métaphore, similitude, allégorie et même illustration parabolique. Car il est possible de confondre ces genres les uns avec les autres et ne pas saisir le sens des discours du Christ, et alors, manquer le message que transmettent ses paraboles.

Une définition assez intéressante de la parabole a été donnée par un théologien réformé, pour qui elle est « une histoire terrestre avec une signification céleste ». Il s’agit de quelque chose, objet ou réalité, qui n’est pas clair en soi, mais le devient comparé à un autre objet ou réalité qui, lui, est clair. La comparaison en éclaire le sens. De très nombreuses paraboles commencent par la phrase ou l’aphorisme bien connu : « le Royaume de Dieu est semblable à… un homme, une femme, un roi, un commerçant, etc. »

Le Royaume est l’un des thèmes qui apparaissent le plus souvent, mais il est aussi le plus complexe. Acceptons le fait que Jésus n’a pas tenu à nous en donner une définition complète, mais il a raconté de brèves anecdotes pour révéler la nature de ce Royaume, au lieu de nous faire un cours magistral…

Le terme parabole peut être ambivalent. Un seul mot peut transformer en parabole une simple comparaison : le manteau auquel on ajoute un morceau d’étoffe neuf, le vin nouveau qu’on met dans de vieilles outres, ou encore le sel qui s’affadit. C’est de cette manière vivante, pénétrante, que Jésus a exposé les grandes vérités spirituelles et morales. Nombre de ses discours sont essentiellement des illustrations de nature parabolique. Certains en ont dénombré jusqu’à 70, mais en un sens étroit, leur nombre se situe vraisemblablement autour de 26 (la liste donnée plus loin ne veut pas être une statistique précise de celles-ci). On pourrait les diviser en deux groupes : d’une part, les paraboles principales, subdivisées en paraboles apparaissant dans un seul Évangile, dans deux Évangiles, dans trois Évangiles; d’autre part, les illustrations paraboliques.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('0b795cf6-e5f0-5c68-9a36-010e0bfc3711:5', '0b795cf6-e5f0-5c68-9a36-010e0bfc3711', 5, $bl$7. Analyse des paraboles · 8. Le but des paraboles$bl$, $bl$La parabole est une sorte d’allégorie à laquelle Jésus a recours afin de rendre accessible par des exemples concrets un enseignement qui aurait pu sembler trop abstrait à ceux qui écoutaient sa prédication sans y être préparés. Ces récits s’adressent parfois à des foules, parfois aux seuls disciples, pour lesquels Jésus ajoute, incidemment, un commentaire, leur expliquant qu’ils doivent être à même de connaître les mystères du Royaume. À ceux « du dehors », il parle en paraboles, afin « qu’en entendant, ils n’entendent ni ne comprennent ». Même si, après une série de paraboles, Jésus pose à ses apôtres la question « avez-vous compris tout cela? » et que leur réponse est affirmative, il semble bien qu’ils ne saisissent que bien imparfaitement le sens du message; ils n’ont pas encore reçu les lumières de l’Esprit Saint qui doit leur expliquer toutes choses (Jn 16.12-13).

Le terme « parabole » revient quelque 50 fois dans le Nouveau Testament, dont 48 dans les synoptiques et deux dans l’épître aux Hébreux. Il désigne parfois un simple proverbe (Lc 4.23) ou une simple comparaison (Mc 3.23-27), un conseil imagé (Lc 14.7), une sentence (Mc 7.15-17). Il désigne surtout, et c’est à ce sens que nous nous attacherons, les récits dont Jésus se servait pour illustrer son enseignement. En ce sens, la parabole évangélique cherche à donner une leçon morale ou religieuse, et elle n’est pas une simple expression du bon sens commun. De ce fait, il y aura toujours lieu de chercher d’abord la leçon visée qui se cache sous le récit, et que nous appellerons la pointe de la parabole.

Les éléments descriptifs mis en œuvre peuvent, même dans la parabole, déborder le vraisemblable, par exemple qu’un berger puisse abandonner dans le désert 99 brebis, pour courir à la recherche de la 100e qui s’est égarée… Il faut regarder la leçon visée et non pas la lettre de l’histoire. Ainsi, l’économe infidèle de Luc 16 n’est pas donné comme un exemple de vertu; le Seigneur veut simplement dire que nous devons, dans les affaires propres à la vie de la foi, mettre autant d’application et de zèle qu’en a mis cet homme, rusé et malhonnête, dans ses affaires mondaines. Ne cherchons donc pas un sens précis à tous les détails d’une parabole, même si les Pères de l’Église dans le passé et des prédicateurs modernes l’ont fait plus que de raison. Les détails peuvent servir simplement d’ornement littéraire.

Lorsqu’il est évident que dans un récit tous les détails sont revêtus d’un sens, nous avons affaire à un autre genre littéraire voisin, mais différent : l’allégorie. Ces deux genres sont parents, et des détails allégoriques peuvent se glisser dans une parabole; le purisme littéraire n’est pas toujours de mise. Le quatrième Évangile contient deux récits paraboliques que nous appelons généralement des allégories, celui du bon Berger et celui de la Vigne. Mais, à côté de cela, on peut relever chez Jean nombre de comparaisons qui sont des paraboles en miniature. On peut dire, sans se tromper, que toute parabole (et même allégorie) se ramène à une comparaison : « de même que… de même ». Ainsi, pour la parabole de l’enfant prodigue, on peut résumer la leçon donnée à cette phrase : de même qu’un père plein de tendresse reçoit à bras ouverts un fils rebelle et fugitif qui, ayant quitté la maison paternelle, y revient repentant, de même le Père céleste est prêt à recevoir le pécheur qui se convertit.

Notons que les paraboles sont comparées et contrastées; ainsi, un certain nombre d’entre elles vont en pairs, comme le pharisien et le péager, le riche et Lazare, les deux fils, le prodigue et le frère aîné, les deux fondations, des arbres bons et mauvais, le trésor et la perle, la pièce d’étoffe et le vêtement, le vin et les outres, les brebis et les boucs, le bien portant et le malade, les veilleurs et les endormis, les deux débiteurs, le sel et la lumière, le festin de noces et le grand dîner, les talents et les mines.

## 8. Le but des paraboles

Pour quelle raison Jésus a-t-il eu recours à ce mode d’enseignement? La raison principale pour laquelle le Christ s’est servi d’une telle méthode d’enseignement est exposée dans Matthieu 13.10-17. Les disciples furent les premiers à poser la question au Maître. « Les disciples s’approchèrent et lui dirent : Pourquoi leur parles-tu en paraboles? » (Mt 13.10). Le Christ y donne une double réponse. « Jésus leur répondit : Parce qu’il vous a été donné de connaître les mystères du royaume des cieux, et qu’à eux cela n’a pas été donné » (Mt 13.11).

L’un des buts est clair. Jésus tenait à rendre sa parole, sa vérité, claire et vivante. Il a raconté de courtes histoires que tout auditeur pouvait comprendre. La parabole du bon Samaritain est tellement plus persuasive et vivante qu’une longue dissertation philosophique sur la philanthropie ou les devoirs de l’homme envers son prochain. La tendre affection d’un berger pour une brebis égarée, c’est tellement plus émouvant qu’un discours théologique sur la miséricorde divine! (Non pas qu’on puisse faire l’économie des discours ou des traités théologiques; mais à condition qu’ils rendent fidèlement l’esprit et la lettre des discours de Jésus).

Les paraboles avaient encore, selon Jésus, un autre but. L’on pourrait estimer qu’il s’en est seulement servi comme un prédicateur actuel se sert d’une illustration pour rendre son message plus accessible à l’auditeur. Cependant, Jésus explique qu’il vise un autre objectif. Elles étaient aussi destinées à cacher la vérité (voir Mt 13.13). Si elles révélaient des vérités profondes à « ceux qui avaient des yeux pour voir et des oreilles pour entendre », pour d’autres, aveugles et sourds à la Parole divine, ce n’étaient qu’historiettes poétiques ou intéressantes, sans plus.

Jésus s’est donc servi des paraboles à cause de l’incrédulité de ses auditeurs, incrédulité ou incompréhension due à leur cécité spirituelle. Même lorsqu’il enseigna clairement et ouvertement, ceux qui le refusaient ne voulurent pas le comprendre. Tous les hommes n’acceptent donc pas la vérité révélée. De là son principe : « Car on donnera à celui qui a, et il sera dans l’abondance, mais à celui qui n’a pas, on ôtera même ce qu’il a » (Mt 13.12). Puisque les hommes refusaient de croire en son clair enseignement, il se servit des paraboles pour révéler la vérité à ceux qui faisaient preuve de disponibilité spirituelle, mais le cacha à ceux qui s’obstinaient à demeurer aveugles en sa présence. « C’est pourquoi je leur parle en paraboles, parce qu’en voyant ils ne voient pas, et qu’en entendant ils n’entendent ni ne comprennent » (Mt 13.13).

C’est une dure déclaration que celle qui dit qu’une parabole a été conçue pour obscurcir, égarer, endurcir. Soyons reconnaissants de ce que Dieu nous en ait révélé l’essentiel. Mais ceci ne préjuge pas d’une supériorité quelconque par rapport à autrui. En dernier ressort, Dieu seul décide qui sera accepté ou refusé dans son Royaume.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('0b795cf6-e5f0-5c68-9a36-010e0bfc3711:6', '0b795cf6-e5f0-5c68-9a36-010e0bfc3711', 6, $bl$9. La diversité des paraboles · 10.Le thème des paraboles$bl$, $bl$Onze des paraboles sont destinées à illustrer le Royaume de Dieu : le bon grain et l’ivraie, le grain de sénevé, le levain dans la pâte, le trésor caché, la perle, le serviteur impitoyable, les noces royales, les ouvriers de la onzième heure, les vierges folles et les vierges sages. L’une d’elles, le grain de sénevé, se trouve dans les trois synoptiques, deux autres seulement chez Luc : le levain, les noces royales. La onzième, celle de la semence qui pousse d’elle-même, est particulière à Marc.

La parabole des dix vierges appartient, en outre, à la catégorie de celles qui exhortent à la vigilance comme celles du figuier, du voleur de nuit et de l’esclave fidèle.

La parabole des talents (ou des mines) est une exhortation à l’activité; celle des deux fils a pour conclusion : les publicains et les prostituées vous précéderont dans le Royaume de Dieu; celle de la lampe exprime qu’il n’y a rien de caché qui ne doive être manifesté. Deux des plus fameuses paraboles sont celle du semeur, qui démontre l’efficacité de la Parole de Dieu selon le terrain sur lequel elle tombe, et la parabole des vignerons homicides, allusion à la passion du Christ.

Particulières à l’Évangile de Luc sont les paraboles du bon Samaritain, de l’ami importun, du figuier stérile, deux des trois paraboles dites de « miséricorde », celles de la brebis perdue (à laquelle fait allusion aussi Matthieu), de la drachme perdue, de l’enfant prodigue; celles du gérant ou économe malhonnête, de Lazare et du mauvais riche, du juge inique, du pharisien et du publicain.

L’Évangile de Jean contient certaines paraboles qu’on assimile volontiers à de véritables allégories, comme celles du bon Berger, du cep et des sarments, etc.

Tout ce que nous appelons parabole n’en est donc pas forcément une. Il existe une différence fondamentale par exemple entre le bon Samaritain, qui est une vraie parabole, et le discours sur le levain, qui n’est qu’une similitude. Ces deux diffèrent encore du « vous êtes le sel de la terre » (Mt 5.13), laquelle est une métaphore, ou du « cueille-t-on des figues sur des chardons? » (Mt 7.16), qui est un épigramme.

Le bon Samaritain est l’exemple parfait de la vraie parabole. C’est une histoire pure et simple avec un commencement et une fin; elle comporte un plan. D’autres exemples sont la brebis perdue, le fils prodigue, l’invitation au festin, les ouvriers dans la vigne, le mauvais riche et Lazare, les dix vierges… Ce qui est dit du semeur ou du grain de sénevé est vrai aussi du levain. De telles paraboles sont des illustrations tirées de la vie quotidienne, au moyen desquelles Jésus voulut faire passer une vérité.

Il faut encore noter que, dans certains cas, les vignerons criminels par exemple (Mc 12.1-11; Mt 21.33- 34; Lc 20.9-18), nous nous trouvons en face d’une parabole assez proche de l’allégorie, dans laquelle plusieurs détails de l’histoire représentent quelque chose (comme la parabole du bon Samaritain chez Augustin). Cependant, nous dirons de nouveau que la parabole n’est pas une allégorie, même si parfois elle peut nous apparaître sous les traits de celle-ci. La différence s’explique, bien entendu, par leurs fonctions respectives, l’une différente de l’autre. Parce que toutes les paraboles ne sont pas d’un seul genre, on ne peut pas nécessairement établir des règles générales s’appliquant à chacune individuellement.

## 10.Le thème des paraboles

La présence et l’absence du Seigneur et son prochain avènement sont présents dans certaines paraboles, en même temps que notre obligation envers lui. Le semeur est absent, nous devons porter des fruits, car il viendra moissonner. Un festin se prépare, nous devons nous y rendre, l’hôte arrive; l’homme riche part, nous devons nous occuper des talents confiés; cet homme revient, il demandera des comptes.

Le thème du jugement est aussi présent dans les paraboles : jugement rétributif et distributif; châtiment pour la faute, récompense pour la fidélité. On pourra étudier pour ce thème l’ivraie et le bon grain, les bons et les mauvais poissons, les invités sans vêtements appropriés, les serviteurs fidèles et les mauvais, les vierges prudentes et prévoyantes et les vierges insensées, les méchants boucs et les brebis honnêtes, les serviteurs empressés et les paresseux…

Si l’on consulte une table analytique ou une synopse des Évangiles, au mot parabole on verra toute la gamme des sujets traités. Tout l’enseignement chrétien y est représenté. Il serait utile d’établir également une liste de thèmes individuels, tels que richesse et pauvreté, anxiété et joie, parole de Dieu, sévices, vigilance, diligence, compassion, prière, etc.

Mais le thème central en est le règne de Dieu. On trouvera aussi des éléments relatifs à la nature de Dieu : le Père et sa bonté; la mission de charité du Christ, le Fils de Dieu; l’annonce et la nature de l’Église que le Christ a instituée; le comportement que doit avoir le disciple du Sauveur; les thèmes eschatologiques, c’est-à-dire ceux qui se réfèrent à la fin des temps; ceux qui concernent la passion et l’avènement glorieux du Christ… La gamme serait encore plus large si l’on tenait compte des simples comparaisons ou figures, qui ne sont pas construites en récits paraboliques et que certains appellent des paraboles mineures, pour les distinguer des paraboles majeures ou véritables.

À ce sujet, il faut préciser, s’il en était besoin, qu’il ne s’agit certainement pas d’une identification littérale du Royaume avec les réalités terrestres et matérielles qui le représentent. Comparer le Royaume de Dieu à un grain de moutarde ou à un marchand ne signifie pas établir une identité entre le Royaume et les images employées. L’expression veut seulement dire « tel est aussi du cas du Royaume de Dieu, il en va exactement de même avec le Royaume de Dieu ». Il s’agit d’indiquer la nature du Royaume, non d’en décrire les composantes.

Les paraboles du Royaume rapportées par Matthieu et Marc ne sont pas simplement relatives au Royaume; elles sont la proclamation même de ce Royaume. D’où la pointe de ces paraboles et l’urgence d’y répondre. C’est l’heure, dépêchez-vous, dit Jésus. On se rend compte que le Royaume est à la fois présent et pas encore là, mais l’accent principal tombe sur le déjà. Le Royaume est déjà parmi vous. Le jugement est imminent, désastre et catastrophe sont à la porte. Pourtant, la Bonne Nouvelle du salut est librement annoncée et offerte (exemples : le riche insensé, l’économe malhonnête). L’heure est urgente, elle appelle à prendre une décision et une action; elle appelle surtout à la repentance; c’est l’heure du salut. Le Royaume déjà présent est une Bonne Nouvelle.

L’urgent message du Royaume, déjà présent et qui sera bientôt achevé, est encore nécessaire de nos jours. Ceux qui ne pensent qu’à s’assurer possessions matérielles et bien-être terrestre ont urgemment besoin d’être avertis du jugement imminent; les égarés, eux, ont besoin d’entendre l’annonce de la Bonne Nouvelle. L’heure de l’accomplissement est arrivée; c’est là la note dominante du message du Royaume. L’homme fort a été désarmé; les pouvoirs du mal vont céder; le médecin vient guérir les malades; les lépreux sont purifiés; ceux qui sont chargés de lourds fardeaux, et tout d’abord celui de la faute, doivent savoir qu’elle a été expiée; les brebis perdues sont ramenées au bercail du bon Berger; la porte de la maison paternelle est grande ouverte pour accueillir le fugitif; les pauvres et les mendiants sont invités au banquet; un maître généreux, à la bonté imméritée, donne le même salaire aux ouvriers normaux qu’à ceux embauchés sur la fin de la journée; une très grande joie remplit les cœurs, car l’année de grâce est inaugurée. Celui dont la majesté était voilée apparaît, et cette majesté éclate dans chacun de ses mots et dans chacune de ses paraboles.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('0b795cf6-e5f0-5c68-9a36-010e0bfc3711:7', '0b795cf6-e5f0-5c68-9a36-010e0bfc3711', 7, $bl$11.Lire les paraboles$bl$, $bl$Nous avons déjà dit que la parabole évangélique a été définie comme une histoire terrestre avec un sens céleste. C’est là une définition simple et correcte. La parabole n’est pas toujours une histoire vraie, vécue; elle ne rapporte pas un événement qui s’est déroulé réellement. Il n’est cependant pas exclu qu’elle soit en rapport avec un fait réel.

Une grande pensée sous-tend l’emploi des paraboles, à savoir que les lois qui régissent le monde naturel peuvent s’appliquer aussi au monde spirituel. Ce n’est pas étonnant, puisque c’est le même Dieu qui est l’Auteur et Créateur de ces deux mondes. Jésus a parfaitement vu leur unité. Aussi pouvait-il se servir librement du monde sensible présent comme source pour illustrer des réalités spirituelles. Par exemple, dans la parabole du semeur, Jésus dit que ce ne sont pas tous les grains semés par le laboureur qui produisent des fruits; sa conclusion est que la prédication de l’Évangile ne convertira pas davantage tous ses auditeurs (ni, d’ailleurs, les nôtres).

C’est à cause de ce réalisme des paraboles qu’il faut généralement se garder de les prendre comme des allégories, c’est-à-dire de chercher la signification symbolique de chacun des traits du récit. La parabole n’est pas une énigme à déchiffrer, mais une ressemblance à saisir. Ceux qui se refusent à cet effort montrent par là leur endurcissement et se préparent au jugement final. Ce jugement est entre les mains de Dieu. Il sait d’avance qui croira et qui ne croira pas, car c’est lui qui dirige tout. C’est pourquoi, à certains, ces choses sont « données ». Ils sont appelés ailleurs « les élus du Père ».

Ce n’est pas non plus pour rendre son enseignement obscur, comme s’il s’agissait d’un enseignement ésotérique compréhensible aux seuls initiés. C’est parce que c’est dans la nature même du Royaume d’être un mystère… Un mystère est un enseignement caché qui est révélé. Le Royaume, c’est le secret que Jésus révèle.

« Ce que l’œil n’a pas vu, ce que l’oreille n’a pas entendu et qui n’est pas monté au cœur de l’homme, tout ce que Dieu a préparé pour ceux qui l’aiment. À nous, Dieu nous l’a révélé par l’Esprit » (1 Co 2.9-10).

Ainsi, la parabole devient l’occasion d’une révélation. Lorsque Jésus parle en paraboles, quelque chose doit se passer dans l’esprit de ceux dont le Royaume des cieux s’approche de la sorte. Jésus en montre une image très simple, tirée de la vie courante, une image que tout le monde peut voir et comprendre. Mais il faut qu’à travers cette image, au-delà d’elle, soit discernée la réalité qu’elle recouvre : « Que celui qui a des oreilles entende! » (Mt 13.9). « Que celui qui peut comprendre comprenne! » (Mt 19.12). Cet événement décisif, qui est provoqué par la parabole, c’est le miracle de la foi. C’est pour susciter, pour éveiller la foi de ses auditeurs que Jésus s’adresse à eux de cette manière. Mais comment cela peut-il se faire? Jésus n’hésite pas à répondre : cela est donné.

« Les disciples s’approchèrent et lui dire : Pourquoi leur parles-tu en paraboles? Jésus leur répondit : Parce qu’il vous a été donné de connaître les mystères du Royaume des cieux, et qu’à eux, cela n’a pas été donné. Car on donnera à celui qui a, et il sera dans l’abondance, mais à celui qui n’a pas, on ôtera même ce qu’il a » (Mt 13.11-12).

Mais ces affirmations de Jésus n’excluent nullement la liberté. Ceux qui ne sont pas élus sont aussi ceux qui n’ont pas voulu recevoir l’Évangile. Personne ne peut dire : « la foi ne m’est pas donnée; je ne suis pas un bon terrain ». C’est pourquoi Jésus invite ses auditeurs à croire. La foi a pour effet de mieux croire encore. L’incrédulité aboutit à un appauvrissement continuel : « On donnera à celui qui a, […] celui qui n’a pas, on ôtera même ce qu’il a. »

L’idée centrale de la parabole est qu’il y a une efficacité de la Parole, même si elle semble souvent improductive. Si elle échoue, ce n’est pas faute de puissance, mais parce qu’elle ne trouve pas un terrain favorable. Mais lorsqu’elle réussit, sa fécondité est admirable. Que personne ne se décourage donc en constatant que le ministère de Jésus et l’action de l’Évangile semblent ne pas réussir. Que celui qui a des oreilles entende. Que sa foi en la puissance de l’Évangile soit inébranlable. Mais si nous nous reconnaissons à travers la description de l’un des terrains, ou de plusieurs à la fois, que faire? Doit-on se résigner avec fatalisme à être un mauvais terrain ou se réjouir orgueilleusement d’en être un bon, ou se borner à une exhortation morale superficielle : « tâchons d’être de bons terrains »? Tout cela n’est pas le centre de la parabole. Ces paroles doivent créer chez nous la crainte d’être de ceux pour qui la Parole sera inefficace. Cette crainte engendre la repentance et la foi. Dès lors, si nous produisons du fruit, il est clair que Dieu a fait de nous par sa grâce des « enfants du Royaume ». Toute autre spéculation sur nous-mêmes et sur les autres, ou encore sur la prédestination doit être écartée pour faire place à une réponse décisive à l’appel de Jésus.

Nous l’avons dit déjà, aussi étrange que cela puisse paraître, depuis les premiers siècles de l’Église jusqu’à nos jours, les paraboles du Christ ont été souvent très mal interprétées. Ce malentendu provient de la confusion entre parabole et récit allégorique.

La différence entre une parabole et une allégorie, par exemple l’image paulinienne du militant chrétien et de son armure dans le chapitre sixième de la lettre aux Éphésiens, ou encore le célèbre Voyage du Pèlerin de John Bunyan, consiste en ce que, dans l’allégorie, chaque détail forme une unité, une métaphore indépendante possédant un sens propre, tandis que la parabole, elle, veut attirer l’attention sur un point central. Ainsi, la parabole de l’enfant prodigue (Lc 15), que l’on devrait plutôt appeler la parabole du père miséricordieux, puisque c’est ce dernier qui en est la figure dominante, éclaire la vérité du pardon immérité accordé au pécheur repenti.

Écoutez cependant l’interprétation qu’en a donnée l’un des plus éminents Pères de l’Église postapostolique, Tertullien. Selon l’illustre théologien, docteur de l’Église, le fils aîné représenterait les juifs, le fils cadet (prodigue) les chrétiens, la part d’héritage qu’il réclame et obtient du père serait la connaissance de Dieu que possède tout homme par sa naissance, et le citoyen du pays étranger à qui il loue ses services serait le diable; la belle robe qui lui sera accordée à son retour serait la filiation dont Adam avait été déchu, et le festin qui a suivi représenterait la sainte Cène… On peut être reconnaissant à Tertullien de n’avoir pas assimilé le veau gras, immolé pour la circonstance, à un innocent personnage acceptant d’être sacrifié pour nous servir comme modèle de consécration…

Mais même cette grande ingéniosité de Tertullien pâlit en comparaison des trouvailles d’Augustin, pourtant l’un des plus grands docteurs de l’Église de tous les temps, dans son interprétation de la parabole du bon Samaritain. Le « certain homme » qui descendit de Jérusalem à Jéricho serait Adam, Jérusalem représentant la cité céleste de paix dont il s’éloigne et déchoit ainsi de la citoyenneté; Jéricho, elle, représenterait la nature humaine mortelle; les bandits qui se ruent sur lui sont, bien entendu, Satan et ses hordes démoniaques le dépouillant de son immortalité… Le prêtre et le Lévite passant outre la victime ne pourraient être que les dispositions de l’Ancienne Alliance, incapables de secourir et de sauver l’homme en condition de chute. Le bon Samaritain est le Christ en personne, et là nous n’aurons pas d’objection; le pansement des plaies du voyageur imprudent signifierait la restriction en celui-ci de la force du péché, et l’huile versée sur ses blessures, la consolation qu’apporte l’espérance. La monture qui le transporte à la prochaine auberge représenterait la chair dans laquelle le Christ s’était incarné; l’auberge, cela va sans dire, est l’Église, l’aubergiste n’est autre que saint Paul et les deux pièces d’argent laissées en gage, les commandements d’amour…

Si tant d’imagination peut nous amuser, elle ne nous aide pas pour autant à avoir une intelligence correcte de cette admirable parabole. Nous pouvons sourire aux dépens du grand docteur de l’Église, que nous ne cesserons pas pour autant d’admirer, mais la pratique de telles extrapolations reste, hélas!, largement répandue encore de nos jours.

Ce fut un interprète du Nouveau Testament, l’Allemand Adolf Jülicher qui, à la fin du siècle dernier, protesta contre une herméneutique aussi fantaisiste qu’arbitraire. Pour lui, les paraboles n’étaient pas des discours allégoriques ou des cryptogrammes à déchiffrer à l’aide d’une exégèse subtile et ingénieuse. Elles possèdent, au contraire, un seul point central. C’est sur celui-ci que devrait se concentrer toute comparaison; les détails de l’histoire ne sont là que pour la rendre vraisemblable et permettre d’atteindre la cible, comme les plumes sur une flèche en facilitent l’élan et la trajectoire.

Jülicher a eu fondamentalement raison, mais sans doute emporté par l’euphorie de sa découverte, il est allé un peu trop loin dans ses conclusions. Car est-il exact de dire que les paraboles de Jésus ne contiennent aucune allégorie? Par exemple, dans la parabole des amis du fiancé, n’y a-t-il quand même pas une certaine allusion à Jésus? Et plus clairement encore dans celle des vignerons, le maître de la vigne n’est-il pas Dieu en personne, ses serviteurs les prophètes et le fils bien-aimé le Christ?

Si la parabole veut avant tout souligner un point central, quel est celui qu’il convient de souligner? C’est ici que l’enquête de Jülicher, insistant sur le point unique, n’a quand même pas donné une réponse satisfaisante. Son erreur a consisté à prendre la parabole pour un lieu commun moralisateur. Quel est d’après lui le message de la parabole des talents? En voici la leçon moralisatrice : au bout d’une belle et honnête performance, on est sûr de recevoir une récompense… De même, la parabole de l’économe injuste enseignerait que l’utilisation sage du présent garantit et conditionne le bonheur futur. Le message central de la parabole du riche insensé consisterait à faire comprendre que l’homme le plus riche dépend totalement de la puissance et de la miséricorde divines, et ainsi de suite. Ce sont là des explications se voulant, certes, pieuses, mais hors propos, uniquement moralisatrices et, finalement, stériles.

Le Jésus de la théologie de Jülicher est une belle et émouvante figure, mais sans consistance évangélique, inventée par le libéralisme théologique. Le doux maître qui s’en va par monts et par vaux endoctrinant les hommes dans une vérité moralisatrice, utilisant adroitement et avec grand talent des histoires pittoresques appelées paraboles, n’est pas le Jésus des Évangiles, le vrai… Et dans ce cas, se serait-on même donné la peine de le crucifier? Certainement pas.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('0b795cf6-e5f0-5c68-9a36-010e0bfc3711:8', '0b795cf6-e5f0-5c68-9a36-010e0bfc3711', 8, $bl$12.Classification des paraboles$bl$, $bl$Quant à nous, tâchons de comprendre autour de quoi tournent, en général, les paraboles de Jésus.

D’abord, elles nous annoncent la manière dont le Royaume de Dieu arrive et se développe. Voici la parabole des vieilles outres et du vin nouveau; elle veut nous faire comprendre la nouveauté intégrale du Royaume et démontrer la folie de la tentative consistant à vouloir l’accommoder à de vieux modèles. Quatre autres paraboles disent la manière dont le Royaume vient dans notre monde et comment il se développe, produisant des résultats inattendus, comme le grain de moutarde et le levain, qui, tranquillement, mais irrésistiblement, poursuivent leur action. Le grain qui dort secrètement et qui, en dépit des échecs, porte une abondante moisson. Pensons, enfin, à celle du semeur.

Mais Jésus ne se borne pas à se servir d’images tirées de l’agriculture. Il voit le Royaume comme la grande fête de Dieu à laquelle tous sont invités : « Venez, car tout est prêt » (Mt 22.4). Ou encore comme dans une grande guerre menée contre le royaume du diable, dans laquelle lui, le Messie, conduit l’offensive (le royaume divisé, l’homme fort spolié).

Un autre groupe de paraboles peut s’intituler les bénédictions du Royaume ou la miséricorde de Dieu envers les pécheurs. Aucun de ces groupes ne nous place à proximité du cœur de la Bonne Nouvelle autant que la parabole dans laquelle la grâce reste la note dominante. Nous l’entendons déclarer dans la parabole des ouvriers de la onzième heure : La récompense du Royaume ne sera pas accordée d’après les mérites humains, mais par la seule grâce divine. Cette parabole était la réponse à la critique adressée à Jésus d’ouvrir le Royaume à des publicains et à des prostituées. Toutes les paraboles de ce groupe ont été racontées en présence de ses critiques et dans le but de défendre l’Évangile.

Mentionnons la parabole de la brebis perdue et celle de la drachme perdue, dites devant des pharisiens se plaignant que Jésus accueillait des pécheurs notoires. Elles déclarent : Si un homme se donne tant de peine pour recouvrer sa propriété perdue, combien plus Dieu le ferait-il pour ses enfants égarés! En tant qu’envoyé de Dieu, sa mission consiste précisément à rappeler cette résolution divine, à prouver que Dieu a, en effet, entrepris de sauver celui qui était perdu et de guérir les malades, aussi exorbitant qu’en fût le prix qu’il devait payer. Même chose pour la plus grande des paraboles, celle de l’enfant prodigue. L’explication la plus simple est celle qui dit que le père, ici, représente Dieu, le frère aîné les pharisiens envieux qui se plaignent, et le fils cadet les pécheurs accueillis par Jésus.

Un troisième groupe de paraboles décrit la manière dont il faut suivre Jésus pour être vraiment son disciple. Être son disciple équivaut à se trouver à l’intérieur du Royaume, car en sa personne Jésus incarne le Royaume de Dieu, ou des cieux. De telles paraboles aident à saisir le sens véritable de l’appel à suivre Jésus. Nous entendons son appel dans la parabole de la moisson et des ouvriers. Mais avant de se décider, l’on doit calculer le prix, ce qui est vivement conseillé dans la parabole de la tour inachevée et dans celle du roi qui se prépare à aller à la guerre. Pour participer à la richesse du Royaume, il faut auparavant consentir à des sacrifices, cette vérité étant de nouveau exposée dans la parabole du trésor caché. Dans la parabole de la veuve importune et de l’ami frappant à la porte de nuit, Jésus invite les hommes à ne pas adopter une attitude de refus, mais à attendre par la foi la réponse de Dieu et à croire qu’il accomplira de grandes choses. Le vrai disciple est celui en qui Dieu a allumé sa lumière et qui, tel le Serviteur du livre du prophète Ésaïe, éclaire à son tour le monde des païens avec la lampe et le boisseau. Qu’ils soient également de ceux qui savent pardonner sans mesure ni calcul (le serviteur impitoyable), leurs actes plutôt que leurs professions de foi prouveront leur sincérité (les deux bâtisseurs et l’arbre et ses fruits).

Enfin, nous arrivons à un groupe très important qui traite de la crise du Royaume. Jésus parle ici de son ministère, qui inaugure le règne de Dieu et qui le précipite vers la crise suprême, causée par la détérioration des rapports du peuple avec Dieu; elle aboutira non seulement à la mort du Messie et à sa victoire finale, mais aussi au rejet de la nation élue, à la destruction du Temple et à l’apparition d’un nouvel Israël.

Contre cet arrière-plan, toutes les paraboles traitant de l’heure zéro et de l’état d’urgence sont tout à fait lumineuses. Dans certaines, il avertit du temps de la visitation de Dieu, comme dans la parabole des enfants qui jouent sur la place publique, les signes des temps et les talents; il appelle Israël à porter des fruits dans le figuier stérile, la porte fermée, le portier, le voleur dans la nuit, les dix vierges.

Mais Israël n’ayant pas reconnu le temps de sa visitation ni celui qui devait lui procurer la paix, le grand drame de la rédemption se dénoua dans le paroxysme du Vendredi saint, dont le Fils de l’homme, celui qui raconta les paraboles, est la figure centrale. Il alla à Jérusalem un matin d’avril de l’année 30 ou 33, peu importe, et la crise culmina en sa crucifixion hors des murs de la ville sainte, suivie trois jours après par l’événement de la résurrection et du tombeau vide.

Une grande parabole, à moitié allégorique, adressée comme dernier avertissement aux chefs du peuple juif, fut celle des vignerons iniques. Ce fut là, hélas!, l’appel ultime adressé à un peuple demeuré rebelle et, à cause de cela, définitivement déchu de sa position de nation élue de Dieu.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('0b795cf6-e5f0-5c68-9a36-010e0bfc3711:9', '0b795cf6-e5f0-5c68-9a36-010e0bfc3711', 9, $bl$13.L’exégèse des paraboles$bl$, $bl$La raison du long malentendu concernant les paraboles remonte à ce que Jésus en personne déclare dans Marc 4.10-12 (voir Mt 13.10-13; Lc 8.9-10).

Interrogé quant au sens de celles-ci, il semble laisser entendre qu’elles contiennent des mystères révélés et destinés à ceux « de l’intérieur » tout en endurcissant l’entendement de ceux « de l’extérieur ». Ayant lui-même interprété la parabole du semeur de manière semi-allégorique, on en a déduit qu’il endurcissait à dessein les cœurs.

Les paraboles ont été considérées comme de simples histoires pour ceux de l’extérieur, auxquels le sens véritable des mystères est caché. Pour certains, elles n’appartiendraient qu’à l’Église, et leur mystère peut être découvert à l’aide de l’allégorie (exemple du bon Samaritain interprété par Augustin).

Or, Jésus n’a pas cherché cela. Après tout, le contexte ou le cadre immédiat est au sujet des relations humaines. La question essentielle est : « Qui est mon prochain? » Il n’est pas sûr que les paraboles aient été adressées uniquement pour les besoins du cercle intérieur. À plusieurs reprises, Jésus parle au peuple de manière à être compris, ainsi que ses paraboles, par ses auditeurs. En outre, le docteur de la loi qui entendit la parabole du bon Samaritain l’a compris fort bien, de même que les pharisiens et les principaux sacrificateurs se reconnurent dans la parabole des méchants vignerons rapportée dans Matthieu 21.45.

Si parfois nous avons de la peine à comprendre les paraboles, ce n’est pas parce qu’elles seraient des allégories ayant besoin d’une clé d’interprétation spéciale. La raison se trouve ailleurs.

Si les paraboles ne sont pas des mystères allégoriques destinés à l’Église, qu’est-ce que Jésus a voulu dire dans Marc 4 par « le mystère du Royaume » à propos de ses paraboles? Très probablement, la clé de cette parole doit être cherchée dans un jeu de mots possible dans la langue araméenne parlée par Jésus. Le terme de « machal », qui est traduit en grec par parabole, est employé pour désigner un éventail de figures de discours dans l’énigme, le puzzle ou l’illustration parabolique, et non seulement la figure de discours qu’ordinairement nous appelons parabole. Sans doute, le verset 11 signifie que le sens du ministère de Jésus (secret du Royaume) ne pouvait être perçu par ceux qui sont du dehors. C’était un « machal », une énigme. D’où son discours en « mechalim », en paraboles au pluriel, sorte d’énigmes caractérisant l’ensemble de son ministère. Ainsi, ils ont vu sans voir, ils ont entendu sans entendre, et même ils ont compris la parabole, mais sans pour autant comprendre et accepter le ministère de Jésus.

Notre exégèse des paraboles devra commencer par les règles valables pour tout autre genre littéraire ou catégorie de discours.

Jésus ne cherche pas à rendre stupides ses auditeurs. Il veut se faire clairement comprendre à eux. Notre tâche consiste donc en tout premier lieu, comme je l’ai signalé plus haut, à chercher ce que les premiers auditeurs ont compris. Notons cependant ceci : En elle-même, la parabole est à la fois éclairante et aveuglante. Il faut la comprendre.

Pour bien saisir ce que Marc et les autres évangélistes ont voulu signifier dans la parabole du semeur, il faut étudier avec attention les circonstances dans lesquelles cette parabole a été prononcée. Jésus se trouve à la fin de sa première année de ministère. Jusque-là, son enseignement n’a pas rencontré une opposition systématique. Mais voici que l’opposition des chefs religieux des Juifs s’organise; ils cherchent à éloigner de lui les foules qui accourent l’entendre, parce que portées par un espoir messianique exaltant. Jésus a conscience de la montée violente de l’opposition qui aboutira à la rupture définitive, notamment après la première multiplication des pains. Il porte alors ses efforts sur le petit groupe des disciples choisis qui doivent poursuivre sa mission; il leur explique la raison pour laquelle son enseignement parabolique pouvait comporter des traits mystérieux. Mais il y aura ceux qui, soit parce que distraits, soit par opposition violente, trouveront dans la parabole une cause d’endurcissement. Cela s’était déjà produit au temps du prophète Ésaïe, et que les synoptiques rappellent avec à propos (És 6.9-10). Le prophète de l’Ancien Testament avait aussi laissé entendre que la Parole de Dieu peut devenir cause d’incrédulité. Jésus vivant dans la même ambiance biblique pouvait faire la même application dans le cas de ses auditeurs. Saint Paul appliquera la même parole dans sa diatribe contre les Juifs de Rome (Rm 11.7-10). Pour être précis, disons que Jésus comme Paul se sont servis d’un thème d’apologétique chrétienne primitive.

Ce rappel nous aide dans notre approche de l’interprétation des paraboles. L’une des premières choses à déterminer est la leçon morale qu’elle comporte. Mais pour cela, il faut placer le texte à sa place réelle et saisir dans quel cadre elles ont été prononcées.

Ainsi donc, la meilleure clé pour expliquer une parabole se trouvera dans sa fonction. Contrairement à ce que nous avons appelé illustration parabolique, elle ne sert pas à illustrer les discours de Jésus par des images ni à simplement transmettre des vérités spirituelles, quoiqu’elle puisse aussi le faire. Son tout premier but est d’exiger une réponse de la part de l’auditeur. La parabole elle-même devient le message prononcé pour attirer, voire captiver l’attention de l’auditeur afin de l’amener à prendre une décision, le forcer à répondre au ministère de Jésus.

C’est l’appel pour obtenir une réponse de cette nature qui cause le dilemme de son interprétation. En un certain sens, interpréter la parabole revient à détruire son intention originelle; ce serait comme vouloir interpréter un jeu de mots, lui enlevant ainsi toute sa saveur… Les paraboles étaient un message parlé, direct, que l’auditeur devait saisir sur-le-champ.

Notre cas est différent, puisqu’elles nous arrivent sous forme écrite. Que nous en saisissions immédiatement la pointe ou non, elles ne fonctionneront pas de la même manière que pour les premiers auditeurs de Jésus. Mais en les interprétant correctement, nous pourrons comprendre ce qu’ils avaient déjà saisi.

De même que le mot d’esprit ou l’anecdote amusante réclament une réponse, celle du rire, ainsi l’auditeur des paraboles doit en saisir immédiatement le message central et la tournure, souvent inespérée, que prennent les événements rapportés.

Voici un point de référence dans Luc 7.40-42 : Jésus est invité chez un pharisien; il y racontera la parabole des deux débiteurs. L’histoire ne demande aucune interprétation, mais Jésus en révèle le sens. Les trois points de référence sont le riche propriétaire et les deux débiteurs. L’identification est immédiate. Dieu est comme le riche propriétaire, la femme pécheresse et Simon sont les deux débiteurs. Simon ne pouvait manquer de comprendre le sens de la leçon. La femme, qui, elle aussi, a entendu la parabole, s’identifie aussitôt avec l’histoire; elle a compris que Dieu l’accepte telle qu’elle est. Ici, nous avons une vraie parabole et non une allégorie. Si l’interprétation de la parabole doit respecter l’occasion et les circonstances dans lesquelles elle a été prononcée, son application n’est pas limitée; elle a encore un message spirituel et moral pour nous aujourd’hui.

Il existe des paraboles dont on ignore le contexte immédiat. Dans ce cas, il faudrait chercher à identifier les points de référence et leur auditoire initial. Ainsi, dans la parabole des ouvriers de la vigne, il existe trois points de référence : le propriétaire, les ouvriers normaux engagés pour la journée et puis les ouvriers de la onzième heure. L’auditoire originel est également facile à identifier. Qui pourrait être intéressé par cette histoire? Évidemment les auditeurs qui se sont identifiés avec les ouvriers réguliers, puisque ce sont eux qui apparaissent encore à la fin de l’histoire.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('0b795cf6-e5f0-5c68-9a36-010e0bfc3711:10', '0b795cf6-e5f0-5c68-9a36-010e0bfc3711', 10, $bl$14.La question herméneutique$bl$, $bl$À quelques exceptions près, les paraboles n’avaient pas besoin d’être interprétées pour les contemporains de Jésus; ses auditeurs les comprenaient presque immédiatement. Quant à nous, il en va tout autrement, car, ainsi que nous l’avons dit plus haut, elles nous parviennent sous forme écrite et nous n’avons pas les points de référence actuels, immédiats, des premiers auditeurs du Christ.

Pour une bonne intelligence des paraboles, nous suggérons deux règles : D’abord, s’intéresser à leur contexte biblique littéraire, à leur forme écrite et à leur cadre historique lorsque ce dernier est connu. L’autre règle est que toutes les paraboles sont, en un sens, des moyens pour proclamer le Royaume. Il est donc nécessaire de se familiariser avec le concept de Royaume tel qu’il apparaît dans le ministère de Jésus.

Nous résumerons ici les positions de la théologie réformée de la façon suivante : Dans chaque parabole doit exister au moins un point de similitude entre l’histoire racontée et la vérité spirituelle qu’elle illustre. Jésus n’a jamais raconté une histoire sans illustrer au moins une « pointe » de vérité spirituelle. D’autre part, l’histoire et la vérité spirituelle ne sont jamais totalement identiques. La première tâche de l’interprète consiste à découvrir quelle est la vérité centrale, le point que Jésus a voulu souligner. Certains y cherchent le maximum d’enseignements, quitte à y introduire ce que Jésus, lui, n’y a pas inclus. Cela comporte le danger d’accorder plus d’autorité à ses propres idées qu’à l’enseignement du Maître. C’est là une démarche fort séduisante, mais qui ne manquera pas de violer le texte. D’autres, en revanche, iront à l’extrême opposé et ne verront dans chaque parabole qu’un seul point. Cette méthode est plus sûre, mais pas nécessairement meilleure que la précédente.

Nous ferons également attention à ne pas tirer d’une parabole une conclusion secondaire qui contredirait d’autres enseignements bibliques. À moins de trouver un appui dans d’autres textes bibliques, il ne faudra jamais accorder une autorité à un point secondaire d’une parabole. Prenons l’exemple du serviteur injuste (Lc 16.1-18). Jésus a cherché à faire comprendre que le serviteur infidèle a eu raison de se faire une provision pour son avenir menacé. Mais nous ne trouvons, dans cette illustration, la moindre justification de la paresse de l’économe, de sa malhonnêteté, de son orgueil ou de sa convoitise.

Celle du semeur dans Marc 4.1-20 (et ses parallèles de Mt 13.1-23 et Lc 8.4-15) contient nombre de vérités. Nous avons là un exemple de Jésus interprétant personnellement sa parabole. C’est presque une allégorie. La plupart des paraboles se trouvent entre ces deux extrêmes et l’interprète doit chercher à découvrir la vérité centrale. Mais lorsqu’il y aura réussi, il peut se demander légitimement s’il n’existe pas d’autres points d’où il puisse tirer des enseignements en accord avec le message évangélique.

Les quelques règles que voici compléteront ce qui a été dit plus haut au sujet de la lecture des paraboles :

a. Chercher à savoir si la parabole a été interprétée par Jésus lui-même. Son interprétation, là où elle a été donnée, est la seule correcte, et il ne faut point en chercher d’autres.

b. Parfois, c’est l’auteur de l’Évangile qui explique la raison pour laquelle la parabole a été dite (Lc 18.1).

c. Étudier les événements qui ont conduit Jésus à raconter la parabole (Mt 18)

d. Chercher le sens ou la leçon de la parabole. Chaque parabole a un seul point de similarité entre le monde matériel et le monde spirituel. Ce point constitue la leçon principale de la parabole, et c’est lui qu’il convient de retenir et de souligner, bien que dans la parabole du semeur Jésus explique aussi quelques détails. Mais, ainsi que nous l’avons dit plus haut, les détails secondaires ne devraient pas nous distraire du point central.

e. Veiller à ce que les paraboles ne contredisent aucun enseignement clairement délivré, soit par Jésus, soit par d’autres passages du Nouveau Testament. Se rappeler que les paraboles ne sont que des images verbales. De telles images rendent l’enseignement de la Bible vivant et attrayant. Mais sans une interprétation correcte, elles risquent de produire des malentendus.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('0b795cf6-e5f0-5c68-9a36-010e0bfc3711:11', '0b795cf6-e5f0-5c68-9a36-010e0bfc3711', 11, $bl$15.Prêcher les paraboles$bl$, $bl$La science moderne du Nouveau Testament nous a beaucoup aidés à avancer notre intelligence des paraboles et nous offre également la possibilité de les prêcher plus fidèlement.

Le présent paragraphe traitera plus particulièrement des principes qui devraient nous guider dans la préparation des messages sur les paraboles et leur application pour la foi. Nous suivrons ici d’assez près R. Wallace, dont nous adaptons les vues1.

La toute première règle à signaler est celle de la christologie. Il faut interpréter les paraboles et en appliquer le message de manière principalement christologique. En parlant en paraboles, Jésus a cherché à expliquer à ses auditeurs sa personne et sa mission. Elles sont des appels à la conversion, ainsi que des avertissements relatifs à un jugement imminent. Nous avons énoncé, dès le départ, l’urgence de prendre une décision à son égard, l’attitude qu’il faut prendre au cœur d’une crise qui pourrait soit se dénouer si on se tournait vers lui, soit finir dans la tragédie.

Nous ne comprendrions aucune parabole sans la placer auparavant à la lumière de sa personne et de sa mission. Elles ne sont pas des historiettes servant à illustrer des vérités et des doctrines générales de la foi chrétienne; si on s’en fait une telle idée, on manquera définitivement d’en saisir l’importance. Le Christ a parlé en paraboles parce qu’un enseignement classique n’aurait pas aidé ses auditeurs à saisir la vérité relative à sa personne et à sa mission. L’Évangile est un événement mystérieux, dont la nature dépasse le pouvoir d’entendement de la raison humaine déchue. Plus le cœur et la raison du croyant saisissent ce mystère, plus il est clair que le mystère est déroutant, profond, comportant des aspects différents. Il semble impossible de le décrire en langage clair, à tel point qu’il faut y être introduit d’abord au moyen d’une histoire. Humainement parlant, la parabole est le type le mieux approprié pour exprimer ce que Jésus, en son temps, pouvait exposer sur le mystère de l’événement rédempteur, dont les auditeurs sont les témoins oculaires.

On peut rapprocher cette méthode parabolique de celle dont le Seigneur se sert par les sacrements. Eux aussi sont en rapport intime avec un mystère de l’ordre rédempteur. L’objectif du prédicateur est le même que celui de l’officiant qui préside la célébration du sacrement. Un moyen matériel extérieur témoigne et signifie une grâce spirituelle intérieure. Le participant au sacrement doit revivre l’événement historique qui a vu l’institution de la Cène. De même, l’auditeur de la parabole devra se représenter l’événement de l’incarnation du Fils et la rédemption opérée par le Sauveur. C’est la raison pour laquelle il n’est pas aisé de systématiser l’enseignement parabolique de Jésus. On peut parfois se trouver en présence d’apparentes contradictions. Mais l’essentiel c’est de pouvoir tourner l’attention sur la personne et l’œuvre du Christ.

Il est non seulement intéressant, mais encore important de discerner le Christ dans ses paraboles. Dans la liste donnée, on peut tracer les figures du Christ en tant que Juge, noble Propriétaire, Époux, Créancier, Maître, Homme d’affaires, Hôte, Berger, Semeur, Médecin, Bâtisseur. On peut tracer aussi les portraits des gens tels que fils, serviteurs, vierges, invités, débiteurs, travailleurs, adorateurs, bâtisseurs; ou d’objets tels qu’habitations, terrain, semence, brebis, chèvres, poissons, trésor, lumière, sel.

Il convient ensuite de discerner dans les paraboles un élément prophétique, au regard tourné vers l’avenir, attendant un futur accomplissement. Jésus ne se réfère pas uniquement et exclusivement à des événements concernant son temps. Non seulement elles prédisent des crises immédiates, mais encore un développement historique se projetant dans l’avenir. Elles placent chacun, à chaque époque, sous une vive tension eschatologique. Tension qui couvre une longue période de temps, ce qui risque d’impatienter, voire de décourager le disciple. Il faut s’attendre à des événements de dimension universelle, voire de portée cosmique. Une crise gigantesque ébranlera le monde, et l’histoire personnelle de Jésus a déjà déclenché une crise qui va précipiter la fin de l’histoire.

Il est certain que les paraboles ont été dites autant pour nous-mêmes que pour les contemporains de Jésus. Elles n’appartiennent pas uniquement au passé.

Troisièmement, ne cherchons pas trop à limiter notre exposition par la définition étroite du terme parabole, c’est-à-dire une similitude ou une histoire dans laquelle un événement ou une situation sont décrits en termes qui captent l’imagination et stimulent l’esprit, permettant de former un jugement sur la situation décrite. Si le prédicateur a l’aptitude requise, il permettra à l’auditeur moderne de former un tel jugement, de se voir impliqué dans la situation décrite par Jésus, d’être en mesure aussi de modifier son comportement relativement à la claire implication de la parabole.

Quatrièmement, il faut tenir compte des considérations suivantes :

a. Le contexte dans lequel est placée la parabole donnera une indication du sens qu’elle comporte. Bien souvent, nous n’avons aucune indication des conditions dans lesquelles elles furent racontées. Dans ce cas, il est légitime, dans une certaine mesure, d’avoir recours à notre imagination, nous représenter le cadre dans lequel la parabole fut prononcée.

b. La doctrine exposée dans les paraboles, parce qu’elles appartiennent aux parties obscures de l’Écriture, devra être conforme à celles qui sont plus clairement révélées. Il est important d’établir une distinction entre le côté clair et le côté obscur des paraboles.

c. Dans l’exposition d’une parabole, on doit considérer l’ordre de celle-ci autant que son aspect homilétique, car Jésus n’a pas parlé de manière vague ou désordonnée. Si dans son exposition l’on n’en respecte pas l’ordre et l’harmonie, on risque fort d’en sacrifier aussi le message.

d. Il est normal que certaines métaphores employées dans les paraboles soient similaires à celles de l’Ancien Testament, car Jésus s’adressait à un auditoire familier avec des termes tels que lumière, vigne, moisson, etc.

e. Il faut reconnaître, enfin, l’élasticité qui les rend capables de s’accorder à toutes les situations de l’Église, à chaque génération. Le semeur de la parabole est tout d’abord une figure de Jésus, mais aussi celle de tout prédicateur fidèle de la Parole.

f. Toute véritable parabole est importante de deux manières. Elle possède un sens destiné aux auditeurs contemporains de Jésus, mais aussi un sens pour ses auditeurs actuels. On pourrait très bien apprécier une parabole sans en saisir l’importance pour soi-même; en tirer une leçon morale, mais refuser d’écouter l’appel personnel, direct et urgent qu’elle adresse.

La parabole doit être comprise de manière verticale, dans un mouvement qui descend d’en haut vers le bas, de Dieu vers nous. Ce qui est vrai de la parole de Jésus, « si un homme ne naît d’en haut, il ne peut voir le Royaume de Dieu » (Jn 3.3), l’est aussi dans le cas de l’intelligence de la parabole. Son interprétation et son application exigent ce mouvement descendant. Si l’on reste à l’extérieur des sphères où se manifeste l’amour rédempteur de Dieu, on ne pourra jamais le connaître.

Toute parabole met son auditoire à l’épreuve et, par son attitude envers celle-ci, l’auditeur révèle s’il est « du dedans » ou s’il est « du dehors ».

N’oublions surtout pas que le but de Jésus en parlant en paraboles était tout d’abord que les humbles et doux de cœur puissent trouver le repos de leur âme. Mais lorsque ses discours produisent un effet d’offense et de division, il faut y reconnaître aussi, comme dans tous les actes de Dieu, l’étrangeté de son œuvre.

## Notes

1 Voir « The Parables and the Preaching », Scottish Journal of Theology, vol. 2, no 1, 1948,$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('0b795cf6-e5f0-5c68-9a36-010e0bfc3711:12', '0b795cf6-e5f0-5c68-9a36-010e0bfc3711', 12, $bl$16.Le message des paraboles$bl$, $bl$La tranchante distinction que Jésus établit entre ceux qui sont « au dehors » et ceux qui sont « au dedans » a quelque chose de surprenant, pour ne pas dire d’inquiétant, pour nous qui l’entendons. Aussitôt, nous nous posons la question : l’Évangile est-il et doit-il effectivement être annoncé à tous, ou bien n’est-il destiné qu’à une minorité de privilégiés? Jésus n’est-il pas venu pour appeler chacun, sans distinction, à croire en Dieu et trouver en lui son salut?

En effet, il allait d’un lieu à l’autre proclamant la Bonne Nouvelle et urgeant ses auditeurs d’y croire, de l’accepter. Peu avant son ascension, il donnait à ses disciples l’ordre suprême d’aller évangéliser toutes les nations. Mais à l’écouter dans cette parabole, il laisse entendre qu’il y a des gens qui peuvent le comprendre et d’autres qui ne le peuvent pas, ce qui a quelque chose d’étonnant, voire de choquant. Serions-nous en définitive en présence d’une doctrine ésotérique, destinée exclusivement à certains initiés, mais excluant les masses, comme c’est le cas dans certaines sectes?

Notre première surprise passée, acceptons le fait qu’il existe une distinction fondamentale parmi les auditeurs du Christ. Il nous faut donc saisir au préalable l’intention didactique de Jésus, mais ce n’est pas à nous de fixer, de manière arbitraire, la ligne de démarcation entre ses auditeurs. Ce n’est qu’à l’heure suprême du jugement final que nous la verrons parfaitement tracée, et je puis vous dire que nous risquons d’avoir bien des surprises lorsque le livre des comptes du Dieu souverain s’ouvrira! Parmi les noms inscrits pour la vie éternelle, nous serons surpris de ne pas y lire ceux que nous avions, au cours de l’existence temporelle, placés sur un piédestal parce qu’ils symbolisaient à nos yeux une dévotion exemplaire. Mais ils n’avaient eu en réalité que les apparences de la foi, en lorgnant constamment dans la direction opposée; ils avaient vécu avec un cœur partagé. Alors nous nous rendrons compte du mystère négatif du salut; nous apprendrons, enfin, quel degré de corruption le péché a engendré.

L’une des leçons que l’Évangile nous dispense est son invitation à bannir toute simagrée, toute spiritualité de façade. C’est avec une sévérité inouïe que Jésus dénonçait et jugeait ceux de ses contemporains qui avaient une conduite religieuse de surface. Mais son avertissement s’adresse à nous aussi, qui confondons si souvent des apparences chrétiennes, voire une civilisation chrétienne, avec la profonde et authentique expression de la foi. Vous vous souvenez peut-être de la pièce dramatique du grand auteur français des 16e et 17e siècles que fut Agrippa d’Aubigné : Einai et phénestai, mots grecs pour « être et paraître ». Inspiré par l’Évangile, ce texte est d’une grande actualité.

Le jugement de Jésus est tout aussi véhément contre les chrétiens modernes qui ont failli dans leur tâche de transmettre au monde la Bonne Nouvelle du Royaume. Et ceci en dépit de la révélation reçue, malgré les privilèges et les dons accordés à cet effet. Nous devrions nous inquiéter sérieusement, nous autres chrétiens, de nos graves manquements. Nous avons bénéficié des institutions religieuses tout en étouffant l’événement spirituel qui devait les habiter.

En quoi reconnaîtrons-nous alors, me demanderez-vous, les signes d’une authenticité chrétienne? Quelle assurance avons-nous d’appartenir au cercle du Royaume? Quelle est la preuve que nous sommes ceux du dedans? Si nous interrogeons Jésus-Christ, il nous répondra que ceux du dedans, les membres du cercle du Royaume, sont ceux qui, ayant compris le secret révélé du Royaume, l’ont aussitôt manifesté à travers une vie transformée. Car à ses yeux il n’existe point de clivage entre l’écoute de sa Parole et la soumission active à celle-ci.

Comprendre le secret du Royaume c’est comprendre la personne et la mission de Jésus-Christ. Il en est la présence parmi les humains. Chaque forme de son ministère en a été la pleine, la claire, l’explicite manifestation. Ceux qui l’ont compris et suivi, ceux qui ont cru en Dieu et changé leur conduite, ceux-là sont devenus les gens du cercle de l’intérieur. Ils sont les intimes à qui Jésus s’adresse, sans qu’ils soient pour autant des gens exceptionnels.

Comprendre Jésus et sa mission rédemptrice ne se borne pas à une instruction religieuse primaire. Il faut encore toute la pensée, l’ensemble des énergies du cœur, l’intensité passionnée de l’esprit qui croit et se soumet. Voyez-vous, il serait superflu d’enseigner le Credo et de réciter le « Notre Père » si la vie, elle, n’en est pas transformée de fond en comble, si elle n’offrait le moindre signe de changement. À ce type de personnes s’applique la parole du Christ : « Mais pour ceux du dehors, tout se passe en paraboles, afin que tout en regardant bien, ils ne voient pas et qu’en entendant bien, ils ne comprennent pas » (Mc 4.11-12) « Quiconque me dit : Seigneur, Seigneur! n’entrera pas forcément dans le Royaume des cieux, mais celui-là seul qui fait la volonté de mon Père qui est dans les cieux » (Mt 7.21). Notre soumission active, voire joyeuse, est la preuve suffisante que nous sommes de ceux qui l’ont compris; la foi qui produit la charité est la seule foi authentique.

Mais cette même Parole fait un tri parmi les auditeurs. Elle les passe tous, sans distinction, au crible de son examen rigoureux, sans tricherie ni parti pris. Alors, sachons que plus nous proclamerons cette Parole, plus les esprits se diviseront à son sujet. Dieu en a ainsi décidé. Certes, il ne souhaite pas de manière arbitraire l’exclusion et l’élimination de certains et le salut des autres; nous savons par l’Évangile qu’il met tout en œuvre pour convertir à lui les hommes qu’il a choisi de sauver. Mais il attend aussi la décision humaine; il ne cherche pas l’adhésion et l’enrôlement d’automates. Cela explique que la liberté accordée sert, à la majorité, à prendre la route opposée. Ils répondent à Dieu, mais de manière négative, en lui tournant le dos. C’est de leur plein gré qu’ils décident de faire partie du cercle de ceux du dehors.

## 17.Liste des paraboles

• La lampe Mt 5.15; Mc 4.21; Lc 8.16; 11.33

• La paille et la poutre Mt 7.1-5; Lc 6.37-42

• Les deux maisons Mt 7.24-27; Lc 6.46-49

• Des enfants sur la place Mt 11.16-17; Lc 7.31-32

• Les deux débiteurs Lc 7.41-42

• Le mariage Mt 9.15; Mc 2.19-20; Lc 5.34-35

• Le vêtement déchiré Mt 9.16; Mc 2.21; Lc 5.37

• Les outres de vin Mt 9.17; Mc 2.22; Lc 5.37-38

• La moisson Mt 9.37-38; Lc 10.2

• Le bon Samaritain Lc 10.30-37

• Les trois pains Lc 11.5-8

• L’esprit impur Mt 12.43-45; Lc 11.24-26

• Les réflexions d’un riche Lc 12.16-21

• Le serviteur qui veille Lc 12.36-38

• L’adversaire Mt 5.25; Lc 12.58

• Le figuier stérile Lc 13.6-9

• Le semeur Mt 13.3-23; Mc 4.3-20; Lc 8.4-15

• L’ivraie Mt 13.24-30

• La semence Mc 4.26-29

• Le grain de sénevé Mt 13.31-32; Mc 4.30-32; Lc 13.18-19

• Le levain Mt 13.33; Lc 13.20-21

• L’homme en voyage Mc 13.34

• Le trésor caché Mt 13.44

• La perle de grande valeur Mt 13.45-46

• Le filet Mt 13.47-50

• Le maître de la maison Mt 13.52

• Le débiteur insolvable Mt 18.23-35

• Le bon Berger Jn 10.1-16

• La porte étroite Mt 7.13-14; Lc 13.24

• Les invités Lc 14.7-11

• Le banquet des noces Mt 22.2-10; Lc 14.15-24

• Les habits de noces Mt 22.11-14

• La tour Lc 14.28-30

• Le roi s’en allant à la guerre Lc 14.31-32

• La brebis perdue Mt 18.12-14; Lc 15.3-7

• La drachme perdue Lc 15.8-10

• L’enfant prodigue Lc 15.11-32

• L’économe injuste Lc 16.1-9

• Le riche et Lazare Lc 16.19-31

• Le devoir du serviteur Lc 17.7-10

• La veuve importune Lc 18.1-8

• Le pharisien et le publicain Lc 18.9-14

• Les ouvriers dans la vigne Mt 20.1-16

• Les deux fils Mt 21.28-32

• Les vignerons assassins Mt 21.33-46; Mc 12.1-12; Lc 20.9-19

• Le figuier Mt 24.32-33; Mc 13.28-29; Lc 21.29-31

• Le serviteur qui veille Mt 24.43; Lc 12.39

• Le caractère de deux serviteurs Mt 24.45-51; Lc 12.42-43

• Les dix vierges Mt 25.1-13

• Les talents (les mines) Mt 25.14-30; Lc 19.11-27

• Le cep et les sarments Jn 15.1-6

Aaron Kayayan, pasteur L’Évangile en paraboles. Méditations sur les paraboles des Évangiles. Perspectives Réformées, 1992. L’auteur (1928-2008) a été pasteur réformé en France et a exercé un ministère radiophonique pour l’Europe, le Québec, l’Afrique francophone et l’Arménie.

w ww.ressourceschretiennes.com

2015. Utilisé avec permission. Cet article est sous licence Creative Commons. Paternité – Partage dans les mêmes conditions 4.0 International ( CC BY-SA 4.0 )$bl$);

insert into public.manual_books (id, title, author, category, description, published, sort) values ('30e2d37e-572a-5db0-91de-856e1642460d', $bl$L’enseignement pratique des paraboles$bl$, $bl$Georges André$bl$, 'course', null, true, 1241)
  on conflict (id) do update set title = excluded.title, author = excluded.author, category = excluded.category, description = excluded.description, published = excluded.published, sort = excluded.sort;
delete from public.manual_chapters where book_id = '30e2d37e-572a-5db0-91de-856e1642460d';
insert into public.manual_chapters (id, book_id, number, title, content) values ('30e2d37e-572a-5db0-91de-856e1642460d:1', '30e2d37e-572a-5db0-91de-856e1642460d', 1, $bl$1 Introduction$bl$, $bl$Pourquoi choisir les paraboles pour des entretiens avec des jeunes croyants ? Sans doute, pour l’enseignement qu’elles nous apportent, mais avant tout pour qu’à travers elles, nous entendions la voix du Seigneur Lui-même. Au bord du lac de Galilée ou dans la maison de Capernaüm, sur le chemin ou à Jérusalem, Celui que le monde méprisait et que son peuple rejetait, avait à cœur d’enseigner les foules et de leur présenter la parole «selon qu’ils pouvaient l’entendre» (Marc 4:33). Il adaptait son enseignement à son auditoire et tirait de la vie quotidienne, des récits qui, sous la forme de paraboles, avaient une ou plusieurs significations.

Dans le particulier, il interprétait tout à ses disciples. Ces interprétations ne nous ont pas été conservées, sauf dans un ou deux cas (semeur, ivraie, etc.)… Aujourd’hui, nous avons le Saint Esprit pour nous conduire dans toute la vérité et nous donner des paraboles une interprétation encore beaucoup plus riche et profonde que les disciples ne pouvaient l’entendre du vivant du Seigneur (Jean 16:12 à 13). Elles contiennent d’ailleurs en germe ce qui plus tard sera développé et précisé dans les épîtres. «Un semeur sortit pour semer» — «Il a fait luire la vie et l’incorruptibilité par l’évangile».

Et leur Auteur est toujours vivant. Celui qui est assis à la droite de la majesté dans les hauts lieux, est le même qui, durant les jours de sa chair, tel le semeur, répandait le long de la route les grains de la Parole de Dieu.

Comme toute la Bible, les paraboles participent à la triple interprétation historique, morale et prophétique qui correspond à la nature même de Celui qui s’intitule l’alpha et l’oméga, Celui qui est et qui était et qui vient. Elles ont été historiquement prononcées à l’occasion de diverses circonstances ; elles ont eu un effet donné au moment même, et les récits qu’elles rapportent auraient fort bien pu se passer réellement. Plusieurs d’entre elles ont une portée prophétique marquée, qui peut s’appliquer soit aux chrétiens actuels, soit au résidu juif futur. Mais nous y trouvons aussi un enseignement moral, pratique, des plus importants pour notre marche journalière. C’est celui que nous retiendrons avant tout, tout en restant conscients qu’il ne représente qu’un côté de la vérité si riche qu’a voulu présenter leur divin Auteur.

Nous recommandons particulièrement à nos lecteurs de relire dans leur Bible, avant chaque paragraphe, le texte intégral des paraboles qui y sont examinées. Seule la Parole de Dieu elle-même, et non les explications qui s’y rapportent, peut être semence de vie dans nos coeurs.

## 2 Semailles et moissons

«La semence est la Parole de Dieu». (Luc 8:11).

La vie La loi disait : «Fais cela et tu vivras». Mais l’homme est incapable de «faire» ; aux yeux de Dieu, il est mort (Éph. 2). C’est pourquoi le divin Semeur est sorti pour semer. Il apporte la parole de vie, cette parole qui seule régénère (1 Pierre 1:23) ; engendre (Jacques 1:18) ; produit la nouvelle naissance (Jean 3) ; et nous communique la nature divine (2 Pierre 1:4).

## 2.1 Les semailles

2.1.1 Le semeur (Matt. 13, Marc 4, Luc 8).

Sorti de «la maison» (Israël tel que la loi l’avait constitué), Jésus s’assied près de «la mer» (figure de l’humanité tout entière) : il veut apporter aux foules quelque chose d’entièrement nouveau.

La même semence de la Parole de Dieu va tomber sur quatre terrains différents — le chemin : le coeur endurci par l’habitude et la distraction, tel un lieu où l’on passe et repasse continuellement ; — la rocaille : le coeur dur qui n’est pas changé et n’a que l’apparence de la vie, dans lequel la semence n’a pas pris racine ; — les épines : le coeur non «débarrassé», où la mauvaise herbe montant étouffera la bonne semence ; — la bonne terre : le coeur «travaillé» par Dieu, mais dans lequel, s’il y a du fruit, ce ne sera pas grâce au terrain, mais à cause de la semence seule !

Qui est le semeur ? Dans son interprétation, le Seigneur ne le précise pas, comme dans la parabole de l’ivraie (Matt. 13:37). Avant tout le semeur représente Christ lui-même ; mais il nous parle aussi de ses disciples (Héb. 2:3 à 4), et de tous les croyants auxquels il accorde la faveur de Lui être associés dans ce précieux service afin de, par tant de moyens divers, répandre l’évangile (2 Cor. 9:10) ; enfin il préfigure le résidu futur d’Israël qui annoncera partout l’évangile du royaume. Quels sont les obstacles qui empêchent la parole de porter du fruit ? — Les oiseaux qui représentent le diable, toujours opposé à Christ ; la rocaille, figure de la chair, qui convoite contre l’Esprit (Gal. 5:17) ; les épines, symbole du monde — si quelqu’un l’aime, l’amour du Père n’est pas en lui (1 Jean 2:15).

## 2.1.2 Les oiseaux

«Satan vient aussitôt et ravit la parole semée». Action rapide du méchant, qui profite de l’endurcissement du coeur pour effacer toute trace de la parole entendue. Comment le coeur s’est-il endurci ? N’estce pas pour des enfants de chrétiens en particulier, du fait de l’habitude prise d’entendre la parole sans y prendre garde ? «Aujourd’hui, si vous entendez Sa voix, n’endurcissez pas vos coeurs». (ce qui a lieu chaque fois un peu plus !)

## 2.1.3 La rocaille

Le chemin est dur en surface. La rocaille, même si quelque terre y est mêlée (des sentiments, un intérêt religieux), est dure intérieurement: c’est le coeur naturel, la chair. «Ils n’ont pas de racine en eux-mêmes», déclare le Seigneur. La Parole a été reçue «avec joie» ; il y a de l’enthousiasme, une influence, une ambiance, mais ce n’est qu’une apparence superficielle, précaire : «Ils ne sont que pour un temps». Chacun est manifesté par l’épreuve (Jacques 1:12), mais tous ne sont pas manifestés fidèles ! Vient le soleil de la tribulation ou de la persécution (Matt., Marc) ou celui de la tentation (Luc 8:13), et ceux qui n’avaient été qu’influencés, sont aussitôt scandalisés (Matt., Marc) et se retirent (Luc). N’est-ce pas un cas trop fréquent parmi nous ? Tel a déclaré avec joie appartenir au Seigneur ; telle était pleine de zèle ; puis survinrent des exercices divers, quelques tribulations, l’opprobre... et la piété s’est évanouie comme la rosée du matin.

## 2.1.4 Les épines

Le terrain est meilleur que la rocaille ; il a pu être travaillé, et, pour un moment, porter quelques espoirs, mais il est encombré ! De quoi ? Un seul trait de la parabole, les épines, est interprété par le Seigneur Jésus de quatre manières différentes : les soucis, la tromperie des richesses, les convoitises à l’égard des autres choses, les voluptés de la vie. Ces pièges semblent aller par paire ; celui qui se fait beaucoup de souci pour les choses de la vie (que mangerons-nous ? que boirons-nous ? de quoi serons-nous vêtus ?) court le même danger que celui qui est ébloui par l’abondance de ses richesses ; de même celui qui convoite ce qu’il ne possède pas est tout aussi exposé qu’un autre qui s’enlise dans les voluptés et les plaisirs de la vie ; chez les uns et les autres, si ces choses «entrent» (Marc 4:19), elles étoufferont la parole.

Les oiseaux ont tôt fait de ravir la parole semée ; dans la rocaille, le peu de racines, et les tiges trop hâtives ont bien vite séché quand le soleil s’est levé ; mais les épines agissent lentement ! Ce n’est pas d’un jour que disparaît la petite plante. Une longue lutte s’engage, lente, inexorable ; si rien n’intervient pour ôter la mauvaise herbe, le jeune épi affaibli, étiolé, manquant d’air et de lumière, meurt étouffé. N’y a-t-il pas là un danger tout particulier pour nous ? Dans le sens premier de la parabole, ceux qui ont été semés dans les épines représentent probablement des personnes n’ayant pas la vie de Dieu, quoique s’étant efforcées de paraître la posséder ; mais pratiquement les «épines» ne nous menacent-elles pas tous ? Non pas au point de nous faire perdre le salut que nous avons trouvé par la foi au Seigneur Jésus, mais pour nous endormir et nous empêcher de porter du fruit. Ne sont-ce pas justement, ou les soucis, ou les plaisirs, ou les convoitises, qui lentement, progressivement, s’infiltrent dans le coeur, enlèvent le goût de la parole et des réunions autour du Seigneur, et petit à petit éloignent de Lui ?

Que faire ? La parole est «un marteau» qui brise le roc et dans le cas de la rocaille, c’est elle seule qui pourra quand même opérer, ameublissant le sol, mettant en pièces le «moi». Elle est aussi «un feu» qui peut brûler, amener à juger selon Dieu, tout ce qui étouffe le bon grain. «Rejetant sur Lui tout votre souci, car il a soin de vous» (1 Pierre 5:7). «Ne prenez pas soin de la chair pour satisfaire à ses convoitises» (Rom. 13:14). Tous ceux qui sont semés dans la bonne terre «entendent» la parole et, nous dit Matthieu, la «comprennent» : telle est la foi ; Marc ajoute : la «reçoivent» : c’est la soumission ; et Luc précise : la «retiennent» : preuve d’obéissance constante.

Ne pensons pas que cette parabole ne soit destinée qu’aux inconvertis. Jésus déclare expressément : «Toutes les fois que quelqu’un entend la parole..». Ces avertissements s’appliquent à chacun, chaque fois qu’il entend la parole ou la lit. Considérons la conclusion du Seigneur : «Prenez garde à ce que vous entendez» (Marc 4:24) et «Prenez donc garde comment vous entendez» (Luc 8:18).

Oui, prenons garde !

2.1.5 L’ivraie (Matt. 13:24 à 30 ; 36 à 43).

Le Seigneur a donné Lui-même l’interprétation prophétique de cette parabole. Nous en ferons seulement l’application pratique. En Lévitique 19:19, il était dit : «Tu ne sèmeras pas ton champ de deux espèces de semences». Voici un champ bien ensemencé, mais «pendant que les hommes dorment», l’ennemi vient, sème l’ivraie parmi le froment et s’en va. Dans la parabole du semeur, l’ennemi ravit la parole. Ici, il vient semer la mauvaise graine.

Quand les hommes se réveillent, il n’y paraît rien. Les jeunes pousses de blé croissent et grandissent et seulement «lorsque la tige monte et produit du fruit», «l’ivraie aussi paraît».

On a lu tel livre, assisté à tel spectacle. Il ne semble en avoir résulté aucun mal, sauf peut-être le sentiment pénible d’un temps gaspillé ; mais plus tard, l’ivraie germe. Telle erreur a été entendue, on a cru s’en rendre compte et l’écarter, mais, plus tard, elle réapparaît. Des parents ont élevé leurs enfants dans la crainte du Seigneur, leur ont enseigné la parole ; ceux-ci l’ont lue et ont fréquenté les réunions. Puis, à un certain âge, jaillissent dans leur esprit toutes sortes de raisonnements, de doutes ou de convoitises diverses. D’où cela vient-il ? disent les parents. N’avons-nous pas enseigné nos enfants ? Bien sûr, mais à un moment ou à un autre, l’ennemi a su semer l’ivraie. On n’y voyait rien pendant quelque temps, quelques mois, quelques années, et maintenant se montre le funeste résultat de son travail. Récolte compromise, sève gaspillée, sol épuisé !

Qu’en sera-t-il au temps de la moisson ? L’ivraie sera brûlée ! Comme le bois, le foin, le chaume de 1 Corinthiens 3.

Ne devons-nous pas répéter : Prenons garde !

## 2.2 La croissance 2.2.1 La croissance normale (Marc 4:26 à 29).

Une brève parabole suit celle du semeur, pour nous montrer que la croissance est tout naturellement le fruit de la vie : «La terre produit spontanément du fruit, premièrement l’herbe, ensuite l’épi, et puis le plein froment dans l’épi». Pas d’effort à faire, d’énergie humaine à déployer pour à tout prix porter du fruit. Il faut laisser la vie agir. Mais, pour qu’elle croisse, la semence a dû germer et prendre racine, et les obstacles — roc, épines — être écartés. Il s’agit d’étendre ses racines vers le courant (Ps. 1 ; Jér. 17:8) et de laisser la lumière d’en-haut éclairer l’âme. Le fruit n’est pas produit en un jour. La croissance est lente et progressive. Pour la maturité, il faut la patience (Luc 8:15). En 2 Timothée 2:6, le laboureur a travaillé premièrement ; en Jacques 5:7, il attend le fruit précieux de la terre ; et, si nous pensons au divin Laboureur, Ésaïe 53:11 ajoute qu’Il verra du fruit du travail (labeur) de son âme.

## 2.2.2 La croissance anormale

2.2.2.1 Le grain de moutarde (Matt. 13:31 ; Marc 4:31 ; Luc 13:19). Une plante habituellement de petite taille, à peine un buisson, «a pris sa croissance et... devient un arbre, de sorte que les oiseaux du ciel viennent et demeurent dans ses branches». Indépendamment de sa portée prophétique quant au développement de la chrétienté dans le monde, cette parabole ne contient-elle pas un avertissement pour nous à ne pas vouloir nous élever, dominer, nous placer au-dessus des autres, devenir «un grand arbre» ? (Luc 13:19). Tels les oiseaux dans les branches, l’ennemi aurait tôt fait de s’introduire, amenant de funestes résultats dans la vie de celui qui a voulu s’élever au-dessus de ses frères.

2.2.2.2 Le levain (Matt. 13:33 ; Luc 13:20 à 21).

Dans l’offrande de gâteau, aucun levain n’avait place. La fine farine nous parle avant tout de Christ ; le levain que la femme prend et y cache, des fausses doctrines ou mauvais enseignements concernant Sa personne ; ailleurs le levain est figure du mal moral (1 Cor. 5:6), comme aussi doctrinal (Gal. 5:9). Il produit cette enflure intérieure de la chair, du «moi», qui conduit, soit à l’hypocrisie (le levain des pharisiens), soit à la corruption, danger d’autant plus grand qu’il s’étend rapidement à «la pâte tout entière» .

## 2.3 Le fruit

«Chaque arbre se connaît à son propre fruit» nous dit Luc 6:44. De quelle nature est le fruit que nous portons ?

Dans ses paraboles, le Seigneur souligne que le Père cherche du fruit. Dans celle des cultivateurs (Matt. 21:33 à 41 ; Marc 12 ; Luc 20), le maître envoie ses esclaves pour recevoir du fruit de sa vigne, mais n’obtient rien. II envoie même son «fils unique», mais ne recueille pas une grappe de plus. La vigne n’a-t-elle rien rapporté ? Au contraire, mais les cultivateurs ont gardé le fruit pour eux.

N’est-ce pas trop souvent notre image ? Combien n’avons-nous pas reçu du Seigneur ? À quoi et pour qui employons-nous tous ces avantages ? Pour Lui ou pour nous-mêmes ? Pourtant «il est mort afin que ceux qui vivent ne vivent plus pour eux-mêmes, mais pour Celui qui pour eux est mort et a été ressuscité !» (2 Cor. 5:15). Comme d’entre les morts étant faits vivants, nous sommes appelés à nous livrer nous-mêmes à Dieu, et nos membres comme instruments de justice (Rom. 6:13). Le faisonsnous ? Ou tout notre travail, nos membres et nous-mêmes, sont-ils réservés à notre seul et égoïste usage ?

Dans la parabole du figuier stérile (Luc 13:6 à 9), le maître vient chercher du fruit, mais n’en trouve point. Les cultivateurs n’ont pas ici gardé le fruit pour eux-mêmes, mais l’arbre n’en a pas produit. Avec patience, le maître est revenu trois ans de suite : sans résultat ! «Pourquoi occupe-til inutilement la terre ?» Le figuier serait coupé, n’était l’intercession du vigneron, type du Seigneur Jésus, qui va encore prendre soin de l’arbre et voir s’il ne portera quand même pas quelque fruit. Sommes-nous sûrs, quant à nous-mêmes, «d’occuper utilement la terre» ? La parabole du semeur avait rappelé que tous ne produisent pas du fruit dans la même mesure, mais l’un trente, l’un soixante et l’un cent. En Jean 15, le Seigneur montre que le Père ôte le sarment qui ne porte pas de fruit. S’il y a du fruit, le Père nettoie le sarment afin qu’il porte plus de fruit. Si nous demeurons en Christ, il y aura beaucoup de fruit et le Père sera glorifié.

Dans la parabole des cultivateurs, le Fils est l’envoyé du Père ; dans celle du figuier stérile, l’Intercesseur ; ici, la source même de tout fruit, le vrai cep ; mais toujours c’est le Père qui cherche du fruit et qui, s’il y en a, est glorifié.

Le fruit se marque davantage dans ce que l’on est (Galates 6:22 à 23), dans l’attitude, le caractère, la personnalité. Le service se traduit par des actes : ce que l’on fait. Mais les deux vont ensemble et ne peuvent être séparés : «portant du fruit en toute bonne oeuvre». Ce que nous faisons compte, mais plus encore, comment nous l’accomplissons. L’activité, ou la soi-disant activité, pour le Seigneur, de quelqu’un qui ne porterait pas de fruit, dont la conduite démentirait l’activité, serait un bien mauvais témoignage, sinon un piège. Par contre, même dans l’inaction forcée (maladie ou prison), où ne resterait peut-être que le service de la prière — éventuellement de la correspondance — la semence qui a pris racine dans le coeur ne pourrait-elle rapporter du fruit au centuple ?

## 2.4 La moisson 2.4.1 La manifestation du fruit produit

Beaucoup de paraboles nous montrent que le jour de la moisson met en évidence s’il y a du fruit, de quel genre et combien. Galates 6:7 à 10 en résume tout l’enseignement : «Ce qu’un homme sème, cela aussi il le moissonnera. Au temps propre, nous moissonnerons, si nous ne défaillons pas». Dans la lumière de ce jour, il sera manifesté si l’on a semé pour sa propre chair, récoltant la corruption ; ou, pour l’Esprit, moissonnant de l’Esprit la vie éternelle. Déjà sur la terre, on discerne parfois la nature du fruit produit ; mais combien vive sera la lumière qui mettra tout en évidence au jour du tribunal de Christ ! Ailleurs il nous est dit : «Celui qui sème chichement moissonnera aussi chichement, et celui qui sème libéralement moissonnera aussi libéralement» (2 Cor. 9:6).

## 2.4.2 Les âmes sauvées

Dans plusieurs paraboles, la moisson correspond au rassemblement des élus. Dans Jean 4:35 à 36, parlant à ses disciples, le Seigneur dit : les campagnes sont déjà blanches pour la moisson ; il les encourage en ajoutant : «Celui qui moissonne reçoit un salaire et assemble du fruit en vie éternelle ; afin que, et celui qui sème et celui qui moissonne, se réjouissent ensemble». Dieu se sert généralement de plusieurs instruments pour amener une âme à Lui ; bien des personnes ont dû semer dans un jeune coeur jusqu’à ce qu’il vienne au Sauveur. Et celui dont Dieu se servira au moment décisif où l’âme se tournera vers Lui, ne sera que le dernier anneau d’une longue chaîne ; telle une balance dont l’un des plateaux porte l’âme qui doit s’élever vers Dieu, et l’autre, les cartes de visite successives portant le message de ceux dont Dieu se sert pour lui parler. L’une d’elle sera décisive pour faire pencher le plateau, mais jamais elle n’y serait parvenue sans toutes celles qui l’ont précédée !

Mais les ouvriers du Seigneur ne sont que des instruments, des messagers. Il a fallu que Lui, le vrai grain de blé, tombant en terre, meure pour qu’il produise beaucoup de fruit (Jean 12).

Le Psaume 126, v. 5 à 6 nous illustre bien ce double tableau. Ceux qui sèment sont mis en parallèle avec Celui qui va portant la semence. Eux sèment avec larmes et Lui va en pleurant. Impossible de travailler à l’oeuvre du Seigneur et de répandre la divine semence sans rencontrer, comme le Seigneur lui-même, beaucoup de larmes dans les sillons du champ. Mais si les serviteurs participent aux larmes, ils ont, comme leur Maître, part aussi à la moisson et au chant de joie. De Lui seul, par contre, il est dit : «Il revient, portant Ses gerbes» ; c’est à lui qu’elles appartiennent et à aucun de ses serviteurs ; pour elles, il est mort ; elles sont le fruit du travail de son âme dont il sera éternellement satisfait. Toi-même tu verras ce que ton coeur réclame ; De ton oeuvre à la croix le fruit mûr et parfait ; Tu jouiras, Seigneur, du travail de ton âme, Et ton amour divin en sera satisfait !$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('30e2d37e-572a-5db0-91de-856e1642460d:2', '30e2d37e-572a-5db0-91de-856e1642460d', 2, $bl$3 Le salut$bl$, $bl$## 3.1 La responsabilité de venir à Christ 3.1.1 La porte étroite

(Luc 13:24 à 28 ; Matt. 7:13 à 14).

«Ceux qui doivent être sauvés sont-ils en petit nombre ?» demandait un homme qui voyait Jésus passer sur la route avec quelques disciples. Et Jésus de répondre : «Luttez pour entrer par la porte étroite» : que t’importe le nombre de ceux qui seront sauvés ; l’important c’est que tu sois du nombre. On pouvait se demander alors qui ferait partie du résidu épargné dans le jugement de la nation, comme aujourd’hui on se préoccupe beaucoup trop de prédestination, du sort des païens, et de bien d’autres problèmes ; mais ce qui compte avant tout, c’est de venir soi-même à Christ.

La porte étroite nous parle de décision. Il y a des jours, des heures, où l’Esprit de Dieu travaille dans la conscience et dans le coeur ; les laisseraton passer sans se décider pour Christ ? Il y a lutte : la chair n’y est pas à son aise ; et souffrance, devant tout ce qu’il faut abandonner. Qui vaincra ? Dans Matthieu 7, un choix est présenté entre la porte étroite et la porte large, entre le chemin resserré et le chemin spacieux. Choix et décision vitaux, car le chemin large mène à la porte fermée, ...à la perdition.

## 3.1.2 La maison sur le roc ou sur le sable

(Matt. 7:24 à 27 ; Luc 6:47 à 49).

Deux maisons, extérieurement de même apparence, s’élèvent l’une sur le roc, l’autre sur le sable. Le fondement est caché. N’en est-il pas ainsi de beaucoup de jeunes élevés peut-être dans la même famille ou dans la même ambiance, fréquentant le même rassemblement ? Dans le coeur des uns, Christ a sa place ; les autres Lui sont restés fermés. Dans Matthieu, celui qui a bâti sur le roc est qualifié de prudent, mais l’autre n’est pas seulement un imprévoyant, mais un insensé. En Luc, celui qui a bâti sur le roc a «foui et creusé profondément». Rien de superficiel. Il ne dit pas «J’ai toujours cru», mais un travail profond de l’Esprit de Dieu a mis à nu le péché de son coeur, et l’a conduit à la confession et au repentir, à la vraie conversion.

Viendront la pluie, les torrents, le vent, comme dans Matthieu, figure de toute l’opposition de Satan ; ou le fleuve et son inondation, comme dans Luc, symbole du monde qui entraîne ; — la «chute» en Matthieu, la «ruine» en Luc, sera d’autant plus grande que la maison avait plus belle apparence.

Comment «mettre en pratique» les paroles du Seigneur, «faire la volonté» de son Père (Matt. 7:21) et ne pas se contenter de dire : «Seigneur, Seigneur» ? — Jean 6:29 nous dit : «C’est ici l’oeuvre de Dieu que vous croyez en Celui qu’il a envoyé». Il ne s’agit pas seulement d’une croyance, d’une adhésion intellectuelle, d’une certaine connaissance de l’oeuvre accomplie à la croix. Le Seigneur dit : «Celui qui mange ma chair et qui boit mon sang a la vie éternelle» (v. 54). Il faut saisir, par la foi qui pénètre l’être entier, que Christ a pris un corps et l’a donné pour nous ; qu’il a versé son sang pour ôter nos péchés. La Cène en est le mémorial (*), mais il y a ici beaucoup plus. C’est l’acceptation de tout son esprit, son coeur et sa volonté (Apoc. 22:17) de l’oeuvre de Christ, fondement inébranlable de la vie éternelle — l’appropriation personnelle, comme nourriture et breuvage, d’un Christ mort, réponse aux besoins impérieux et profonds de l’âme.

(*) Voyez brochure (index des ouvrages Bibliquest) : «Le Nom qui rassemble»

## 3.2 Les obstacles

Dans plusieurs paraboles, le Seigneur met en évidence divers moyens que l’ennemi emploie pour empêcher les âmes de venir à Lui.

## 3.2.1 Les excuses

Le grand souper (Matt. 22:1 à 14 ; Luc 14:16 à 24) .

Dans Luc, les conviés «commencèrent tous unanimement à s’excuser». L’un avait acheté un champ : apprécier son bien devait nécessairement prendre place avant l’invitation de son hôte. Un autre avait acquis cinq couples de boeufs et devait les essayer. C’étaient les instruments de son travail. L’activité journalière forme souvent prétexte pour ne pas venir à Christ : on n’a pas le temps de penser à Lui ; il y a tant de choses à faire. Le troisième avait épousé une femme. Piège combien fréquent aux mains de l’ennemi pour détourner un coeur disposé à s’approcher du Seigneur ! Une affection pour une personne qui ne Le connaît pas, lie, et pour toujours peut-être, éloignera de Lui.

Matthieu nous donne le secret de ces excuses, en disant tout simplement : «Ils ne voulurent pas venir» (Matt. 22:3). Le Seigneur Jésus reprochait aux pharisiens : «Vous ne voulez pas venir à moi pour avoir la vie». Au dernier chapitre de la Bible, retentit encore l’appel : «Que celui qui veut prenne gratuitement de l’eau de la vie».

## 3.2.2 La propre justice

Dans la même parabole (Matt. 22:11 à 13) Jésus parle d’un homme assis à table sans être revêtu de la robe de noces. Il avait sans doute estimé son propre vêtement meilleur que la robe offerte par son hôte. Mais il suffit d’un regard du roi (v. 11) pour tout mettre en lumière ; un sort terrible attend celui qui avait cru pouvoir s’asseoir à la table divine, drapé dans sa propre justice : il est lié, emporté, jeté dehors, dans les ténèbres, où sont les pleurs et les grincements de dents. Quel contraste avec le fils prodigue qui, revêtu de haillons, acceptait avec joie la plus belle robe offerte par son père. Tandis que le fils aîné, dans Luc 15, nous donne un autre exemple de cette propre justice qui refuse l’invitation de la grâce. Cet homme était conscient de toutes ses vertus: «Voici tant d’années que je te sers, et jamais je n’ai transgressé ton commandement». Ils sont nombreux ceux qui, comme un autre jeune homme, disent : «J’ai gardé toutes ces choses dès ma jeunesse» (Luc 18:21). Au début du récit, les deux frères étaient à la maison, élevés dans la même ambiance, par le même père. Au cours de la parabole, l’un s’en va, et l’aîné seul reste au foyer. À la fin, le plus jeune, revenu à la vie, est dedans, alors que son frère est dehors. Pourquoi dehors ? Parce que «il ne voulait pas entrer». Il aurait préféré s’asseoir avec ses amis et faire bonne chère avec eux, que d’être à table avec son père et son frère ! Malgré l’insistance paternelle, il reste dehors, égaré par sa propre justice, incapable de saisir la grâce.

## 3.2.3 Les efforts pour se corriger

Ceux-ci seraient-ils vraiment un obstacle ? Matthieu 12:43 à 45 ; Luc 11:24 à 26, nous donnent la réponse dans la parabole de l’esprit immonde. Celle-ci s’applique évidemment en première ligne au peuple juif, mais n’en pouvons-nous pas faire aussi une application pratique ? Cette maison balayée et ornée, mais vide, ne ressemble-t-elle pas à un coeur qui a cherché à se réformer soi-même, à s’orner de bonnes oeuvres, mais où Christ n’a pas sa place ? Et si le coeur est vide, Satan saura bien y rentrer, et «la dernière condition de cet homme-là est pire que la première». N’en est-il pas de même de Laodicée : «Je suis riche, je me suis enrichi, je n’ai besoin de rien» ? Et le Seigneur est dehors, à la porte, qui frappe et plaide : «Si quelqu’un entend ma voix et qu’il ouvre la porte, j’entrerai chez lui et je souperai avec lui et lui avec moi». Bienheureuse portion d’un coeur rempli de Christ, qui ne s’est pas contenté de ses propres efforts pour se corriger.

## 3.2.4 L’orgueil spirituel

Dans la parabole du pharisien et du publicain (Luc 18:9 à 14), le Seigneur jette une lumière crue sur cet obstacle formidable, le plus grand de tous, qui, une fois dans le coeur, amène à se confier en soi-même et à tenir le reste des hommes pour rien. «Je te rends grâces de ce que je ne suis pas comme le reste des hommes..». : conscience de ses privilèges et de l’importance de sa propre personne ! «Je jeûne..». : séparation extérieure du monde ; «je donne la dîme..». : bienfaisance publique, bonnes oeuvres. Conscient de ses propres mérites, aveuglé sur son péché, le pharisien ignore la grâce divine, seul recours du publicain qui supplie : «O Dieu, sois apaisé envers moi, pécheur !»

3.2.5 La prospérité (Luc 12:16 à 21).

Voici un homme rempli de lui-même et de ses possessions ! (douze pronoms à la première personne en trois versets). «Mon âme tu as beaucoup de biens... pour beaucoup d’années !» — Mais Dieu lui dit : «Insensé ! cette nuit même ton âme te sera redemandée et ces choses... à qui seront-elles ?» «Que profitera-t-il à un homme s’il gagne le monde entier, et qu’il fasse la perte de son âme ?» (Marc 8:36). Abraham avait discerné le piège tendu par le roi de Sodome : «Donne-moi les âmes et prends les biens pour toi» (Gen. 14:20) .

La parole ne condamne pas la possession des biens matériels, mais le Seigneur montre le danger d’amasser des trésors pour soi-même et de n’être pas riche quant à Dieu. Ailleurs, il ajoute : Combien il est difficile à ceux qui se confient aux richesses d’entrer dans le royaume de Dieu. Et quand les disciples s’en étonnent, parce que les richesses étaient sous la loi, la marque de la faveur divine, et demandent qui peut bien être sauvé, Jésus, les ayant regardés, dit : Pour les hommes, cela est impossible, mais non pas pour Dieu ; car toutes choses sont possibles pour Dieu» (Marc 10:23-27).

Qui pourrait donc être sauvé, pauvre ou riche, sans l’oeuvre de la grâce divine ? Mais Satan sait bien se servir des choses de la terre pour placer devant ceux qui les possèdent un obstacle redoutable sur la route du salut.

## 3.3 Trop tard

«Voici, c’est maintenant le temps agréable ; voici, c’est maintenant le jour du salut», dit la voix divine. — «Tu as bien le temps ; une autre fois ; demain matin», souffle Satan à l’âme travaillée. Danger que le Seigneur met en évidence par diverses paraboles.

3.3.1 Le riche et Lazare (Luc 16:19 à 31).

Soulevant le voile de l’au-delà, Jésus montre en hadès le riche dans les tourments (quatre fois répété). Il est trop tard pour être sauvé. «Un grand gouffre est fermement établi entre nous et vous», dit la voix du ciel ; impossible de passer du hadès «au sein d’Abraham». La Parole de Dieu est claire et nette ; il n’y a pas de «deuxième chance» : «II est réservé aux hommes de mourir une fois, — et après cela, le jugement» (Héb. 9:27).

Se rendant compte que pour lui-même il est trop tard, l’homme voudrait pourtant que quelqu’un aille des morts parler à ses frères ; mais la parole exclut, condamne même sévèrement, tout commerce avec les morts. Ce n’est pas de leur avertissement que peut découler la vie, mais uniquement de la Parole de Dieu : «Ils ont Moïse et les prophètes ; qu’ils les écoutent».

## 3.3.2 La partie adverse

(Matt. 5:25 à 26 ; Luc 12:58 à 59).

Cette parabole s’applique en première ligne aux Juifs («J’ai un débat avec mon peuple»), mais nous pouvons en tirer pour nous la leçon qu’il importe dès à présent d’être réconciliés avec Dieu. «Prépare-toi à rencontrer ton Dieu», dit le prophète (Amos 4:12). Rencontrer Jésus maintenant, c’est recevoir la vie éternelle, être réconcilié avec Dieu, trouver un Ami fidèle qui nous suivra le long de la route. Mais Le négliger pendant que nous sommes en chemin, c’est s’exposer après la mort à rencontrer le Juge qui, sans miséricorde, parce qu’il est juste, «te livrera au sergent, et le sergent te jettera en prison. Je te dis que tu ne sortiras point de là, que tu n’aies payé jusqu’à la dernière pite», — chose bien impossible à faire.

## 3.3.3 La porte fermée

Ceux qui auront refusé d’entrer par la porte étroite, se trouvent en Luc 13:25, devant une porte fermée. Ils ont beau supplier : «Seigneur, ouvrenous», le Maître ne leur ouvre point. Qui sont donc ceux qui restent ainsi dehors ? Des hommes de mauvaise vie, des menteurs ? Écoutons-les : «Nous avons mangé et bu en ta présence, et tu as enseigné dans nos rues «. À jamais demeureront dehors précisément ceux qui ont été mis en contact avec Christ, qui ont entendu l’évangile et n’ont pas eu la décision, l’énergie d’entrer par la porte étroite. De même quand «la porte fut fermée» en Matthieu 25:11, celles qui heurtent en vain ne sont pas des femmes de mauvaise vie, mais des vierges qui avaient reçu une lampe, étaient sorties à la rencontre de l’époux, mais... n’avaient pas d’huile.

## 3.4 L’oeuvre de Dieu

À maintes reprises dans ses enseignements, le Seigneur avertit les âmes et les met en face de leur responsabilité. Mais avec quelle joie, en Luc 15, «Celui qui reçoit les pécheurs» va présenter la grâce. Six fois dans ce chapitre, on se réjouit ! Si le Seigneur ne manque pas d’avertir et de reprendre, avec quelle joie Il cherche, trouve et donne.

C’est le coeur de Dieu, le centre de l’évangile. Sous l’aspect du berger, le Fils — sous celui de la femme, le Saint Esprit — et dans la troisième parabole, le Père — sont à l’oeuvre pour sauver les pécheurs. Le berger et la femme cherchent jusqu’à ce qu’ils aient trouvé. Le Père attend, accueille, reçoit, couvre de baisers et fait tout ce qui est en rapport avec ses droits et les exigences de sa nature pour pouvoir introduire dans sa maison. D’une part, l’amour qui cherche, d’autre part l’amour avec lequel on est reçu.

La brebis et la drachme ne pouvaient rien pour être trouvées ; un travail s’opère dans la conscience du fils, mais dès le verset 22, lui aussi se laisse tout faire, et accepte. La brebis est amenée au troupeau, dont le Berger est le centre (Jean 10:16), et le fils à la table du Père. Telle Ruth, venue des champs de Moab, s’assiéra à la table de Boaz ; et Mephibosheth, appelé de Lodebar, prendra place à la table du roi.

Le fils prodigue était tout aussi coupable au moment où, tournant le dos à son père, il franchissait le seuil de la maison paternelle, qu’à l’époque où il mange les gousses avec les pourceaux. Mais la grâce agit, la pensée du bonheur qui se trouvait dans la maison lointaine, se réveille dans son coeur. Il y a conviction dans la conscience et attraction du coeur. C’est la révélation de Dieu à l’âme, et Dieu est lumière et amour. La lumière produit la conviction de péché, l’amour attire. Tout craintif, le fils se met en route. Il y a sentiment du péché et humiliation, mais ignorance encore de la grâce de Dieu : il n’est pas assuré d’être reçu. Mais le père prend les devants avant son arrivée, et agit envers son fils, non selon les mérites de celui-ci, mais selon son coeur de père à lui. Le fils ne pouvait plus alors demander d’être traité comme l’un de ses mercenaires ; ayant reconnu son péché, confessé son indignité, il s’en remet à l’amour qui l’accueille. Sa position est dorénavant fixée par le coeur du père, par les propres sentiments du père, par l’amour qu’il avait pour son enfant : la position du père décidait de celle du fils (J. N. D).

## 4 Marche et témoignage

Mais il ne pouvait entrer sans autre dans la maison ; il devait y être introduit tel que devait être le fils d’un tel père. On apporte dehors la plus belle robe, l’anneau et les sandales ; et nourri du veau gras, avec toute la maison, le fils prend place à la table du père. Il était perdu et il est retrouvé. Il était mort, et il est revenu à la vie.

«Et ils se mirent à faire bonne chère» : un festin commencé sur la terre, qui se continuera dans le ciel sans jamais prendre fin. Contraste tragique avec ceux qui, en Luc 13:25, devant la porte fermée, se seront mis à se tenir dehors et à heurter en vain, restant à toujours dans les ténèbres qu’ils auront choisies.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('30e2d37e-572a-5db0-91de-856e1642460d:3', '30e2d37e-572a-5db0-91de-856e1642460d', 3, $bl$4 Marche et témoignage$bl$, $bl$Vous laissant un modèle, afin que vous suiviez Ses traces (1 Pierre 2:21).

Éprouvant ce qui est agréable au Seigneur (Éph. 5:10).

Après avoir été amenés au Seigneur, nous sommes appelés à marcher à sa suite dans ce monde. Or la marche est faite de détails. Dans un grand nombre de petites paraboles, le Seigneur nous enseigne comment, dans ces détails de la vie journalière, nous pouvons éprouver ce qui lui est agréable. Mais aussi dans toute sa vie, il nous en a donné le parfait modèle.

## 4.1 La lumière

(Matt. 5:14-16 ; Marc 4:21 ; Luc 8:16 ; 11:33-36).

«Vous êtes la lumière du monde», dit Jésus à ses disciples. Avant que la lumière luise au dehors, il faut qu’elle brille au dedans. C’est pourquoi il ajoute un peu plus loin — Matt. 6:22, Luc 11:34 — la parabole de l’oeil simple. Un oeil simple ne voit qu’un seul objet à la fois. Il faut contempler Christ dans sa marche, dans sa vie, dans sa gloire, avant de pouvoir soi-même briller. Si l’oeil est méchant, c’est-à-dire regarde à droite et à gauche toutes sortes de choses, le corps tout entier sera ténébreux. Seule la contemplation de Christ nous permettra de Le refléter. L’oeil éclaire l’intérieur ; la lampe brille au dehors. Remarquons que dans Marc et dans Luc, le Seigneur parle de la lampe immédiatement après la parabole du semeur. D’abord la vie ; ensuite la lumière. Où brille-t-elle ?

En Matthieu 5:15, la lampe luit «pour tous ceux qui sont dans la maison». Le premier témoignage du jeune croyant est dans sa famille. Lorsqu’il a donné son coeur au Seigneur, n’est-ce pas là que l’on doit se rendre compte en première ligne du changement intervenu dans sa vie ? Il en est de même dans la famille de Dieu. Mais Luc 8:16 dit que la lampe brille «afin que ceux qui entrent voient la lumière». Pénètre-t-il chez nous des visites, des étrangers ; se rendront-ils compte qu’ils sont dans un foyer chrétien ? Lorsque les envoyés de Babylone sont venus chez Ézéchias, le prophète Ésaïe lui demande : «Qu’ont-ils vu dans ta maison ?» Le roi raconte comment il a fait visiter toutes ses richesses, son arsenal, ses trésors ; mais les étrangers avaient-ils vu dans sa maison le reflet de la lumière divine ? — Et les âmes travaillées que Dieu dirige vers «la maison de la foi» y voient-elles toujours briller la lumière de la vie ?

Enfin Matthieu 5:16 nous dit que la lumière doit luire devant les hommes ; témoignage rendu non par beaucoup de paroles, mais «par les bonnes oeuvres qu’ils observent» (1 Pierre 2:12).

Enfin, si dans chaque maison, dans chaque foyer brille la lumière, la «ville située sur une montagne ne peut être cachée». II y aura un témoignage de toute l’assemblée locale si chacun de ceux qui en font partie suit fidèlement le Seigneur.

Mais l’ennemi cherche à empêcher la lumière de briller et suscite des obstacles. Au lieu d’être placée sur le pied de lampe, la lumière peut être mise :

4.1.1.1 dans un lieu caché (Luc 11:33) : Joseph d’Arimathée était disciple de Jésus en secret ; Nicodème venait à lui de nuit. Ne nous arrive-t-il pas aussi de cacher notre lumière, et de ne pas oser confesser le Seigneur ? Se trouvant dans un lieu public, on évitera de rendre grâces, ou du moins de montrer discrètement qu’on le fait. Devant le monde, on craindra de prendre une position nette de chrétien.

4.1.1.2 sous le boisseau (Matt. 5:15, etc). : unité de mesure pour les liquides et les céréales, le boisseau nous parle de l’activité extérieure, des affaires, du métier. Dans quelle mesure la lumière divine brille-t-elle lorsque nous sommes absorbés par notre travail journalier ? Non sous forme de discours, mais dans les actes, l’attitude, le soin mis à son travail, le comportement vis-à-vis des inférieurs, des supérieurs et des collègues. Un chrétien peut se laisser à tel point envahir par ses occupations qu’on ne le distingue plus d’un homme du monde dont tous les intérêts sont sur la terre.

4.1.1.3 sous le lit, nous dit encore Marc 4:21 : paresse, désir de confort, indifférence, sommeil, peuvent voiler la lumière, annuler tout témoignage pour le Seigneur. On préfère la vie facile aux inconvénients qu’amènerait un témoignage décidé pour Christ (Voir brochure «David» page 27) Il y a des choses invisibles dans la vie chrétienne : le fondement de la maison, les racines de l’arbre ou de l’épi. La lampe par contre est visible à tous. Mais la lampe existerait-elle sans fondement préalable sur le roc, sans racines qui s’étendent vers le courant, sans oeil simple qui d’abord a contemplé Christ ?

Cette lumière qui doit luire devant les hommes est faite d’actes, d’oeuvres, d’attitudes, d’influence, du rayonnement de toute la personnalité dans laquelle Christ vit (Gal. 2:20). Comme elle a brillé en Jésus, qui pouvait dire : «Je suis la lumière du monde» ! Et l’apôtre Jean d’ajouter : «Si nous marchons dans la lumière, comme Lui-même est dans la lumière..». (1 Jean 1:7). Que notre oeil soit assez simple pour le voir Lui tel qu’il a marché dans la lumière, afin de refléter quelque chose du parfait modèle qu’il nous a laissé.

## 4.2 Le sel

(Matt. 5:13, Marc 9:49 à 51, Luc 14:34 à 35) La lumière dissipe les ténèbres ; le sel préserve de la corruption. Il nous parle de séparation pour Dieu, de décision du coeur pour Lui, de l’effet sanctifiant de la grâce dans l’être intérieur.

En Matthieu, le Seigneur dit : Vous êtes le sel de la terre : le témoignage des croyants dans le monde doit préserver de la corruption l’ambiance où ils se trouvent. Remonter le courant ; savoir dire «non», refuser une invitation ; se taire devant des plaisanteries douteuses au lieu d’en rire. On s’acquerra plus de respect de ses camarades en affirmant à l’occasion sa foi ou son désir de pureté, qu’en paraissant faire chorus avec eux. Le monde méprise les chrétiens lâches et lorsque le sel a perdu sa saveur, il n’est bon à rien ; on le foule aux pieds, il est jeté au fumier. «Le juste qui chancelle devant le méchant est une fontaine trouble et une source corrompue» (Prov. 25:26).

En Marc 9:50, le sel est lié au sacrifice. Sur l’offrande de gâteau (Lévitique

2) ne devait pas manquer le sel de l’alliance : la décision du coeur d’être fidèle à la relation dans laquelle Dieu nous a placés envers Lui. Daniel arrêta dans son coeur qu’il ne se souillerait pas avec les mets délicats du roi. Il y aura parfois de coûteux renoncements ; on devra se tenir à l’écart, même de choses paraissant bonnes, si l’on veut être fidèle au témoignage du Seigneur.

En Luc 14:34, le sel est en rapport avec la position de disciple. C’est le sel du dévouement à Christ, la décision du coeur de lui donner la première place — même avant la famille, avant soi-même, avant tout ce que l’on a (v. 26, 27, 33). S’il manque cet attachement à sa Personne, si le sel a perdu sa saveur, on le jette dehors, il ne sert à rien ; Le suivre n’est plus qu’une profession extérieure des lèvres.

## 4.3 Le pardon

(Matt. 18:23 à 35) La lumière et le sel concernent particulièrement notre marche individuelle, mais nous sommes appelés à vivre ensemble avec d’autres croyants. Aucun témoignage collectif ne peut être réalisé sans Colossiens 3:13 : «Vous supportant l’un l’autre et vous pardonnant les uns aux autres, si l’un a un sujet de plainte contre un autre ; comme aussi le Christ vous a pardonné, vous aussi faites de même». Remarquons que cette parabole suit immédiatement le verset qui nous est cher : «Là où deux ou trois sont assemblés à mon nom, je suis là au milieu d’eux». Il semble que l’Esprit de Dieu se hâte d’attirer notre attention sur la nécessité du pardon entre frères, pour pouvoir réaliser pratiquement le rassemblement autour du Seigneur. Combien le témoignage est compromis lorsque des frères commencent à se disputer, s’ignorer, sinon se diviser.

«Un roi voulut compter avec ses esclaves». Qu’en est-il lorsque Dieu veut «compter» avec nous ? Ne voulons-nous pas laisser sa lumière travailler nos consciences et nous amener à lui confesser nos fautes ? L’un des esclaves devait dix mille talents, dette impossible à payer, quoiqu’il en eût la prétention ; elle lui est remise en totalité ; aura-t-il conscience de l’immense grâce qui lui a été faite ?

«Celui à qui il est peu pardonné, aime peu» (Luc 7). Certes il ne nous a pas été peu pardonné ! Mais si l’on oublie la purification de ses péchés d’autrefois, parce qu’on ne les a pas vraiment confessés en détail au Seigneur, on perd de vue l’étendue de la grâce. Si l’on n’a pas considéré l’abîme dans lequel le Seigneur Jésus a dû descendre lorsqu’il portait nos iniquités, plus nombreuses que les cheveux de sa tête (Psaume 40), comment saisirait-on l’horreur que Dieu a du péché, et la grandeur de la dette qu’il nous a remise ?

L’oublier amène à être dur avec ses frères. Parce qu’un autre esclave lui devait cent deniers, le premier l’étranglait, exigeant le paiement, puis le jetant en prison puisqu’il ne pouvait payer. Tel frère m’a offensé, je ne le salue plus ! J’ai des griefs contre les frères, et pour cela je n’ouvre plus la bouche dans l’assemblée. — Vraiment ? Et le Seigneur Jésus n’a rien fait pour toi ? C’est à Lui qu’il faut penser à nouveau, à ce qu’il a fait pour nous ; on pourra alors «pardonner de tout son coeur chacun à son frère». Remarquons que lorsque les esclaves constatent la dureté de leur camarade, ils ne publient pas la chose à gauche et à droite, quoiqu’ils en soient extrêmement affligés, mais ils s’en vont et le déclarent à leur seigneur !

Et souvenons-nous du parfait Modèle qui, sur la croix, pouvait dire : «Père, pardonne-leur, car ils ne savent ce qu’ils font».

## 4.4 L’humilité

(Luc 14:7 à 11) Invité chez l’un des principaux des pharisiens, le Seigneur Jésus «observait comment les conviés choisissaient les premières places». Celui auquel rien n’est caché connaît les motifs qui amènent l’un ou l’autre à prendre moralement parmi ses frères telle ou telle place. Il observe, il sonde, il pèse les coeurs. À la table du festin, chacun a pris le siège qui lui paraît devoir correspondre à son rang. L’hôte n’est pas encore entré (verset 10) et les invités s’asseoient où bon leur semble. Quelle sera l’estimation du Maître lorsqu’il viendra ? Dans la parabole, il fait asseoir à la dernière place l’orgueilleux qui avait choisi la première, et fait monter plus haut celui qui, plein d’humilité, s’était assis au bas de la table.

Ne pouvons-nous pas concevoir aussi une image parallèle : chacun a pris la place de son choix ; l’Hôte divin, à son arrivée, au lieu de s’asseoir à la place d’honneur, va se mettre à l’autre extrémité de la table ! Ainsi celui qui avait choisi la dernière place, se trouve être tout près de lui ; et l’autre qui s’était estimé digne d’être à sa droite ou à sa gauche, se trouve assis tout en bas. Nul ne peut récriminer puisque chacun avait personnellement estimé quelle place devait lui revenir. «Quiconque s’élève, sera abaissé, et celui qui s’abaisse sera élevé».

Le Seigneur lui-même nous en a donné l’exemple ; il dit à ses disciples : «Je suis au milieu de vous comme celui qui sert». À ce moment-là, il n’était même plus à table, puisqu’il s’en était levé (Jean 13) pour laver leurs pieds.

Un frère peut être plus doué qu’un autre. («Qu’as-tu que tu ne l’aies reçu ?») Le but n’en est pas de dominer sur ses frères, mais uniquement de mieux les servir. En Luc 22, le Seigneur avait à peine institué la Cène qu’il arriva entre les disciples une contestation pour savoir lequel d’entre eux serait estimé le plus grand ; et Jésus de leur dire : «Que le plus grand parmi vous soit comme le plus jeune, et celui qui conduit comme celui qui sert «. L’apôtre ajoutera : «Que dans l’humilité, l’un estime l’autre supérieur à lui-même, chacun ne regardant pas à ce qui est à lui, mais chacun aussi à ce qui est aux autres» (Phil. 2:3 à 4).

## 4.5 Les occasions de chute 4.5.1 Pour soi-même

Matthieu 5:28 à 30 mérite notre sérieuse attention. Il s’agit là d’un cas spécifique, qui chaque jour nous guette, jeune ou plus âgé, célibataire ou marié, si la convoitise, le désir coupable, vient suivre le regard. Dès que l’on se rend compte d’un attachement qui ne peut être selon Dieu, soit que la personne ne soit de toute évidence pas celle que le Seigneur a en vue pour fonder un foyer, ou que l’on soit déjà marié, il importe d’obéir sans retard à la parole du Seigneur : «Si ton oeil droit est pour toi une occasion de chute, arrache-le» : ne plus se voir d’aucune manière ; «et si ta main droite est pour toi une occasion de chute, coupe-la» : plus de contact, plus de correspondance. Il faut de toute nécessité, sans égards et sans délai, couper une telle relation. (Prov. 6:27-28 !) Marc 9:43 est plus général. En parlant ici de la main, du pied ou de l’oeil, le Seigneur prévoit sans doute des actions, des lieux, des choses vues ou lues, qui sont en piège. Tout le témoignage peut en être gâté ; l’âme souillée, la lumière obscurcie. «Coupe, arrache», dit le Maître. On a commencé tel livre et découvre qu’il va souiller notre esprit ou troubler notre foi ; ayons l’énergie de le mettre aussitôt de côté. On fréquente tel camarade qui va nous entraîner dans le monde ou dans la tentation. Il faut rompre sans retard une telle amitié.

## 4.5.2 Pour les autres

Après avoir placé au milieu des disciples un petit enfant, exemple d’humilité, le Seigneur ajoute, en Matthieu 18:6 : «Quiconque est une occasion de chute pour un de ces petits qui croient en moi, il serait avantageux pour lui qu’on lui eût pendu au cou une meule d’âne et qu’il eût été noyé dans les profondeurs de la mer». Combien sévèrement le Seigneur condamne ceux qui sont une occasion de chute pour un faible : un enfant dans la foi en Matthieu 18, ou l’un de ceux qui ne Le suit pas «avec nous», en Marc 9. Une parole légère, une plaisanterie douteuse, une réflexion faite en passant dont on n’a pas mesuré la portée, mais qui germera dans un jeune coeur ; de mauvais exemples, des doutes quant à la parole ; par-dessus tout, les médisances, les racontars, les critiques, sans parler du dénigrement de l’assemblée, des réunions, de tel ou tel serviteur du Seigneur.

Lorsqu’Abraham descendit en Égypte, il avait pour compagnon le jeune Lot. Le patriarche s’est rendu compte de sa faute et l’a jugée. Il est revenu jusqu’à Béthel où était sa tente au commencement ; son âme a été restaurée. Mais son neveu avait gardé dans son esprit la vision de l’Égypte et de ses attraits. Au jour décisif (Gen. 13:10), se présente devant ses yeux toute la plaine du Jourdain, arrosée partout «comme le pays d’Égypte» ; le souvenir de ce qu’il y avait vu, l’a déterminé dans son choix. La première graine d’un égarement qui devait perdre la carrière et la famille de Lot, avait été semée par son oncle, sans qu’il l’ait certes réalisé.

Suis-je une aide ou une entrave ? Et qui pis est, une occasion de chute ?

## 4.6 Juger les autres

Le fétu et la poutre (Matt. 7:1 à 5, Luc 6:41).

Ne jugez pas, dit le Seigneur. Non qu’il ne faille, lorsque c’est nécessaire, juger les actes et, en particulier, exercer la discipline fraternelle ou celle de l’assemblée. Mais nous devons nous garder de juger les motifs qui ont fait agir autrui. Avant de chercher à corriger les autres et de leur faire la leçon, combien il importe d’ôter d’abord la poutre de son propre oeil. Un aveugle ne peut pas conduire un aveugle. Seul le jugement de soimême permet de voir clair pour ôter le fétu de l’oeil de son frère. Que de fois on critique tel ou tel détail de la vie d’autrui, de sa mise, de sa maison, et l’on n’est pas conscient de son propre égoïsme et de son propre orgueil. En Galates 6:1, après avoir exhorté les frères spirituels à redresser dans un esprit de douceur, celui qui s’est laissé surprendre par quelque faute, l’apôtre ajoute : «Prenant garde à toi-même, de peur que toi aussi, tu ne sois tenté».

En Jean 13, le Seigneur Jésus nous a donné l’exemple suprême. Lui, le Seigneur et le Maître, n’est pas resté à table, mais s’étant levé du souper, il a mis de côté ses vêtements, symbole de sa gloire, puis, ayant pris un linge et s’en étant ceint, il a versé de l’eau dans le bassin et s’est mis à laver les pieds des disciples. Dans quel but ? — Si je ne te lave, tu n’as pas de part avec moi, dit-il à Pierre. Pas de communion avec le Seigneur si nos pieds n’ont pas été lavés par lui ! Comme notre Avocat, il intercède pour nous et nous amène à la confession de nos fautes. Mais le Seigneur ajoute : «Si donc moi, le Seigneur et le Maître, j’ai lavé vos pieds, vous aussi vous devez vous laver les pieds les uns aux autres». Dans l’esprit du Seigneur, imitant son humilité et son amour, avoir à coeur la restauration de nos frères afin de jouir à nouveau de la communion avec eux. Leur rappeler l’amour du Seigneur pour eux, ce qui Lui est dû, dans la conscience de la grâce qui s’est exercée aussi bien envers eux qu’envers nous, les aider à en reprendre conscience.

La vie est faite de détails ; toutes ces paraboles — très courtes pour la plupart — nous montrent quel soin le Seigneur désire que les siens aient de ces détails. Où sont les ressources pour une telle marche ? Elle ne peut se réaliser qu’«en nouveauté de vie» (Rom. 6:4), en demeurant en Lui. «Séparés de moi, vous ne pouvez rien faire» (Jean 15). Mais «celui

## 5 Le service

qui demeure en moi, et moi en lui, celui-là porte beaucoup de fruit». Pas de lumière sans contact avec la source ; pas de marche à la gloire du Seigneur, ni de témoignage, sans communion journalière avec lui.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('30e2d37e-572a-5db0-91de-856e1642460d:4', '30e2d37e-572a-5db0-91de-856e1642460d', 4, $bl$5 Le service$bl$, $bl$«À chacun son ouvrage» (Marc 13:34).

## 5.1 La diversité dans le service

Nous trouvons dans les paraboles toutes sortes de serviteurs : semeur, messagers, économes, portier, vignerons, moissonneur, cultivateurs, laboureur, hôtelier, et bien d’autres encore.

Nous voyons que le service s’exerce en tout lieu : dans la maison, aux champs, à la ferme, auprès du troupeau, à la ville et le long des chemins, dans la vigne, au bord de la route et dans l’hôtellerie.

Les bénéficiaires en sont aussi variés que nombreux : voyageur, pauvres, boiteux, aveugles, domestiques de la maison, malades, prisonniers, même tous les hommes.

Et ce service s’exerce en tout temps, de jour et de nuit, à la première heure comme à la onzième, à la première veille comme à la quatrième. À chacun son ouvrage ! Discerner quel travail le Seigneur veut nous confier et ne pas simplement imiter autrui. Nous souvenir toujours que s’il y a divers services, nous servons tous le même Maître.

## 5.2 Quelle part y prenons-nous ?

5.2.1 Les deux fils (Matt. 21:28 à 31).

Quand le père envoie ses enfants dans la vigne, l’un dit : je ne veux pas, et l’autre : j’y vais. Mais le premier, pensant à son père, a du remords, et s’y rend quand même. Le second, ne pensant qu’à lui-même, à ses aises, se laisse distraire et, occupé par mille autres choses, n’y va pas. Exemple bien simple de ce qui nous arrive souvent : le Seigneur nous avait mis à coeur d’écrire une lettre à un ami, de faire une visite, mais on a renvoyé au lendemain, ou à la semaine suivante, et la lettre n’a jamais été écrite, la visite n’a pas eu lieu ! Ce qui importe, dit le Seigneur, c’est de faire la volonté du Père (v. 31), et non d’en avoir seulement l’intention.

5.2.2 Les talents (Matt. 25:14 à 30).

Un homme s’en allant hors du pays, appelle ses propres esclaves et leur remet ses biens. Remarquons que cette parabole ne s’adresse pas à ceux qui sont encore dans leurs péchés ; à de tels, il faut que le Maître remette la dette (Matt. 18:27). II n’est pas question de servir le Seigneur avant de lui appartenir, d’être né de nouveau, de savoir que tous ses péchés sont effacés par Son sang. «Il leur remet ses biens» : c’est le côté positif de Son oeuvre pour nous ; non seulement la dette est payée, mais des richesses sont confiées. Les serviteurs sont alors conscients de la grâce qui a pardonné toutes leurs fautes et les a abondamment enrichis. Ils peuvent faire valoir de tels biens dans la confiance en un Maître dont ils connaissent le caractère et qu’ils aiment. (Sans doute le troisième serviteur n’a-t-il pas la vie de Dieu, mais seulement la profession d’esclave ; c’est l’enseignement qui découle de la seconde partie de la parabole. Mais cela n’enlève rien à la pensée fondamentale que les talents sont confiés aux «propres esclaves» du maître).

Selon son sage discernement, le maître remet cinq, deux ou un talent, «à chacun selon sa propre capacité». Dans la parabole, le nombre des talents semble définitif, mais nous savons qu’en pratique le chrétien fidèle dans ce qui est très petit, recevra une tâche plus grande (1 Tim. 3:13) ; nous sommes aussi exhortés à «désirer avec ardeur» les dons spirituels (1 Cor. 14:1). Après avoir accompli fidèlement ce que le Seigneur a placé devant nous, nous souhaiterons que dans sa grâce, il nous confie davantage. L’important est d’être, pendant l’absence du maître, fidèle dans ce que l’on a reçu.

Cette absence est longue ; il faut de la persévérance, de la patience, de la fidélité. En faisant valoir les talents, les serviteurs en acquièrent encore une fois autant : «Celui qui arrose sera lui-même arrosé» (Luc 19:11-27, où chacun reçoit une mine, a davantage en vue la responsabilité de tout croyant de faire valoir ce que tous ont reçu forces, temps, Parole, etc. ; les résultats varient et la récompense en dépend. En Matthieu, il s’agit surtout de la fidélité ; la récompense est la même pour tous ceux qui ont été fidèles, quel que fût originellement le don reçu). À son retour, le maître «règle compte» avec ses serviteurs. Au tribunal de Christ, tout sera manifesté «afin que chacun reçoive les choses accomplies dans le corps, selon ce qu’il aura fait, soit bien, soit mal» (2 Cor. 5:10).

Le troisième serviteur n’a, en apparence, pas commis de péché grave ; il n’est pas allé dans le monde, ne s’est pas enivré, n’a pas battu ses collègues, comme l’esclave de Luc 12. Quel est donc son crime ? — Il n’a rien fait ! C’est un paresseux. Mais aussi un méchant esclave : ne connaissant pas son maître, n’ayant pas confiance en lui, le méprisant même, il a caché dans la terre le don qui lui avait été confié. Tel le figuier stérile : «Pourquoi occupe-t-il inutilement la terre ?»

Les serviteurs fidèles reçoivent la récompense suprême : «Ayant connu le caractère de leur maître et l’ayant aimé, ils entrent dans sa joie» (J. N. D)..

## 5.3 La décision de servir 5.3.1 L’appel de Dieu

Le maître seul, dans les paraboles, confie des dons, commande de veiller, donne l’ouvrage, établit sur sa maison, et envoie dans la vigne. Puissions-nous, comme le jeune Ésaïe après avoir été purifié de son impureté, entendre la voix qui dit : «Qui enverrai-je et qui ira pour nous ?», et répondre de tout coeur : «Me voici, envoie-moi».

Notre part est d’être intérieurement à disposition du Seigneur pour ce qu’il voudra bien nous confier ; puis de vraiment discerner quelle est sa pensée à notre égard.

5.3.2 Le coût (Luc 14:25 à 30).

S’engager à la légère à la suite du Seigneur, et surtout à son service, mène à l’échec. Dans la parabole de la tour, Jésus montre qu’avant de bâtir, il faut s’asseoir et calculer la dépense. Non pas certes pour se décourager et renoncer à le suivre ou à le servir ; mais pour envisager d’avance, dans sa lumière, et les renoncements (v. 26 et 33) et les difficultés (v. 27) que le chemin ou le service impliquera. Une fois «bien assuré dans toute la volonté de Dieu» (Col. 4:12), on pourra partir en se confiant en lui ; les difficultés rencontrées, les revers, les déceptions, les peines de coeur, les larmes inévitables, seront alors reçus de sa main comme autant de moyens d’épreuve et d’éducation qui nous rejetteront sur Lui. Si l’on est parti à la légère, ou bien l’on se découragera, ou l’on se durcira dans une attitude légale, contraire à tout fruit.

Dans la petite parabole de la charrue (Luc 9:62) le Seigneur montre aussi l’importance de ne pas regarder en arrière après s’être engagé à son service. Regarder en arrière, c’est laisser des considérations secondaires prendre la première place (v. 59, 61), revenir par le coeur à ce que l’on avait cru abandonner.

Renoncer à construire la tour après en avoir jeté les fondements, regarder en arrière après avoir mis la main à la charrue, discrédite le témoignage chrétien et décourage autrui. Tel a voulu partir pour l’oeuvre du Seigneur au loin (ou au près !) sans être préparé, ni même envoyé ; quand, au bout d’un ou deux ans, il s’en rendra compte, il fera certainement mieux de rentrer au foyer que de rester sur place comme un poids mort ou une entrave, mais il n’en reste pas moins que son échec n’aura pas été à la gloire du Seigneur. Jérémie 23:21-22 confirme que partir sans être envoyé (Rom. 10:15) et parler sans s’être premièrement tenu «dans le conseil secret» du Seigneur, est cause d’un service sans puissance et sans fruit.

Combien il importe donc d’examiner les choses soigneusement à Ses pieds, et tout d’abord de servir humblement, simplement, dans la sphère où nous sommes placés, dans les petites choses qu’Il nous confie ; de plus grandes pourront ensuite être mises en nos mains, si telle est Sa volonté.

Ému de compassion devant les foules dispersées et sans berger, Jésus dit à ses disciples : «Suppliez le Seigneur de la moisson, en sorte qu’il pousse des ouvriers dans sa moisson «(Matt. 9:37, 38). Les «envoyer» seulement ne suffirait pas ; il y a de leur part tant de résistances à vaincre ! Il faut les y «pousser», si grand est le désir du Seigneur de voir des ouvriers plus nombreux dans sa moisson. D’un côté, nous avons le coût, la nécessité de lui remettre nos affections, notre conduite, nos possessions ; et, d’autre part, l’appel du Seigneur et l’amour de son coeur pour nous, qui nous pousse à l’aimer, à aimer les siens, à aimer les âmes perdues. «L’amour pour Jésus est le ressort de tout service ; je n’en connais pas d’autre», a dit un fidèle serviteur (Pensées J.N.D)..

## 5.4 Comment servir ? 5.4.1 Les brebis et les chèvres (Matt. 25:35, 36).

Cette parabole nous montre le Seigneur juge des nations à l’entrée du royaume. Elle contient pour nous un simple enseignement pratique : le premier service, à la portée de tous, frère ou soeur, n’est-il pas de penser à ceux qui sont dans le besoin : «J’ai eu faim et vous m’avez donné à manger ; j’ai eu soif et vous m’avez donné à boire ; j’étais nu et vous m’avez vêtu» . C’est la leçon de Jacques 2:16. Puis il y a les malades à visiter ou à soigner, les prisonniers auprès desquels le Seigneur engage à aller. Il y a les étrangers, ces jeunes qui sont peut-être dans notre ville aux études ou en apprentissage, que l’on doit inviter, entourer, encourager. «En tant que vous l’avez fait à l’un des plus petits de ceuxci, qui sont mes frères, vous me l’avez fait à moi».

5.4.2 L’invitation aux noces (Matt. 22:1 à 10 ; Luc 14:16 à 23). Trois fois dans Matthieu «les esclaves» , trois fois dans Luc «l’esclave» , renouvellent l’invitation au grand souper. Tout est prêt, venez ! À la croix, Christ a tout accompli. Son oeuvre est parfaite. Acceptez l’invitation de sa grâce. C’est le travail de l’évangéliste ; il n’est pas limité à ceux auxquels le Seigneur a demandé de consacrer tout leur temps à répandre la parole. L’évangélisation ne s’improvise pas. Il ne suffit pas de convoquer une réunion et de répandre des invitations. Les esclaves sont exhortés à «amener» les pauvres, les estropiés, les aveugles, les boiteux. Ceux-ci n’auraient jamais pu venir d’eux-mêmes ; il faut les conduire, les aider, les transporter. Inviter à brûle-pourpoint des personnes à écouter la Parole juste le jour de la réunion d’évangélisation n’aura guère d’effet. Il faut les avoir suivies et entourées auparavant, avoir gagné leur confiance afin de pouvoir les inviter au moment voulu ; la réunion passée, on continuera à les encourager, en leur montrant la vie divine en action.

Travail merveilleux de la grâce qu’a commencé le Seigneur lui-même, dont le prophète pouvait dire dans sa vision : «Combien sont beaux sur les montagnes les pieds de Celui qui apporte de bonnes nouvelles» (Ésaïe 52:7). Lorsque plus tard l’apôtre montrera la nécessité de répandre l’évangile «comment croiront-ils en Celui dont ils n’ont point entendu parler ?», il citera le même verset en disant : «Combien sont beaux les pieds de ceux qui annoncent la paix» (Rom. 10:15). Dans Matthieu, les esclaves du roi transmettent son invitation, figure des serviteurs que le Seigneur envoie ; en Luc 14, un seul esclave est à l’oeuvre. Ne s’agit-il pas là plutôt du Saint-Esprit, le seul qui peut «contraindre» d’entrer (Jean 16:8) et opérer dans les coeurs ? Aucun des serviteurs ne verra son invitation acceptée si le divin Serviteur n’a pas agi dans les consciences et dans les coeurs.

5.4.3 Sur Sa maison (Luc 12:42 à 45 ; Matt. 24:45). Le maître n’envoie pas seulement des serviteurs inviter ceux du dehors. Il établit sur sa maison des économes fidèles et prudents, afin de donner aux siens la nourriture au temps convenable. Tous n’ont pas le même service et personne ne doit imiter celui d’autrui. Il y a un «temps convenable» pour nourrir le peuple de Dieu, une «ration de blé» appropriée. Il y faut un «trésor» (Matt. 13:52) accumulé dans le coeur en se nourrissant soi-même, afin d’en pouvoir tirer ce dont les âmes ont besoin, «des choses nouvelles et des choses vieilles» : les richesses insondables tant du Nouveau que de l’Ancien Testament.

## 5.4.4 L’économe de Luc 16.

La nourriture spirituelle n’est pas en vue ici, comme en Luc 12, mais les biens matériels, dont le Seigneur, dans une plus ou moins grande mesure, a confié l’administration aux siens. Les biens appartiennent au maître ; l’économe n’en a que la gérance. Il doit donc les administrer pour Lui. L’homme riche de Luc 12:16, remplissait ses greniers ; celui de Luc 16:19 ne pensait qu’à se vêtir splendidement et à faire joyeuse chère chaque jour ; le fils prodigue vilipendait les biens de son père ; l’économe emploiera pour autrui — quant à nous dans la dépendance du Seigneur, non pas à son insu comme dans la parabole — ce que le maître lui a confié. «Les richesses injustes» «ce qui est très petit», «ce qui est à autrui» représente les biens matériels qui nous sont confiés. «Ce qui est grand», «les vraies richesses» , «ce qui est vôtre», parle des biens spirituels qui sont la part bénie de tout chrétien en Christ. Mais l’administration des biens matériels, des «richesses injustes» requiert la fidélité : «Celui qui est injuste dans ce qui est très petit est injuste aussi dans ce qui est grand» . Si un enfant de Dieu n’a pas été fidèle dans l’administration matérielle, si petite soit-elle, qui lui a été confiée, le sera-t-il dans le domaine spirituel ? (cf. 1 Tim. 6:17-19).

## 5.4.5 La prière

Service caché, mais combien important, mis en évidence dans l’évangile de Luc par trois paraboles qui en éclairent divers côtés. Luc est l’évangile de la prière : nous y trouvons sept fois le Seigneur en prière, et dans sept autres occasions, il prononce l’action de grâces ou quelques mots de prière.

5.4.5.1 Les trois amis (Luc 11:5 à 8).

Le premier voit arriver chez lui un voyageur de ses amis auquel il n’a rien à donner. Que faire, sinon s’adresser au troisième, dont les ressources sont grandes ? Prière simple, brève comme toutes celles que la Parole donne en exemple (Matt. 6:7), mais instante : «Ami, prête-moi trois pains». La réponse, malgré l’heure indue, ne saurait manquer. Ne nous arrive-t-il pas souvent de nous sentir comme vides et sans ressource devant telle âme à qui un mot du Seigneur, une parole d’encouragement ferait tant de bien ? Ou devant un groupe d’enfants auxquels nous devons parler ? Que faire sinon recourir à l’Ami fidèle dont les ressources sont infinies ; Lui ne dort jamais ; il est toujours prêt à répondre à ceux qui s’adressent à Lui.

5.4.5.2 Le juge inique (Luc 18:1 à 8).

Quand prier ? — Toujours prier et ne pas se lasser, répond le Seigneur. L’ami intercédait pour les besoins de son compagnon ; la veuve ici prie pour elle-même : venge-moi de mon adversaire. N’avons-nous pas souvent de telles prières à adresser au Seigneur pour être délivrés des efforts de Satan et de ses ruses ? Prière où il importe de ne pas se lasser, car Dieu ne répond pas toujours immédiatement. Il éprouve la foi et exerce la patience. L’épreuve de Job s’est prolongée, le but poursuivi par Dieu devait être atteint et son coeur mis à nu. «Dieu use de patience avant d’intervenir», parce qu’il désire amener d’abord l’âme dans l’état voulu pour jouir de l’exaucement.

5.4.5.3 Le pharisien et le publicain (Luc 18:9 à 14).

Comment prier ? — Dans cette parabole, qui suit celle de la veuve, le Seigneur montre quels obstacles rencontre la prière : l’orgueil, la satisfaction de soi, aussi le manque de pardon en Marc 11:25 à 26. Le publicain, humble, conscient de sa misère, peut descendre en sa maison avec l’assurance d’avoir été entendu.

L’attitude dans la prière et son but sont essentiels. Le fils prodigue dit : «Donne-moi la part du bien qui me revient». Cela rappelle Jacques 4:3 : «Vous n’avez pas, parce que vous demandez mal, afin de le dépenser pour vos voluptés». — «Donne-nous chaque jour le pain qu’il nous faut» (Luc 11:3), enseigne Jésus à ses disciples : non pas une provision qui supprime toute dépendance de lui, mais le nécessaire pour la journée, comme la manne au désert, afin que le matin suivant, nous soyons ramenés à ses pieds.

## 5.5 La récompense

Moise «regardait à la rémunération» (Héb. 11:26). «La pareille te sera rendue dans la résurrection des justes» , dit le Seigneur en Luc 14:14. Toutefois la récompense n’est pas un dû, mais un encouragement présenté au serviteur, que la foi apprécie.

## 5.5.1 Les ouvriers dans la vigne (Matt. 20:1 à 16).

La récompense n’est pas proportionnelle à l’importance apparente du service ; elle est donnée selon l’estimation du maître (v. 15). En effet, tout service est une grâce, un privilège qui nous est accordé et ne confère pas un droit. «Ayant ce ministère comme ayant obtenu miséricorde, nous ne nous lassons point», dit l’apôtre (2 Cor. 4:1). Conscient de la grâce qui a fait de lui un ministre de l’évangile, il ne se décourage pas dans le chemin, mais n’en tire non plus aucun mérite.

## 5.5.2 L’esclave revenant des champs (Luc 17:7 à 10).

Pendant toute la journée, l’esclave a labouré le champ, tel l’évangéliste qui va répandre la semence de la Parole de Dieu, ou a été occupé à paître le troupeau, tel le berger prenant soin des brebis du Seigneur. Qu’adviendra-t-il à la fin de son travail ? Le maître va-t-il dire : mets-toi à table ? Ne lui dira-t-il pas, au contraire : Apprête-moi à souper et ceinstoi, et après cela, tu mangeras et tu boiras, toi ? Tel est le raisonnement normal d’un maître terrestre. Quelle est l’attitude qui convient à un esclave ? — «Quand vous aurez fait toutes les choses qui vous ont été commandées, dites : nous sommes des esclaves inutiles». Rien de plus

## 6 Le retour du Seigneur

naturel que d’accomplir fidèlement le service confié, aucune gloire à en tirer, aucun mérite n’en découle. Ce n’est certes pas afin d’être sauvés que nous avons à servir le Seigneur, mais «nous sommes son ouvrage, ayant été créés dans le Christ Jésus pour les bonnes oeuvres que Dieu a préparées à l’avance, afin que nous marchions en elles» (Éph. 2:10). Mais la pensée du Seigneur diffère entièrement de celle d’un maître terrestre. Nous devons nous considérer comme des esclaves qui n’ont fait que ce qui leur était commandé (et même, l’avons-nous fait ?) ; mais, lorsqu’à son retour, le Seigneur trouvera ses esclaves veillant, lui-même «se ceindra et les fera mettre à table, et, s’avançant, il les servira !» (Luc 12:37). Sur la terre, ils l’ont connu au milieu d’eux comme Celui qui sert ; tel ils le retrouveront dans la gloire : amour éternel de Celui dont l’oreille a été percée (Exode 21) afin qu’il fût serviteur à toujours. Alors s’accomplira la parole qui constitue la récompense la plus grande : «Entre dans la joie de ton maître», le coeur étant gardé par Dieu dans une réelle humilité: «fidèle en peu de chose».$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('30e2d37e-572a-5db0-91de-856e1642460d:5', '30e2d37e-572a-5db0-91de-856e1642460d', 5, $bl$6 Le retour du Seigneur$bl$, $bl$«Le Maître viendra» (Matt. 24:50).

Les paraboles emploient de nombreuses expressions pour parler du retour du Seigneur : Votre Seigneur vient ; le Fils de l’homme vient ; son Maître viendra ; voici l’Époux ; le Roi étant entré ; Celui qui t’a convié viendra ; le retour du Samaritain, et d’autres encore.

Dans l’Ancien Testament, les croyants attendaient le matin, la lumière, le matin sans nuage, le soleil de justice. Nous n’attendons pas un événement ; une Personne est l’objet de notre espérance ; une Personne connue, aimée, suivie.

Dans les paraboles, aucune distinction nette n’a lieu entre le retour du Seigneur pour enlever les siens et son apparition glorieuse pour établir le règne. Certaines sont plus en rapport avec l’un ou l’autre événement, mais plusieurs s’appliquent aussi bien à l’un qu’à l’autre. Rappelonsnous l’exemple des chaînes de montagnes parallèles qui, à distance, paraissent n’en former qu’une, mais, de près (Jean 16:12 et 13), se distinguent nettement.

## 6.1 Son absence

Dans beaucoup de paraboles, le Seigneur est absent.

Dans celle de la croissance (Marc 4:27) il est loin jusqu’à la moisson ; pendant son absence, il s’agit de porter du fruit.

Dans la parabole des noces, le roi n’apparaît pas avant que les invités soient rassemblés. Pendant tout le temps où les esclaves vont et viennent et réunissent ceux qui doivent participer aux noces, le roi est absent. Il en est de même en Luc 14, dans les paraboles des conviés (v. 8 et 16). Pendant son absence, il faut prendre la place de l’humilité, inviter aux noces, chacun pour soi répondre à son invitation. Dans le récit de Luc 10, après avoir amené le blessé dans l’hôtellerie, le Samaritain s’en va ; mais il reviendra bientôt : il n’a laissé que deux deniers pour pourvoir aux besoins de son protégé. En l’absence du Seigneur, les siens ne doivent-ils pas soigner les blessés et, conduits par le Saint Esprit (divin hôtelier), s’occuper de ceux qui sont dans l’hôtellerie ? En Marc 13:34, l’homme qui s’en va hors du pays, laisse sa maison à ses esclaves et confie à chacun son ouvrage. Pendant qu’il est loin, il importe, comme en Luc 12, de veiller et de nourrir ceux de sa maison.

Dans la parabole des dix vierges, l’Époux n’est pas encore venu. En l’attendant, il faut veiller et tenir sa lampe allumée, être prêt pour son retour. Enfin, dans la parabole des talents, ce n’est que longtemps après que le maître revient régler compte avec ses serviteurs. En son absence, il importait de faire valoir ce qu’il avait confié.

## 6.2 Son retour

Le moment n’en est pas encore fixé, mais dans diverses paraboles, le Seigneur répète qu’il peut revenir à tout moment : «Vous ne savez pas quand le maître de la maison viendra, le soir, ou à minuit, ou au chant du coq, ou au matin» (Marc 13:35). En Luc 12:38, il pourrait venir «à la seconde ou à la troisième veille». En tout état de cause, il arrivera tout à coup, à l’heure que vous ne pensez pas. Et comme nous ne savons ni le jour, ni l’heure, notre attitude, selon le dernier enseignement du Seigneur Jésus en Marc, est de «veiller» . Attente constante, qui sait qu’il peut apparaître «peut-être aujourd’hui». Il n’est pas venu le soir, lorsque les premiers disciples l’attendaient et que l’apôtre Paul pourtant écrivait : nous les vivants qui demeurons ; il n’est pas venu à minuit quand, pendant bien des siècles, on avait plus ou moins perdu de vue son retour, sauf comme roi et surtout comme juge ; il n’est pas venu au chant du coq, quand le cri de minuit (Matt. 25:6) a rappelé à bien des croyants, il y a près d’un siècle et demi, que le Seigneur viendrait d’abord enlever ses rachetés auprès de Lui avant d’établir son règne, vérité qui s’est beaucoup répandue depuis lors. Quand viendra-t-il donc, si ce n’est au matin ? Moment bien proche, comme le montre en particulier le début du retour d’Israël en son pays.

Il peut venir à n’importe quelle heure pour le jugement, en vue ici, ou pour l’enlèvement. La nuit, lorsque deux seront sur un lit : l’un sera pris et l’autre laissé ; le matin, quand deux femmes moudront à la même meule : l’une sera prise et l’autre laissée ; ou pendant le jour quand deux hommes seront aux champs et l’un sera pris et l’autre laissé. Dans la parabole des dix vierges, le Seigneur rappelle l’importance vitale d’être prêt. Les prudentes avaient de l’huile dans leurs lampes ; celles qui en manquaient, n’étaient pas seulement imprévoyantes, mais folles. Quelle folie, en effet, de refuser l’évangile et de s’exposer à se trouver un jour devant une porte fermée, où l’on aura beau supplier : Seigneur, Seigneur, ouvre-nous ! Il répondra : en vérité, je vous dis : je ne vous connais pas !

Tant que les dix vierges attendaient l’époux, on ne notait pas de différence entre elles. Toutes étaient sorties, toutes avaient une lampe, toutes dormaient. Au moment de son arrivée, la distinction s’est faite. Trop tard pour aller acheter de l’huile ! Le retour du Seigneur s’opèrera en un instant, en un clin d’oeil ; il ne sera plus temps de se convertir. Pour ceux qui ne sont pas prêts, Il ne viendra pas comme le Sauveur ou l’Époux, mais comme le voleur dans la nuit, ainsi qu’il est répété sept fois dans le Nouveau Testament (Matt. 24:43 ; Luc 12:39 ; 1 Thess. 5:2, 4 ; 2 Pierre 3:10 ; Apoc. 3:3 ; 16:15).

## 6.3 Le jugement

Les paraboles présentent trois sortes de jugement : le jugement discriminatif, qui opère une séparation entre les sauvés et les perdus, jusque là mélangés dans la profession chrétienne ou la profession juive ; le jugement distributif, qui donnera des récompenses à ceux qui ont été fidèles ; enfin le jugement rétributif, qui rendra à chacun selon ses oeuvres

## 6.3.1 Le jugement discriminatif

Dans sept paraboles de Matthieu, ceux qui, jusqu’au retour du Seigneur, étaient mêlés, sans qu’on puisse souvent distinguer clairement qui a la vie et qui ne l’a pas, sont alors définitivement séparés. Dans la parabole de l’ivraie, le froment est assemblé «dans mon grenier», tandis que l’ivraie est brûlée. Dans celle de la seine jetée dans la mer, les bons poissons sont mis dans des vaisseaux — les mauvais sont jetés dehors. Aux noces, à l’entrée du roi, celui qui n’avait pas de robe de noces, est jeté dehors dans les ténèbres, tandis que les autres jouissent avec le roi de la communion et de la joie de la fête.

En Matthieu 24, le fidèle esclave est établi sur tous les biens du maître ; le méchant, qui prétendait être un esclave, est coupé en deux ayant sa part avec les hypocrites.

Les vierges sages accompagnent l’Époux aux noces ; les folles restent à toujours devant une porte fermée. Ceux qui ont fait fructifier leurs talents, entrent dans la joie de leur maître ; l’esclave inutile est jeté dans les ténèbres de dehors.

Enfin les brebis héritent du royaume et de la vie éternelle, alors que les chèvres sont jetées dans le feu éternel.

## 6.3.2 Le jugement distributif

Nous avons déjà considéré plus haut la question des récompenses : le serviteur fidèle entre dans la joie de son maître ; l’esclave qui a répondu à la responsabilité confiée, reçoit l’autorité sur plusieurs villes. Seule l’appréciation du maître fixe la récompense, non la durée ou la qualité apparentes du service.

## 6.3.3 Le jugement rétributif

Il atteint ceux qui sont encore dans leurs péchés et en ont conservé le fardeau. Ceux qui ont cru au Seigneur Jésus, qui sont lavés par son sang, ne viennent pas en jugement (Jean 5:24) : l’Éternel a mis sur Lui l’iniquité de nous tous.

## 7 L’amour du Père et du Fils

En Matthieu 22:7, la ville des conviés qui ont refusé l’invitation du roi et persécuté ses esclaves, est détruite ; en Luc 13:9, le figuier définitivement stérile est coupé ; et en Matthieu 21:41, les vignerons qui ont gardé pour eux le fruit de la vigne et ont fait mourir le fils qui leur était envoyé, périssent à leur tour.

«Voici je viens bientôt, et ma récompense est avec moi, pour rendre à chacun selon que sera son oeuvre» (Apoc. 22:12). Devant le grand trône blanc, quand les hommes seront jugés selon leurs oeuvres, chacun recevra la rétribution que mérite sa conduite (Matt. 11:22-24).$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('30e2d37e-572a-5db0-91de-856e1642460d:6', '30e2d37e-572a-5db0-91de-856e1642460d', 6, $bl$7 L’amour du Père et du Fils$bl$, $bl$## 7.1 L’amour du Père

Nous n’en trouvons que quelques traits dans les paraboles, petites fenêtres sur un océan sans limite.

## 7.1.1 L’amour du Père pour son Fils

En Matthieu 22:2, un roi fit des noces «pour son fils». Nous lisons souvent cette parabole en pensant aux conviés, à leurs excuses ; nous voyons les invités de plus en plus nombreux entrer dans la salle des noces ; nous considérons les esclaves persévérant dans leur tâche ; mais Dieu veut, en première ligne, attirer notre attention sur son Fils. C’est pour Lui qu’il cherche une épouse (Gen. 24) ; c’est à Lui que doit revenir toute gloire.

En Marc 12:6, après le rejet renouvelé des esclaves, le père «ayant encore un unique fils bien aimé, le leur envoya». L’Éternel dit à Abraham en Genèse 22 : «Prends ton fils, ton unique, celui que tu aimes, Isaac ..». Quatre fois dans l’évangile de Jean, il nous sera répété que le Père aime le Fils : avant la fondation du monde, dans sa vie sur la terre, alors qu’il laisse sa vie, et en mettant toutes choses entre ses mains.

## 7.1.2 L’amour du Père pour le pécheur

La parabole du fils prodigue en Luc 15, en est le merveilleux tableau. C’est l’amour qui reçoit, qui accueille, l’amour parfait qui chasse la crainte (1 Jean 4:18). Quoi de plus normal qu’après l’inconduite du fils, le père — avec tout son désir de bien l’accueillir — l’eût laissé venir tremblant frapper à la porte. Mais tel n’est pas le coeur de Dieu : «Comme il était encore loin, son père le vit et fut ému de compassion et courant à lui, se jeta à son cou et le couvrit de baisers !»

Donner des vêtements au prodigue couvert de haillons et lui offrir un bon repas pour marquer son retour aurait pu suffire. Mais le père fait amener dehors la plus belle robe ; il ne se contente pas de dire : mange et rassasie-toi ; il dit : «Mangeons et faisons bonne chère» ; il invite le fils à sa propre table, et toute la maison doit se réjouir parce que celui qui était mort est revenu à la vie.

«Le Père lui-même vous aime».

## 7.2 L’amour du Fils

7.2.1 Le trésor et la perle (Matt. 13:44-46).

Ces deux paraboles ne nous présentent pas, comme on le dit parfois, le pécheur qui trouve le trésor du salut ou découvre en Jésus la perle de grand prix. En effet, le pécheur n’est pas appelé à vendre tout ce qu’il a et à acheter le salut ; la grâce est offerte gratuitement à qui l’accepte. Mais ces deux récits nous présentent le Seigneur Jésus lui-même qui, sachant quel trésor il allait tirer de ce monde, a tout donné pour l’acquérir. «Il s’en va !» Cela ne rappelle-t-il pas peut-être le bouc azazel qui s’en allait chargé des péchés d’Israël (Lév. 16:8 [voir Note] et 21-22) ? Au moment où il démasque Judas, le Seigneur Jésus dira : «Le fils de l’homme s’en va» (Matt. 26:24). «Il vend tout ce qu’il a» : pensons à tout ce que le Seigneur a laissé : il s’est anéanti lui-même ; comme homme, il s’est abaissé ; il a renoncé à tous ses droits de Messie, à toute la considération qui lui était due de la part des hommes, même à la sympathie de ses disciples ; il s’est livré lui-même. Du champ du monde, il tire ce trésor, composé de tous ses rachetés ; autant de joyaux précieux dont chacun d’eux a été acquis, et qui, tous ensemble, forment le trésor (Gal. 2:20 ; Éph. 5:2). Il est aussi ce marchand qui cherche de belles perles et en a trouvé une de très grand prix ; pour elle aussi il vend tout ce qu’il a et l’achète. Perle qui nous parle de son épouse, de l’Église pour laquelle aussi il s’est livré lui-même (Éph. 5:25).

7.2.2 Le Samaritain (Luc 10:30-37).

Pourquoi, dans cette parabole, le Seigneur Jésus a-t-il choisi de se dépeindre sous les traits d’un Samaritain ? N’était-il pas lui-même un homme méprisé (Jean 8:48), celui que la nation abhorre ? (Ésaïe 49:7). «Allant son chemin», en parfaite grâce, il descendait du lieu de la bénédiction (Jérusalem) vers celui de la malédiction et de la mort (Jéricho). Ému de compassion, il s’approche (cf. Luc 15:20 !) ; il bande les plaies ; il met le blessé sur sa propre bête et le mène dans l’hôtellerie ; il a soin de lui, et pourvoit ensuite à tous ses besoins pour le temps de Son absence.

Amour impossible à comprendre, Le Fils de Dieu, le Créateur, Vers nous, pécheurs, voulut descendre Sous les traits du vrai Serviteur.

## 7.2.3 Le bon berger

En Luc 15:4 à 7, nous contemplons l’amour qui cherche jusqu’à ce qu’il ait trouvé ; l’amour qui porte sa brebis sur ses propres épaules. Il est allé après elle quand elle était perdue ; mais en Jean 10, il va devant celles qui le suivent, belle image de l’amour qui conduit. Cinq fois dans ce dernier chapitre, il nous est répété qu’il met sa vie pour les brebis.

7.2.4 Le grain de blé (Jean 12:24).

Le Samaritain allait son chemin ; le Berger cherchait jusqu’à ce qu’il ait trouvé ; mais le grain doit mourir : Tu nous aimas jusqu’à la mort, Sauveur plein de tendresse...

## 7.3 La joie du Sauveur

En Luc 15, six fois il est fait mention de la joie. Joie du berger qui a trouvé sa brebis, joie qu’il veut partager avec ses amis, joie qui se répercute jusqu’au ciel pour un seul pécheur qui se repent. Joie de la femme et de ses amies quand la drachme est trouvée ; joie devant les anges de Dieu. Enfin joie du père et de toute sa maison quand celui qui était mort est revenu à la vie.

En Matthieu 13:44, «de la joie qu’il en a», celui qui a trouvé le trésor, va, vend tout ce qu’il a et achète le champ.

En Hébreux 12:2, la «joie qui était devant lui» lui a fait endurer la croix et mépriser la honte. En Jean 15:11, Jésus, qui a gardé les commandements du Père et est demeuré en lui, veut partager cette joie de l’obéissance avec les disciples ; dans l’attachement au Seigneur, ils auront la joie de porter du fruit : «Ma joie... votre joie..».

Joie du moissonneur en Jean 4:36 : «Celui qui sème et celui qui moissonne, se réjouissent ensemble» , comme au Psaume 126, dont nous avons déjà parlé.

Joie du maître, enfin en Matthieu 25, dans laquelle entrent les serviteurs fidèles.

## 7.4 Elle a beaucoup aimé

À ton amour, ô Dieu, que mon amour réponde, Toi qui m’aimes toujours !

Une dernière parabole retiendra notre attention. En Luc 7:41 à 43, 47, le Seigneur parle des deux débiteurs ; à l’un d’eux, cinq cents deniers ont été remis, à l’autre cinquante. «Dis donc, lequel des deux l’aimera le plus ?» N’est-ce pas celui à qui il a été remis davantage ? Nous ne pouvons mesurer quelle est exactement la dette qui a été remise à tel ou tel de nos frères. Mais nous pouvons apprécier, plus ou moins, celle qui nous a été pardonnée à nous-mêmes. Le fils prodigue, demandant sa part des biens dans la maison du père, était aussi coupable, son coeur aussi détourné, que lorsqu’il paissait les pourceaux ; dans ce dernier cas, il était seulement plus misérable. Nous avons pu être préservé de beaucoup de choses, grâce à la «haie de protection» dont nous avons été entourés dès notre enfance ; mais le coeur naturel est le même et la responsabilité d’autant plus grande que les privilèges l’ont été. Combien il importe d’être conscient de la grandeur du pardon qui nous a été acquis, d’apprécier la grâce immense dont chacun de nous est l’objet. Ce n’est pas l’amour que portait la femme au Seigneur qui l’a sauvée ; Jésus lui dit : «Ta foi t’a sauvée». Mais son amour était la preuve de sa foi. «Elle a beaucoup aimé ; mais celui à qui il est peu pardonné aime peu».

## 8 Conclusion

Nous avons vu dans les paraboles que Dieu attend quelque évidence de la foi, une manifestation de la vie, quelque fruit ; y a-t-il fruit plus élevé, plus réel que l’amour pour le Seigneur ? «Nous, nous aimons, parce que Lui nous a aimés le premier».

Quel encens rare et sans mélange T’offriraient les tiens en retour ?

Le parfum de notre louange N’est-il pas, Jésus, ton amour ?

## 8 Conclusion

Les paraboles ne sont pas seulement des histoires, des récits, des allégories. Nous avons pu découvrir un peu de leur richesse, de la variété de leur enseignement, les exhortations et les encouragements qu’elles nous apportent. Mais par-dessus tout, elles nous révèlent Celui qui les a prononcées. Il a marché ici-bas dans l’humilité et le mépris, tout en manifestant partout l’amour de Dieu, la grâce et la vérité. Il est le même aujourd’hui dans la gloire, le même Homme qui, parcourant les chemins de la Galilée, enseignait les foules et ses disciples. Il est toujours vivant, accessible, plein de grâce.

«Croissez dans la grâce, dit l’apôtre — cette grâce que tant de paraboles nous révèlent — et dans la connaissance de notre Seigneur et Sauveur Jésus Christ» (2 Pierre 3:18). «Le connaître Lui» est la part la plus élevée du chrétien, et comme l’a dit le Seigneur lui-même : «C’est ici la vie éternelle, qu’ils te connaissent seul vrai Dieu et celui que tu as envoyé, Jésus Christ» (Jean 17:3).

L’âme reste confondue Devant cet amour béni, Plus vaste que l’étendue, Profond comme l’infini ; Aussi notre coeur désire Le moment de ton retour, Pour voir, pour sonder, pour dire Les grandeurs de ton amour.$bl$);

insert into public.manual_books (id, title, author, category, description, published, sort) values ('d0623b05-8c48-5650-ade6-9d54a0500e98', $bl$Les paraboles — diaporama de cours$bl$, $bl$Richard Chouinard$bl$, 'course', null, true, 1242)
  on conflict (id) do update set title = excluded.title, author = excluded.author, category = excluded.category, description = excluded.description, published = excluded.published, sort = excluded.sort;
delete from public.manual_chapters where book_id = 'd0623b05-8c48-5650-ade6-9d54a0500e98';
insert into public.manual_chapters (id, book_id, number, title, content) values ('d0623b05-8c48-5650-ade6-9d54a0500e98:1', 'd0623b05-8c48-5650-ade6-9d54a0500e98', 1, $bl$Les paraboles$bl$, $bl$[[img:/courses/paraboles-diaporama/p001.webp|Les paraboles]]

Les paraboles

[[img:/courses/paraboles-diaporama/p002.webp|Les paraboles - Introduction Qu’est-ce qu’une parabole? ➢ histoire fictive ➢ utilise des choses de la vie quotidienne ➢ représente des chose]]

Les paraboles - Introduction

Qu’est-ce qu’une parabole?

➢ histoire fictive

➢ utilise des choses de la vie quotidienne

➢ représente des choses spirituelles, invisibles, célestes

[[img:/courses/paraboles-diaporama/p003.webp|Les paraboles - Introduction Le mot parabole vient du grec παραβολη, qui signifie : • comparaison (d’une chose à côté d’une autre) • métapho]]

Les paraboles - Introduction

Le mot parabole vient du grec παραβολη, qui signifie :

• comparaison (d’une chose à côté d’une autre)

• métaphore, image

Une forme d’enseignement déjà présente dans la culture juive

de l’époque.

➢ utile pour comprendre et mémoriser

[[img:/courses/paraboles-diaporama/p004.webp|Les paraboles - Introduction Dans quels buts Jésus parlait-il en parabole? 1. aider ses disciples à mieux comprendre Marc 4.34 : « Il ne leu]]

Les paraboles - Introduction

Dans quels buts Jésus parlait-il en parabole?

1. aider ses disciples à mieux comprendre

Marc 4.34 : « Il ne leur parlait pas sans parabole; mais en

privé, il expliquait tout à ses disciples. »

2. cacher les vérités aux incrédules

Matthieu 13.10-11 : « Les disciples s'approchèrent et lui

dirent : Pourquoi leur parles-tu en paraboles? Jésus leur

répondit : Parce qu'il vous a été donné de connaître les

mystères du royaume des cieux, et qu'à eux cela n'a pas

été donné. »

[[img:/courses/paraboles-diaporama/p005.webp|Les paraboles - Introduction Matthieu 13.13-15 : « C'est pourquoi je leur parle en paraboles, pour qu'en voyant ils ne voient pas, et qu'en]]

Les paraboles - Introduction

Matthieu 13.13-15 :

« C'est pourquoi je leur parle en paraboles, pour qu'en voyant

ils ne voient pas, et qu'en entendant ils n'entendent ni ne

comprennent. Et pour eux s'accomplit cette prophétie d'Ésaïe :

vous entendrez bien, et vous ne comprendrez point. Vous

regarderez bien, et vous ne verrez point. Car le coeur de ce

peuple est devenu insensible; ils se sont bouché les oreilles, et

ils ont fermé les yeux, de peur de voir de leurs yeux, d'entendre

de leurs oreilles, de comprendre de leurs coeurs, et de se

convertir en sorte que je les guérisse. »

[[img:/courses/paraboles-diaporama/p006.webp|Les paraboles - Introduction 1 Corinthiens 2.12-14 : « Or nous, nous n'avons pas reçu l'esprit du monde, mais l'Esprit qui vient de Dieu, af]]

Les paraboles - Introduction

1 Corinthiens 2.12-14 :

« Or nous, nous n'avons pas reçu l'esprit du monde, mais

l'Esprit qui vient de Dieu, afin de savoir ce que Dieu nous a

donné par grâce. Et nous en parlons, non avec des discours

qu'enseigne la sagesse humaine, mais avec ceux qu'enseigne

l'Esprit, en expliquant les réalités spirituelles à des hommes

spirituels. Mais l'homme naturel ne reçoit pas les choses de

l'Esprit de Dieu, car elles sont une folie pour lui, et il ne peut

les connaître, parce que c'est spirituellement qu'on en juge. »

[[img:/courses/paraboles-diaporama/p007.webp|Les paraboles - Introduction Plusieurs thèmes : • Salut • Marche chrétienne, témoignage, service • Royaume des cieux • Fin des temps]]

Les paraboles - Introduction

Plusieurs thèmes :

• Salut

• Marche chrétienne, témoignage, service

• Royaume des cieux

• Fin des temps

[[img:/courses/paraboles-diaporama/p008.webp|Les paraboles - Introduction Environ 35 paraboles sont rapportées dans les Évangiles de Matthieu, Marc et Luc. Jean rapporte des illustratio]]

Les paraboles - Introduction

Environ 35 paraboles sont rapportées dans les Évangiles de

Matthieu, Marc et Luc.

Jean rapporte des illustrations de Jésus, mais qui ne sont pas

des paraboles :

• la porte, le bon berger

• le pain de vie, l’eau vive

• la vigne

• les douleurs de l’enfantement

[[img:/courses/paraboles-diaporama/p009.webp|Les paraboles - Introduction Matthieu, Marc et Luc rapportent aussi d’autres illustrations de Jésus : • le sel de la terre • la lampe • les]]

Les paraboles - Introduction

Matthieu, Marc et Luc rapportent aussi d’autres illustrations

de Jésus :

• le sel de la terre

• la lampe

• les deux portes, les deux chemins

• la paille et la poutre dans l’oeil

• la lumière et les ténèbres

• etc.

[[img:/courses/paraboles-diaporama/p010.webp|Les paraboles - Introduction Luc rapporte aussi l’histoire du riche et de Lazare (16.19-31), qui n’est pas non plus une parabole. ➢ pas une]]

Les paraboles - Introduction

Luc rapporte aussi l’histoire du riche et de Lazare (16.19-31),

qui n’est pas non plus une parabole.

➢ pas une histoire fictive, mais plutôt réelle

➢ n’utilise pas des choses de la vie quotidienne

➢ ne représente pas une réalité spirituelle, mais la décrit

➢ même si elle comporte aussi des éléments au sens figuré

[[img:/courses/paraboles-diaporama/p011.webp|Les deux débiteurs Luc 7.36-50]]

Les deux débiteurs

Luc 7.36-50

[[img:/courses/paraboles-diaporama/p012.webp|Les deux débiteurs (Luc 7.36-50) Qui est représenté par le créancier? ➢ Dieu Qui sont représentés par les deux débiteurs? ➢ deux pécheurs ➢]]

Les deux débiteurs

(Luc 7.36-50)

Qui est représenté par le créancier?

➢ Dieu

Qui sont représentés par les deux débiteurs?

➢ deux pécheurs

➢ l’un considéré comme un grand pécheur

➢ l’autre considéré comme un petit pécheur

[[img:/courses/paraboles-diaporama/p013.webp|Les deux débiteurs (Luc 7.36-50) 1 denier (drachme) = une journée de salaire moyen une dette de 500 deniers = environ 2 ans de salaire ➢ trè]]

Les deux débiteurs

(Luc 7.36-50)

1 denier (drachme) = une journée de salaire moyen

une dette de 500 deniers = environ 2 ans de salaire

➢ très long à rembourser, peut-être toute une vie

[[img:/courses/paraboles-diaporama/p014.webp|Les deux débiteurs (Luc 7.36-50) Une prostituée = considérée la plus impure de la société ➢ la plus grande dette possible Un pharisien = con]]

Les deux débiteurs

(Luc 7.36-50)

Une prostituée = considérée la plus impure de la société

➢ la plus grande dette possible

Un pharisien = considéré le plus pur de la société

➢ la plus petite dette possible

[[img:/courses/paraboles-diaporama/p015.webp|Les deux débiteurs (Luc 7.36-50) Quelle était la situation des deux débiteurs avant que le créancier n’intervienne? ➢ incapables de payer le]]

Les deux débiteurs

(Luc 7.36-50)

Quelle était la situation des deux débiteurs avant que le

créancier n’intervienne?

➢ incapables de payer leurs dettes

[[img:/courses/paraboles-diaporama/p016.webp|Les deux débiteurs (Luc 7.36-50) Quel est l’enseignement principal? ➢ plus on prend conscience de sa culpabilité, plus on est reconnaissant]]

Les deux débiteurs

(Luc 7.36-50)

Quel est l’enseignement principal?

➢ plus on prend conscience de sa culpabilité,

plus on est reconnaissant envers Dieu pour son pardon,

et plus on aime Dieu

En pensant à votre vie, aviez-vous peu ou beaucoup de péchés

à vous faire pardonner?

[[img:/courses/paraboles-diaporama/p017.webp|Les deux débiteurs (Luc 7.36-50) Matthieu 22.37 : « Tu aimeras le Seigneur, ton Dieu, de tout ton coeur, de toute ton âme, et de toute ta pe]]

Les deux débiteurs

(Luc 7.36-50)

Matthieu 22.37 : « Tu aimeras le Seigneur, ton Dieu, de tout

ton coeur, de toute ton âme, et de toute ta pensée. »

Quoi faire pour aimer Dieu davantage?

➢ méditer sur sa grâce

Dieu nous appelle « à la louange de la gloire de sa grâce qu'il

nous a accordée en son bien-aimé. » (Éphésiens 1.6)

[[img:/courses/paraboles-diaporama/p018.webp|Les deux débiteurs (Luc 7.36-50) Comment cette femme a-t-elle montré qu’elle aimait Jésus? • humiliation • affection • sacrifice de grand pr]]

Les deux débiteurs

(Luc 7.36-50)

Comment cette femme a-t-elle montré qu’elle aimait Jésus?

• humiliation

• affection

• sacrifice de grand prix (parfum)

De quelles manières le chrétien qui aime Jésus va-t-il

normalement le démontrer?

[[img:/courses/paraboles-diaporama/p019.webp|Les deux débiteurs (Luc 7.36-50) Dans le contexte de cette parabole, nous trouvons un 2e enseignement : ➢ les conditions pour être pardonné]]

Les deux débiteurs

(Luc 7.36-50)

Dans le contexte de cette parabole, nous trouvons un 2e

enseignement :

➢ les conditions pour être pardonné

Quelles sont ces conditions?

• se reconnaître pécheur

• avoir la foi en Jésus qui est un véritable prophète, et qui

peut pardonner (est donc Dieu)

[[img:/courses/paraboles-diaporama/p020.webp|]]$bl$);

insert into public.manual_books (id, title, author, category, description, published, sort) values ('0b50e104-56b8-58f5-9d2c-c00c6e1d1909', $bl$Rhétorique biblique, rhétorique de l’énigme$bl$, $bl$Roland Meynet$bl$, 'course', null, true, 1260)
  on conflict (id) do update set title = excluded.title, author = excluded.author, category = excluded.category, description = excluded.description, published = excluded.published, sort = excluded.sort;
delete from public.manual_chapters where book_id = '0b50e104-56b8-58f5-9d2c-c00c6e1d1909';
insert into public.manual_chapters (id, book_id, number, title, content) values ('0b50e104-56b8-58f5-9d2c-c00c6e1d1909:1', '0b50e104-56b8-58f5-9d2c-c00c6e1d1909', 1, $bl$Introduction$bl$, $bl$ROLAND MEYNET

## Rhétorique biblique, rhétorique de l’énigme

Abstract: The aim of classical rhetoric is to convince and persuade. Being essentially enigmatic, biblical rhetoric invites the reader to reflect by himself to find the solution, respecting his freedom, his dignity and responsibility.

Keywords: Biblical and Semitic rhetoric, enigma, wisdom

C’est la gloire de Dieu de celer une chose, c’est la gloire des rois de la scruter Pr25,2

ans l’introduction au Traité de rhétorique biblique, j'ai exposé D ce que j'ai appelé “Les caractéristiques essentielles de la rhétorique biblique.”' Flles sont au nombre de deux: la binarité et la parataxe. La binarité est le fait que dans la Bible le plus souvent les choses sont dites deux fois ou qu'elles sont présentées deux par deux, et cela à tous les niveaux d’organisation des textes. En voici un exemple très simple:

Qui recueille à l’été (est) un fils prudent Qui dort à lamoisson (est) un fils éhonté Pr 10,5

Je tiens à remercier très vivement le Sung-Gi JON, fondateur de la Société Coréenne d’études rhétoriques, qui, avec une amitié persévérante, m’a incité à approfondir la dimension énigmatique de la rhétorique biblique.

"R. Meynet, Traité de rhétorique biblique (Paris, Lethielleux, 2007; Pendé, Gabalda, 2011)15-26 (désormais Traité).

Rhetorica, Vol. XXXIIL, Issue 2, pp. 147—180, ISSN 0734-8584, electronic ISSN 1533- 8541. ©2015 by The International Society for the History of Rhetoric. Al rights reserved. Please direct all requests for permission to photocopy or reproduce article content through the University of California Press’s Rights and Permissions website, at http//www.ucpressjournals.com/reprintInfo.asp. DOI 10.1525/RH.2015.33.2.147. Il s’agit là d'un segment formé de deux membres dont le parallélisme montre qu'ils forment une paire, qu'ils vont ensemble et qu'’ils doivent donc être lus ensemble.

Quant à la parataxe, c’est le fait que deux unités littéraires sont juxtaposées, posées l’une à côté de l'autre, sans que le rapport logique qui les relie soit explicité, de sorte que c’est au lecteur de découvrir ce rapport, autrement dit de comprendre et “La manière biblique d'écrire n'enchaine pas, elle associe.”” Voici un autre exemple, fort simple lui aussi:

Letravail du juste pour la vie Le gain des méchants pour la destruction Pr10,16

Bien que le rapport entre les deux membres ne soit pas exprimé par un élément linguistique, un mot ou une expression qui préciserait la nature du rapport, on comprend qu'ils sont Certes, il faudra pousser davantage la réflexion et, par exemple, se demander quel est le rapport exact entre “travail” et “gain”:

Î se pourrait en effet que ce dernier terme ne désigne pas le fruit du “travail” de la part des “méchants,” car ceux-ci se procurent souvent des gains par d’autres moyens moins recommandables tels que le vol ou la fraude. Quoi qu’il en soit de l’analyse et de l’interprétation de ce proverbe, il est un bon exemple de binarité et de parataxe.

Or je n’avais pas réalisé jusqu’ici que ces deux caractéristiques représentaient un bel exemple de binarité. Et aussi de parataxe! En effet, il restait à découvrir et à expliciter le rapport qui les unit. En juillet 2009, dans la conférence plénière que j'avais donnée au XVII* congrès de la Société internationale pour l'histoire de la rhétorique, j'ai qualifié pour la première fois la rhétorique biblique comme “rhétorique de l’énigme”:

la rhétorique biblique n’est pas une rhétorique de la persuasion et de la démonstration, c’est une rhétorique de l’énigme. Ce que j’ai voulu synthétiser par la formule suivante: “le grec démontre, le juif montre.”

?P. Beauchamp, L'Un et l’Autre Testament. I. Essai de lecture (Paris, Seuil, 1976)

*L’antique traduction grecque des Septante marque l’opposition par la particule adversative de: erga dikaion poiei / karpoi de asebon hamartias (“Les travaux des justes produisent la vie / mais les revenus des méchants [produisent] des péchés”) Il montre, il indique le chemin que le lecteur peut emprunter s’il veut comprendre, s’il veut déchiffrer 1’énigme.4

Je disais alors que c’était là “une des caractéristiques fondamentales de la rhétorique biblique et sémitique, [...] qui la distingue nettement de la rhétorique classique Il serait sans doute plus exact de dire que c’est la caractéristique essentielle de cette rhétorique, celle qui rend compte à la fois de la binarité et de la parataxe. On pourrait même dire, en réalité, que c’est sa nature, sa définition. En effet, binarité et parataxe sont liées logiquement. Si d’une part les choses sont dites deux fois, si elles vont deux par deux, et si, d'autre part, ces deux choses sont simplement juxtaposées sans que leur rapport soit explicité, cela veut dire que ce rapport est énigmatique, que le lecteur est ainsi invité tacitement à saisir la relation qui unit les deux choses qui lui sont présentées ensemble et pourtant séparément. Il doit d'abord voir qu'il y a deux choses, puis comprendre qu'elles sont en rapport. C’est pourquoi reviennent souvent dans les évangiles des énoncés tels que “Qui a des oreilles pour entendre, qu’il entende!” (Mc 4,9); “Si quelqu'’un a des oreilles pour entendre, qu’il entende!” (Mc 4,23; 7,16); ou, sous une autre forme, plus appellative encore: ‘“Vous ne saisissez pas encore et ne comprenez pas? Vous avez le cœur endurci! ‘Ayant des yeux, vous ne regardez pas! et ayant des oreilles, vous n’entendez pas!”” (Mc 8,17-18).

C’est qu'il faut avoir fine, car la Parole de Dieu est discrète, elle n’est pas tonitruante, elle ne s’impose pas. Quand le prophète Élie se rend à la montagne de l'Horeb, le Seigneur se manifeste à lui de la manière suivante (1R 19,11-13):

! T lui fut dit: et tiens-toi dans la montagne devant le Seigneur.” Et voici que le Seigneur passa.

— Il y eut un grand ouragan, si fort qu’il fendait les montagnes et brisait les rochers, en avant du Seigneur, mais le Seigneur n’était pas dans l'ouragan; — et après l’ouragan un tremblement de terre, mais le Seigneur n’était pas dans le tremblement de terre;

- Pet après le tremblement de terre un feu, mais le Seigneur n’était pas dans le feu; — etaprès le feu, la voix d’un silence ténu.

13 Dès qu'’Élie l'entendit, il se voila le visage avec son manteau.

‘R. Meynet, “La rhétorique biblique et sémitique. État de la question,” Rhetorica 28 (2010): 311.

SIbid.

On traduit souvent: “le bruit brise légère” (Bible de Jérusalem), “le son d’une brise légère” (Osty). La Traduction Œcuménique de la Bible dit: “le bruissement d'un souffle ténu,” mais elle ajoute en note: “Litt. le bruit d'un silence ténu.” Comme si les traducteurs n’osaient pas s’attacher à la lettre qui parle de “la voix* d’un silence,” ce qui surprend car cela peut paraitre comme un manque de logique, et même une contradiction dans les termes.

Dans ces quelques pages, il ne s’agira pas tant de “démontrer” que la rhétorique biblique est une rhétorique de l’énigme que de le ‘“montrer,” à grand renfort d’exemples; ainsi on ne fera que suivre la manière biblique. Cela ne signifie pas toutefois que l'exposé ne sera qu’une simple accumulation d'exemples. Il sera fondé sur les figures de composition de la rhétorique biblique, figures qui obéissent toutes à la grande loi de symétrie. Celles-ci sont au nombre de trois:

— les compositions parallèles, où les éléments se succèdent deux à deux dans le même ordre: À B C D / A'B'CD”, —les compositions spéculaires, où les éléments se correspondent deux à deux en ordre inverse: À B C D / D'C’B’A”; —et les compositions concentriques, où les éléments symétriques s'organisent autour d’un élément central unique: À B C D /x/ D'C’B’A’, ou bien, par exemple, entre tant d'autres arrangements possibles: À B C D /x/ A'B'CD'.

Il serait possible, surtout pour notre propos, de ramener ces trois figures à deux seulement: celles qui s’organisent autour d'un centre et celles qui sont dépourvues d'un élément central.

A. LES COMPOSITIONS CONCENTRIQUES

On commencera par les compositions concentriques, tout simplement parce qu'’elles sont les plus fréquentes,’ en tout cas aux niveaux supérieurs des textes, en particulier celui des “séquences,” ces unités littéraires qui regroupent la plupart du temps plusieurs “passages” (ou “péricopes,” en jargon exégétique): récit de guérison, parabole, prophétie, etc.”

éLe mot hébreu gôl peut signifier “bruit” mais aussi “voix.”

” Voir les statistiques qui ont été établies sur le livre d’Amos et sur de Luc: Traité, cité à la note 1, p. 147, 266-8.

la terminologie spédfique de l’analyse rhétorique biblique et sémitique, voir www.retoricabiblicaesemitica.org, L’analyse rhétorique biblique > Terminologie.

Les découvreurs de la rhétorique biblique ont reconnu la fonction de l’élément central des compositions concentriques.’ En 1820, John Jebb appelle le centre de Mt 20,25-28, soit les versets 26b-27: “la clé de tout le paragraphe ou . Dans son second livre, publié en 1825, Boys écrit que le centre d’une composition concentrique joue le rôle de “clé de voute”" . En 1854, John Forbes appelle le centre “le lien articulateur” (connecting link), c'est-à-dire qui articule les autres parties du texte ;" il précise dans une publication ultérieure: “l’idée centrale, telle un cœur, peut être le centre qui anime l’ensemble, envoyant son énergie et sa chaleur vitale jusqu'aux . Comme Boys, il note que les extrémités d’une unité sont souvent en relation directe avec le centre. En 1942, soit plus d’un siècle après Jebb et Boys, Nils W. Lund développera leur intuition, en fournissant un grand nombre d’exemples. Selon cet auteur, “le centre marque toujours le tournant [du texte]”; telle est la première de ses sept “lois des structures chiastiques”“ .

L'image de la clé—je l’appelle “clé de lecture”—est particulièrement parlante. La clé en effet permet d’ouvrir. Mais elle permet aussi de fermer, de “fermer à clé,” comme on dit. Or les textes bibliques sont souvent fermés à clé et, qui plus est, la clé est cachée. Le lecteur qui a trouvé où se cachait la clé, doit ensuite savoir l’utiliser, la manœuvrer, s’il veut pouvoir ouvrir le texte. Le trésor que recèle, comme un coffre, le texte, ne se livre, ne livre ses secrets et ses richesses qu’au lecteur qui possède la patience et la persévérance nécessaires.

Pour celui qui scrute les textes bibliques, trouver la clé signifie étudier leur composition, avec toute la connaissance de la rhétorique biblique, de la manière particulière qu'a la

*?Voir Traité, cité à la note 1, p. 147, 417.

LT, Jebb, Sacred Literature comprising a review of the principles of composition laid down by the late Robert Lowth, Lord Bishop of London in his Praelectiones and Isaiah: and an application of the principles so reviewed, to the illustration of the New Testament in a series of critical observations on the style and structure of that sacred volume (London, T. Cadell &

W. Davies, 1820) 227.

Boys, À Key to the Book of the Psalms (London, L.B. Seely & sons,, L.B Seeley & Sons, 1825) 123.

PT, Forbes, The Symmetrical Structure of Scripture (Edinburgh, T. & T. Clark, 1854) 19.76.166.173.

BT, Forbes, Analytical Commentary on the Epistle to the Romans tracing the train of thought by the aid of Parallelism (Edinburgh, T. & T. Clark, 1868) 82.

4#N.W. Lund, Chiasmus in the New Testament. À Study in Formgeschichte (Chapel Hill: The University of North Carolina Press, 1942), repr. Chiasmus in the New Testament. A Study in the Form and Function of Chiastic Structures, Peabody MA, Hendrickson, 1992) Bible d’organiser le matériel de ses textes, mots et phrases, et aussi toute la technique que cela suppose. Quand il découvre une composition concentrique, il sait, par expérience, que, ayant découvert quel est l’élément central de la composition, il tient la clé de lecture.

On a quelquefois comparé les constructions concentriques aux poupées russes. Il est vrai qu’on a là une structure concentrique, les poupées s’emboitant les unes dans les autres, la plus grande en contenant une un peu plus petite, cette dernière une autre encore plus petite, etc. Toutefois l'image ne vaut guère pour représenter les compositions concentriques des textes bibliques. En effet, si la plus petite poupée occupe effectivement la place centrale, elle n’a aucune fonction proprement structurale. C’est simplement la plus petite. Très souvent, surtout si ce sont les enfants qui jouent avec les poupées, la plus petite roule sous un meuble et souvent elle finit dans l’aspirateur de la maitresse de maison.…. C’est alors la suivante qui se trouve au centre.

Pourquoi aller chercher une image en Russie? La Bible en contient une, non seulement très belle mais surtout qui exprime de manière beaucoup plus juste la fonction du centre des constructions concentriques. C’est le fameux chandelier à sept branches, en hébreu la menora. Ce chandelier d’or se trouvait dans le temple de Jérusalem jusqu’en 70 après Jésus-Christ; puis Titus, ayant pris la ville, le ramena à Rome comme la plus belle pièce de son butin de guerre. Si sa branche centrale, comme le fut d'un arbre, est la plus grosse et la plus ornée, c'est que sa fonction est tout à fait essentielle: c’est elle qui tient les six autres branches ensemble, qui en assure la cohésion. Supposons qu’une des autres branches vienne à être cassée: c'est bien dommage, certes, mais le chandelier reste un chandelier; il reste sur pied. Si au contraire c’était la branche centrale qui était supprimée, il n’y aurait plus de chandelier, mais seulement six pièces détachées, sans lien entre elles.

Mais, trêve d'images et de comparaisons! Donnons des exemples de compositions concentriques pour montrer comment le centre contient la clé de l’énigme.

Les idoles (Ps 115, 4-8)

Commençons par un exemple simple. Il s’agit de la deuxième partie du Psaume 115 (versets 4-8):"

+* Leurs idoles (sont) argent etor — FAITES parles marns — de l'homme:

=5 elles ont une BOUCHE etellesne FPARLENT pas e ellesont deux YEUX etellesne pas «° elles ont deux OREILLES et elles n'ENTENDENT pas elles ont un NEZ etellesne SENTENT pas ” leurs deux MAINS etellesne FALPENT pas e leur deux PIEDS etellesne MARCHENT pas = elles ne MURMURENT pas dansleur

commeelles CEUX-QUI-LES-FONT + tous ceux qui se fient en elles.

Les morceaux extrêmes, qui ne comportent chacun qu'’un seul segment bimembre, se correspondent: ils énoncent une équivalence entre les idoles (des peuples païens) et ceux qui les “font,” qui les fabriquent et qui mettent leur confiance en elles. Si le texte ne comprenait que ces deux morceaux, on ne saurait pas en quoi les idolâtres sont “comme” leurs idoles; on devrait sans doute comprendre qu'’ils sont “argent et or”’ comme elles, ce qui serait bien étrange. C’est le morceau central (5-7) qui décrit en grand détail les idoles, ce qui fait que le lecteur pourra interpréter les extrémités du texte. On comprend alors que les idoles, bien qu'elles soient pourvues de tous les organes de l’être humain, ne peuvent les utiliser car aucun d’entre eux ne fonctionne: ni la “bouche” et la “gorge” d’où ne sort aucune parole, ni les yeux et les oreilles, organes des sens, ni les mains et les pieds, ni enfin, au centre du morceau central le “nez.” On pourrait interpréter que le nez est au milieu car il est unique, alors que yeux et oreilles, mains et pieds sont deux. Mais on n’a qu’une seule “bouche” et “gorge” qui sont pour ainsi dire dédoublées pour faire inclusion aux extrémités

BVoir une première analyse de ce psaume dans N.W. Lund, Chiasmus in the New Testament, cité à la note précédente, 104-7 (traduction française dans Traité, cité à la note 1, p. 147, 102-4).$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('0b50e104-56b8-58f5-9d2c-c00c6e1d1909:2', '0b50e104-56b8-58f5-9d2c-c00c6e1d1909', 2, $bl$Pages 8 à 14$bl$, $bl$du morceau central. Pourquoi donc avoir mis le nez au centre? Le nez est présenté comme l’organe de l’odorat, celui qui permet de sentir les odeurs. Il faut évidemment se rappeler que, dans la Bible, comme du reste chez les peuples d'alentour, parmi les sacrifices offerts à la divinité étaient présentées des offrandes de parfum, de plantes odoriférantes, d'encens que l’on brûlait et dont la fumée montant au ciel était appréciée par Dieu. Il y avait aussi les holocaustes, ces victimes animales que l’on brûlait en totalité pour que leur parfum soit agréé par Dieu. Les idoles qui ont un nez mais ne sentent pas sont ainsi incapables de percevoir la prière de leurs fidèles.

Il est cependant une autre interprétation possible, qui n’exclut pas la première, mais permet de la compléter et, sans doute, d’aller plus loin, plus en profondeur. En effet, le lecteur qui connait les récits bibliques ne saurait manquer d’être renvoyé au second récit de la création, au chapitre deuxième de la Genèse. Pour créer l'homme, Dieu prend de la glaise et, comme un potier, il le façonne à la manière d’un vase. Cette image exprime bien que l'homme appartient à la création, à la terre. Du reste, cet être est appelé “Adam,” parce qu'il est tiré de la “la terre”; on pourrait rendre le jeu de mot de l'hébreu en disant que l'humain est tiré de l'humus. Mais Dieu ne s'arrête pas là. Sinon, Adam n’étant que terre, ne serait qu’un vase, une potiche. Après l’avoir façonné, Dieu lui souffle dans les narines, dans le nez—"et l'Adam devint un être vivant”—; et ce n’est pas un simple souffle, comme celui des animaux, c‘est le souffle même de Dieu, c’est un souffle divin. C’est la partie divine, céleste de son être qui lui est donnée et qui va animer la partie terrestre, matérielle. On comprend alors pourquoi le texte du psaume est centré sur le “nez.” Qui fabrique une idole, fut-elle d'argent ou même d'’or, lui devient semblable: il perd le souffle divin qui lui a été donné par le vrai Dieu, le Dieu de vie, le Dieu qui donne la vie.

On voit par ce premier exemple que, pour déchiffrer l'énigme, il faut prendre le temps de réfléchir, et pour cela de faire appel à la connaissance de du texte biblique, des traditions du peuple d'Israël. Mais cela n’est possible que si l’on prête une attention soutenue à l'élément qui a d'abord été reconnu comme le centre de la composition. Une lecture qui ne pas identifié comme tel risquerait fort de passer outre, sans s’y arrêter.'°

un commentaire qui est pourtant parmi les meilleurs: G. Ravasi, I libro dei salmi. Commento e attualizzazione (Bologna, Edizioni Dehoniane Bologna, 1985) IIL, 374-375, Rhétorique biblique, rhétorique de l’énigme

Un psaume entier (Ps 113)

Examinons maintenant un psaume entier, le Psaume 113:

! Lourz YAH!

+ Lourz, serviteurs de YHWH, + Lourz lenomde YHWH.

le nom de YHWH béni :de maintenant jusqu’à toujours; :*du Levant du soleil jusqu’à son Couchant — LOUÉ le nom de YHWH.

+ “ExALTÉ au-dessus de toutes LES NATIONS, YHWH, + au-dessus des cieux sa gloire.

SQui estcomme YHWH notre Dieu? I

+ IL s’ÉLÈVE pour s’asseoir, + “il s’abaisse pour voir + dans LES CIEUX et SUF LA TERRE.

relève de la poussière le faible, — du fumier 1L EXALTE le pauvre, : 8pour l'asseoir avec des princes, : avec les princes de son peuple; —°il assied la stérile de maison, : mère de fils heureuse.

YAH!

La réécriture du texte donne à voir sa composition. Sans entrer dans trop de détails techniques,” on voit que le psaume est encadré par le même “Alléluia” traduit littéralement par “Louez Yah,” “Yah” étant le nom abrégé de “Yhwh,” le tétragramme sacré. Ce sont ensuite deux parties développées (1b-4 et 5b-9b) qui encadrent la

PPour une analyse précise du texte, voir R. Meynet, Appelés à la liberté (Paris, Lethielleux, 2008) 141-8; voir aussi Id., “La rhétorique biblique et sémitique. État de la question,” Rhetorica 28 (2010): 290-312; spécialement p. 302-12 (en dialogue critique avec plusieurs commentateurs contemporains du psaume).

seule question du psaume: “Qui est comme Yhwh notre Dieu?.” Nous avons là un bel exemple de “question au centre.” En effet, il arrive souvent que dans les textes bibliques construits de manière concentrique le centre soit occupé par une question. C’est une des lois les plus vérifiables de la rhétorique biblique.® Au cœur du texte une question est donc posée. Ce n’est pas ce qu’on appelle en rhétorique classique gréco-latine une “question rhétorique,” cet artifice littéraire destiné à susciter ou relancer l’attention des auditeurs. La question rhétorique est une question que l'orateur pose sans attendre le moins du monde que son auditoire réagisse, pressé qu’il est de donner luimême la réponse. Ici celui qui parle, qui invite les fidèles de Yhwh à le louer, ne répond pas à la question qu'’il pose en plein cœur du psaume. C’est une vraie question qui est adressée à l’auditeur/lecteur, et c'est donc le lecteur qui est invité implicitement à y répondre. Dans le cas présent, la réponse semble obvie: pour le fidèle du Dieu d’Israël, il est bien évident que personne n’est comme le Seigneur son Dieu, aucun autre dieu ne lui est semblable, aucun n'égale sa grandeur. Cette réponse qui vient spontanément à l'esprit semble induite par la question même; comme si la question était une manière un peu particulière de poser en réalité une affirmation, de dire que “personne n’est comme le Seigneur notre Or, en rhétorique biblique il faut se méfier des réponses qui vont de soi:

Le sens qui ne surprend pas n’est pas le bon. À chaque fois qu’il est écrit: “N’avez-vous donc pas entendu?,” ou donc pas lu?,” c’est pour souligner le genre d’évidence qui échappe. En effet, toutes les évidences qui comptent dans la vie sont celles qu’on n’avait pas saisies.”

Quand on sait, par expérience, que le centre est toujours énigmatique, on se dira que, selon l’expression consacrée, “un train peut en cacher

"Dans le Traité de rhétorique biblique, cité à la note 1, p. 147, la première partie du chapitre sur “Le centre des compositions concentriques” est consacré à l’étude de ce phénomère (p. 417-35).

PCette opinion est commune. Voir, par exemple, G. T. M. Prinsloo, “Yahweh and the Poor in Psalm 113: Literary Motif and/or Theological Reality?,” Old Testament Essays 9 (1996): 465-85 (p. 476 il écrit: “En 5a la question rhétorique [‘qui est comme le Seigneur notre Dieu’] implique qu’il n’est personne comme le Seigneur”), D.N. Freedman, “Ps 113 and the Song of Hanna,” Eretz Israel 14 (1978): 59-69; repris dans Poetry, Pottery, and Prophecy (Winona Lake, Indiana, Fisenbrauns, 1980) (p. 55 il écrit: “Comme dans le passage parallèle, Ex 15,11, la réponse requise est: ‘Personne””).

#P, Beauchamp, L'Un et l’Autre Testament, cité à note 2, p. 148, L, 279. un autre”; disons qu’une réponse simple et évidente peut en cacher une autre plus surprenante et beaucoup plus intéressante. Encore faut-il réfléchir. Si l’on examine attentivement les deux versants du texte, on voit que la première grande partie (1b-4) est un invitatoire à louer Yhwh parce qu'il est “exalté” non seulement “au-dessus de toutes les nations,” mais même “au-dessus des cieux” (4). Or dans le second versant du psaume, un mot, un verbe reprend le participe “exalté” du verset 4: ce Dieu exalté au-dessus de tout “exalte le pauvre” (7b). Qui donc est “comme le Seigneur notre Dieu”? Le pauvre, celui que Dieu a exalté! Voilà qui étonnera, sans doute. Mais cela est tout à fait en consonance avec le projet que le Seigneur exprime dès le premier chapitre du premier livre de la Bible, quand il dit: “Faisons l'homme à notre image” (Gn 1,26). La première réponse, celle qui était venue naturellement à l’esprit, n’est certes pas fausse, mais elle peut et doit même être complétée: personne n’est comme le Seigneur notre Dieu, le Dieu d'Israël, parce qu'aucun autre dieu n’exalte le pauvre comme lui-même est exalté.

Les deux caractéristiques de la rhétorique biblique évoquées en commençant—la binarité et la parataxe—se vérifient clairement dans le psaume 113. En effet, les parties qui encadrent la question centrale sont deux et elles sont pour ainsi dire juxtaposées, sans que le lien logique qui les unit soit explicité, en tout cas pas à la manière occidentale gréco-latine. La question centrale jouera sa fonction de clé de lecture dans la mesure où elle incitera à chercher la réponse dans le rapport qui existe entre les deux parties qui l’encadrent.

Une fois que la réponse est trouvée, elle est si claire qu’elle parait évidente. Comme dans le cas de toute énigme: on cherche longtemps sans succès, puis, quand on entend la solution, on s’étonne de ne l’avoir pas découverte plus tôt, immédiatement même, tant elle semble simple.

Toute une séquence (Lc 5, 17—6, 11)

Passons au niveau supérieur à celui du “passage.” La quatrième séquence de la deuxième section de l'Évangile de Luc comprend cinq passages organisés de manière concentrique. En voici un schéma:

JÉSUS GUÉRIT UN HOMME AUX PIEDS PARAIYSÉS 5, 17-26

CONTROVERSE: Jésus, MÉDECIN ET ÉPouUx 5, 27-35

LA PARABOLE DU VIEUX ET DU NEUF 5, 36—39I

CONTROVERSE: JÉsus, ET SEIGNEUR DU SABBAT 6,1—5

JÉSUS GUÉRIT UN HOMME AU BRAS DROIT PARALYSÉ 6,6-11

Cette séquence fut la première que je découvris dans l'évangile de Luc; c’était en 1971-72. Tout heureux, je la montrais à mon maitre, Paul Beauchamp, lui disant: “La parabole est certainement interpolée.” Ce qui voulait dire qu’elle n’est pas à sa place, qu’elle y a été ajoutée après coup, qu'elle est “secondaire.” “Mais lui s’écrie: Malheureux! Vous ne voyez pas qu'elle est en plein centre?” — “Bien sûr que je le vois! Mais elle n’a aucun rapport avec le reste du texte?” Alors, en bon pédagogue, en vrai bibliste, il me répond: “Alors, retournez dans votre chambre et réfléchissez.” Il adoptait ainsi la manière de la rhétorique biblique, faisant confiance au lecteur, croyant qu’il possède en lui-même les ressources nécessaires pour résoudre l’énigme, en ce cas pour découvrir le rapport entre le passage central et les quatre autres. Il m’aura fallu trente ans pour déchiffrer l’énigme, et j'ai bien regretté de n’avoir pas pu la lui faire voir, car il venait de passer à un monde meilleur.”

Meynet, “A vino nuovo, otri nuovi! (Lc 5,17-6,11)," Studia rhetorica 13 (17.04.2002; 03.12.2007): www.retoricabiblicaesemitica.org; id., “Le vin de la nouvelle alliance. La parabole du vieux et du neuf (Lc 5,36-39) dans son contexte,” Gregorianum 86 (2005): 5-27.

étorique biblique, rhétorique de l’énigme 159

Les passages extrêmes sont deux récits de guérison qui donnent lieu à une controverse entre Jésus et les pharisiens:

5, 1 arriva, un de ces jours-là, qu’il enseignait et étaient assis des pharisiens et des enseignants de la Loi qui étaient venus de tous les villages de la Galilée de la Judée et de Jérusalem, et il y avait une puissance du Seigneur pour qu’il GUÉRISSE. voici que des hommes apportant sur une civière un homme paralysé cherchaient à le faire entrer et à le déposer devant lui. 1 Ne trouvant pas par où le faire entrer à cause de la foule, montant sur la terrasse, à travers les tuiles ils le firent descendre avec la civière au milieu devant Jésus. 20 Voyant leur foi, il dit: "Homme, tes péchés te sont remis.” ! Les scribes et les pharisiens se -mirent à raisonner en disant: “Qui est-il celui-là qui dit des blasphèmes? Qui peut remettre les péchés sinon Dieu seul?” * CONNAISSANT LEURS RAISONNE- MENTS, répondant, Jésus dit: “Pourquoi raisonnez-vous dans vos cœurs? * Quoi de plus facile, dire ‘Tes péchés te sont remis”, ou dire et marche’?

À Pour que vous sachiez que le Fils de l’'homme a pouvoir sur la terre de remettre les péchés,” il dit au paralysé: “Je te le dis, dresse-toi, prends ta civière et va dans ta maison.” Aussitôt, SE LEVANT devant eux, prenant ce sur quoi il était couché, il partit dans sa maison, glorifiant Dieu. stupeur les saisit tous et ils glorifiaient Dieu et ils furent remplis de crainte, disant: “Nous avons vu des choses étranges aujourd’hui.”

[I

6,° Il lui arriva un autre sabbat d’entrer dans la synagogue et d’enseigner; et il y avait lh un homme dont la main droite était sèche. ” Les scribes et les pharisiens l’épiaient pour voir si le sabbat il GUÉRIRAIT, afin de trouver de quoi l’accuser. lui avait CONNU LEURS RAISONNEMENTS et il dit à l'homme qui avait la main sèche: “LèvE-TOI et tiens-toi debout au milieu!” S’ÉTANT DRESSÉ, il se tint debout.

* Jésus leur dit: “Je vous demande si on peut le sabbat faire du bien plutôt que faire du mal, sauver une vie plutôt que la perdre?”

L Les regardant tous à la ronde, il lui dit: “Étends la main!” Il le fit et sa main fut remise en état. !! Quant à eux, ils furent remplis de folie-furieuse et PARLAIENT entre eux de ce qu’ils FFRAIENT à Jésus. q

Chaque passage est focalisé sur une question. Dans le dernier, c'est l'unique question du texte, celle que Jésus pose aux “scribes et pharisiens” (6,9); dans le premier, le centre comprend d’abord la double question des mêmes personnages (5,21) et la double question que Jésus leur pose en réponse à leurs questions (22-23). Ce sont là deux beaux exemples de la loi de la question au centre.”

La réécriture donne à voir les rapports lexicaux entre les deux passages, sans qu'’il soit besoin d’insister. On se contentera de noter que les deux occurrences d’“enseigner” (5,17; 6,6) remplissent la fonction de termes initiaux et que les syntagmes “ils furent remplis de crainte” (5,26) et “ils furent remplis de folie-furieuse” (6,11) jouent le rôle de termes finaux.

Et voici les second et avant-dernier passages:

5,7 Après cela, il sortit et il vit un publicain du nom de Lévi qui était assis au bureau de publicain et il dit: “Suis-moi!” % Laissant tout, s’étant levé, il le suivait. ? Et Lévi fit pour lui un grand festin dans sa maison et il y avait une foule de publicains et d’autres qui étaient étendus avec eux. Et les pharisiens et leurs scribes murmuraient, disant aux DIsCIPLES: “Pourquoi MANGEZ-VOUS et buvez-vous avec les publicains et les pécheurs?” 31Répondant, Jésus leur dit: n’ont pas besoin de médecin les bien portants, mais les mal portants. ne suis pas venu appeler les justes à la conversion mais les pécheurs.” S ls lui dirent: “Pourquoi les disciples de Jean et ceux des pharisiens jeûnent souventet font des prières et les tiens MANGENT et boivent?” 34 Jésus leur dit: “Pouvez-vous faire jeûner les compagnons de l’époux tandis que l’époux est avec eux. 3 Viendront des jours, quand l’époux leur sera enlevé, alors ils jeûneront en ces jours-là.”

[I

6, ! Il arriva un sabbat qu’il passait à travers les moissons et ses DISCIPLES arrachaient et MANGEAIENT des épis, les froissant de leurs mains. * Certains pharisiens dirent: “Pourquoi faites-vous ce qu’on n’a pas pouvoir de faire le sabbat?” 3 Répondant, Jésus dit: “N’avezvous pas lu ce que fit David quand il eut faim ainsi que ceux qui étaient avec lui, ‘comment il entra dans la maison de Dieu et, prenant les pains de proposition, il MANGEA et donna à ceux qui étaient avec lui ce qu’on n’a pas pouvoir de manger, sinon les prêtres seuls?” 5 Etil leur dit: “Le Fils de l’'homme est Seigneur du sabbat.”

Ce ne sont plus des guérisons, mais la controverse continue, qui touche au “manger,” au sujet des disciples—qui n’étaient pas nommés dans les passages extrèmes. La première fois les pharisiens

ZVoir note 19; à ce sujet, voir aussi R. Meynet, “The Question at the Centre: A Specific Device of Rhetorical Argumentation in Scripture,” in À. Eriksson — T. H. Olbricht, - W. Übelacker, ed., Rhetorical Argumentation in Biblical Texts. Essays from the Lund 2000 Conference (Harrisburg, Pennsylvania, Trinity Press International 2002)$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('0b50e104-56b8-58f5-9d2c-c00c6e1d1909:3', '0b50e104-56b8-58f5-9d2c-c00c6e1d1909', 3, $bl$Pages 15 à 21$bl$, $bl$et leurs scribes critiquent le fait que Jésus mange avec les pécheurs, puis que ses disciples mangent au lieu de jeûner. La deuxième fois, ce sont de nouveau les disciples qui sont la cible—ou l’occasion—de la controverse. Ce n’est pas le fait qu'ils mangent, mais qu'ils froissent des épis dans leurs mains pour manger les grains, faisant ainsi un travail qu'il n’est pas permis de faire un jour de sabbat.

Formant une sous-séquence, les deux premiers passages—a guérison du paralytique et la controverse dans la maison de Lévi— sont liés par le thème du péché. Formant eux-aussi une sousséquence, les deux derniers passages sont situés le jour du sabbat et la discussion porte justement sur ce que l’on peut faire ou non durant ce jour de repos. Comme on le voit, l’ensemble formé par ces quatre passages est tout à fait cohérent, marqué qu'il est par la présence des pharisiens et des scribes. Notons que dans l’évangile de Luc ils entrent en scène dans le premier passage, qu'avec le dernier passage ils sortent provisoirement, et ne réapparaitront que deux séquences plus tard.

Mais entre nos deux sous-séquences, se trouve un autre passage. Il ne s’agit plus ni d'une guérison ni d’une controverse, mais d'une parabole, parabole double, qui plus est. Ce passage semble interrompre le cours du récit, perturber et même casser sa logique. À tel point que certains exégètes pensent que c’est un corps étranger, qu’il n’est pas à sa place, qu'il est “secondaire,” ce qui signifie non seulement qu’il a été inséré là dans un second temps (déjà par Marc, source de Luc, ou même à une étape antérieure), mais aussi par conséquent qu'il est moins important, et que par conséquent il n'a donc pas grand-chose à voir avec les quatre autres passages. Ou plutôt, du moment où on ne comprend pas le rapport de cette parabole avec le reste, on en conclut qu'elle est «interpolée»:

5, leur disait aussi une parabole: “Personne ne déchire une pièce d’un vêtement NEUF pour la mettre sur un vêtement vieux; sinon le NEUF sera déchiré et la pièce du NEUF ne s’accordera pas avec le vieux. 37 Et personne ne met du vin NOUVEAU dans des outres vieilles; sinon le vin NOUVEAU fait éclater les outres et lui-même se répand et les outres sont perdues.

À VIN NOUVEAU, OUTRES NEUVES! S Et personne, ayant bu du vieux, ne veut du NOUVEAU.

On dit en effet: "Le vieux est meilleur!

“La double expression figurée était, à l’origine, transmise de manière isolée; en effet, ce qui y est affirmé a valeur de principe, bien plus que ce qui est dit dans l’apophtegme précédent à propos de la question discutée [à savoir celle du jeûne].”” Schürmann prend ainsi ses distances par rapport à la position de la plupart des exégètes qui considèrent que la parabole ne s'applique qu'à la question du jeûne dont il vient d’être question (5,33-35), et qu’elle fait partie du même passage.

Si le lecteur ne se contente pas d’une lecture parcellaire, qui commente séparément un passage après l'autre, mais s’il considère que les cinq passages forment un ensemble bien structuré et s’il constate que la double parabole du vêtement et du vin”“ se trouve au centre de la séquence, connaissant les lois de la rhétorique biblique, il saura la double parabole il détient la clé de lecture de toute la séquence. Toutefois, comme on l’a déjà dit, il ne suffit pas de posséder la clé. Encore faut-il la faire fonctionner!

Or, la première impression—et qui peut durer bien longtemps— est que la parabole n'a pas grand-chose à voir avec le reste de la séquence. Son vocabulaire ne trouve aucun écho dans les quatre passages qui l’encadrent. Rien donc à quoi s’accrocher. Les commentaires ne sont d'aucun secours, car ils étudient une péricope après l'autre, sans prêter attention aux rapports qu'elles entretiennent entre elles. Cela tient au fait qu’ils considèrent que les évangiles sont composites, ayant mis par écrit, sans une véritable composition, les petites unités littéraires reçues de la tradition orale. La position de l’analyse rhétorique biblique et sémitique est relativement nouvelle: elle considère au contraire que, loin d’être “composites,” les évangiles sont “composés” et même bien composés.

J'avais commenté cette séquence des controverses en Galilée dans la première édition de mon commentaire du troisième évangile ;* cependant je n’étais pas satisfait, surtout quand je devais l’expliquer oralement, en particulier durant mes cours. Je sentais bien que je n’avais pas vraiment compris: la parabole demeurait pour moi largement énigmatique. Jusqu'au jour où me vint l’idée d’aller voir où son vocabulaire spécifique est repris ailleurs dans le reste du troisième évangile. Tout le passage est bâti sur l’opposition “nou-

H, Schürmann, Il vangelo di Luca, (Brescia, Paideia, 1983) 501-02 (original allemand, Das Lukasevangelium, I. (Freiburg im Breisgau, Basel, 1982°).

#Qui représente un beau cas de binarité!

Meynet, L'Évangile selon saint Luc. Analyse rhétorique (Les Éditions du Cerf, Paris, Cerf, 1988) L, 51-7; IL, 72-7.

veau/neuf” — “vieux.” Ce dernier terme revient cing fois, mais il a pour antonymes deux termes synonymes, “neuf” (neos, quatre fois) et “nouveau” (kainos, quatre fois), soit un total de huit fois pour la nouveauté! L'insistance sur la nouveauté ne pouvait pas être soulignée davantage. Or, quand on parle d'une chose que l’on a devant soi et qu'on ne la voit pas, on dit que “cela crève les yeux.” Comme la fameuse histoire de “La lettre dérobée” d’Edgar Poe:* introuvable pour celui qui la cherchait dans toutes les cachettes qu’il avait pu imaginer, alors qu’elle était placée à la vue de tout le monde:

Il existe [...] un jeu de divination, qu’on joue avec une carte géographique. Un des joueurs prie quelqu’un de deviner un mot donné—un nom de ville, de rivière, d’état ou d’empire—enfin un mot quelconque compris dans l’étendue bigarrée et embrouillée de la carte. Une personne novice dans le jeu cherche en général à embarrasser ses adversaires en leur donnant à deviner des noms écrits en caractères imperceptibles; mais les adeptes du jeu choisissent des mots en gros caractères qui s’étendent d’un bout de la carte à l’autre. Ces mots-là, comme les enseignes et les affiches à lettres énormes, échappent à l’observateur par le fait même de leur excessive évidence.”

De même, bien que, et sans doute parce que répétés huit fois, les mots “neuf” et “nouveau,” se dérobaient au regard. Pour que mes yeux commencent à s’ouvrir, il fallut que je me rende compte tout d’abord que “neuf” et “vieux” ne se retrouvent pas ailleurs dans tout le troisième évangile; et surtout que “nouveau” n’y est utilisé qu'une seule autre fois, au moment de l’institution de la Cène quand Jésus dit: “Cette coupe (est) la nouvelle alliance en mon sang, elle est versée pour vous” (Lc 22,20). L'expression “nouvelle alliance” recelait-elle la clé du chiffre?

Alors, apparaissait avec une clarté éblouissante que la séquence concentrait les traits majeurs de la nouvelle alliance, telle qu'elle est annoncée par les prophètes de l’exil. La première alliance, l'alliance mosaïque, se présentait sur le modèle des traités politiques entre le suzerain et son vassal, comme l’attestent les traités hittites. Flle prévoit que tout manquement à l’alliance de la part du vassal envers son suzerain, en l’occurrence du peuple envers le Seigneur Yhwh, serait sanctionné par les malédictions, comme la fidélité serait récompensée par les bénédictions. Or les fils d’Israël furent toujours infidèles à l’alliance; châtiés en conséquence, ils se repentaient,

Poe, Œuvres en prose, traduites par Charles Baudelaire (Paris, Gallimard, 1951) “La lettre volée,” p. 57-76.

7 Tbid, p. 72-3.

l’alliance était renouvelée, mais ils retombaient infailliblement dans le péché. Il fallait qu’un jour on sorte de ce cercle vicieux et c'est pourquoi au tournant de l’exil à Babylone, une nouvelle alliance devrait être conclue, sur d'autres bases. Cette nouvelle alliance, présentée désormais sous la métaphore de l’alliance conjugale, unirait le Seigneur et son peuple comme l’Époux à son épouse, maintenant pardonnée, guérie de ses maladies et purifiée de son péché (Os 1-3; Is 49,14-26; 54,1—10; 62,1-9; Ez 16.23; Jr Une des caractéristiques majeures de la nouvelle alliance est que le pardon n’est plus conçu comme la réponse à la conversion après les châtiments mérités par les péchés du peuple. Le pardon est donné pour ainsi dire à l’avance, il devient le fondement de l’alliance, comme l’annonce le prophète Jérémie:

venir des jours—oracle du Seigneur—où je conclurai avec la maison d’Israël et la maison de Juda une alliance nouvelle. % Non pas comme l’alliance que j'ai conclue avec leurs pères, le jour où je les pris par la main pour les faire sortir du pays d’Égypte—mon alliance qu’euxmêmes ont rompue bien que je fusse leur Maître, oracle du Seigneur! voici l’alliance que je conclurai avec la maison d’Israël après ces jours-là, oracle du Seigneur. Je mettrai ma Loi au fond de leur être et je l’écrirai sur leur cœur. Alors je serai leur Dieu et eux seront mon peuple. 34 ls n’auront plus à instruire chacun son prochain, chacun son frère, en disant: “Ayez la connaissance du Seigneur!” Car tous me connaîtront, des plus petits jusqu’aux plus grands—oracle du Seigneur—parce que je vais pardonner leur crime et ne plus me souvenir de leur péché (Jr 31, 31-34).

Or, juste avant la parabole centrale, Jésus se présente lui-même comme 1’Ëpoux et comme le Médecin; déjà l'introduction (5,17) le montrait non seulement enseignant mais aussi guérissant. Toutefois la première action accomplit est celle de pardonner les péchés de l'homme qu'’on lui apporte, à la surprise générale. À la surprise du lecteur aussi, puisque c’est la seule fois qu'il pardonne explicitement les péchés, avant même de guérir. Si le fondement de la nouvelle alliance est bien le pardon des péchés, on comprend que la séquence commence de cette manière.

Ce n’est pas le lieu de poursuivre l'analyse.” Il suffit pour le propos de ces pages d’avoir montré comment la parabole au centre d’une part est énigmatique, d’autre part comment elle recèle la clé qui permet de déchiffrer l'énigme.

#Pour l’analyse précise de la composition de la séquence, voir R. Meynet, UÉvangile de Luc (Paris, Lethielleux, 2005) 251-79; troisième édition (Pendé, Gabalda, 2011) 255-81.

B. LES COMPOSITIONS DÉPOURVUES DE CENTRE

Si les compositions concentriques offrent en leur centre la clé de lecture, qu'en sera-t-il des compositions parallèles et spéculaires qui sont dépourvues de centre? Comment ouvrir quand on n’a pas de clé? L'énigme est alors redoublée, comme au chapitre deux du livre de Daniel: ayant fait un songe, le roi Nabuchodonosor demande à ses devins non pas seulement d'interpréter son rêve, mais d'abord de le lui raconter! Dans ce genre de composition, la binarité et la parataxe se présentent pour ainsi dire à l'état pur. Et c’est là que prend tout son sens l'expression courante de “lire entre les lignes.””

Les compositions spéculaires

Commençons par les compositions spéculaires, parce qu'elles sont moins nombreuses que les parallèles et parce qu'elles serviront en quelque sorte de transition entre les compositions concentriques et les parallèles.

De nouveau les idoles (Jr 10, 11):

+ LES DIEUX — qui le ciel :et laterre = N’ONT PAS FAIT

= DISPARAITRONT :de laterre —et de sous le ciel + CŒUX-LÀ.

À la fin le pronom “ceux-là” renvoie au premier terme “les dieux,” les deux verbes se trouvent en termes médians à la fin du premier membre et au début du second, enfin même les binômes qui désignent l’ensemble de la création se répondent eux aussi en miroir.

La construction ne comporte pas de centre; la clé de compréhension se trouve donc dans le rapport entre les deux membres. Et l’on pourra interpréter ainsi: n’étant pas les créateurs de l'univers et de ce qu'il contient mais de simples créatures, ces dieux, qui ne sont que

#Voir P. Bovati, “Il centro assente. Riflessione ermeneutiche sul metodo dell’analisi retorica, in riferimento specifico alle strutture prive di centro,” dans R. Meynet —J. Oniszezuk, ed., Retorica Biblica e Semitica 1. Atti del primo convegno RBS (EDB, Bologna, Edizioni Dehoniane Bologna, 2009) 107—16.

des idoles, subiront tôt ou tard le sort de toutes les autres créatures vouées à disparaitre. Si on comprenait le verbe “disparaitront” non comme un futur mais comme un jussif (“doivent disparaitre”)—ce qui est possible grammaticalement —, la phrase serait une invitation à détruire les idoles, parce qu'elles ne sont pas de vrais dieux mais un leurre, un mensonge, voire un blasphème envers le Créateur. Il faut savoir que cette phrase est la seule qui soit en araméen dans une diatribe contre les idoles en hébreu (Jr 10,1-16). Flle est introduite par ces mots: “Voici ce que vous leur direz.” Comme le verset précédent s'achève par: “les nations ne peuvent soutenir son courroux,” il est plus que probable que la phrase est adressée aux nations païennes, et, qui plus est, dans leur propre langue. Ce serait alors une invitation aux païens à abandonner leurs faux-dieux.

Le décalogue (Ex 20, 2-17)

Contrairement à ce qu’on pense souvent, sans doute à cause du fait que la Bible elle-même donne comme “titre” à ce texte non seulement “les dix mais aussi “les deux tables,”” le décalogue n’est pas organisé en deux parties—les devoirs envers Dieu puis les devoirs envers le prochain—mais en quatre, de manière spéculaire.

Les deux commandements centraux (8-11 et 12) sont les seuls commandements positifs, tous les autres étant négatifs. Chacune des parties extrêmes a sa cohérence formelle: devoirs envers le “Seigneur” au début (2-7) et envers le “prochain” à la fin (13-17). Sans aller plus avant, du point de vue du sens on comprend qu'il ne faut pas faire comme si le Seigneur n’existait pas et pas davantage comme si le prochain n’existait pas. En revanche je butais sur le rapport entre le deuxième et le troisième passage. Lire la Bible requiert un travail et un engagement personnel, mais ne se fait jamais seul. Étant bloqué, j'allais consulter mon maitre, toujours le même, et lui montrais ce que j'avais fait en disant: “Je vois bien que la deuxième partie et la troisième vont ensemble, mais je ne comprends pas leur rapport.” Il me répond: “Tu ne vois pas que d’un côté il est question du fils et de la fille et de l’autre du père et de la mère?” Je ne l’avais tout simplement pas vu! J'avais fouillé partout, et je l'avais devant les yeux! La lettre dérobée de Poe! Alors, tout commengçait à pouvoir s’éclairer: le commandement du sabbat est adressé à l'homme en tant que père, l'honneur dû aux parents en tant que fils. Bien loin de traiter son

“Ex 34,28; Dt 4,13; 10,4.

31,18; 32,15; Dt 4,13, etc.

suis LE SEIGNEUR TON DIEU qui t’ai fait sortir de la terre d’Égypte, de la maison des SERVITEURS: n’existera pas pour toi d’autres dieux en face de moi.

*Tu ne feras pas pour toi d’idoles ni aucune image, « de ce qui est dans les cieux en haut,

* de ce qui est sur laterre en dessous,

* de ce qui est dans les eaux en dessous de la terre, Stu ne te prosterneras pas devant eux et tu ne t’ ASSERVIRAS pas à eux; car je suis LE SEIGNEUR TON DIEU, le Dieu jaloux, qui punit la faute des PÈREs sur les FILS, sur trois et sur quatre (générations) pour ceux qui me haïssent, qui fait miséricorde jusqu’à mille (générations) pour ceux qui m'aiment et observent mes commandements. prononceras pas le Nom DU SEIGNEUR TON DIEU vain, car il n’innocente pas LE SEIGNEUR celui qui prononce son Nom en vain.

$Se souvenir du jour du sabbat pour le consacrer. °Six jours tu SERVIRAS et tu feras tout ton travail, L'et le septième jour est sabbat pourLE SEIGNEUR TON DIEU: tu ne feras aucun travail, toi, — et TON FILS et TA FILLE, — TON SERVITEUR et TA SERVANTE, — et TON bétail et TON immigré qui est dans tes portes. 4 Car en six jours le Seigneur a fait . les cieux, ° et laterre, . et lamer et tout ce qui est en eux et il s’est reposé le septième jour.

C’est pourquoi LE SEIGNEUR à béni le jour du sabbat et l’a consacré.

Honore TON PÈRE et TA MÈRE, afin que se prolongent tes jours sur le sol que LE SEIGNEUR TON DIEU te donne.

Tu ne tueras pas.

4 Tu ne commettras pas l'adultère.

© Tu ne voleras pas.

Tune témoigneras pas contre TON prochain à faux. ŸTu ne convoiteras pas la femme de TON prochain, — et SON SERVITEUR et sà SERVANTE, — et son bœuf et son âne, — et tout ce qui est à TON prochain.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('0b50e104-56b8-58f5-9d2c-c00c6e1d1909:4', '0b50e104-56b8-58f5-9d2c-c00c6e1d1909', 4, $bl$Pages 22 à 28$bl$, $bl$fils et sa fille comme des esclaves, le père traitera son serviteur et sa servante comme ses propres enfants, les libérant tous, ainsi que lui-même de la servitude du travail; c’est parce que le fils reconnait la liberté que ses père et mère lui ont donné qu'’il peut les “honorer.”

Ce n’est pas le lieu d'aller plus loin dans l’interprétation de ce texte. Il faut simplement ajouter une chose de la plus haute importance: le décalogue à peine lu n’est pas le seul que contient la Bible. Il en est un second, très semblable mais aussi différent de celui d’Ex 20: il se trouve au chapitre 5 du Deutéronome.” La Torah dit que le premier a été donné à la génération des pères au début de leur exode à travers le désert et que le second a été donné à la génération des fils, à la fin de l’exode, juste avant qu'ils entrent prendre possession de la terre promise. Bel exemple de binarité et de parataxe.

LES COMPOSITIONS PARALLÉLES

Travail et gain (Pr 10, 5,16)

Les deux proverbes cités en commençant (Pr 10,5.16) sont formés de deux membres simplement juxtaposés. Ces unités littéraires que sont les segments bimembres sont les unités minimales de composition. Le proverbe est “la plus petite monnaie de la Ces proverbes sont de composition parallèle, les termes se correspondant dans le même ordre, comme le donne à voir les réécritures suivantes:

QUI RECUFILLE à l’été (est) un fils prudent Qui DORT à la moisson (est)unfils éhonté Pr10,5

Le travail du juste POUR LA VIE Le gain des méchants POUR LA DESTRUCTION | Pr10,16

Les traductions en langues occidentales éprouvent souvent le besoin d’expliciter le rapport en ajoutant quelque élément linguistique (Pr 13,7):

Ilya quifaitleriche eiln’yapas tout — — quifaitle pauvre et opulence grande (; trad. littérale)

ZOn trouvera l'analyse rhétorique des deux décalogues dans R. Meynet, Appelés à la liberté, cité à la note 17, p. 155, 89-125; suit un chapitre intitulé “Pourquoi deux décalogues?,” 127-36.

Beauchamp, L'Un et l’Autre Testament, L., cité à la note 2, p. 148, 109. La TOB traduit donc:

Tel fait le riche qui n’a rien du tout Tel fait le pauvre qui a de grands biens.

La simple conjonction “et” devient un pronom relatif, la reprise identique de “tel” au début des deux membres marque davantage le rapport entre eux.

Pour ce qui est du proverbe de Pr 25,2 la traduction Osty suit de très près sa forme:

Lagloire — de Dieu (c’est) de cacher une chose.

Lagloire — des rois (c’est) de scruter une chose.

La Bible de Jérusalem traduit ainsi:

C’est la gloire de Dieu de celer une chose, c’est la gloire desrois de la scruter.

En remplaçant la deuxième occurrence de “une chose” par le pronom “la,” elle interprète qu’il s'agit de la même “chose” qui est cachée par Dieu et que les rois doivent scruter. C’est là une interprétation, fort plausible, mais ce n’est pas la seule.

Il faut ajouter que le mot hébreu traduit par “chose” (dabär) peut signifier aussi “parole.” Si ce proverbe a été mis en exergue à la présente étude, c'est qu’il exprime bien le caractère énigmatique de ce que les croyants tiennent pour la Parole de Dieu, énigme posée par Dieu et dont la solution est laissée à la responsabilité de l'homme; ce qui fait de chaque homme qui accepte le défi, un “roi.”

Il est bien évident que la symétrie entre les deux membres d’un segment bimembre n’est pas toujours d’un parallélisme aussi étroit que dans les exemples précédents.

L'Amour des ennemis (Lc 6, 27—28)

Le même genre de construction se retrouve aux niveaux supérieurs, à commencer par celui du “morceau,” qui est le niveau immédiatement supérieur à celui du segment. Lc 6,27b-28 en est un exemple:

276 AIMEZ vos ennemis, FAITES DU BIEN À ceux qui vous haïssent;

BÉNISSEZ ceux qui vous maudissent, PRIEZ POUR ceux qui vous calomnient.

Le lecteur pressé pourrait croire que, si leurs mots sont différents, chacun des quatre membres de ces deux segments dit toujours la même chose. Or la première des règles herméneutiques s’énonce ainsi: “quand deux choses semblent identiques, cherchez la différence.”* Les deux membres du premier segment semblent synonymes, mais il n’est pas interdit de penser qu'il puisse y avoir une différence entre “vos ennemis” et “ceux qui vous haïssent”: en effet, ‘’ennemis” recouvre non seulement “ceux qui vous haïssent,” mais aussi “ceux que vous haïssez,” ce qui n’est pas exactement la même chose; il se pourrait même que ce ne soient pas toujours les mêmes personnes! En outre, le deuxième membre explicite ce que signifie ‘’aimer”’’: “aimer” dans la tradition biblique ne veut pas dire éprouver ou exprimer un sentiment, mais accomplir une action, ici celle de “faire du bien,” ce qui est le contraire de leur “faire du mal” comme il pourrait sembler normal parce qu'ils le mériteraient bien.”

Sans s’attarder sur les rapports entre les deux membres du second segment (28), il faut examiner la relation entre les deux segments. L'expérience prouve qu'il n’est pas si facile qu’on pourrait l'imaginer de la faire repérer dans un groupe. Il faut la plupart du temps poser quelques questions pour aider les lecteurs à saisir non seulement la ressemblance, mais surtout la différence entre les deux segments, le progrès de l’un à l’autre. La première question sera: “Combien de personnages sont en jeu dans le premier segment?” Si la réponse est: “Deux: vous et vos ennemis,” on pourra passer à une deuxième question: “Et dans le deuxième segment, combien de personnages sont en jeu?” Le lecteur aura déjà compris qu'il y en a trois: non plus seulement “les disciples” et leurs “ennemis” mais aussi le Seigneur Dieu. La prière des disciples doit s’adresser à Dieu et c'est son aide que l’orant implore en faveur de ses ennemis. En Israël ‘“bénir” ne veut pas dire “dire du bien de quelqu’un,” cela signifie invoquer le Seigneur pour lui fasse du bien; “prier pour” précise, s’il en était besoin, le sens du premier verbe.” Ainsi l’'amour de l’ennemi doit-il aller jusqu’à appeler sur lui la faveur de Dieu, ce qui est un signe du sérieux de l’engagement à lui “faire du bien.”

#Voir Traité, cité à la note 1, p. 147, 551-61.

“Dans l’Ancien Testament, “aimer Dieu” signifie écouter sa parole, lui obéir, observer ses commandements (par ex. Ex 20,6: “…pour ceux qui m’aiment et observent mes commandements”)}.

l’analyse rhétorique du passage auquel appartiennent ces deux segments, voir R. Meynet, UÉvangile de Luc, 2005, cité à la note 28, p. 164, 288-9; Pendé 2011, cité à la note 28, p. 164, 290-5.

La reine du Sud et les hommes de Ninive (Lc 11, 31+32)

+*!La reine DU SUD se dressera _ au jugement — avec les hommes de cette génération-ci — et elle jugera œux-là; : CAR elle est venue des extrémités de la terre :pour ÉCOUTER LA SAGESSE de Salomon; = ET VOICI QU'IL Y APLUSQUE Salomon 1C1!

+ ? Les hommes de Ninive _ au jugement —avec cette génération-ci —et ils jugeront celle-là; :CAR ILS SE CONVERTIRENT à _ LA PROCLAMATION de Jonas; = ET APLUSQUE Jonas rcr!

Un lecteur pressé pourrait penser qu'il ne s’agit là que d’une simple répétition, dont la fonction essentielle est d'insistance; les païens en effet jugeront les fils d’Israël, ceux de “cette génération,” parce qu'ils se sont comportés mieux qu’eux. Ce serait traiter le second morceau (32) comme un simple doublet du premier. Or le parallélisme révèle toute une série de complémentarités qui font non seulement la richesse du texte, mais en expriment le sens profond. La reine vient “du Sud,” alors que les hommes de Ninive se trouvent au Nord d'Israël, ce qui est une manière d’indiquer, à la manière d'un mérisme, la totalité des nations païennes. On pourra ajouter que la complémentarité est aussi sexuelle, qui met en parallèle une “reine” et des “hommes,” qu'’elle indique en outre les deux composantes de toute société, celle qui détient le pouvoir et les hommes du peuple, ceux qui sont sous le pouvoir de leurs dirigeants. Les déplacements aussi sont complémentaires, car la reine vient en Israël tandis que Jonas est parti d’Israël pour se rendre à Ninive. Plus important encore, il ne suffit pas encore faut-il ensuite “se convertir.” Enfin, sachant que Salomon est le “sage” par antonomase, et que Jonas est prophète, non seulement les deux personnages représentent deux des trois composantes de l’Ancien Testament, les prophètes et les écrits sapientiaux, mais surtout présentent Jésus réunissant dans sa seule personne à la fois la dimension ou la fonction prophétique et celle de la sagesse. Et il les assume par excès, les portant à leur accomplissement.”

R. Meynet, UÉvungile de Luc 2005, cité à la note 28, p. 164, 530; Pendé 2011, cité à la note 28, p. 164, 530.

La perfection de la filiation (Ga 4,1-20)

Dans la seconde section de la Lettre aux Galates, un passage a toujours fait difficulté. En effet, dans une section doctrinale, Paul semble soudain quitter son sujet et revenir à ce que certains appelleront des “souvenirs personnels” (12-20); d'autres qualifieront ces versets comme une “parenthèse,” voire comme un “bloc erratique.”

je dis: aussi longtemps que L’HÉRITIER est enfant, il ne diffère en rien d’un esclave, étant cependant maître de tout, ? mais il est sous des tuteurs et des administrateurs jusqu’au terme préétabli par son PÈRE. ° De même nous aussi quand nous étions enfants, sous les éléments du monde nous étions esclaves; *mais quand vint la plénitude du temps, Dieu a envoyé SON FILS advenu d’une femme, advenu sous la Loi “afin de racheter ceux sous la Loi afin que nous recevions LA FILIATION.

que vous soyez des 1Ls, (la preuve en est que) Dieu a envoyé l’Esprit de SON FILS dans nos cœurs qui crie: “Abba, PÈRE! ” ” de sorte que tu n’es plus esclave mais FILS, et, si tu es FILS, tuU es aussi héritier de par Dieu.

ÉMais alors, quand vous ne connaissiez pas Dieu vous étiez esclaves de dieux qui de nature ne le sont pas. ? Maintenant au contraire que vous connaissez Dieu, ou plutôt que vous êtes connus par Dieu, comment retournez-vous à nouveau à ces faibles et pauvres éléments auxquels encore à nouveau vous voulez vous asservir? ” Vous observez jours, mois, saisons et années!

= crains d'avoir peiné en vain pour vous.

Autrement dit, ils n’entrent pas dans le raisonnement et la logique du reste de la section. Hans Dieter Betz, qui applique la rhétorique classique à cette lettre, dira que l'auteur a recours à l'argument peri philias, “de l'amitié,” souvent utilisé mais qui est particulièrement faible. Faire appel au sentiment de l’amitié, serait en effet beaucoup moins fort que s'appuyer sur la raison et la démonstration.

Or une analyse rigoureuse de la composition de la Lettre montre que le passage en question est couplé avec un premier passage (1-11) où est exposé le thème de l’adoption filiale des croyants grâce à Jésus, Fils de Dieu, adoption qui les rend libres par rapport à la Loi à laquelle ils étaient soumis durant leur enfance, c’est-à-dire avant la venue du Christ. La filiation est donc présentée comme l’essence de la relation entre Jésus et Dieu son Père; mais la filiation ne s’arrête pas là, puisqu’elle marque encore les disciples de Jésus devenus eux aussi, par adoption, fils de Dieu.

comme moi, car moi aussi (suis devenu) comme vous, FRÈRES, je vous en supplie. En rien vous ne m’avez fait du tort: B vous savez que c’est à cause d’une faiblesse de la chair que je vous ai évangélisés la première fois. “Or l’épreuve qui pour vous consistait dans ma chair vous ne l’avez pas repoussée ni EXPULSÉE, mais comme un ange de Dieu vous m’avez accueilli, comme LE CHRIST Jésus.

est donc votre béatitude? Je vous rends ce témoignage que, s’il eût été possible, VOUS VOUS SERIEZ ARRACHÉ LES YEUX POUR ME LES DONNER. !De sorte que je suis devenu votre ennemi, parce que je vous dis la vérité?

1Is vous courtisent, non pour le bien mais ils veulent vous séparer afin que vous les courtisiez. est bon d’être courtisés, pour le bien et pour toujours, et pas seulement quand je suis auprès de vous. Mes ENFANTS, qu’à nouveau J'ENFANTE-DANS-LA-DOULEUR jusqu’à ce que LE CHRIST soit formé en vous, ZÛje voudrais être auprès de vous maintenant et changer ma voix.

= Car je ne sais plus que faire avec vous.

Certes, les termes caractéristiques du premier passage, “fils” et “filiation,” “héritier,” “Père,” ne se retrouvent plus dans le passage suivant. Toutefois, les termes qui appartiennent au même champ sémantique n‘y sont pas absents. Dans la première phrase, il est vrai, c'est un autre genre de relation que Paul évoque, la fraternité qui le lie aux Galates et devrait les rendre égaux. Et l’on pourrait donc penser, avec Betz, que nous sommes là dans l’ordre de l’amitié, bien que la relation fraternelle soit plus étroite. Le vocabulaire de la filiation au contraire explose, pour ainsi dire, dans la suite du passage, dans des expressions paradoxales. En effet, Paul n’appelle plus les Galates ses “frères” comme au début du passage (12) mais “mes enfants,” et il enchaine en disant qu'’il les enfante à nouveau dans la douleur, qu'il souffre une seconde fois les douleurs de l’enfantement (19). Il s'agit donc de filiation, mais cette fois-ci entre l’apôtre et ses disciples. Ce qui marque une progression par rapport au premier passage: le disciple de Jésus qui est devenu ainsi fils de Dieu, engendre à son four, poursuit par son apostolat le mouvement de la filiation.

Mais la filiation n’est pas à sens unique dans la communauté des disciples de Jésus qui regroupe à la fois l’évangélisateur et les évangélisés. Quand Paul reconnait, en plein cœur du passage (15), que ceux à qui il avait porté la bonne nouvelle de Jésus se seraient arraché les yeux pour les lui donner, cela signifie à l’évidence que les Galates l’avaient traité avec le même amour que celui d'une mère. En effet, seule une mère serait prête à sacrifier ses yeux pour son enfant. La filiation est donc réciproque: l'apôtre engendre ses disciples, mais il est à son tour engendré par eux. La chose ne doit pas surprendre totalement, car tout pédagogue digne ce nom a fait l’expérience que, s’il donne beaucoup à ses étudiants, il en reçoit aussi beaucoup.

Mais Paul va encore plus loin, de manière vraiment hardie et presque surréaliste, quand, après avoir dit “vous que j'enfante à nouveau dans la douleur,” il ajoute: “jusqu’à ce que Christ soit formé en vous.” Comme si son action d'évangélisation avait rendu ses propres disciples gros du Christ de sorte qu'ils devront en arriver à le mettre au jour, à l'enfanter à leur tour. Dimension tout à fait étonnante de la filiation: le disciple met au monde son maître. De nouveau la filiation est réciproque, et cette fois-ci non seulement entre l’apôtre et ceux qu'il a évangélisés, mais encore entre le Christ lui-même et ses disciples.”

Cet aspect de la filiation chrétienne n’est cependant pas inouï; en effet, quand Jésus dit:

“Qui est ma mère? Et mes frères?” Et, promenant son regard sur ceux P 8 qui étaient assis en rond autour de lui, il dit: “Voici ma mère et mes frères. Quiconque fait la volonté de Dieu, celui-là m’est un frère et une q sœur et une mère. ” (Mc 3,33-35).

La chose est tellement énorme que, la plupart du temps on s’arrête à la relation fraternelle entre Jésus et ses disciples, ce qui est certes déjà une très grande chose. Et, inconsciemment, on n’est pas capable, tellement la chose est forte, d'entendre que le disciple est appelé à devenir “mère” de Jésus, c’est-à-dire à le mettre au monde.

- Cet exemple montre comment deux unités qui, à première vue, semblent radicalement différentes, peuvent avoir en réalité des rapports extrêmement étroits. Une des règles d'interprétation s’énonce ainsi: “Quand deux unités en rapport semblent différentes à tous les égards, cherchez la ressemblance.” Cette règle est complémentaire de celle qui a été appliquée au texte de Lc 11,31-32 analysé ci-dessus: “Quand deux choses semblent identiques, cherchez la différence.””

SVoir R. Meynet, “Quelle rhétorique dans 1'Ëpître aux Galates? Le cas de Ga 4,12-20," Rhetorica 12 (1994): 427-50. Id.., La lettre aux Galates (Gabalda, Pendé, Gabalda, 2012) 127-38.

les “cing règles herméneutiques,” voir Traité, cité à la note 1, p. 147,$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('0b50e104-56b8-58f5-9d2c-c00c6e1d1909:5', '0b50e104-56b8-58f5-9d2c-c00c6e1d1909', 5, $bl$Pages 29 à 34$bl$, $bl$Deux paraboles doubles en paralléle (Lc 15, 1-32)

Entre tant d'autres exemples de compositions parallèles, sera retenue pour terminer celle des fameuses paraboles du chapitre 15 de Luc. On les appelle couramment “les trois paraboles de la miséricorde.” Il faut d'abord rappeler que, contrairement à ce que certains pensent, les paraboles ne sont pas des discours imagés pour faire comprendre aux esprits simples les vérités de la religion qu'ils seraient incapables de saisir autrement. Toute parabole est énigmatique et demande à être interprétée.”

Une étude de la composition du chapitre montre qu'il ne s’agit pas de trois paraboles, mais de deux paraboles doubles. La binarité est donc redoublée. La première parabole est celle de la brebis et de la pièce de monnaie perdues:

I leur dit alors cette parabole: 4 “Lequel d’entre vous, s’il a cent brebis et vient à en perdre une, n’abandonne les quatre-vingt-dix-neuf autres dans le désert pour s’en aller après celle qui est perdue, jusqu’à ce qu’il l’ait retrouvée? ° Et, quand il l’a retrouvée, il la met, tout joyeux, sur ses épaules ° et, de retour chez lui, il assemble amis et voisins et leur dit: Réjouissez-vous avec moi, car je l’ai retrouvée, ma brebis qui était perdue! 7 C'est ainsi, je vous le dis, qu’il y aura plus de joie dans le ciel pour un seul pécheur qui se repent que pour quatre-vingt-dix-neuf justes, qui n’ont pas besoin de repentir.

$ Ou bien, quelle est la femme qui, si elle a dix drachmes et vient à en perdre une, n’allume une lampe, ne balaie la maison et ne cherche avec soin, jusqu’à ce qu'elle l’ait retrouvée? °Et, quand elle l’a retrouvée, elle assemble amies et voisines et leur dit: Réjouissez-vous avec moi, car je l’ai retrouvée, la drachme que j’avais perdue! Ÿ C’est ainsi, je vous le dis, qu’il naît de la joie devant les anges de Dieu pour un seul pécheur qui se repent.”

La similitude est tellement évidente entre les deux parties de la parabole que l'on pourrait penser que la deuxième n’est qu‘un doublon de la première. Il faudra donc chercher la différence!

Et voici la deuxième parabole, celle des deux fils:

!! T1 dit encore: “Un homme avait deux fils. ” Le plus jeune dit à son père: “Père, donne-moi la part de fortune qui me revient.” Et le père leur partagea son bien. B Peu de jours après, rassemblant tout son avoir, le plus jeune fils partit pour un pays lointain et y dissipa son bien en vivant dans l’inconduite. ‘* Quand il eut tout dépensé, une famine sévère

mon étude, “Tu vois cette femme?." Parler en paraboles (Les Éditions du Cerf, Paris, Cerf, 2001).

survint en cette contrée et il commença à sentir la privation. S I alla se mettre au service d’un des habitants de cette contrée, qui l’envoya dans ses champs garder les cochons. 16 T1 aurait bien voulu se remplir le ventre des caroubes que mangeaient les cochons, et personne ne lui en donnait. Ÿ Rentrant alors en lui-même, il se dit: de mercenaires demon père ont du pain en surabondance, et moi je suis ici à périr de faim! STe veux partir, aller vers mon père et lui dire: Père, j’ai péché contre le Ciel et envers toi; p je ne mérite plus d’être appelé ton fils, traite-moi comme l’un de tes mercenaires.”’ ? Il partit donc et s’en alla vers son père. Tandis qu'’il était encore loin, son père l’aperçut et fut pris de pitié; il courut se jeter à son cou et l’embrassa tendrement. e fils alors lui dit: ‘Père, j'ai péché contre le Ciel et envers toi, je ne mérite plus d’être appelé ton fils” ? Mais le père dit à ses serviteurs: ‘Vite, apportez la plus belle robe et l’en revêtez, mettez-lui un anneau au doigt et des chaussures aux pieds. * Amenez le veau gras, tuez-le, mangeons et festoyons, * mon fils que voilà était mort et il est revenu à la vie; il était perdu et Îl est Et ils se mirent à festoyer.

Z Son fils aîné était aux champs. Quand, à son retour, il fut près de la maison, il entendit de la musique et des danses. 26 Appelant un des serviteurs, il s’enquérait de ce que cela pouva1t bien être. ” Celui-ci lui dit: ‘C’est ton frère qu1 est arrivé, et ton pere a tué le veau gras, parce qu’il l’a recouvré en bonne santé.” 28 1 se mit alors en colère, et il refusait d’entrer. Son père sortit l’en prier. ? Mais il répondit à son père: ‘Voilà tant d’années que je te sers, sans avoir jamais transgressé un seul de tes ordres, et jamais tu ne m’as donné un chevreau, à moi, pour festoyer avec mes amis; °* et puis ton fils que voici revient-il, après avoir dévoré ton bien avec des prostituées, tu fais tuer pour lui le veau gras!” Mais le père lui dit: mon enfant, tu es toujours avec moi, et tout ce qui est à moi est à toi. “Mais il fallait bien festoyer et se réjouir, puisque ton frère que voilà était mort et il est revenu à la vie; il était perdu et il est retrouvé!”

Là au contraire, les deux fils semblent opposés à tous les égards. Il faudra donc chercher la ressemblance.

Les deux volets de la première parabole comportent un certain nombre de différences; le problème sera donc de trouver celle qui sera vraiment pertinente. Est-ce que ce sera la différence entre un homme et une femme, différence sexuelle qui se répercutera entre ‘’amis et voisins” et “amies et voisines”? Serait-ce la différence des chiffres ou plutôt des proportions: une sur cent pour les brebis et une sur dix pour les “drachmes”? Ce qui permettra de trouver la solution sera de considérer le rapport entre la première parabole et la deuxième. Où donc est perdue la brebis? Et où est perdue la drachme. Le texte dit que la brebis est perdue “dans le désert” et que la drachme, bien que restée dans “la maison,” n’en est pas moins perdue elle aussi. Or il en va de même pour les deux fils. On pourrait penser que, si le cadet est évidemment pécheur, l’ainé ne l’est pas, puisqu'’il n’a jamais désobéi à son père. Les deux frères s'opposent donc radicalement, semble-t-il. Cherchons donc la ressemblance! Les derniers mots que le cadet avait préparés et que son père ne lui laissera pas le temps de prononcer sont: “Traite-moi comme un de tes mercenaires” (19); il ne se considère plus comme fils. Les premiers mots que prononce l’ainé quand son père vient l’inviter sont: “Voilà tant d'années que je te sers” (29). Lui aussi ne se considère pas comme fils mais comme “serviteur.” Aucun des deux ne vit comme fils. Alors on peut comprendre que le cadet était perdu “dans un pays lointain”

(13) comme la brebis était perdue “dans le désert,” et que, de même que la drachme était elle aussi perdue bien qu’elle ne fût pas sortie de “la maison,” le fils ainé qui n'avait pas quitté la maison paternelle n’en était pas moins perdu lui aussi.

Alors on comprend mieux les versets introductifs des deux paraboles:

1Cependan‘c tous les publicains et les pécheurs s’approchaient de lui pour l’entendre. les pharisiens et les scribes de murmurer: “Cet homme, disaient-ils, fait bon accueil aux pécheurs et mange avec eux!”

Les pharisiens et les scribes pensent être bien différents des publicains et des pécheurs qu'ils ne veulent pas fréquenter et ils critiquent Jésus qui mange avec eux. Les deux paraboles leur sont adressées pour leur faire comprendre, de manière indirecte, qu’ils ont eux aussi “’besoin de repentir” (7).

Ce chapitre de Luc est un exemple particulièrement clair de parataxe et de binarité. La clé de l'énigme qui a permis de saisir le rapport entre les deux paraboles et leur introduction situationnelle devait être bien cachée pour qu’aucun des nombreux commentaires consultés ne l’ait trouvée. Cela en réalité était dû au fait que les trentedeux versets du chapitre n'étaient pas considérés comme formant un ensemble fermement structuré. C’est que la première condition pour découvrir la solution d’une énigme est de voir qu’énigme il y a.

Faut-il conclure? On aura remarqué que dans la dernière parabole, celle des deux fils, le récit est inachevé: en effet on ne sait pas si acceptera l’invitation de son père et s’il rentrera à la maison pour festoyer avec son frère, son père et toute la maisonnée. Le récit est ouvert: de manière tacite, c'est le lecteur qui est ainsi invité à conclure, non pas en paroles mais en actes, par sa propre vie, en se reconnaissant dans le personnage du fils ainé et en acceptant de jouer son rôle. En définitive, l’énigme est celle du lecteur.

Avant de conclure avec quelques considérations sur la nature de la rhétorique biblique, comparée à la rhétorique classique, il sera bon de revenir brièvement au récit du chapitre deux de Daniel. Exiger non seulement d'interpréter le rêve mais d'abord de le deviner pourra sembler non seulement impossible mais aussi absolument insensé; et pourtant Daniel y réussira, non sans avoir prié pour demander la lumière divine. Il en va de même pour l'interprétation des textes bibliques qui sont si souvent, pour ne pas dire toujours, énigmatiques. Il n’est pas possible de répondre à une question si on ne l’a pas d'abord entendue. Le défi le plus grand n’est pas tant de trouver la solution que de découvrir où se cache l’énigme. Pour le dire avec Woody Allen: « La réponse est oui, mais quelle peut bien être la question ? » La connaissance des lois spécifiques de la rhétorique biblique et sémitique, dont quelques-unes ont été signalées ici, est certainement d'un grand secours pour pouvoir mener ce genre d’enquête. L'essentiel toutefois ne réside pas dans la technique. La sagesse en effet, si elle assume la science, la dépasse; elle la dépasse même infiniment. Parce qu'elle est d’un autre ordre. C’est bien ce que disait Blaise Pascal:

La distance infinie des corps aux esprits figure la distance infiniment plus infinie des esprits à la charité; car elle est surnaturelle. Tout l’éclat des grandeurs n’a point de lustre pour les gens qui sont dans les recherches de l’esprit. La grandeur des gens d’esprit est invisible aux rois, aux riches, aux capitaines, à tous ces grands de chair. La grandeur de la sagesse, qui n’est nulle sinon de Dieu, est invisible aux charnels et aux gens d’esprit. Ce sont trois ordres différents de

Comment ne pas citer aussi ces mots du maitre de lecture exceptionnel qu’était Paul Beauchamp: “L’énergie naît de l'image, mais doit en sortir. C’est sans doute pourquoi les textes bibliques donnent tant à penser à l'esprit le plus exigeant, sans jamais penser à sa place.”” Ces mots expriment à merveille ce en quoi consiste ce que nous appelons “la rhétorique biblique et sémitique” et qui pourrait sans doute être dit de manière plus simple “la manière biblique.” Celle-ci est à cent lieues de la rhétorique classique occidentale. Le Grec démontre: il entend convaincre et persuader, imposer sa manière de penser, contraindre son auditeur, en le séduisant, à accepter ses

B. Pascal, Pensées, opuscules et lettres, Ph. Sellier, ed. (Paris, Classiques Garnier, 2010) fragment Sellier 339. Voir R. Meynet, “Les ‘trois ordres’ de Pascal selon de la rhétorique biblique,” Gregorianum 94 (2013): 79-96.

@P Beauchamp, “Préface” à R. Meynet, L'Analyse rhétorique. Une nouvelle méthode pour comprendre la Bible. Textes fondateurs et exposé systématique (Paris, Cert, 1989) 12. conclusions, au terme d'un raisonnement linéaire logico-déductif, muni de preuves qui se veulent déterminantes. Le juif montre: il indique un chemin que pourrait emprunter son lecteur, comme s’il lui murmurait à l'oreille: “Si tu veux comprendre, tu pourrais aller par-là…” Il fait confiance à l'auditeur et au lecteur, à sa sagesse, convaineu que celui-ci est capable de découvrir la vérité par luimême. La rhétorique biblique est celle qui laisse le plus d’espace à l'autre, ne faisant que la moitié du travail et laissant l’autre moitié au lecteur. La manière de la Bible respecte au maximum sa responsabilité, sa dignité et sa liberté.

La manière du Dieu de la Bible se lit dès la première page du livre. Les versets 26-27 du premier chapitre de la Genèse posent une véritable énigme, énigme d’autant plus énigmatique qu’elle peut facilement passer inaperçue. En effet, quand Dieu décide de créer l’humain, au sixième jour de la création, il dit: “Faisons l'homme à notre image, comme notre ressemblance” (26). Mais quand il passe à l'acte, raconte: “Dieu créa l'homme à son image, à l'image de Dieu il le créa, homme et femme il les créa” (27). Déjà dans l'antiquité, les commentateurs se sont étonnés de la différence entre le projet et sa réalisation. Ils se sont posé la question: ‘“Mais où est donc passée la ressemblance?” Bel exemple du fait que, si on ne s’étonne pas, si on ne se laisse pas surprendre, si on ne pose pas de question, il ne sera guère possible de comprendre. Plusieurs ont compris ainsi: Dieu a fait l'image, oui; mais il a laissé à l'homme le soin de faire la ressemblance. C’est même le plus beau cadeau qu'il pouvait lui faire. Toute la vie de l'homme, toute sa vocation n’est autre que de réaliser, peu à peu, la ressemblance divine. Quelqu’}m a récemment redécouvert personnellement ce que les Pères de l’Église avaient déjà dit depuis bien des siècles; elle l’a énoncé avec la belle formule suivante: “Où Dieu ne fait que la moitié de son travail.”® On pourrait toutefois se permettre de réajuster légèrement cette expression, au nom même de la logique qui a guidé l'auteur. En fait, Dieu a fait tout son travail, qui consistait non seulement à faire “l’image,” mais aussi à laisser l'homme faire sa part du travail, à savoir “la ressemblance.” Il suffirait de remplacer deux mots par un seul et la formule serait encore plus parlante: “Dieu ne fait que la moitié du travail.” C’est ce que j'appelle, dans une formule franglaise: “la loi du fifty-fifty.” L'auteur d'un texte biblique a fait la moitié du travail, laissant au lecteur de faire sa part, qui est égale à la sienne. Question de respect et de confiance de la

@Tel est le titre du quatrième chapitre du livre de Marie Balmary, La divine origine. Dieu n'a pas créé l'homme (Paris, Grasset, 1993) 109-47.

part de Dieu, de responsabilité et de dignité de la part de l'homme, de liberté pour l’un comme pour les autres. C’est la logique même de “l’alliance.”“

#Voir P. Beauchamp, L'Un et l'Autre Testament, L, cité à la note 2, p. 148, 181-6 et 229—74,$bl$);

insert into public.manual_books (id, title, author, category, description, published, sort) values ('95fe3515-27fb-55bf-9665-8fde060da6ff', $bl$Introduction à l’apologétique$bl$, $bl$Shepherds Global Classroom$bl$, 'course', null, true, 1270)
  on conflict (id) do update set title = excluded.title, author = excluded.author, category = excluded.category, description = excluded.description, published = excluded.published, sort = excluded.sort;
delete from public.manual_chapters where book_id = '95fe3515-27fb-55bf-9665-8fde060da6ff';
insert into public.manual_chapters (id, book_id, number, title, content) values ('95fe3515-27fb-55bf-9665-8fde060da6ff:1', '95fe3515-27fb-55bf-9665-8fde060da6ff', 1, $bl$Aperçu du cours$bl$, $bl$## Objectifs du cours

(1) Découvrir la relation entre l'apologétique et l'Évangile (Leçon 1)

(2) Réfuter quatre fausses allégations sur l'apologétique (Leçon 2)

(3) Découvrir les arguments en faveur de l'existence de Dieu (Leçon 3)

(4) Apprécier les arguments en faveur de la création (Leçon 4)

(5) Mémoriser l'argument général en faveur de la véracité du christianisme (Leçon 5)

(6) Découvrir les preuves de l’authenticité du Nouveau Testament (Leçon 6)

(7) Apprécier l'importance de l’accomplissement des prophéties justifiant ladivinité de Jésus (Leçon 7)

(8) Examiner les preuves de la résurrection de Jésus-Christ (Leçon 7)

(9) Saisir les prétentions divines de Jésus et la réponse appropriée à ses affirmations (Leçon 8)

(10) Répondre aux questions sur le caractère unique de la foi chrétienne, la doctrine de la Trinité, l'animisme et le destin de ceux qui n'ont jamais entendu l'Évangile (Leçon 9)

## Directives pour les enseignants

Ce cours aborde les principes de base de l'apologétique. Il serait nécessaire de consacrer 90 à 120 minutes par séance outre que le temps nécessaire pour la réalisation des devoirs de maison.

## Structure de la leçon

Dès que l’enseignant remarque la présence de ce symbole ►, qu’il pose la question qui l’accompagne, et favorise un moment de discussion et de partage entre les étudiants. Il faut vous assurer que tout le monde participe activement dans la discussion. S’il y a des étudiants qui ne disent rien, une interpellation individualisée est vivement encouragée.

De nombreuses notes de bas de page sont en fait des références bibliques. Demandez aux étudiants de consulter et de lire ces versets pendant le cours. Sauf indication contraire, les citations bibliques sont tirées de la Bible version française Louis Segond (BLS).

Chaque leçon comprenddes questions de révision. Lesréponses àces questions setrouvent à la fin du présent volume. Prenez le temps de revoir chaque question à plusieurs reprises dans la classe. Ces questions seront incluses dans les tests.

Chaque leçon comprendra trois sortes de tâches.

1. La première vise l’intelligence. Ce sera un test à passer au début du prochain cours une fois la leçon terminée. Que les étudiants subissent ce test sans se référer au livre du cours, à leurs notes ou à des camarades.

2. Ladeuxième tendvers lesémotions. Elle apour but de rappeler aux étudiants qu’un véritable apologétique n’est pas uniquement une accumulation de connaissances intellectuelles. Ces tâches constitueront parfois une forme de témoignages personnels. Que du temps soit consacré pour le partage de ces témoignages en classe.

3. La troisième sera dirigée vers l’action. C'est l'occasion pour l'étudiant de mettre en pratique son apprentissage. À bien des égards, c'est la partie la plus importante du cours. Si les étudiants ne mettent pas en pratique les principes qui sont enseignés dans les leçons, ils s’en souviendront peut-être pas ou négligeront de les mettre en application à l’avenir. Prenez le temps de discuter de leurs travaux régulièrement.

Que les étudiants enregistrent les travaux qu’ils ont terminés sur une feuille similaire au modèle disponible à la page suivante.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('95fe3515-27fb-55bf-9665-8fde060da6ff:2', '95fe3515-27fb-55bf-9665-8fde060da6ff', 2, $bl$Leçon 1 Introduction à l'apologétique$bl$, $bl$## Instructions

• Les étudiants auront à mémoriser 1 Pierre 3:15.

• Ils auront à mémoriser une définition de l'apologétique chrétienne.

• Que la classe réponde aux questions marquées du signe ►.

• Il faut poser les questions de révision pendant la leçon et à la fin du cours.

## Introduction

Jia est une jeune fille convertie au christianisme depuis un an qui vit dans la ville de Taipei. Depuis quelques mois, elle ne cesse d’évangéliser son voisin non-croyant dénommé Li. Ce dernier s’amuse toutefois à lui poser de temps à autre des questions difficiles. Certaines fois, Jia estime que les doutes de Li sont sincères et qu’il est à la recherche de la vérité, mais d'autres fois, à son avis, il paraît que son voisin ne songe tout simplement qu’à chercher dispute. De toute façon, indépendamment des motifs de Li, Jia essaie toujours d'être respectueuse à son égard et de faire preuve d’amour chrétien. Même étant encore immature dans la foi, Jia sait qu’il est absolument nécessaire pour le croyant de refléter Jésus par le biais de son propre mode de vie et en faisant usage de la raison.

Un jour, Li trouve sur internet dix questions pour «confondre les chrétiens». Il s’est donc empressé d’aller en parler à Jia. Selon le site Web: «Aucun chrétien n’est en mesure de fournir une réponse adéquate à ces questions qui sont donc la preuve qu'il est impossible de faire confiance à la Bible.»

Li fit la déclaration suivante: «Jia, j'ai une question pour vous. Vous m’aviez dit que la Bible est la Parole de Dieu et ne peut donc en conséquence avoir d'erreur. Selon Marc 15:25, Jésus fut crucifié à la troisième heure, laquelle correspond à 9 :00 a. m, par contre Jean 19:14 affirme que Pilate donna le verdict de la condamnation vers la sixième heure ou midi. Si la Bible est en effet la Parole de Dieu, pourquoi une telle contradiction?»

► Si Jia venait chercher de l'aide auprès de vous à ce sujet, comment réagiriezvous? Auriez-vous peur que Li ait trouvé une erreur dans la Bible? Pensez-vous qu'il est important pour le croyant de pouvoir défendre sa foi?

## Qu'est-ce que l’apologétique?

Avant de commencer l’étude de l'apologétique, une définition du terme s’impose. Les racines de ce terme s’apparentent au verbe «s’excuser». Actuellement, dans le langage courant, ‘s’excuser’ exprime l’idée d’un regret éprouvé pour une action. Mais à l'origine, ce mot avait un sens très différent. «S'excuser» pour la foi signifiait « défendre sa foi ». S'excuser consistait donc à faire valoir ses convictions.

Mémorisez la définition suivante de l'apologétique chrétienne: l'apologétique chrétienne est la présentation des preuves en faveur de la véracité de la foi évangélique.

D. James Kennedy avait pris la résolution de rédiger un livre sur l'apologétique après avoir suivi une émission radiophonique dont l’invité du jour était un athée. Voici le témoignage de Kennedy:

Alors que je m’efforçais avec empressement de faire passer un appel à la station radiophonique, je suivais attentivement la conversation de cet homme avec au moins une douzaine de chrétiens qui appelaient pour lui parler. Il semblait qu’ils étaient tous incapables de présenter des arguments rationnels et intelligents en confirmation à leur foi. Chaque appelant commencerait par dire « selon la Bible …». Et l'athée répondrait: «Pourquoi croyez-vous en la Bible?» D’un ton mal assuré, chacun d’eux affirmèrent quelque chose du genre : «Eh bien, j’ai une ferme assurance qu’elle est véritable.» L'athée répondait automatiquement: « C’est fort regrettable mon ami, je ne dispose pas d’une telle assurance. Je ne crois pas en la Bible non plus.»1

► Comment répondriez-vous à cet athée?

Ce cours se propose d’analyser les questions suivantes:

• Peut-on avoir la certitude de l’existence de Dieu?

• Qu'en est-il du problème de la souffrance et du mal dans le monde?

• Qu'est-ce que la création nous enseigne à propos de Dieu?

• Le Nouveau Testament est-il digne de confiance?

• Les prophéties messianiques de l'Ancien Testament sont-elles accomplies en Jésus?

• Jésus-Christ est-il vraiment ressuscité des morts?

• Le christianisme est-il l'unique voie menant au ciel?

• Qu’est-ce que la Trinité?

• Comment les chrétiens devraient-ils réagir face à l'animisme?

• Qu'adviendra-t-il de ceux qui n'ont jamais entendu l'Évangile?

## Pourquoi étudier l'apologétique?

L’apologétique est cruciale et pour la pré-évangélisation et la post-évangélisation. La préévangélisation est l’ensemble des actions entreprises en vue d’amener quelqu’un à prendre l'engagement de soumettre sa vie à Christ. Un chrétien peut durant cette étape se servir de l'apologétique pour défaire les obstacles intellectuels se trouvant sur la trajectoire de

1D.JamesKennedy.WhyIBelieve.(Nashville:ThomasNelson,1999),p.13 celui qui se dirige vers la foi. La post-évangélisation est le processus adopté pour affermir la foi du nouveau chrétien.

Pourquoi l'apologétique est-elle nécessaire avant l’évangélisation proprement dite? Parce

## que beaucoup de personnes viennent à Christ après avoir étudié les preuves

confirmant la vérité que prône le christianisme.

C.S. Lewis était un athée devenu chrétien par la suite après avoir découvert que le christianisme était digne de confiance. Parlant de sa vie d'athéiste, C.S. Lewis a déclaré: «Je pensais avoir définitivement raison des chrétiens.» Mais «un jeune homme qui souhaite rester attachée à son athéisme devrait bien choisir ses lectures, car les pièges sont partout… »

Les preuves du christianisme étaient si convaincantes que Lewis ne pouvait faire marche arrière.Ilracontequ'ilavaitétéamenéàadmettrel'existencedeDieu,en «gigotant,luttant, protestant et cherchant dans toutes les directions une échappatoire». Toutefois, Dieu opéra un changement miraculeux dans la vie de Lewis; il devint un chrétien très fervent, et surnomma l'histoire de sa conversion Surpris par la Joie.

Josh McDowell, un autre sceptique qui tentait de réfuter le christianisme, s'y est finalement converti après avoir étudié l'apologétique. Car il a pu faire le constat que tous les preuves convergeaient vers l’authentification du christianisme. Après sa conversion, et dans le but de démontrer la pertinence de la foi chrétienne, cet homme écrivit un ouvrage intitulé « Evidence that Demands a Verdict»2.

Lee Strobel, auteur de The Case for Christ,3 était lui aussi un athée devenu chrétien après avoir étudié les preuves en faveur du christianisme. Et l'un des livres qu'il avait lus était celui de Josh McDowell : Evidence that Demands a Verdict.

L’apologétique est un outil efficace de pré-évangélisation. L’utilisation de cet outil lors d’une conversation avec une personne quine croit pas àlavéracité duchristianisme,peutéliminer l’obstacle intellectuel qui l'empêche de croire en l'Évangile. De cette façon, l'apologétique est une aide précieuse dans l’évangélisation.

L’apologétique contribue également à la post-évangélisation. Non seulement elle vous habilite à mieux évangéliser, elle fortifie aussi votre foi et celle des autres. Ceci est postévangélisation. Pourquoi l'apologétique évangélisation? Parce que le fait de savoir pourquoi l’on croit est une source d’affermissement dans la foi chrétienne.

Même des chrétiens qui se disent nés de nouveau pensent que la religion d’une personne n'a pas d'importance, car l’enseignement de toutes les confessions, à leur avis, est

> est-elle importante dans la post-

2[Preuvequiexigeunverdict] 3Traduitenfrançaissousletitrede:Jésus,laparoleestàladéfense.

essentiellement le même. Beaucoup de chrétiens ignorent pourquoi ils croient en ce qu'ils croient. Ils sont donc vulnérables aux attaques des sceptiques voulant saper leur foi. L'étude de l'apologétique vous préparera vous défendre face aux sceptiques qui tentent de saper votre foi.

Une connaissance de l'apologétique est-elle nécessaire pour croire en Christ? Pas du tout. Plus d’un sont devenus chrétiens bien avant qu’ils aient eu connaissance des arguments historiques et scientifiques quiétayent lavéracité de laBible.Mais,il est également possible qu’à l’avenir ces mêmes personnes tombent dans la confusion une fois confrontées aux mensonges du diable à propos de Jésus. Satan veut s’accaparer de la foi de tous ceux qui placent leur confiance en Christ. C'est l’une des raisons pour lesquelles il est important de se familiariser aux arguments rationnels supportant la foi chrétienne.

## Questions de révision

Si l’étude se fait en groupe, que chaque question soit répondue par l’un des membres. Si vous étudiez individuellement, répondez à toutes les questions. Si la réponse ne vous est pas évidente, reportez-vous à la section précédente.

(1) Comment définissez-vous l'apologétique chrétienne?

(2) Pourquoi dit-on que l'apologétique est cruciale pour la pré-évangélisation?

(3) Pourquoi dit-on qu’elle est cruciale pour la post-évangélisation?

## Base biblique de l'apologétique

La principale raison pour laquelle il faut étudier l'apologétique est que la Bible exhorte le croyant à être toujours prêt à défendre sa foi. L'apôtre Pierre a écrit:

Mais sanctifiez dans vos cœurs Christ le Seigneur, étant toujours prêts à vous défendre, avec douceur et respect, devant quiconque vous demande raison de l'espérance qui est en vous.4

Le mot grec traduisant «défendre» est apologia. Dans la Grèce antique, ce terme se référait à la défense d'un accusé par devant un tribunal.Après l’accusation (catégoria) du plaignant, l'accusé devait donc présenter sa défense (apologia).

1 Pierre 3:15 répond à trois questions se rapportant à l'apologétique.

1. Les chrétiens doivent-ils faire usage de l'apologétique? Oui. Les chrétiens

## doivent être toujours prêts à défendre et à justifier rationnellement leur

foi.

41Pierre3:15

2. Qui faut-il viser avec l'apologétique? Tous ceux qui demandent raison de l’espérance qui est en vous.

3. Comment faut-il présenter l'apologétique? Avec douceur et respect.

Y-a-il d’autres injonctions bibliques qui encouragent l'utilisation de l'apologétique? Oui. Luc se réfère par exemple aux «plusieurs preuves » donnés par Jésus pour prouver qu'il était bien en vie après la résurrection (Actes 1: 3). De surcroit, Actes 17 affirme que Paul, alors qu’il était à Athènes, se référa à un autel grec dédié au «Dieu inconnu» pour défendre la foi chrétienne. Il est évident que les auteurs bibliques voulaient s’assurer que les lecteurs comprennent que leurs affirmations correspondaient effectivement à la réalité.

## Quand doit-on faire usage de l’apologétique?

Discussion: Quand doit-on faire usage de l’apologétique? Devons-nous le présenter avant ou après avoir présenté l'Évangile?

La règle générale est la suivante: lorsque l’on partage sa foi, il faut d'abord procéder à la présentation de l’Évangile. L’usage de l'apologétique en support à la présentation de l'Évangile succède à la première étape si nécessaire.

Ilexiste toutefois des exceptions àlarègle de «l'Évangile d’abord».Par exemple,l’utilisation d’un sujet apologétique pour introduire le message fondamental de la Bible peut être de mise. Mais l’essentiel à retenir est le caractère prioritaire de l'Évangile. L’usage de l’apologétique s’impose dans le cas des objections anti-chrétiennes ou si elle crée des occasions de partager l'Évangile.

## Questions de révision

(1) Quel est le verset du Nouveau Testament démontrant la nécessité de l’apologétique? Citez ce verset.

(2) Quelles sont les trois questions sur l'apologétique répondues dans 1 Pierre 3:15?

(3) En partageant votre foi, lequel devrait être prioriser, l'Évangile ou l'apologétique? Pourquoi?

## Qu'est-ce que l'Évangile?

Si l'Évangile constitue l’essence même de notre message, il est important d’en comprendre la nature. I Corinthiens 15: 1-4 résume ainsi la «Bonne Nouvelle».

• Christ est mort pour nos péchés.

• Il a été enseveli.

• Il est ressuscité et est apparu à beaucoup de gens.

D'autres passages bibliques font état des incidences de la mort et de la résurrection corporelle du Christ:

• Nous pouvons avoir le pardon et la purification du péché.5

• Nous pouvons être adoptés dans la famille de Dieu et être la demeure du Saint- Esprit.6

• Nous sommes capables de vivre une vie sainte et de plaire à Dieu.7

• Nous aurons un nouveau corps après notre résurrection pour vivre éternellement avec Christ dans de nouveau cieux et une nouvelle terre.8

Voici un résumé du message de l'Évangile: l'Évangile est la bonne nouvelle que tout homme peut être sauvé par la foi en Jésus-Christ, l’homme-Dieu crucifié et ressuscité. La méthode suivante est très efficace pour présenter le message de l'Évangile à quelqu'un:

## Le message fondamental de l'Evangile9

[[img:/courses/introduction-apologetique/p012_1.webp|]]

Commencez d’abord par vous enquérir du point de vue de la personne à propos du message fondamental de la Bible. Après avoir complimenté la personne pour sa réponse, dites lui: «Puis-je vous dessiner une image montrant ce qui représente pour moi le message fondamental de la Bible?»

Si elle vous en accorde la permission,dessinez-lui le croquis ci-après (il faut dessiner les figures, les formes et inscrire les mots qu’après avoir mentionné les concepts qui leur sont associés) pendant que vous lui adressez en ces termes:

Le message fondamental de la Bible est le suivant: Dieu créa la famille humaine, en vue d’entretenir une sainte relation d’amour avec elle. Mais nous (l’homme) avons péché, et notre péché a créé un immense fossé entre nous et Dieu. La Bible appelle cette séparation la mort. En fait, si nous mourons physiquement tout en étant spirituellement morts, nous serons à jamais séparés de Dieu dans un lieu appelé enfer. C'est la mauvaise nouvelle de la Bible.

5Hébreux9:22.

6Galates4:4-6.

7Hébreux13:12,20-21.

8Philippiens3:20-21.

9VouspouveztéléchargergratuitementuneprésentationPowerPointd'uneprésentationdel'Évangileàl'adresse www.answersingenesis.org/go/defending-your-faith.Cliquezsurlelien«MessagedebasedelaBible»pourtéléchargercette présentation.

La bonne nouvelle est que Dieu nous aime et ne veut pas que nous finissions en enfer (Jean 3:16). Ainsi, Dieu le Père a envoyé Dieu le Fils, Jésus, dans le monde pour qu'il meure sur la croix et qu’il soit ressuscité des morts, afin que notre relation avec Dieu soit restaurée.

Maintenant, si nous nous repentons - si nous nous détournons de tous nos péchés (Actes 3:19) - et si nous recevons Jésus-Christ dans nos cœurs et dans nos vies – et accepter son pardon (Jean 1:12), nous passerons de la mort à la vie (en traversant le pont), et nous entrerons dans une relation avec Dieu tout en devenant une nouvelle création. Enfin, tous ceux qui se confient uniquement en Christ pour leur salut iront au ciel pour passer l'éternité dans une fraternité heureuse avec Dieu et avec ceux qui le connaissent.

C'est le message fondamental de la Bible. Puis-je vous demander…

• Où est-ce que vous vous trouvez sur ce dessin?

• Où aimeriez-vous donc vous trouver?

• Y a-t-il quelque chose qui vous empêche de prendre la bonne décision en ce moment?

## De l’apologétique pour qui?

Chaque chrétien a besoin de savoir pourquoi il croit et de comprendre le fondement de sa foi.

Qu'en est-il des incroyants? Quel est le rôle de l'apologétique pour les incroyants? Selon Josh McDowell, l’homme rejette Christ pour trois raisons:

• L’ignorance (il s'agit souvent d’une ignorance volontaire)

• L’orgueil

• Des problèmes d’ordre moral

Beaucoup de gens ont des doutes intellectuels sincères sur la véracité du christianisme. Le problème de ces gens réside dans l’ignorance de la foi chrétienne. Ces personnes ont donc besoin d’être confrontés à l’apologétique.

D’autres personnes émettent des objections intellectuelles pour justifier leur refus de croire. Mais en réalité, il se peut que ce soit l’orgueil ou une vie immorale que ces personnes refusent d’abandonner. Il faut identifier la vraie raison motivant ces personnes à rejeter Christ, les confronter à la réalité de leur péché et de leur orgueil et réfuter leurs objections intellectuelles. En général, une simple réfutation de leurs raisonnements leur permet de reconnaître la vraie cause de leur rejection du Christ. Pour cette raison, toute personne qui s’abrite derrière un raisonnement peut bien avoir besoin d’être mise en présence de l’apologétique, et ce, pour quelle que soit la raison cette objection a été soulevée.

## Questions de révision

(7) Quelles sont les trois raisons pour lesquelles les gens rejettent Christ?

(8) Pourquoi faut-il toujours renverser les raisonnements des sceptiques et même ceux qui sont apparemment solides?

## L’apologétique en action - La conversion de C.S. Lewis (1898-1963)

C.S. Lewis est né en Irlande, d’une famille chrétienne. Son arrière-grand-père était un ministre méthodiste et son grand-père de foi anglicane. Cependant, après la mort de sa mère du cancer, Lewis trouva que Dieu était cruel. Il s’était donc déclaré athée dès l'âge de treize ans.

Lewis se distingua par son érudition pendant qu’il étudiait la littérature à l'Université d'Oxford. Après l'obtention de son diplôme, il est devenu l'un des conférenciers les plus célèbres du Magdalen Collège à Oxford. Hugo Dyson et J.R.R. Tolkien, deux de ses meilleurs amis parmi les professeurs de la faculté étaient chrétiens. Les discussions tenues avec ces hommes et ses propres lectures ont poussé Lewis à reconnaitre le caractère absurde de l'athéisme du point de vue intellectuel.

Mais en 1929, Lewis admit la réalité de l'existence de Dieu et devint «le converti le plus réticent de toute l'Angleterre». À ce stade, bien que Lewis fût convaincu de la réalité du théisme («Dieu est Dieu»), il n'était pas encore chrétien. L’apologétique avait raison de l’intelligence de Lewis de l'existence de Dieu, mais l'Évangile n'avait pas encore conquis son cœur.

Deux ans plus tard, C.S. Lewis s'est soumis à Christ. Cette fois, non seulement Lewis accepta intellectuellement l’évidence de l'existence de Dieu, il expérimenta une véritable transformation dans son cœur. Il n'était donc plus un «converti réticent», mais un homme «surpris par la joie» qui suivait Jésus-Christ de tout son cœur.

Lewis est devenu l'un des écrivains chrétiens les plus prolifiques du XXe siècle. Il a écrit vingt-cinq livres traitant de nombreux aspects de la croyance chrétienne. À une époque de laïcité croissante, Lewis était un vrai apologète de la foi chrétienne.

La conversion de C.S. Lewis met en relief la relation entre l'apologétique et l'évangélisation. Après la mort de sa mère, Lewis avait des objections intellectuelles sur l'existence de Dieu. Il ne pouvait pas réconcilier l’idée de l’existence d’un Dieu d'amour avec la présence du mal et de la souffrance dans le monde. Il fallait que Lewis ait trouvé une réponse à ses questions avant que ses oreilles ne soient ouvertes à l'évangile.

L’apologétique conduisit Lewis au carrefour de l’admission de l'existence de Dieu, tandis que l'évangélisation l’amena vers une heureuse relation avec Dieu. Bien que la présentation de l’évangile soit généralement prioritaire, la conversion de C.S. Lewis montre que l'apologétique est parfois nécessaire pour préparer le terrain au profit de l'Évangile.

## Quelles sont les limites de l'apologétique?

L'apologétique en soi ne peut conduire personne à Christ. Dieu seul est capable d’ouvrir les yeux de ceux qui sont spirituellement aveugles. Mais le Saint-Esprit peut s’en servir comme instrument pour orienter la personne vers Christ. Nous devons donc prier Dieu pour qu’il utilise les informations que nous partageons avec les autres pour aider leurs yeux spirituels à s'ouvrir.

C'est la Parole de Dieu (plus tranchante qu’une épée) qui pénètre le cœur de l’âme déchue pour l’éveiller et le porter à prendre conscience de son besoin de Christ.10 Il est absolument nécessaire de défendre les Écritures en vue de porter les gens à se confier davantage dans ce qu’ils lisent dans laBible, mais il faut également garder àl’esprit que laBible s’authentifie elle-même.

Que veut dire «la Bible s’authentifie elle-même? Puisqu’elle est la Parole de Dieu, elle est vivante et puissante. La Bible communique à nos cœurs sa propre vérité. Et nos cœurs reconnaissent qu’elle est la vérité de la Parole de Dieu.

Le fait que la Parole de Dieu témoigne pour elle-même, plus d’un parviennent à croire en Christ sans avoir connu les arguments en faveur du christianisme. La vérité biblique les a convaincus bien avant qu’ils aient formulé des arguments intellectuels en rapport à leur foi.

À travers l’histoire, des chrétiens de toutes conditions sociales étaient disposés à mourir pour l'amour de l'Évangile. Certains d'entre eux étaient très instruits, mais d’autres étaient de parfait illettrés. Mais la foi des uns et des autres était inébranlable. D'où ont-ils pu tirer une telle confiance doublée d’une assurance? Pas nécessairement de leur aptitude naturelle ou des raisonnements intellectuels, mais de la révélation du Saint-Esprit adressée aux «yeux du cœur».11

Ilexistedeuxsortesdevisions :lavisioncharnelledesyeuxphysiquesetlavisionspirituelle à travers les yeux du cœur. La plupart des gens savent que la Bible est la Parole de Dieu du fait que Dieu leur révèle sa gloire quand ils la lisent eux-mêmes ou entendent quelqu’un d’autre la lit.

## Le témoignage d'un pasteur en Philippine

Ce pasteur vivait dans les régions montagneuses de Philippine. Né dans une tribu païenne, son père était le «prêtre» qui s’occupait des rituels démoniaques de la tribu. Mais un jour, ce jeune homme reçut un exemplaire du Nouveau Testament traduit dans sa langue maternelle. Il se mit à le lire sans pouvoir déposer le livre.

10Hébreux4:12 111Corinthiens2:14;Éphésiens1:19 Même s'il ne pouvait pas l’expliquer il savait que ce qu’il lisait dans le livre était totalement vrai. Lorsqu’il lisait l'histoire de la crucifixion de Jésus pour la première fois, il en pleurait amèrement. «Pendant que je lisais», dit-il, «j'ai eu l'impression que mon âme était toute nue, c’est alors que j'ai demandé Dieu de m’accorder son salut. Après cela, je me suis senti complètement purifiée.»

## Comment Dieu révèle-t-il sa gloire?

John Piper présente une liste de moyens par lesquels Dieu accorde la vue spirituelle aux hommes.12 Selon John Piper :

## Dieu révèle sa gloire par la création

L'apôtre Paul a écrit que «les perfections invisibles de Dieu, sa puissance éternelle et sa divinité, se voient comme à l'œil, depuis la création du monde, quand on les considère dans ses ouvrages. Ils sont donc inexcusables». On a tous reçu une vision spirituelle de la gloire de Dieu par le monde qu'il a créé. Nous sommes en effet inexcusables.13 Le fait d’expliquer aux gens comment l'œuvre de Dieu se manifeste dans la création est une forme d'apologétique.

## Dieu révèle sa gloire dans la personne et le sacrifice de Jésus-Christ

Pour ceux qui sont disposés à recevoir le Christ, Dieu ouvre surnaturellement les yeux de leur cœur afin qu’ils puissent voir sa gloire et soient convaincus de ce que Dieu révèle sur sa personne.14

Dieu s'est révélé à tous les hommes. «La grâce de Dieu, source de salut pour tous les hommes, a été manifestée.»15 Malheureusement, la plupart des hommes rejettent sa grâce et préfèrent l’aveuglement. Les hommes et les femmes qui refusent de le voir deviennent de plus en plus aveugles. Mais à tous ceux qui désirent de le contempler, Dieu leur révèle de plus en plus sa gloire et sa grâce salvatrice.

► Lisez Matthieu 13:13 et Jean 9:39. Comment est-il possible de voir et de ne pas voir, d'entendre et de ne pas entendre? Discutez de vos réponses entre vous.

## Dieu révèle sa gloire à travers l'Évangile

Dans 2 Corinthiens 4: 6, Paul fait une étonnante déclaration!

12CetexteestadaptédusermondeJohnPiper,«GloireparticulièredeDieu:CommentnoussavonsquelaBibleestvraie», prêchéàHouston,auTexas.http://www.desiringgod.org/messages/gods-peculiar-glory.

13Psaume19;Romains1:19-21 14Éphésiens1:19 15Tite2:11 Car Dieu, qui a dit: La lumière brillera du sein des ténèbres! a fait briller la lumière dans nos cœurs pour faire resplendir la connaissance de la gloire de Dieu sur la face de Christ.

De même que Dieu a dit au commencement: « Que la lumière soit », il commande à la lumière spirituelle de briller si vivement dans le cœur réceptif que ce dernier a la certitude de l’évidence de Jésus et de l'Évangile. Dieu parle à travers l'Évangile pour se révéler à tous ceux qui cherchent à le connaitre.

## Dieu révèle sa gloire à travers la vie et le témoignage des croyants

On vient de lire que «la grâce de Dieu, source de salut pour tous les hommes, a été manifestée». Cette déclaration de Paul est précédée d’une autre aussi surprenante. Paul, écrivant àTite,un jeune pasteur de l'île de Crète, luirecommande d’enseigner aux chrétiens l’obligation de vivre pieusement « afin de faire honorer en tout la doctrine de Dieu notre Sauveur.»16 La vie et le témoignage des croyants rendent l'Évangile attrayant. Dieu parle aux cœurs des non-croyants à travers la vie des chrétiens qui lui sont fidèles. La vie sainte des croyants chrétiens est un important aspect de l’apologétique.

## Le témoignage d'un croyant chinois

David adopta un style de vie athée dès sa jeunesse. Mais en tant que jeune homme en quête de paix intérieure, il se mit à expérimenter différentes religions. Il se convertit au bouddhisme, mais il n’y trouva aucune satisfaction. Plus tard, il étudia les écrits de Confucius, mais cela ne lui apporta pas la paix intérieure non plus.

À un moment donné, David tenta d'étudier la Bible. Mais, quand il fut arrivé à l'histoire du déluge, il ferma la Bible avec colère. L'idée d’un Dieu détruisant la terre par une inondation d’une dimension planétaire le révolta. David déclara: «J'étais déterminé à ne jamais devenir chrétien! Je ne pourrais jamais croire en un dieu vengeur qui déversait la mort et la destruction sur les hommes. »

Des années plus tard, David assistait à un cours d'anglais dans une université chinoise. Le professeur était un jeune chrétien de nationalité américaine.

« Ce jeune professeur faisait preuve de beaucoup de prudence dans la communication de l’Évangile, déclara David, car, il savait qu'il était surveillé par les autorités. Il parlait donc rarement de sa foi en salle de classe, même si nous savions tous qu'il était chrétien. Mais c'était la joie émanant de son être qui me captivait! Je n'avais jamais rencontré une personne aussi joyeuse! On le voit souvent sur le campus jouer de la guitare et chanter, et il semblait tellement en paix. Je voulais savoir par tous les moyens d'où il obtenait cette paix.

16Tite2:10 «Un jour, je l’ai suivi dans son appartement et là dans un chinois peu correct, il me présenta le plan de salut. D'une manière ou d'une autre, pendant qu'il me lisait la Bible, je crus instantanément au message, et je sus que quelque chose de miraculeux et de merveilleux m'était arrivée. Je sentis que le monde entier avait radicalement changé! Je regardai par la fenêtre de l'appartement et je vis les fleurs comme si c'était la première fois. Ce fut comme si elles brillaient. Puis je réalisai que ce n'était pas le monde qui avait subi un changement, mais mon cœur!

Dieu se sert de la vie d'un chrétien pour révéler sa gloire au cœur affamé de David. Ce jeune professeur chrétien « a honoré la doctrine de Dieu » par sa vie chrétienne qui rayonnait de joie.

## Questions de révision

(9) Qui peut ouvrir les yeux de ceux qui sont aveuglés spirituellement?

(10) Le Saint-Esprit peut-il se servir de l'apologétique pour porter certaines personnes à croire en Christ?

(11) Qu’entend-on par l’affirmation que les Écritures s’auto-authentifie?

(12) Citez quatre moyen par lesquels Dieu révèle sa gloire aux yeux spirituels du cœur.

## Conclusion

Jia alla vers Li, et lui dit: «Puis-je vous parler un instant? Je pense avoir une réponse à votre question sur la différence temporelle remarquée en Marc et Jean en rapport à la crucifixion.

Étonné, Li objecta : «À ce qu’il parait, vous êtes particulièrement intéressée par ce livre pour vous donner la peine d’aller chercher une réponse à ma question? J’ai cru que les chrétiens n’aimaient pas trop les questions! Je pensais qu’ils préféraient d’ignorer volontairement la vérité. Mais je vous écoute. Qu'avez-vous trouvé? »

Jia lui fit part d’une découverte pendant une étude sur ces passages de Marc et de Jean dans un commentaire biblique. La question de Li, comme de nombreuses autres questions sur la Bible, peut être résolue facilement juste en considérant le contexte historique du texte. Jia continua pour dire: «L'évangile de Marc a été écrit dans l’intervalle des années 45 et 65 de notre ère. Durant cette période, le peuple juif utilisa son propre système de comptage du temps. Dans ce système, le jour commençait à 6 heures du matin. Marc a probablement utilisé le système juif dans son évangile. Quand Marc 15:25 dit que Jésus a été crucifié à la troisième heure du jour, cela signifie qu'il a été crucifié à 9: 00 a.m.»

« C'est ce que j'ai dit, interrompit Li, pour Marc c’est 9: 00, mais Jean dit 12: 00. L'un d'entre eux a surement tort! »

Jia sourit et lui dit calmement: «Jean n'a jamais dit que la comparution de Jésus devant Pilate a eu lieu à midi, il dit que c'était la sixième heure. Jean a écrit son évangile des décenniesaprèsqueMarceutécritlesien. IlsetrouvaitprobablementàEphèse,unecolonie romaine, pendant la rédaction de son évangile. Or l’influence romaine était considérable à cette époque, surtout dans le monde des Gentils. La journée, d’après le système romain, commençait à minuit. Donc, si Jean utilisait le système romain, dans Jean 19:14, la « sixième heure » correspond à 6:00 a.m. »

«Ces deux évangiles relatent l'histoire du procès et de la crucifixion de Jésus. Jean nous montre que Jésus fut condamné par Pilate à 6 heures du matin (sixième heure) après un procès nocturne. Un tel procès n'était même pas légal! Jésus fut condamné injustement. Ensuite, Marc montre que le verdict de Pilate fut exécuté trois heures plus tard. Jésus fut crucifié effectivement à 9:00. Cher ami, il ne fut pas crucifié à cause d’une faute quelconque qu’il ait commise, car même Pilate a déclaré: «Je ne trouve en lui aucun crime.» Mais Jésus fut crucifié pour vos péchés et les miens. Il est mort pour que vous et moi puissions vivre éternellement. »

## Devoir

(1) L’apologétique et l’intelligence. L’étudiant subira un test basé sur les questions de révision de la première leçon au début du prochain cours. Il devra travailler ces questions en prévision à ce test.

(2) L'apologétique et l’émotion. Remerciez le Seigneur de s'être révélé à vous. Remerciezle aussi pour avoir éliminé les obstacles qui obscurcissaient votre intelligence à la vérité. Dans ce même état d’esprit de reconnaissance, ayez en vue une personne dont la vie a été pour vous un témoignage du christianisme authentique. Écrivez ou appelez-la pour lui exprimer vos appréciations.

(3) L’apologétique et l’action. Approchez-vous d’un incroyant et essayez de découvrir sa vision du christianisme. Posez-lui cette question: «Quelles sont les raisons pour lesquelles vous n'êtes pas chrétien?» Ne discutez pas, mettez-vous plutôt à l’écoute en vue de discerner la cause de son incrédulité. Demandez-lui s'il est disposé à examiner les arguments en faveur de la foi chrétienne et à continuer cette conversation avec vous pendant que vous poursuivez ce cours.Prenez des notes sur cette conversation et partagezles avec la classe lors de la prochaine réunion.

## Leçon 1 Questions de révision

(1) Comment définissez-vous l'apologétique chrétienne?

(2) Pourquoi dit-on que l'apologétique est cruciale pour la pré-évangélisation?

(3) Pourquoi dit-on que l'apologétique est cruciale pour l’après évangélisation?

(4) Quel est le verset du Nouveau Testament démontrant la nécessité de l’apologétique? Citez ce verset.

(5) Quelles sont les trois questions sur l'apologétique répondues dans 1 Pierre 3:15?

(6) En partageant votre foi, lequel l'apologétique? Pourquoi?

(7) Quelles sont les trois raisons pour lesquelles les gens rejettent Christ?

(8) Pourquoi faut-il toujours renverser les raisonnements des sceptiques et même ceux qui sont apparemment solides?

> devrait être prioriser, l'Évangile ou

(9) Qui peut ouvrir les yeux de ceux qui sont aveuglés spirituellement?

(10) Le Saint-Esprit peut-il se servir de l'apologétique pour porter certaines personnes à croire en Christ?

(11) Qu’entend-on par l’affirmation que les Écritures s’authentifie elle-même?

(12) Citez quatre moyens par lesquels Dieu révèle sa gloire aux yeux spirituels du cœur.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('95fe3515-27fb-55bf-9665-8fde060da6ff:3', '95fe3515-27fb-55bf-9665-8fde060da6ff', 3, $bl$Leçon 2 Des fausses allégations à réfuter$bl$, $bl$## Instructions

• Qu’un test basé sur les questions de révision de la leçon 1 soit proposé.

• Que chaque étudiant résume brièvement la conversation tenue dans le cadre du devoir «l’apologétique et l’action» de la leçon 1.

• Les étudiants auront à mémoriser 2 Corinthiens 10: 4-5.

• Que la classe réfléchisse sur les questions marquées du signe ►.

• Il faut poser les questions de révision pendant la leçon et à la fin du cours.

## Introduction

«Jia,je dois vous poser une question!»Jia se tournaet vit Liplein d’enthousiasme luifaisant signe de la main depuis son appartement. Jia commença à se demander: «Puis-je vraiment répondre à ses questions? Je suis moi-même chrétienne depuis peu. Et s'il me faisait commencer à douter de ma nouvelle foi?»

Mais Jia croyait que les chrétiens devaient être toujours prêts à se « défendre devant quiconque vous demande raison de l’espérance qui est en vous».17 Alors, elle sourit et demanda: «Quelle est votre question, Li?»

«La semaine dernière, vous m’avez expliqué la différence existant entre Marc et Jean. J'avoue que la réponse était plutôt convaincante! Je n'ai jamais eu vent de cette différence de système de comptage de temps. Mais comment pouvez-vous prouver que l'histoire de Jésus est authentique? Peut-être que tout ceci n’est que le fruit d’une invention! Je suis un homme moderne. Je cherche des preuves scientifiques avant de croire en quoi que ce soit. Prouvez-moi scientifiquement que la crucifixion, l’ensevelissement et la résurrection de Jésus avaientréellement eu lieu,et je pourrais ensuite devenir uncroyant! »

Dans cette leçon, on aura à analyser quatre fausses conceptions très répandues sur le christianisme. De nombreux non-chrétiens, et même certains chrétiens, admettent pour vraies ces quatre allégations qui vont être discutées dans cette leçon. Même si elles sont fausses, elles peuvent constituer un obstacle majeur pour le non-chrétien dans sa tentative de comprendre l'Évangile. Il faut donc les réfuter puisqu’elles constituent des obstacles à la foi.

171Pierre3:15

## Fausse allégation #1: Il faut prouver le christianisme par des méthodes scientifiques

Certains incroyants ne tolèrent pas le christianisme puisqu’il est impossible de prouver son authenticité par des méthodes scientifiques.

Pour mieux saisir les faiblesses de cette assertion, il faut comprendre en fait ce que l’on entend par «méthode scientifique». Une méthode scientifique est un outil de vérification d’une hypothèse, pouvant être expérimenté de manière répétée dans un environnement contrôlé avec enregistrement de données. Pour qu’une méthode soit dite scientifique, le résultat obtenu doit nécessairement être le même dans toutes les conditions d’expériences similaires.

Est-il possible de prouver par la méthode scientifique l’existence de la gravité?

Certainement! Si on lance dans les airs une pierre à vingt reprises, le résultat sera: «Vingt fois sur vingt, la pierre chute directement au sol.» Par conséquent la gravité existe.

Est-il possible de prouver par la méthode scientifique la crucifixion, l’ensevelissement et la résurrection de Jésus? Non! Car il s’agit d’un événement historique non renouvelable en laboratoire. Il est impossible de reproduire la crucifixion et l’ensevelissement de Jésus, et d’envisager une autre résurrection de sa part!

En effet, les agnostiques qui insistent sur le fait que les événements historiques doivent être prouvés avec la méthode scientifique confondent deux types de preuves très différents. L’usage de la méthode scientifique proprement dite pour la validation des événements historiques est absurde puisque ces derniers ne peuvent être reproduits. Mais pour étayer la véracité des événements historiques, on se sert d’un autre type de méthode surnommé la méthode juridico-historique.

La méthode historique vise la recherche des preuves tangibles disponibles sur un événement. Elle prend en compte:

• Les témoignages écrits

• Les témoignages oraux

• Les évidences physiques

Imaginons que nous essayions de déterminer si le président Mao Tse-tung était bien vivant en 1972. Ce n'est pas une question d’ordre scientifique, elle est plutôt d’ordre historique. Dans ce cas, pour prouver l'existence du président Mao, il faut faire appel à la méthode historico-légale. Il faudra prendre en considération:

## Des témoignages écrits

• Est-ilpossible de trouver des documents écrits en 1972 faisantréférence au président Mao?

• Les biographies de personnesayantconnu Maoracontent-elles deshistoires de 1972?

## Des témoignages verbaux

• Est-il possible de trouver quelqu'un affirmant: «J'ai rencontré Mao Tse-tung en 1972»?

• Est-il possible de trouver des discours prononcés en 1972 par le président Mao?

## Des évidences physiques

• Y a-t-il des photos du président Mao datant de 1972?

► Avant de lire le paragraphe suivant, discutez des types de preuves juridico-historiques que vous rechercheriez pour la vie de Jésus de Nazareth.

Appliquons pour Jésus de Nazareth ce test qui vient d’être utilisé pour le président Mao.

## Témoignage écrit

• Peut-on trouver des documents écrits faisant référence à Jésus?

Josèphe, historien juif, a fait référence à Jésus dans ses Antiquités, une histoire écrite au premier siècle.

• Existe-t-il des biographies écrites par des gens qui le connaissaient?

Les quatre évangiles forment une biographie historique de Jésus. Les évangiles de Matthieu et Jean ont été écrits par ses propres disciples. Marc rapporte les souvenirs de Simon Pierre. Luc était un savant avisé qui enquêtait sur tous les faits relatés dans son évangile.18

## Témoignage verbal

Un centurion romain a témoigné: «Cet homme était vraiment le Fils de Dieu!»19

Les évangiles rapportent au détail près certains discours de Jésus. Certains d'entre eux sont très longs, tels que le Sermon sur la montagne. Ce témoignage oral est devenu un témoignage écrit dans les évangiles.

## Évidence physique

Thomas, un homme qui n'acceptait pas le témoignage des autres disciples, toucha les mains de Jésus et s'écria: «Mon Seigneur et mon Dieu!20

Jacques, un frère de Jésus, qui ne croyait pas à son message pendant son ministère terrestre, devint croyant lorsqu'il vit le Seigneur ressuscité.21

18Luc1:1-4 19Marc15:38 20Jean20:28 211Corinthiens15:7 Le christianisme est unique parmi les religions du monde. Il existe peu de preuves sur la vie de Mohammad ou de Bouddha. Il est impossible de prouver que ces religions sont authentiques ou fausses selon la méthode historico-légale. Mais il est possible de prouver que le christianisme est authentique avec cette même méthode utilisée pour justifier l’existence de tout autre personnage historique.

La science est-elle utile pour l'apologétique chrétienne? Certainement. Les faits scientifiques soutiennent la vérité de la Bible. Mais même s’ils se révèlent utiles dans ce sens, seul la méthode historico-légale peut en effet examiner les évidences relatives à la mort et la résurrection de Jésus.

Si un non-chrétien vous demande de prouver le christianisme avec une méthode scientifique, faites-le comprendre que les événements non renouvelables tels que la naissance et la mort d'une personne, sont prouvés non par la méthode scientifique, mais par la méthode historico-légale. Montrez-lui les preuves juridiques et historiques de la vie de Jésus-Christ. Cela peut bien éliminer quelques obstacles sur la voie menant au salut.

## Questions de révision

(1) Quels sont les éléments clés de la méthode scientifique?

(2) Quelle méthode devant être utilisée pour justifier des événements historiques?

(3) Quels sont les trois types de preuves qui sont pris en considération par la méthode historique-juridique?

## Fausse allégation#2:Le christianisme doitêtre prouvé avecunecertitude absolue

Une deuxième fausse conception à réfuter par l’apologète est la suivante: «Je ne peux accepter le christianisme que s'il existe suffisamment de preuves confirmant avec une certitude absolue que cette religion est la vraie.»

► Avant de lire le paragraphe suivant, comment réagiriez-vous à cette fausse conception? Cette déclaration semble-t-elle raisonnable?

Durant une discussion sur la question, quelqu'un a-t-il évoqué l’impossibilité de prouver un événement historique avec une certitude absolue? C'est une excellente remarque. Puisque l’événement se produisit dans le passé et que personne n’y était présent, on ne peut donc rien prouver avec une certitude absolue.

Si on considère en exemple les faits historiques suivants:

• En 49 av. J.-C., Jules César franchit le Rubicon pour se rendre à Rome. Est-il possible de le prouver à 100%? Non. Car personne ne peut remonter le temps pour espionner César. Mais aucun historien ne nie cet événement historique. Les historiens sont d’avis que Jules César avait bien franchit le Rubicon car il existe suffisamment de preuves juridico-historiques pour soutenir la véracité de cet événement.

• En 1789, George Washington devint président des États-Unis. Est-il possible de la prouver avec une certitude absolue? Non. Car il est impossible pour quiconque d’aller assister personnellement à son inauguration à Washington. Mais aucun historien ne nie l’historicité de cet événement.

• En 1917, le tsar Nicolas II abdiqua du trône de Russie. Est-il possible de le prouver avec une certitude absolue? Non. Car il est impossible de remonter jusqu’a ce jour historique pour assister à l'abdication du tsar Nicolas II. Mais aucun historien ne nie l’historicité de cet événement.

On ne peut pas prouver les événements historiques avec certitude. On procède par contre à la collecte des données jusqu'à ce que l’on dispose suffisamment de preuves pour prendre une décision à propos de ce qui s'est passé. Même devant un tribunal, le procureur n'a pas besoin de fournir une preuve absolue. Il n’a qu’ à convaincre le jury hors de tout doute raisonnable qu'un crime a été commis.

C'est ainsi que fonctionne la vie de tous les jours. Les décisions quotidiennes sont généralement prises sur la base des preuves suffisantes et non absolues.

En tant qu’apologiste chrétien, il n’est pas nécessaire de «prouver le christianisme avec une certitude absolue».Il faut plutôt démontrer qu’ilexiste suffisamment de preuves pour croire en la vérité de la foi chrétienne. Les preuves historiques du christianisme ne sont pas absolues, mais elles sont suffisantes.

► Débat: S’il est impossible de prouver avec une certitude absolue la véracité du christianisme, cela implique-t-il également l’impossibilité de savoir avec certitude si le christianisme est vrai?

Il ne faut pas croire qu’il est impossible de savoir si christianisme est crédible! Il y a une différence entre la certitude absolue et la justification absolue.

Permettez-moi de vous présenter une illustration. On est le septembre Je sais parfaitement ce que j'ai eu déjeuner. J'ai eu des fraises, un peu de céréale et une tasse de café. Je le sais. Mais je ne peux pas vous le prouver, car vous n’étiez pas avec moi, et je n’avais pas pris de photo en évidence. Donc, même si j’en ai la certitude, je ne peux pas le prouver.

Il est possible de savoir avec une certitude absolue que le christianisme est vrai. Lorsque vous vous mettez à analyser les preuves concernant l’authenticité du christianisme et faites le pas de la foi nécessaire pour accepter Christ, le Saint-Esprit confirmera dans votre cœur que ce que vous croyez est absolument vrai. Vous vivrez et agirez comme si vous aviez une preuve absolue, car vous avez des raisons suffisantes pour vous y engager sans aucune réserve. C’est ce qu’on appelle la certitude morale. Il est totalement possible de savoir avec certitude que la foi chrétienne est vraie, même s’il n’est pas toujours possible de la prouver à 100%.

> Il y a suffisamment de preuves pour que la foi chrétienne puisse convaincre quiconque ne s'y oppose pas. Mais il n’y en a pas assez pour amener dans le simple royaume de Dieu ceux qui n’y viendront pas. au petit Blaise Pascal, Philosophe et homme de science français

## Fausse allégation #3: Toute vérité est relative

Il est commun d’entendre dire aujourd'hui que: «Toute vérité est relative.» En d'autres termes, la croyance d’un individu particulier n’a de valeur que pour lui.

Prenons le cas de la présence d’un verre de poison sur votre bureau, et que vous êtes assoiffé. Puis, en entrant dans la pièce, vous buvez de ce verre, croyant qu’il contenait de l’eau. Même si vous croyiez sincèrement que le contenu du verre était de l’eau potable, vous en tomberiez malade. Le fait de croire en quelque chose ne le rendpas nécessairement vrai.

La vérité reste la vérité indépendamment des croyances. Croire que le poison est de l'eau potable n’y change rien. La vérité n'est donc pas relative.

D’ailleurs, l'affirmation «toute vérité est relative» se révèle contradictoire. C’est une déclaration absolue qui fait l’apologie de l’inexistence de déclarations absolues. De fait, si toute vérité est relative, l'affirmation «toute vérité est relative» est aussi relative! Considérez cette conversation fictive entre un chrétien (Thomas) et un agnostique (Aldous).

Aldous: «L'Évangile peut être vrai pour vous. Mais il ne l’est pas pour moi.

Thomas: « Alors toute vérité est relative? »

Aldous: «Oui! Absolument. »

Thomas: «Vous dites que rien n'est absolu. Par conséquent, la vérité n’est pas universelle? »

Aldous: « C'est vrai! Le christianismepeut être vraipour vous,sans l’êtrepour moi. »

Thomas: «C'est très intéressant! Vous êtes en train de me dire avec certitude que rien n'est absolu. Mais sur la base de votre affirmation, vous venez de prouvez que vous avez tord, même si vous avez raison! »

Avez-vous bien compris? C'est de la pure absurdité. Il est impossible que rien ne soit vrai dans tous les cas ; tandis que la déclaration «rien n’est absolu» se veut être absolue. Cela n’a pas de sens.

## Questions de révision

(4) Pourquoi dit-on qu’il est impossible de prouver un événement historique avec une certitude absolue?

(5) Lorsqu’on n’est pas en mesure de prouver quelque chose avec une certitude absolue, mais que l’on dispose suffisamment de preuves quiinspire une sorte de conviction intérieure sur son authenticité (et que l’on est prêt à vivre selon cette conviction), on a dans ce cas une ___________ __________________.

(6) L'idée que toute vérité est relative est ________________________. Elle n’a donc pas de sens.

## Fausse allégation #4: La sincérité est plus importante que la vérité

Cette fausse affirmation se lie à la précédente. L’idée sous-jacente est la suivante : «Aussi longtemps que votre conviction est sincère, votre croyance importe peu, ainsi que l’objet de cette confiance. L'important est que vous croyiez en quelque chose.»

► Que répondriez-vous à celui qui a une telle conception?

Ceux quicroient àla troisième fausseallégation (Toute vérité est relative) adhèrent souvent à la quatrième. Cependant, nous avions vu que le fait de croire que le poison était de l'eau n’y changea rien pour autant. Le fait de croire en quelque chose ne le rend pas nécessairement vrai. Et c’est bien plus important dans le domaine du salut. Il ne suffit pas de croire que l’on est sauvé ; et ce, peu importe le degré de sa sincérité. Ce en quoi nous croyons qui est en fait l’objet de notre foi fait toute la différence.

L'objet de notre foi est en effet d’une importance capitale. Illustrons concrètement cette vérité. Imaginez deux personnes (Thomas et Aldous) debout au bord d'une falaise. Thomas dit: « Je dois trouver un pont solide me permettant de passer à l’autre bord. » Aldous déclare: « Tant que ma foi dans le pont soit sincère, la solidité ne compte pas.» Lequel d’entre eux selon vous aura la chance de traverser la vallée en toute sécurité?

Iln'y a qu'une seule personne quipuisse sauver l’humanité: Jésus-Christ. Nous devons faire confiance à lui seul. Ce serait pour notre plus grand malheur si nous faisons confiance à quelqu'un ou à quelque chose qui soit incapable de nous sauver; et ce, peu importe le degré de notre sincérité.

Nous ne sommes pas sauvés par notre foi, mais par Jésus-Christ en qui cette foi est placée. Nous sommes sauvés par la grâce de Christ par le moyen de la foi.22 Le salut vient de Jésus seul.

Par ailleurs, ce n'est même pas l’intensité de la foi en soi qui nous sauve, mais plutôt l'objet de cette foi. Prenons le cas de deux personnes : Abdul, un musulman très attaché aux enseignementsde Mohammadet Nabeel,un chrétien dont lafoiest encore faible.Même si la foi de Nabeel est faible, elle repose toutefois sur la vérité.

► Lequel reçoit donc la rémission de ses péchés: Abdul avec sa foi solide en Mohammad, ou Nabeel avec sa faible foi en Christ (la réalité)?

22LireÉphésiens2:8-9 Le chrétien est le seul à avoir été sauvé, même si sa foi était inférieure à celle de l’autre. Pourquoi? Parce qu'il avait foi en la bonne personne.

Certains disent que les adeptes de n'importe quelle religion seront sauvés pourvu qu’ils soient sincères. Dès qu’ils ont l’assurance d’être sur la bonne voie, ils arriveront à destination. Voyons comment cela fonctionne.

Croire que telle ou telle route me mènera quelque part ne signifie pas pour autant que je vais y arriver. Je dois être sur la bonne voie. De même, croire que je vais au paradis ne signifie pas que cela me mènera là-bas. Je dois vraiment être sur la voie menant au ciel. Le livre des Proverbes contient cet avertissement: «Telle voie paraît droite à un homme, mais son issue, c'est la voie de la mort.»23 Jésus a dit: «Je suis le chemin ... Nul ne vient au Père que par moi» (Jean 14: 6). Toute autre voie autre que Jésus ne nous mènera pas au ciel.

## Questions de révision

(7) Il ne suffit pas de croire, mais il faut faire confiance à la bonne __________.

(8) Citez les quatre fausses allégations ayant rapport à l'apologétique qui ont été étudiées dans cette leçon, et réfutez-les brièvement.

## L’apologétique en action - La conversion de Josh McDowell (1939-)

Lorsqu’il était encore adolescent dans le Michigan, Josh McDowell24 était en quête d’une réponse à trois questions cruciales: Qui suis-je? Pourquoi suis-je ici? Où vais-je?

Josh cherchait des réponses à ces questions à l'église, mais il ne les a pas trouvées. Il se mettait à chercher auprès de ses éducateurs, mais il constata que les professeurs et les camarades de classe ne pouvaient lui répondre non plus. Puis Josh se tourna vers les festivités nocturnes pour en trouver des réponses, mais il comprit bien vite que l’excitation de ces soirées était éphémère, et en fin de compte tout était confusion quant au but de sa vie et à son avenir.

L’entourage de McDowell pensait qu'il était un jeune homme très heureux, mais il était complètement insatisfait dans son for intérieur. Entre-temps, il identifia un groupe d'étudiants et d'enseignants qui étaient très heureux et qui jouissaient apparemment d’une paix profonde.

Un jour, Josh décida de dialoguer avec ces étudiants. Mais lorsqu’ils firent mention de leur foi en Dieu, il se moqua d’eux en disant: «Le christianisme est l’apanage des gens faibles. L’intellectuel ne peut pas vraiment y croire.» Cependant, il fut si impressionné par ces gens qu'il demanda à une étudiante: «Pourquoi êtes-vous si différente de tous les autres étudiants et professeurs sur ce campus? Qu'est-ce qui a provoqué ce changement dans

23Proverbes14:12 24Adaptédehttps://www.cru.org/us/en/how-to-know-god/my-story-a-life-changed/my-story-josh-mcdowell.html votre vie?» La réponse fut un vrai choc pour McDowell. L’étudiante lui répondit: « Jésus- Christ. »

Lorsque Josh McDowell fit valoir qu'il ne pouvait pas croire en Jésus, son amie lui invita à mener une étude sur les propres revendications de Jésus-Christ, à savoir: il est le Fils de Dieu; il vivait comme un vrai homme sur la terre; il est mort sur la croix pour les péchés de l'humanité; il a été enseveli et ressuscité trois jours après; et il vit encore et peut changer la vie d'une personne aujourd'hui.

McDowell accepta ce défi en vue de prouver que le christianisme est une arnaque. En tant qu’étudiant en droit, les méthodes d’analyse des preuves ne lui étaient pas étrangères; il se mit donc à étudier la Bible dans l’optique de découvrir des preuves soutenant le caractère faussaire du livre sacré.

Après avoir consacré des mois à l’étude des arguments bibliques, Josh fit une découverte qui transforma complètement sa vie. Il découvrit que l'Ancien et le Nouveau Testament étaient comptés parmi les documents antiques les plus fiables. Il fut donc confronté à de difficiles questions: «Jésus était-il plus qu'un charpentier? Était-il vraiment le Fils de Dieu?» Enfin de compte, McDowell conclut que Jésus était bien le Fils de Dieu.

Dès que l’intelligence humaine se plie devant la vérité de l'évangile, il reste à la personne de régler la question du cœur. Même après avoir reconnu que la Bible est purement vraie, McDowell n'était toujours pas disposé à accepter Christ comme son Seigneur. Une double raison motivait cette réticence: les plaisirs et l’orgueil.

En fait, McDowell savait que le fait de devenir chrétien allait ruiner sa vie de fête et l'obligerait à en céder le contrôle à Dieu. McDowell a déclaré: «J'étais un champ de bataille ambulant. Ma raison me persuadait de la crédibilité du christianisme, mais ma volonté y résistait avec toute l'énergie qu’elle pouvait mobiliser.»

Il luttait également contre l’orgueil. Il avait conclu que si l'Évangile était vrai, toutes ses croyances antérieures étaient fausses. Il semblerait que McDowell affrontait aux mêmes difficultés que C.S. Lewis. Cependant, après des mois de lutte, Josh McDowell se convertit au christianisme.

Dès lors, la vie de McDowell fut transformée. L’apologétique avait renversé les barrières intellectuelles à la foi. Puis, le Saint-Esprit l’a amené sur le sentier de cette foi. En tant que chrétiens, il faut utiliser l'apologétique pour amener les incroyants à l’endroit où ils sont disposés à entendre la voix de Dieu.

## Conclusion

Jia écoutait avec attention la question de Li: « Pouvez-vous me prouver la mort et la résurrection de Jésus en utilisant la méthode scientifique? » Elle se souvint que « les armes avec lesquelles nous combattons ne sont pas charnelles ; mais elles sont puissantes, par la vertu de Dieu, pour renverser des forteresses ».25 Elle fit une courte prière et implora Dieu de lui rendre capable de communiquer son message en vertu de sa puissance.

Jia répondit: «Li, permettez- moi de vous poser une question. Vous connaissez très bien l'histoire chinoise, n’est-ce-pas? Si vous répondez à ma question, je serai prête à répondre à la vôtre. Etes-vous d’accord?» Li était sûr de pouvoir répondre à la question de Jia, alors il répondit avec confiance: « Bien sûr que oui! »

Jia a dit: «J'ai des doutes sur Sun Yat-sen. Nos livres d'histoire laissent entendre qu'il est le fondateur de la République de Chine. On l'appelle même le «père de la nation». Mais pouvez-vous me prouver scientifiquement et avec une certitude absolue que Sun Yat-sen était un personnage historique?

Li se mit à rire, tout en disant : «Quelle question dépourvue de sens! Bien sûr, Sun Yat-sen est un personnage historique! C'est facilement démontrable. Il suffit de trouver un journal de 1925, et il vous indiquera la date de décès du président Sun.»

Jia l'interrompit avec un sourire: «Non, non, non! Rappelez-vous que vous avez demandé une preuve scientifique. Cela implique que vous devez « reproduire l’expérience plusieurs fois tout en enregistrant les résultats». J'attendrai ici pendant que vous vous débrouillez à faire renaître Sun Yat-sen!

« Ce n'est pas juste », bafouilla Li. «Il est impossible de reproduire la vie de Sun Yat-sen, mais nous savons pertinemment qu'il a vécu! Nous disposons des récits de témoignages écrits par ses contemporains, des discours mis par écrit par des gens qui l'ont entendu parler, et même des photographies du président Sun. Vous ne pouvez pas ignorer ces preuves juridico-historiques, n'est-ce pas?

« Vous avez raison,» dit Jia. «Je crois que Sun Yat-sen a vécu. Bien que Je ne sois pas en mesure de le prouver scientifiquement, il existe quand bien même de solides preuves sur sa vie. C'est la même raison qui me pousse à croire en la crucifixion, l’ensevelissement et la résurrection Jésus. Les évangiles ont été écrits par des gens qui le connaissaient effectivement,telqueMatthieuquia mitparécritsessermons.Etmêmecertainssceptiques notoires étaient devenus croyants quand ils ont vu de leurs propres yeux les preuves physiques de la résurrection.

«L’Évangile atteignit la Chine à travers l’Inde. Il a été apporté depuis l’Inde par un apôtre de Jésus dénommé Thomas. Li, vous me rappelez bien Thomas ! Il fut surnommé « Thomas l’incrédule» parce qu'il avait dit: « Si je ne vois dans ses mains la marque des clous, […], je ne croirai point.»26 Li, il y a 2000 ans de cela que Thomas avait les mêmes doutes que vous avez maintenant. Mais il ouvrit son esprit à l'évidence - et sa vie fut transformée pour toujours. La même chose peut vous aussi arriver. Les preuves sont enregistrées dans les

252Cor.10;4 26Jean20:25 évangiles. Lisez-les et laissez Dieu vous parler, et vous trouverez de bonnes raisons de croire. »

## Devoir

(1) L’apologétique et l’intelligence: L’étudiant subira un test basé sur les questions de révision de la deuxième leçon au début du prochain cours. Il devra travailler ces questions en prévision à ce test.

(2) L’apologétique et l’émotion: Priez en faveur de l'incroyant avec qui vous avez parlé la semaine dernière. Priez pour que Dieu lui ouvre les portes de la vérité et vous habilite à lui fournir des réponses lorsque vous lui parlerez à l’avenir. Remerciez Dieu pour l’opportunité d’être son témoin auprès de cette personne.

(3) L’apologétique et l’action: Engagez-vous dans une conversation avec quelqu’un qui croit au moins à l’une des quatre fausses allégations mentionnées dans cette leçon. Pour déterminer si la personne les admet pour vrai, posez-lui des questions telles que:

• «Comment faudrait-il prouver le christianisme s’il pouvait l’être?»

• «Combien de preuves avez-vous besoin pour croire au christianisme?»

• «La vérité est-elle relative? Est-il bénéfique de croire en n’importe qui ou n’importe quoi? »

Questionnez l'incroyant sur les raisons le motivant à croire en ce qu’il croit. Demandez-lui s'il vous permettra de partager vos notes de cette leçon. S'il vous en accorde l’autorisation, partagez avec lui les illustrations et les exemples de cette leçon. Sans être persuasif à l’excès, fournissez des réponses claires et simples aux fausses allégations de l'incroyant. Prenez des notes sur cette conversation en vue de les partager avec le groupe lors de la prochaine réunion.

## Leçon 2 Questions de révision

(1) Quels sont les éléments clés de la méthode scientifique?

(2) Quelle méthode devant être utilisée pour justifier des événements historiques?

(3) Quels sont les trois types de preuves qui sont pris en considération par la méthode historique-juridique?

(4) Pourquoi dit-on qu’il est impossible de prouver un événement historique avec une certitude absolue?

(5) Lorsqu’on n’est pas en mesure de prouver un fait avec une certitude absolue, mais que l’on dispose suffisamment de preuves qui inspire une sorte de conviction intérieure sur son authenticité (et que l’on est prêt à vivre selon cette conviction), on a dans ce cas une ___________ __________________.

(6) L'idée que toute vérité est relative est ________________________. Cela n’a pas de sens.

(7) Il ne suffit pas de croire, mais il faut faire confiance à la bonne __________.

(8) Citez les quatre fausses allégations ayant rapport à l'apologétique qui ont été étudiées dans cette leçon, et réfutez-les brièvement.

(9) Récitez 2 Corinthiens 10: 4-5$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('95fe3515-27fb-55bf-9665-8fde060da6ff:4', '95fe3515-27fb-55bf-9665-8fde060da6ff', 4, $bl$Leçon 3 Dieu existe-t-il?$bl$, $bl$## Instructions

• Qu’un test basé sur les questions de révision de la leçon 2 soit proposé.

• Que chaque étudiant résume brièvement la conversation tenue dans le cadre du devoir «l’apologétique et l’action» de la leçon 2.

• Les étudiants auront à mémoriser Romains 1: 19-20.

• Que la classe réponde aux questions marquées du signe ►.

• Il faut poser les questions de révision pendant la leçon et à la fin du cours.

## Introduction

Jia n’avait pas vu son ami Li depuis deux semaines. Lorsqu'elle s’en enquit auprès d’un voisin, elle apprit la triste nouvelle du décès de la mère de Li qui était souffrante depuis des lustres. Li s’était rendu à Taoyuan pour être au côté de sa famille.

Quelques semaines après, Jia rencontra Li et lui fit part de ses condoléances pour la mort de sa mère. Li la remercia pour sa gentillesse, puis se mit à s’exprimer avec colère: «Voici pourquoi je ne peux pas croire au Dieu chrétien. S'il y a un Dieu, pourquoi a-t-il permis à ma mère de souffrir autant? Vous dites que votre Dieu est tout-puissant et aimant. S'il aimait vraiment ma mère et avait vraiment le pouvoir d’arrêter sa souffrance, pourquoi la laissait-elle endurer autant de souffrance? De toute façon, s'il y a un Dieu, il n’est pas capable de nous aider; s’il existe, il ne se soucie pas vraiment de nos souffrances; ou peutêtre qu’il n’y a point de Dieu. Je crois que nous sommes seuls dans l'univers. »

► Que répondriez-vous à Li?

## Peut-on savoir qu'il n'y a pas de Dieu?

[[img:/courses/introduction-apologetique/p033_1.webp|]]

Peut-on être vraiment sûr de l’inexistence de Dieu? Imaginez toutes les connaissances de l'univers sous la forme d'un grand cercle. Imaginez maintenant la somme de tous vos savoirs comme un cercle plus petit qui soit circonscrit au cercle de la somme des savoirs de l'univers.

À moins que le cercle de votre savoir ne corresponde au cercle du savoir universel, vous ne savez donc pas tout! Si l'existence de Dieu n’est pas un élément de vos connaissances actuelles, cela n’écarte pas la possibilité qu’elle fasse partie du cercle du savoir universelle. Il vous faudrait posséder toutes les connaissances de l'univers pour justifier l’inexistence de Dieu. De nombreux incroyants admettent ce fait et sont convenus de la possibilité de l’existence de Dieu, même s’ils ne l’ont pas encore découvert.

Si l’existence de Dieu est envisageable, on devrait par souci d’honnêteté être disposé à en examiner les preuves. Des personnalités telles que C.S. Lewis et Josh McDowell les ont examiné et sont parvenues à croire en l’existence de Dieu, en un Dieu qui se révèle à l’humanité à travers la Bible.

Cette leçon se propose d’examiner certains arguments en faveur de l'existence de Dieu. Nous y verrons qu'il existe de nombreuses raisons de croire en l’existence d’une Divinité supérieure.

## Preuve de l'existence de Dieu: l’argument cosmologique

Le mot cosmologique vient du cosmos cosmologique plaide en faveur d’une explication logique de l'existence du monde. Il demande: «Quelle est la finalité de l’existence du monde?» et conclut que: « L’existence de ce monde est le produit de la création de Dieu, un être personnel, éternel et qui existe par soi même. »

> qui signifie «monde». L'argument

L'argument cosmologique commence par l'idée que tout doit avoir une explication adéquate. Si vous me demanderiez par exemple d’où vient la chaise sur laquelle je m’assis et que je vous aurais répondu qu’elle est apparue toute seule dans la pièce, vous sauriez de fait que je vous ai menti. Tout ce qui existe, y compris l'univers dans son ensemble, doit avoir une cause suffisante.

L'argument cosmologique repose sur trois prémisses et une conclusion:27

Le hasard ne peut être à l’origine de l’univers.

L'univers ne pourrait pas toujours exister tel qu’il est.

L'univers ne pourrait pas provenir d’une entité impersonnelle comme la matière ou l’énergie.

Par conséquent, l'univers doit être la création d’une entité personnelle, éternelle et qui existe par soi même.

Analysons quelques explications sur l’origine de l'univers.

27L’argumentallantdesprémissesàlaconclusionestuneformedelogiquedatantdel’antiquité.Uneprémisseestune déclarationsimple.Dansunargumentlogiquevalide,sitouteslesprémissessontvraies,laconclusiondoitêtreaussivraie.

## L’univers vient à l’existence à partir de rien

Comment se fait-il que le «rien» puisse produire quelque chose? Il fallait donc que ce « rien » contînt quelque chose pour qu’il pût en effet en produire d’autre. Si l’on admet pour vraie la théorie de l’autocréation de l'univers, il faut également soutenir l’idée que l'univers existait avant son existence. En d’autres termes, l'univers devrait être et ne pas être en même temps. Ce qui est une contradiction, car, il est impossible pour une chose d’exister et ne pas exister en même temps.

## L’univers est éternel

Les deux lois de la thermodynamique montrent qu'il est impossible que l'univers ait toujours existé comme tel.

La première loi de la thermodynamique stipule que la matière et l’énergie ne peuvent être nicréées nidétruites. La deuxième loi de la thermodynamique stipule que l'énergie utilisable dans l'univers est en train d'être convertie lentement en énergie inutilisable. L’association de ces deux lois montre qu’au commencement de l'univers, ce dernier avait une quantité d'énergie fixe qui se dégrade au fur et à mesure.

Quelle en est donc l’implication? L'univers se meurt graduellement. S’il avait toujours existé comme il l’est à présent (ainsi que toutes les lois naturelles), l'énergie qu’il renferme serait longtemps épuisée, tout serait à la même température et la vie aurait déjà disparue.

L’univers est issu de la matière ou de l'énergie.

Si l'univers résulte d'une force impersonnelle, les seuls facteurs qui existent donc sont l'impersonnalité, le temps et le hasard. Mais il est impossible pour que quelque chose dépourvue de personnalité soit en mesure de créer lapersonnalité. Sitelest le cas,l'univers doit avoir été créé par un être personnel et éternel.

## Puisque toutes ces explications ne sont insuffisantes, l'univers doit avoir été créé

par un être personnel, éternel et qui existe par soi-même.

Étant donné que les autres théories sont loin d’être satisfaisantes, la seule explication logique à l’origine de l'univers est un créateur qui existe par lui-même.

Une autre variante de l’argument cosmologique repose sur deux prémisses et une conclusion:

Prémisse A: Tout ce qui vient à l’existence a une cause.

Prémisse B: L’univers vint à l’existence.

> Personne n’a encore démontré comment le temps associé au hasard soit capable de créer un univers aussi complexe, et moins encore la personnalité de l’homme. De Francis Schaeffer, He Is There and He Is Not Silent

Conclusion: Donc l’univers a une cause.

La prémisse A est soutenue par le fait que « le rien » ne peut être à l’origine de rien. C’est un fait scientifiquement prouvé à maintes reprises, et l’expérience commune le confirme.

La prémisse B est corroborée par l'expansion de l'univers et la deuxième loi de la thermodynamique. La plupart des scientifiques s'accordent pour dire que l'univers a eu un début.

Si les prémisses A et B sont vraies, alors la conclusion l’est également: l'univers a une cause. Et à quoi donc ressemble cette « cause »? Il faut qu’elle soit non causée (car une suite infinie de causes est impossible), immatérielle et d'une puissance inimaginable. Il faut que cette cause soit extrêmement intelligente pour créer un univers si ordonnée et d’une telle complexité. Il est même soutenable que la cause est une personne.28 Une des raisons soutenant la personnalité de la cause est la présence dans l’univers des êtres personnels comme les humains - dotées de l'intelligence, de l’émotion et de la volonté – qui ne pourraient provenir d’une chose qui ne possède pas ces caractéristiques. Cet être personnel et tout-puissant n’est nul autre que Dieu!

C'est l'argument cosmologique de l'existence de Dieu. Voici quelques questions à poser lorsque vous parlez à quelqu'un de la cause première:

« Etes-vous d’accordavec lagrande majorité des scientifiques sur le fait que l'univers a eu un commencement?»

Si la personne répond affirmativement, demandez-lui:

« Croyez-vous que quelque chose [comme l'univers] peut provenir de rien? »

Si elle dit que non, posez-lui cette question:

« Donc, si quelque chose existe maintenant, il fallait que quelque chose d’autre ait toujours existé? »

« Ce quelque chose qui a toujours existé doit-il nécessairement avoir le pouvoir, l'intelligence et la volonté de tout produire dans l'univers? »

« Ne pensez-vous pas que si cet être éternel et tout puissant se donnait la peine de nous placer dans l’univers, il n’en ferait pas autant en nous informant pourquoi il l'a fait? »

« Selon la Bible, la raison pour laquelle Dieu nous a mis ici est pour que nous puissions avoir une relation personnelle avec lui. »

28Onpourraitsoutenirqu'unecauseintelligenteestleseulmoyend'explicationdel’effettemporel(débutdel'univers) produitparunecauseintemporelle.Sansvolonté,iln'yauraitpasdecausepermanentesanseffetpermanent.Seulunêtre personneldotédelibertéetdevolontépourraitêtreàl’originedequelquechosedespontanéetdenouveau,telquelacréation del'univers.Pouruneexplicationplusdétailléedecetargument,consultezlapenséedeWilliamLaneCraigsurl'argument cosmologiquedel'existencedeDieu.SonlivreOnGuardenfaituneexcellenteprésentation.

## Questions de révision

(1) Quelle est la question soulevée par l’argument cosmologique?

(2) Comment l'argument cosmologique répond-il à cette question?

(3) Quelles sont trois explications erronées concernant l’origine de l'univers?

(4) Présentez l'argument cosmologique sous une forme déductive avec 2 prémisses et une conclusion.

## Preuve de l'existence de Dieu: l’argument téléologique

Ce présent argument se rattache à Supposons qu'il n'y avait aucune intelligence l'argument cosmologique. Le mot créatrice derrière l'univers. Dans ce cas, personne n'a conçu mon cerveau dans le but de réfléchir. téléologique vient du grec telos, qui Mais s’il en est ainsi, comment puis-je faire signifie «but».

## L’argument

confiance à ma propre pensée? C'est comme téléologique a rapport à la finalité ou renverser une cruche de lait et espérer que le lait la conception de l’univers.

se répande de manière à reconstituer par luimême la carte de Londres. Mais si je ne peux pas L'argument téléologique demande faire confiance à ma propre pensée, je ne peux «D’oùvientlacomplexitédel'univers?»

l’athéisme. Je n'ai aucune raison d'être athée, ou Il conclut que «la conception complexe quelque chose d'autre. Si je ne crois pas en Dieu, de l'univers nécessite un concepteur».

> pas faire confiance aux arguments menant à

je ne peux pas croire en ce que je pense non plus, L’univers doit nécessairement avoir une finalité en soi.

Voyons quelques exemples tirés de la science.

> ni faire usage de mes pensées pour nier l’existence de Dieu. C.S. Lewis, The Case for Christianity

## L'œil

[[img:/courses/introduction-apologetique/p037_1.webp|ais pas de l'évolution. Car, il est]]

L'œil29 humain est une conception d’une grande complexité.

Chacune de ses parties assure une fonction essentielle au fonctionnement global de l’organe. Aucune partie de l'œil ne pouvait « évoluer » isolément jusqu'à ce que l'œil soit complet. L'iris de l'œil par exemple est inutile sans le reste de l'œil.

Par ailleurs, même si l'œil a évolué à partir de la matière inerte, et que toutes les parties composantes se sont apparues simultanément, il s’agit toujours de la création, mais pas de l'évolution. Car, il est

29Image:"Humaneyediagram-sagittalview-NEI",NationalEyeInstitute,NationalInstitutesofHealth,retrievedfrom https://commons.wikimedia.org/wiki/File:Human_eye_diagram-sagittal_view-NEI.jpg,publicdomain. impossible pour qu’une structure aussicomplexesoit le fruit du hasard.30 Leseulconcepteur qui pourrait concevoir un organe aussi complexe est Dieu.

## L’ADN

[[img:/courses/introduction-apologetique/p038_1.webp|]]

Un simple brin d'ADN31 est plus complexe que l'ordinateur moderne le plus sophistiqué. Toutes les informations du corps humain sont stockées dans une chaîne d'ADN humain qui occupe moins d’espace qu’un point à la fin d’une phrase.

La quantité d'informations pouvant être stockée dans un brin d'ADN de la dimension d'une tête d'épingle équivaut à une pile de livres faisant une hauteur 500 fois supérieure à la distance de la terre à la lune. L'argument téléologique soutient que la complexité de l'ADN de l’homme nécessite un concepteur dotée d’une grande intelligence. Et le seul qui soit capable d'une telle conception est Dieu.

## L’environnement terrestre Avez-vous déjà réfléchi aux multiples merveilles de notre planète? Si elle s’était

sensiblement plus rapprochée du soleil, toute forme de vie y serait carbonisée. Mais si elle en était trop éloignée, le froid tuerait également tous les êtres vivants.

Par ailleurs, l’atmosphère terrestre contient exactement tous les gaz nécessaires au maintien de la vie. Et la planète contient également tout ce qui est nécessaire à la vie. Cela implique que la terre et son atmosphère ont été créées à dessein pour les humains par un être intelligent. La terre n'est pas le fruit du hasard. Elle a été créée dans un objectif précis par Dieu.

## Preuve de l'existence de Dieu: l’argument moral

L'argument moral en faveur de l'existence de Dieu pose la question: « Pourquoi l'humanité a-t-elle un sens inné du bien et du mal?» Une réponse qui s’impose est: « Ce sens inné du bien et du mal vient d’un Législateur suprême qui infuse à l’homme ce sens de moralité.»

C.S. Lewis commente largement cet argument dans son ouvrage Mere Christianity. Il y fait mention du sentiment du « devoir » qui habite l’homme indépendamment de sa culture et de son origine ethnique. Même s’il n’existe pas de véritable critère de jugement unique de la notion du bien et du mal entre les cultures, tous les hommes de toutes les cultures savent intuitivement ce qu’ils «doivent» et ce qu’ils «ne doivent pas» faire. D'où vient ce sentiment

30Pourensavoirplussurlaconceptioncréatricedel’œil,visitez:www.answersingenesis.org/go/eye. 31Image:"Acidodesoxirribonucleico(DNA)"byKadumagoretrievedfrom https://commons.wikimedia.org/wiki/File:%C3%81cido_desoxirribonucleico_(DNA).png,licensedunderCCBY4.0, desaturatedfromtheoriginal.

de «devoir»? L'argument moral soutient que ce sens moral du bien et du mal doit nécessairement provenir d'un Législateur suprême.

Voici l'argument logique formel:

Si Dieu n'existe pas, les valeurs morales objectives et les devoirs ne peuvent exister non plus.

Or, les valeurs morales objectives et les devoirs existent.

Donc, Dieu existe.

La première prémisse rejette l’idée de l’existence d’une morale objective en dehors de Dieu. Car, la morale ne pourrait pas être uniforme pour tous s'il n'y avait pas un législateur personnel transcendant à qui nous devons tous rendre compte. Les ordres moraux n'ont de sens que s'il existe une personne pour donner ces ordres et une autre pour les recevoir. Si certaines injonctions morales sont universellement admises, il doit nécessairement exister un Être transcendant de qui émane ces injonctions et qui tient tous les hommes responsables. Par ailleurs, la culpabilité morale n'est imaginable que dans le cadre de la violation d’une ou des lois d’un législateur. La violation ne peut à elle seule provoquer la culpabilité ; il faut l’implication d’une autorité supérieure.

La deuxième prémisse soutient l’existence des valeurs morales objectives. Et celles-ci restent valables que l’on y croie ou non. L’homme ne les a pas inventées, il les a plutôt découvertes. Cette idée retrouve même son écho dans le milieu athée. Par exemple, l’athée PeterCaveeutàdire: «Quelleque soitlanaturedesargumentsprésentésparlessceptiques pour contrecarrer la conviction humaine selon laquelle tuer un innocent est immoral, l’homme sera toujours plus convaincu du caractère immoral du meurtre que de la validité de cette argument… Torturer un enfant innocent par pur plaisir est moralement faux. C’est un fait indéniable.»

Si les deux premières prémisses sont toutes deux vraies, alors la conclusion selon laquelle Dieu existe doit également être vraie.

► Lisez Romains 2: 12-16. Qu'est-ce que Paul enseigne sur la loi morale écrite dans le cœur de ceux qui ne possèdent pas la Bible?

## Questions de révision

(5) Quelle est la question posée par l’argument téléologique?

(6) Comment l'argument téléologique répond-il à cette question?

(7) Quelle est la question posée par l’argument moral?

(8) Comment l'argument moral répond-il à cette question?

(9) Présentez l'argument moral sous la forme syllogistique (avec 2 prémisses et une conclusion).

## L'objection # 1. À l'existence de Dieu: le mal et la souffrance

L'objection la plus commune à l'existence de Dieu est la suivante: «S'il existe un Dieu bon et tout-puissant, pourquoi le mal et la souffrance existent-ils dans le monde? L’existence du mal désapprouve celle d’un Dieu bon et omnipotent.» Cette objection est souvent présentée comme ceci:

Un Dieu bon ne permettrait pas la souffrance dans le monde.

Un Dieu tout-puissant serait capable d’éradiquer toute souffrance.

Par conséquent, Dieu n’est ni bon ni tout-puissant s’il existe.

Plus d’un s'attendent à ce qu'un Dieu bon et tout puissant, s'occupe immédiatement du problème du péché et de la souffrance. Ils pensent que si Dieu était à la fois bon et toutpuissant, il garderait le monde à l'abri de la douleur et du mal. Comment répondre à cette question: « Pourquoi le mal existe-t-il dans le monde? »

► Comment répondriez-vous à cette question: «Si Dieu est à la fois bon et tout-puissant, pourquoi permet-il l’existence du mal dans le monde? »

Voici quelques réponses à cette objection:

## Le problème du mal implique qu'il y a un Dieu

Rappelez-vous l'argument moral en faveur de l'existence de Dieu. Le problème du mal en soi implique qu'il y a un Dieu. On ne saurait pas que le mal existe en dehors de l’existence d’une norme absolue du bien et du mal. Ce critère absolu du bien et du mal doit nécessairement provenir d'un législateur absolu, qui est Dieu.

S'il n'y a pas de législateur, on ne saurait prétendre que le mal existe. Sans un législateur, ce que vous appelez mal pourrait bien être à mon avis un bien. Si je choisis de vous voler de l'argent, ce ne serait ni bien ni mal, mais un simple choix personnel. Seul un législateur suprême peut donc définir le bien absolu et le mal absolu.

Ce n'est que lorsque nous acceptons une loi morale du bien et du mal que nous sommes confrontés à l'existence du mal. Le problème du mal suggère qu'il existe un Dieu bon. Mais, si Dieu est bon et tout-puissant, pourquoi permet-il l’existence du mal dans le monde?

Le mal résulte du libre choix de l'homme de désobéir à Dieu.

Le mal existe dans le monde parce que nos premiers parents ont abusé de leur liberté en choisissant de désobéir à Dieu. La souffrance est la conséquence de la désobéissance humaine.

Adam et Ève ont désobéi à Dieu et, en conséquence, le monde entier a été maudit.32 Même des innocents souffrent à cause de cette malédiction.

Certains vont répliquer en demandant: «Mais pourquoi Dieu a-t-il créé des êtres libres? Si Dieu avait créé des humains incapables de choisir de pécher, la souffrance n’existerait point. »

Une réponse plausible à cette question est que Dieu a créé l'humanité pour entretenir avec elle une relation d’amour. Or, l’amour est impossible sans la liberté de choix. Dieu a donné à l'humanité la liberté de choisir l’amour - ou de choisir la rébellion.

Dieu a fourni une réponse au problème du mal et de la souffrance.

D’autres personnes pourront demander: «mais pourquoi Dieu ne fait-il rien contre le mal et la souffrance dans le monde? Pourquoi l’a-t-il abandonné à la souffrance?

La réponse est que Dieu a déjà fait quelque chose à ce sujet. En Jésus, le Dieu de l'amour infini entra dans l'histoire humaine et vit comme nous dans ce monde de détresse. Il s’est chargé de nos souffrances et a même connu la mort. Mais par sa résurrection, il détruisit la puissance de la mort. À cause de l'expiation du Christ, nous pouvons être libérés du péché et de la souffrance pour toujours.

Pourquoi faut-il attendre si longtemps pour que notre douleur soit supprimée? Il faut savoir que l’on vit encore dans un monde déchu. Et Dieu s’attaque d'abord au péché qui est la racine de la souffrance. Or la résolution du problème du péché prend du temps en raison du libre arbitre de l’homme.

Le fait que la souffrance soit le résultat du mal moral ne signifie pas que toute souffrance est le résultat direct du péché individuel. Tout le monde souffre à cause du péché d'Adam, mais pas nécessairement à cause de son propre péché. Dans ce monde déchu, même des innocents souffrent injustement à cause du péché d'autrui. Mais au final, la souffrance disparaitra complètement pour tous ceux qui laissent Dieu s'occuper du péché se trouvant dans leurs cœurs et dans leurs vies.

Par ailleurs, même lorsque nous souffrons actuellement, Dieu nous apporte son soutien réconfortant. En tant que chrétiens, nous avons l'assurance que «toute chose concourt au bien de ceux quiaiment Dieu».33 Bien que nous ne puissions pas tout comprendre àprésent, tout ce qui nous arrive par la permission de Dieu s’inscrit dans un plan assez précis connu de lui seul. Il sait comment utiliser notre douleur à notre avantage. Il utilise parfois même la souffrance pour attirer les gens dans une relation avec lui. C.S. Lewis eut à dire à ce sujet

32Genèse3:14-19etRomains8:20-23.

33Rom8:28.

que: «Dieu nous murmure lorsque nous nous réjouissons, parle à notre conscience, mais crie dans notre douleur. C'est le mégaphone de Dieu pour réveiller un monde indifférent.»34

## Questions de révision

(10) Quelle est l'objection la plus commune à l'existence de Dieu?

(11) Donnez trois réponses à la question: «Comment un Dieu bon et tout-puissant pourraitil coexister avec le mal dans le monde? »

## L’apologétique en action - Le témoignage de Li Strobel (1952 -)

Pendant la plus grande partie de ma vie, j'étais athée. Je trouvais stupide l'idée d'un créateur aimant et puissant. J’ai fait mes débuts dans le journalisme et le droit et j’étais aussi l’éditeur juridique du Chicago Tribune. Je suis en fait devenu une personne plutôt sceptique. J'avais donc besoin de preuves avant de croire en quoi que ce soit.35

Un jour, ma femme m’a dit qu'elle était devenue disciple de Jésus-Christ. Je pensais que c'était la fin de notre mariage. Mais j'ai vite constaté des changements positifs dans ses valeurs, son caractère, sa relation avec moi et les enfants. C'était attrayant et cela m'a donné envie d'enquêter sur sa nouvelle foi.

Un jour,je mesuisrendu àl'église,et j'aientendu le message de Jésus d'une manière compréhensible. J'ai entendu dire que le pardon est un don gratuit, que Jésus-Christ est mort pour nos péchés et que nous pouvons passer l'éternité avec lui. J'étais toujours athée, mais je suis sorti en disant: «Si ce que je viens d’entendre est vrai, cela aura des implications énormes pour ma vie. »

Pendant près de deux ans, j'ai utilisé ma formation journalistique et juridique pour enquêter sur l’authenticité du christianisme. Le 8 novembre 1991, je me suis rendu compte que pour continuer à être athée, je dois ignorer toutes les preuves de confirmation de l’authenticité de l'Évangile. Mais je ne pouvais pas les ignorer. Car j'ai été formé au journalisme et au droit pour donner raison à la vérité. Et ainsi ce jour-là, j'ai reçu Jésus-Christ comme mon Sauveur et Seigneur. Un changement colossal s’est opéré dans ma vie comme cela a été pour ma femme, et mes valeurs, mon caractère et le but de ma vie ont connu une vraie transformation. En regardant en arrière, je ne peux pas comparer ma vie antérieure avec l'aventure et la joie que j’ai pu obtenir en suivant Jésus-Christ.

34C.S.Lewis,TheProblemofPain,(NY:MacmillanPublishing,1962),p.93.

35Uneadaptationde:https://youtu.be/E8IE9Y4wudk.

## Conclusion

Pendant que Jia réfléchissait à la réponse qu’elle allait donner à Li, elle sentit que le Saint- Esprit lui disait que la réponse dont Li avait besoin, était plus qu'une réponse intellectuelle. Elle devait s’adresser à son cœur, pas seulement à son intellect.

Jia dit à Li: «Premièrement, je veux que vous sachiez que je partage votre peine. En tant que mon ami, je compatis à votre souffrance. Mais par-dessus tout, je veux que vous sachiez que Dieu ressent votre douleur. Car il assistait lui-même à la crucifixion de son fils bien-aimé. Il a déjà expérimenté la douleur de perdre un être cher.

«Je ne suis pas en mesure d’expliquer la raison de toutes les souffrances de notre monde, mais je sais que Dieu avait créé ce monde sans la souffrance ; il l’avait créé sans le spectre de la mort. Malheureusement, Adam, le père de l’humanité, s'est rebellé contre Dieu et par sa rébellion, le péché s’est introduit dans ce monde en y apportant la souffrance et la mort. Avant même d'avoir enfreint la loi de Dieu, Adam savait que son péché apporterait la mort dans le monde. Il a ainsi détruit le monde parfait que Dieu avait créé. Malheureusement, nous faisons tous partie de la chaîne du péché qu’Adam a commencé. Nous enfreignons tous la loi de Dieu.

«À cause du péché d'Adam, nous sommes nés et nous vivons dans un monde brisé et souffrant. Mais Li, puis-je vous dire deux choses à retenir à travers vos larmes?

«Premièrement, Dieu lui-même est devenu une partie de notre monde souffrant, lorsqu’il y a envoyé son Fils pour mourir afin que notre monde puisse un jour être libéré de la malédiction du péché.

« Deuxièmement, puisque Dieu nous avait envoyé son Fils, vous pouvez avoir la vie éternelle. La même Bible qui nous met en garde contre la pénalité du péché promet la vie éternelle à tous ceux qui acceptent Jésus-Christ. Ce livre promet qu'un jour Dieu « essuiera toute larme de leurs yeux, et la mort ne sera plus, et il n'y aura plus ni deuil, ni cri, ni douleur».36

«Li, imaginez un instant l’immensité de l’amour de Dieu pour nous au point qu'il a envoyé son fils mourir pour fournir le remède contre la mort. Dieu est tout puissant, mais il s'est donné àfond pour nous aimer. Je veux que vous sachiez que l’amour de Dieu àvotre endroit est formidable. »

## Devoir

(1) L’apologétique et l’intelligence: L’étudiant subira un test basé sur les questions de révision de la leçon 3 au début du prochain cours. Il devra travailler ces questions en prévision à ce test.

36Ap.21:4

(2) L'apologétique et l’émotion: Il est plus facile d'expliquer le mal et la souffrance que de faire preuve d'empathie envers une personne souffrante. Demandez à Dieu dans la prière de vous donne un cœur tendre pour ceux qui souffrent et de faire de vous un instrument de réconfort pour ceux qui sont affligés.

(3) L’apologétique et l’action: Partagez avec un incroyant les arguments en faveur de l'existence de Dieu que vous aviez étudiez dans cette leçon). S’il est possible, que cet individu soit la même personne avec qui vous avez parlé la dernière fois pour le travail de la leçon 2.

## Leçon 3 Questions de révision

(1) Quelle est la question soulevée par l’argument cosmologique?

(2) Comment l'argument cosmologique répond-il à cette question?

(3) Quelles sont trois explications erronées concernant l’origine de l'univers?

(4) Présentez l'argument cosmologique sous une forme déductive avec 2 prémisses et une conclusion.

(5) Quelle est la question posée par l’argument téléologique?

(6) Comment l'argument téléologique répond-il à cette question?

(7) Quelle est la question posée par l’argument moral?

(8) Comment l'argument moral répond-il à cette question?

(9) Présentez l'argument moral sous forme syllogistique (avec 2 prémisses et une conclusion).

(10) Quelle est l'objection la plus commune à l'existence de Dieu?

(11) Donnez trois réponses à la question: «Comment un Dieu bon et tout-puissant pourraitil coexister avec le mal dans le monde? »

(12) Récitez Romains 1: 19-20.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('95fe3515-27fb-55bf-9665-8fde060da6ff:5', '95fe3515-27fb-55bf-9665-8fde060da6ff', 5, $bl$Leçon 4 La création et l’apologétique$bl$, $bl$## Instructions

• Qu’un test basé sur les questions de révision de la leçon 3 soit proposé.

• Que chaque étudiant résume brièvement la conversation tenue dans le cadre du devoir «l’apologétique et l’action» de la leçon 3.

• Les étudiants auront à mémoriser Genèse 2: 1-3.

• Que la classe réfléchisse sur les questions marquées du signe ►.

• Il faut poser les questions de révision pendant la leçon et à la fin du cours.

## Introduction

Jia se promenait dans le parc un dimanche après-midi. Elle admirait la beauté du paysage et les fleurs, puis se mit à louer le Créateur et à méditer sur le récit de la création du livre de la Genèse. Puis, elle vit Li qui venait la rencontrer dans le parc.

Jia lui dit avec enthousiasme: «Li, ne trouvez-vous pas ce parc magnifique! Comment pensez-vous qu'il en soit arrivé là?»

Avec un rire ironique, Li répliqua : « Vous croyez probablement que votre Dieu invisible a fait tout cela. Mais je connais la science; tout scientifique authentique sait que le monde a évolué durant des milliards d'années. Les créatures simples ont évolué en créatures plus complexes. Toute cette beauté est le fruit du hasard et de milliards d'années d’évolution.»

«La différence entre vous et moi, Jia, est la suivante: votre croyance en la création se base sur une foi aveugle, tandis que ma confiance en l'évolution est fondée sur des faits. Vous ne pouvez même pas nommer un grand scientifique qui croyait en la création!

Jia dit: «C'est très intéressant. Soyons-en clair et partageons les défis. Dimanche aprèsmidi, nous nous retrouverons dans ce parc. Je relèverai votre défi qui consiste à nommer un grand scientifique qui croyait en la création. Mais, vous devez également relever un défi pour moi: me donner un exemple d’un être non vivant ayant évolué en créature vivante». Je pense que votre croyance en l'évolution est basée sur la « foi » autant que ma croyance en la création! Parlons-en dimanche prochain.

► Que pensez-vous de la déclaration de Jia? La croyance en l'évolution est-elle basée sur la foi ou est-elle scientifiquement fondée? Qu'en est-il de la création?

## Que doit-on croire: la création ou l'évolution ?

Dans cette leçon, on aura à étudier les évidences qui parlent en faveur d’une création universelle. Il est étonnant de voir à quel point certaines personnes tentent de nier l’implication d’un Créateur. La négation d’un Créateur est un sujet qui a fait coulé pas mal d’encre dans ce monde.

Lesévolutionnistesprétendentquelacréationestcontradictoireàlascience. Ilssoutiennent que la vraie science ne peut recourir à aucune explication surnaturelle. À leur avis, tout doit être expliqué par des causes naturelles. Cependant, il est à souligner que la foi reste le seul moyen d’acceptation des théories de l'évolution et de la création, car elles sont toutes deux des «propositions de foi». Qu'entendons-nous par là?

Il est impossible de prouver scientifiquement et l'évolution et la création. La création et l'évolution sont deux théories qui tentent d’expliquer un phénomène du passé ; ce qui en fait un problème d’ordre historique, mais non scientifique.37

Aucun homme n’a jamais été témoin de la formation de ce monde. Aucun de nous n’a pu observer ni la création ni l'évolution de l'homme. Par conséquent, deux possibilités se présentent à l’homme:

1. Soit il accepte le rapport d’un témoin oculaire du commencement du monde;

2. Soit il cherche des indices dans le monde matériel qui l’entoure.

## Peut-on faire confiance au récit biblique de la création?

Il est totalement sensé de s’attendre à une information divine sur la création si Dieu a effectivement créé l’homme et l’a doté de capacité de réfléchir à son origine et son but sur terre. Dieu assume dans la Bible qu’il a crée le monde et tout ce qui s’y trouve en six jours. Dans une autre leçon, on étudiera les preuves démontrant l’origine divine de la Bible. Car si on arrive à convaincre les gens que la Bible est de Dieu, on pourra mieux les encourager à faire confiance à ce que Dieu dit dans sa Parole sur l’origine de l’humanité et de l’univers.

Les chrétiens qui croient en la création affirment qu’il est possible de faire confiance au rapport de Dieu sur l’origine du monde. Nous croyons que le récit Genèse 1-2 est un compte rendu fidèle de la création. Notre foi en l'histoire de la création découle de notre foi en Dieu, l’auteur du livre de la Genèse.

## Y a-t-il des indices dans le monde pouvant nous orienter?

Pendant que nous nous efforçons de convaincre les incroyants de la vérité biblique, nous devons également les confronter aux merveilles de la nature pour les aider à comprendre que seul le compte rendu biblique sur l’origine de l’univers fait plus de sens. Puisqu’il est

37Pourexaminercesujet,reportez-vousàlaleçon2intitulée«Desfaussesallégationsàréfuter» impossible de remonter à l’origine de l’univers, l’utilisation de la méthode scientifique ellemême pour prouver la création n’est pas envisageable. Toutefois, il est possible de démontrer que les preuves scientifiques soutiennent la vision biblique de la création.

Un détective quiexamine des empreintes digitales laissés sur une scène de crime, le fait dans l’optique d’une possible identification de l’assassin. Il se mettra à analyser les preuves retrouvées sur les conception du pouce de la main à elle seule me lieux pour découvrir la vérité. De même, il est aussi possible de soumettre à « Peu de science vous éloigne de Dieu, mais une l’examen de la science des composants plus grande quantité vous rapproche de lui. » de la nature tels que l'ADN pour montrer Louis Pasteur que c'est Dieu, et non le temps et le hasard, qui est à l’origine de l’acte de création. Car les empreintes digitales de Dieu se trouvent partout dans notre univers.

> « Une étude approfondie et continue de la science vous obligera à croire en Dieu. » Lord William Kelvin « En l’absence de toute autre preuve, la convaincrait de l’existence de Dieu. » Sir Isaac Newton

Une façon d’aborder la question des évidences qui peuplent la planète consiste à étudier la réalité à la lumière des hypothèses émises par les évolutionnistes et les créationnistes.

► À quoi ressemblerait la nature si l’évolution était un fait?38 Et à quoi ressemblerait le monde si la création était une réalité?39

Après avoir eu une idée des hypothèses de chaque théorie, une question s’impose : «La nature est-elle conforme aux dires de l’évolution ou de la création ? Quelle est la théorie la plus compatible aux faits? Les observations scientifiques concordent-elles le mieux à l'évolution ou à la création?

L’étude des évidences naturelles justifie que la nature correspond aux postulats de la création et non à ceux de l'évolution. En fait, la théorie de l'évolution est anti-scientifique. Elle ne cadre point aux faits observés dans la nature.

## Première indice: la loi de la biogenèse

Il y a un siècle, beaucoup de gens croyaient qu’il était possible d’obtenir la vie à partir de la matière inanimée. Ils pensaient qu’une boîte de chiffons (de la matière inorganique) abandonnée quelque part assez longtemps pourrait générer spontanément des souris.40

38Ilexisteraitdeséchantillonsdeformesdetransitiondanslesarchivesfossilesetdepreuvesdemutationsapportantde nouvellesinformations,lasimplicitél’emporteraitsurlacomplexité,lehasardcaractériseraitlefonctionnementdel’univers, etc.

39Existencedepreuvesd’uneconceptioningénieuse,limitationdesmutationsauseind’unemêmeespècedeplanteet d'animal,justificationdeladistinctiondesespècesdanslesdocumentsfossiles,présencedesloisimmuablesmontrantque l'universaétémisenplaceparunmaîtreconcepteur,etc.

40Onentendpar«générationspontanée»l'apparitiondelavieàpartirdematièrenonvivante.

Louis Pasteur, un scientifique célèbre qui était également un chrétien dévoué, a mené de nombreuses expériences qui ont prouvé la loi de la biogenèse. La loi de la biogenèse stipule que: la vie ne vient que de la vie.

Les évolutionnistes nient cette loi fondamentale de la science lorsqu'ils disent que la vie doit provenir de la matière inanimée au moins une fois. La plupart des évolutionnistes pensent que la vie est née spontanément à partir des composés chimiques originels de la terre. Même s'ils connaissent la loi de la biogenèse, ils ne sont pas disposés à accepter que la vie est une création de Dieu, mais plutôt le résultat de la matière non vivante.

[[img:/courses/introduction-apologetique/p048_1.webp|L'apparition de la vie L’hypothèse de l’évolution L’hypothèse de la création La vie est née à partir du monde minéral La vie ne vient que de]]

## Questions de révision

(1) En quoi l'évolution et la création sont des « propositions de foi »?

(2) Qu'enseigne la loi de la biogenèse?

## Deuxième indice: Les lois de la thermodynamique

Il a été fait mention des lois de la thermodynamique dans la leçon 3, examinons-les de plus près à présent.

► Quelle est la première loi de la thermodynamique?41

La première loi de la thermodynamique stipule que la matière et l’énergie ne peuvent être ni créées ni détruites. Puisqu’elle ne pouvait pas se créer, la matière existante devait nécessairement provenir de quelque part. Cela implique que la matière et l'énergie furent créées par une source extérieure, c’est-à-dire Dieu. Car il est impossible d’obtenir de la matière et de l'énergie à partir de rien.

► Quelle est la deuxième loi de la thermodynamique?42

La deuxième loi de la thermodynamique stipule que la quantité d'énergie en circulation dans l'univers s'épuise progressivement. Une transition allant de l’énergie utilisable à de l’énergie inutilisable. La lumière du soleil est produite par l’incomparable énergie de cet astre, mais

41Lapremièreloidelathermodynamiquestipulequelamatièreetl’énergienepeuventêtrenicrééesnidétruites. 42Ladeuxièmeloidelathermodynamiquestipulequel’énergieutilisabledansl’universestentraind’êtreconvertie lentementenénergieinutilisable.

la plus grande partie de cette énergie se perd dans l’espace, et même la partie qui arrive sur la terre n’est généralement pas conservé pour utilisation. Cette perte d’énergie dans l'univers s'appelle «entropie».

Ces deux lois stipulent conjointement qu'il existe une quantité fixe de matière et d’énergie dans l'univers qui devient de plus en plus inutilisable. L'univers se dégrade de plus en plus. Comment cela contredit-il l'évolution?

Les évolutionnistes athées soutiennent que 1) la matière et l’énergie proviennent de rien ou 2) elles ont toujours existé. La première assertion contredit la première loi de la thermodynamique (car la matière ne peut pas provenir de rien).

La deuxième assertion contredit la deuxième loi. Si l'univers a toujours existé avec une quantité d'énergie fixe et que cette énergie se dégrade au fur et à mesure, à l’heure où nous sommes, cette énergie serait désormais complètement «dégradée» et nous ne serions pas là! La posture des évolutionnistes n’est pas scientifique quand ils contredisent les lois de la thermodynamique.

[[img:/courses/introduction-apologetique/p049_1.webp|L’énergie Prédiction de l’évolution Prédiction de la création La matière et l’énergie sont nées à La matière et l’énergie deviennent partir ]]

## Troisième indice: Les archives fossiles

La théorie de l'évolution soutient que les êtres vivants actuels ont progressivement évolué à partir des êtres plus simples dont l’ancêtre est une cellule unique. Si cette thèse était correcte, nous devrions disposer de nombreuses formes de transition (du plus simples aux plus compliquées) dans les archives fossiles. Mais après plus de 150 ans de fouilles, il existe moins d'exemples de formes de transition apparentes qu'au temps de Darwin.

Certains évolutionnistes, tels que Stephen J. Gould, ont admis comme un fait la rareté des formes de transition, mais ils expliquent ce déficit en affirmant que l'histoire de la Terre peut être divisée en une série de périodes plus courtes et plus dynamiques pendant lesquelles l'évolution a eu lieu, et une autre série de périodes beaucoup plus longues et plus stables à partir desquelles on obtient la plupart des fossiles. Selon Gould, l’absence des fossiles des formes de transition est due à la brièveté des périodes au cours de laquelle vivaient ces formes de vies.

Cependant, cet argument ne repose sur aucune preuve. Il est plutôt une excuse pour l’absence de preuves. L'absence de fossiles de transition contredit les hypothèses de l'évolution. La réponse de Gould n’explique pas de manière satisfaisante l'absence de formes de transition. En revanche, sur la base des jours de la création, les créationnistes soutiennent la distinction nette et distincte des espèces, sans aucune forme de transition.

► Lisez Genèse 1 et dressez-en une liste de ce que Dieu a créé chaque jour de la semaine de la création.

[[img:/courses/introduction-apologetique/p050_1.webp|Semaine de la création 1er Jour La lumière 2ème Jour Le ciel 3ème Jour Les océans, la terre ferme et la végétation 4ème Jour Le soleil, la l]]

Que révèlent donc vraiment les archives fossiles? Elles révèlent l’existence des espèces de plantes et d'animaux différents, et suggèrent en conséquence que la création biblique est beaucoup plus raisonnable que l'évolution.

[[img:/courses/introduction-apologetique/p050_2.webp|Les fossiles Prédiction de l’évolution Prédiction de la création Nombreuses formes de transition Différents types de plantes et d'animaux Qu]]

## Quatrième indice: les lois de la génétique

► S'il n'y avait que deux chiens sur l'arche de Noé, pourquoi avons-nous autant de types de chiens différents aujourd'hui?

De nombreux évolutionnistes affirment que les variations observées au sein d’une même espèce animale – comme la grande variété des chiens-, sont la preuve que l'évolution s'est produite par sélection naturelle. Ils soutiennent que les mutations génétiques produisent de nouveaux types de plantes et d'animaux.

Cependant, la plupart des mutations observées chez les animaux sont dues à des informations génétiques qui ont toujours été présentes dans leur ADN. Considérez par exemple les différents types de chiens de la nature. Les différences entre les Beagles et les Bulldogs sont-elles vraiment le résultat d'une mutation génétique? Pas du tout. Les lois de la génétique de Mendel expliquent que diverses combinaisons de gènes produisent différentes caractéristiques chez la progéniture. Un cocker n'est pas si différent d'un colley à cause de ses mutations ; il est un cocker en raison d’un certains nombre de croisements opérés au sein d’un groupe de chiens. Les gènes d'un cocker faisaient déjà partie du patrimoine génétique du chien. Bien que les mutations puissent avoir un effet sur les populations, la majorité des caractéristiques observées chez différentes variétés de chiens sont le résultat de la reproduction.

Par ailleurs, la pratique de l’élevage n’opère pas de changements significatifs chez un animal. Peu importe le nombre de croisements que pourrait réaliser un propriétaire de chiens, ses chiens seront toujours des chiens. Un chien ne se transformera pas un chat par l'élevage!

Les mutations sont incapables d’accomplir ce dont les évolutionnistes prétendent qu’elles sont capables. Une mutation peut modifier les gènes existants et donc modifier les informationsdel'ADN,maisellene peutpasyajouterdenouvellesinformations. Unevache, sous l’effet d’une mutation par exemple, peut naître avec une jambe supplémentaire, mais elle ne pourrajamais développer unecarapace detortue. Car elle ne possède pas le matériel génétique pour une carapace de tortue. Il y a des limites au-delà desquelles il n’y pas de changement pour un organisme.

Les créationnistes s'attendent à des changements limités au sein d’une même espèce, car l’observation de la nature indique que les mutations sont limitées.

Les évolutionnistes s'attendent à voir des preuves d'un changement d'une espèce à une autre. Mais les preuves prédites par les évolutionnistes n’existent pas.

[[img:/courses/introduction-apologetique/p051_1.webp|La génétique Prédiction de l’évolution Prédiction de la création Passage d'une espèce à une autre Changement limité au sein d’une même espèc]]

## Cinquième indice: une terre jeune

Dans le souci d’octroyer plus de temps à évolution des animaux, les évolutionnistes affirment que la terre existe depuis des milliards d'années. Nous avons déjà vu que cette évolution serait impossible même si la terre avait des milliards d'années. Mais il y a beaucoup de raisons de croire que la terre est beaucoup plus jeune. Car, quatre-vingt-dix pour cent (90%) des méthodes utilisées pour déterminer l'âge de la terre plaident en faveur d'une terre jeune. Voici quelques faits démontrant que la terre ne peut être âgée des milliards d'années.

## La luminosité du soleil

Au fil du temps, le soleil devient progressivement plus brillant. Le soleil est alimenté par des réactions nucléaires internes. Or, le noyau du soleil se rétrécit avec le temps, ce qui multiplie les réactions nucléaires. Ce qui implique que la brillance du soleil augmentera de plus en plus au fil du temps.

Ce phénomène constitue un problème pour les évolutionnistes qui croient que la vie sur la terre a évolué pendant des milliards d'années. Si le soleil devient de plus en plus brillant au fil du temps, il était sans doute plus sombre dans le passé. Or, les évolutionnistes pensent que la vie est apparue sur la terre il y a environ 3,8 milliards d'années. En cette période, la luminosité du soleil aurait été 25% plus faible, ce qui aurait provoqué une température terrestre moyenne en dessous de zéro. Par conséquent, il y a des milliards d'années, la terre aurait été trop froide pour accueillir la vie.

## Des tissus mous dans les os de dinosaures

En 2005, Mary Schweitzer a découvert des globules rouges et de l'hémoglobine dans des os de dinosaures retrouvés dans le Montana. Une telle découverte crée un problème pour la théorie de l'évolution. Scientifiquement, la durée de vie des tissus mous ne dépasse pas quelques milliers d'années. Il est donc impossible que ces tissus aient existé depuis 65 millions d’années, date retenue par les évolutionnistes pour l’extinction des dinosaures.

## La quantité de sel dans la mer

La mer emmagasine plus de sel qu’elle ne s’en débarrasse. Pourtant, le niveau de salinité actuelle de la mer devrait être beaucoup plus élevé, si ce phénomène se produisait depuis des milliards d’années. En tenant compte de la quantité de sel dans la mer, la terre ne peut pas être âgée des milliards d'années.

## Questions de révision

(3) Selon les lois de __________________, il existe une quantité fixe de matière et d’énergie utilisables dans l’univers qui se dégradent progressivement.

(4) D’après la théorie de l'évolution, quels genres de fossiles devrait-on découvrir?

(5) Qu’est-ce que le récit biblique de la création prédit à propos des mutations génétiques?

(6) Énumérez trois faits qui parlent en faveur d’une terre relativement jeune.

## Quelques questions pour les évolutionnistes

Il y a certaines questions que les évolutionnistes ont du mal à répondre, parce que l'évolution n'est pas une explication adéquate de la réalité. Si vous vous adressez à un partisan de l’évolution, ces questions peuvent le porter à repenser ses croyances et à remettre en question ses convictions.

1. Comment des émotions telles que l'amour ont-elles évolué?

2. Comment la pensée intelligente a-t-elle évolué?

3. Comment le processus de photosynthèse a-t-il évolué?

4. Lesquels ont d'abord évolué : les plantes ou les insectes qui pollinisent les plantes?

5. Pouvez-vous me donner en exemple une mutation qui a ajouté de nouvelles informations génétiques à un organisme vivant?

6. Comment expliquez-vous l'origine de la première cellule vivante àpartir de lamatière non vivante?

7. Pourquoi certains évolutionnistes qui réalisent que la vie n'aurait pas pu provenir des minéraux sans vie de cette planète suggèrent qu’elle est originaire d'une autre planète, bien qu'ils savent qu'ils ne font que transposer le problème vers une autre partie de l'univers?

8. Si vous croyez que la matière et l'énergie sont éternelles, comment gérez-vous les lois de la thermodynamique, selon lesquelles il existe une quantité déterminée d'énergie dans l'univers, mais que cette énergie devient de plus en plus inutilisable? Est-ce que l'univers n'aurait pas eu le temps d’être disparu à l’heure actuelle?

9. Pourquoi insistez-vous sur le fait que la terre est si ancienne, alors que 90% des méthodes de datation suggèrent qu’elle est relativement jeune?

10. Êtes-vous sûr que vos réponses sont raisonnables, correctes et scientifiquement démontrables, ou avez-vous une confiance aveugle dans la théorie de l'évolution?

## La foi en un Créateur

Dans cette leçon, nous avons vu que l’évolution ne correspond pas à la science, et ses prédictions ne sont pas étayées par les faits observés dans la nature. L’évolution soutient que la vie est venue de la matière non vivante; que le hasard combiné au temps est en mesure de produire des organismes vivants très complexes; que les mutations expliquent l'évolution de l'homme à partir d'un organisme unicellulaire; et qu’il existe des formes de transition entre les différentes espèces de plantes et d'animaux. Pourtant, ces hypothèses n’ont jamais été vérifiées.

La théorie de l’évolution contredit les lois de la thermodynamique, les lois de la génétique, les archives fossiles, et les évidences d'une terre jeune. Les tenants de cette théorie sont incapables de répondre aux questions pertinentes qui y sont relatives parce qu’elle est complètement erronée.

Par ailleurs, les évolutionnistes athées semblent déconnectés de la réalité puisqu'ils persistent dans leurs croyances malgré l’abondance des démentis scientifiques. Ceux qui croient que Dieu s’est servi de l'évolution ont fait des compromis en acceptant les théories erronées de l'homme sur l'âge de la terre et sur l’apparition de la vie, tout en ignorant les enseignements clairs de la Bible.

Les preuves naturelles vont clairement dans le sens d’une croyance en Dieu et en lacréation plutôt que dans l’évolution. Les attentes des créationnistes sont appuyées par la recherche scientifique. Les chrétiens réalisent que la vie doit venir de la vie, et qu'en fin de compte notre vie physique et notre vie spirituelle viennent de Celui qui est le Chemin, la Vérité et la Vie. Nous réalisons que nous n'aurions pas pu naître par hasard.

Nous croyons en un Concepteur ingénieux. Nous acceptons les lois de la thermodynamique et les principes de la génétique. Et elles ne contredisent pas nos croyances. Les archives fossiles correspondent à notre conviction selon laquelle Dieu a créé tous les êtres vivants selon leur espèce. Nous croyons que la Bible enseigne que la terre est relativement jeune, de sorte que les preuves témoignant en faveur d'une terre jeune ne nous troublent point. Les créationnistes ont Dieu et la science de leur côté! Nous avons foi dans le récit de la création parce que nous croyons en un Créateur.

## L’apologétique en action - Le témoignage de Richard Lumsden (1938-1997)

Le témoignage ci-après est celui d'un scientifique expérimenté qui, après avoir analysé les preuves de la création, est devenu un créationniste et un chrétien engagé.

Dr Richard Lumsden43 était professeur de parasitologie et de biologie cellulaire à l’Université de Tulane. Il était aussi le doyen de l'école doctorale de l’université et publia des centaines d'articles scientifiques. Il a reçu une solide formation sur l'évolution darwinienne. La science était sa religion. Dr. Lumsden pensait que l'évolution darwinienne était un principe scientifique établi, et il ridiculisait souvent les croyances chrétiennes.

Un jour, une étudiante se présenta à son bureau et lui posa quelques questions sur un exposé qu’il vient de faire sur l'évolution. L'étudiante ne cherchait pas à relancer un débat sur ce qu’elle vient d’apprendre. Mais elle avait de sérieuses questions pour le professeur:

• Comment la vie est-elle apparue?

• L'ADN n'est-il pas trop complexe pour être formé par hasard?

• Pourquoi y a-t-il des lacunes dans les archives fossiles entre les principales espèces?

43Adaptédehttp://www.wayoflife.org/database/from_evolution_to_creation_lumsden.html.

• Quels sont les chainons manquants entre les singes et l'homme?

L’étudiante était sincère en posant ces questions. Dr. Lumsden lui présenta la position officielle des évolutionnistes relatives à ces difficultés. Mais le professeur se sentit inconfortable ; il n'était pas préparé à répondre à ces genres de questions. Pendant qu’il répondait à la jeune fille, il se mit à raisonner intérieurement: «mais c’est complètement faux. Ce que dit la biologie est contraire à ce que ma réponse.»

Au bout d'un moment, l'étudiante le remercia pour ses réponses et s’en alla. Vu de l'extérieur, le Dr Lumsden avait l’air confiant, mais il était dévasté à l'intérieur. Il savait que ce qu'il venait de dire à l’étudiante était incorrecte. Dr. Lumsden était assez honnête pour confronter ses doutes. Il se mit donc à étudier les arguments en faveur de l'évolution. Mais en fin de compte, il réalisa, sur la base des preuves scientifiques, qu’il devait rejeter le darwinisme. C’est alors que Dr. Lumsden fut devenu créationniste.

Toutefois, une nouvelle question intrigua Dr. Lumsden : « Si le monde a été créé, qui est donc le Créateur?» Peu de temps après, sa fille l'invita à l'église. Autrefois, il n’avait aucun intérêt pour la religion, mais maintenant il voulait savoir si la Bible était vraie. Si le Dieu de la Bible est effectivement le Créateur du monde?

Dr. Lumsden entendit la Bonne Nouvelle que Dieu a envoyé son Fils pour s’acquitter de la pénalité du péché de l’humanité et pour lui offrir le pardon et la vie éternelle. À la fin du service, le pasteur invita les incroyants à recevoir publiquement le Christ. Ce matin-là, un évolutionniste athée qui avait examiné les preuves de la création s’inclinait devant son Créateur et devenait croyant.

## Conclusion

Le dimanche suivant, Jia se présenta un peu plus tôt dans le parc. Elle se réjouissait à l’idée de rencontrer Li! Mais lorsqu’elle le vit arriver, elle sut que Li n'était pas très excité. Jia lui demande : « Qu'est-ce qui ne va pas? M’avez-vous apporté la réponse? ».

Li répondit: «J'ai étudié toute la semaine, mais je n’ai trouvé aucun exemple d’une matière non-vivante ayant devenu un organisme vivant. Je commence à remettre en question ma théorie! Peut-être que ma conviction de l'évolution repose sur une foi aveugle en Darwin plutôt que sur des preuves scientifiques. Je n'aime pas ça!»

Jia se mit à rire avant de dire: «Je pense que vous avez bien raison. Vous croyez en Darwin, mais moi, je crois au Créateur. Je pense que la nature nous fournit de nombreuses raisons de croire au récit de la création de la Genèse. »

En l’espace d’un instant, le visage de Li s'illumina, puis il dit à Jia : «Bien, il se peut que je n'aie pas de réponse à votre question, mais je parie que vous n’en avez pas trouvé pour la mienne non plus! Avez-vous trouvé un seul scientifique qui croyait au récit de la création? Sourire aux lèvres, la jeune femme lui répondit : «Vous avez raison Li. Je n'ai pas trouvé un seul scientifique qui croyait en la création. J’en ai trouvé plutôt des dizaines de scientifiques qui croyaient en la création! Plus les scientifiques étudient la nature, plus ils réalisent que les preuves convergent tous vers un Créateur. Je ne vais pas vous ennuyer avec toute la liste, mais voyez si vous reconnaissez l'un de ces noms.

Jia se mit donc à citer quelques éminents scientifiques de l'histoire:

• Copernic, le premier à avoir reconnu que le soleil est au centre du système solaire.

• Galilée, considéré comme le «père de la science moderne».

• Johannes Kepler, le premier à avoir expliqué le mouvement des planètes.

• Sir Isaac Newton, celui qui a formulé la loi de la gravité.

• Robert Boyle, il est considéré comme le premier chimiste moderne.

• Louis Pasteur, le créateur des premiers vaccins contre la rage et l’anthrax.

• Max Planck, fondateur de la mécanique quantique moderne.

«Li, conclut Jia, si vous examinez les preuves, vous constaterez que les plus grands esprits scientifiques de l'histoire avaient compris que la seule explication plausible à la beauté et la complexité de notre monde est un Dieu dont le pouvoir et la créativité sont infinis. Il y a donc de bonnes raisons de croire au Créateur. »

## Devoir

(1) L’apologétique et l’intelligence: L’étudiant subira un test basé sur les questions de révision de la leçon 4 au début du prochain cours. Il devra travailler ces questions en prévision à ce test.

(2) L'apologétique et l’émotion: Vous pouvez avoir des amis ou des membres de votre famille qui soient convaincus de la véracité de l'évolution. Avant de partager les informations de cette leçon avec eux, priez le Saint-Esprit de vous accorder son assistance et de les convaincre de la vérité sur la grande création de Dieu.

(3) L’apologétique et l’action: Identifiez une personne qui a des questions sur la création. Demandez-lui si vous pouvez partager avec elle les informations que vous avez apprises dans cette leçon. Si elle croit en l'évolution, posez-lui les questions de la dernière section de cette leçon. Enfin, rapportez en classe un rapport de vos interactions avec cette personne.

## Leçon 4 Questions de révision

(1) Qu'est-ce que cela signifie de dire que l'évolution et la création sont des « propositions de foi »?

(2) Qu'enseigne la loi de la biogenèse?

(3) Selon les lois de __________________, il existe une quantité fixe de matière et d’énergie utilisables dans l’univers qui se dégradent progressivement.

(4) D’après la théorie de l'évolution, quels genres de fossiles devrait-on découvrir?

(5) Qu’est-ce que le récit biblique de la création prédit à propos des mutations génétiques?

(6) Énumérez trois faits qui parlent en faveur d’une terre relativement jeune.

(7) Récitez Genèse 2:1-3.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('95fe3515-27fb-55bf-9665-8fde060da6ff:6', '95fe3515-27fb-55bf-9665-8fde060da6ff', 6, $bl$Leçon 5 L'argument général de la foi chrétienne$bl$, $bl$## Instructions

• Qu’un test basé sur les questions de révision de la leçon 4 soit proposé.

• Que chaque étudiant résume brièvement la conversation tenue dans le cadre du devoir «l’apologétique et l’action» de la leçon 4.

• Les étudiants auront à mémoriser 1 Thessaloniciens 2:13.

• Les étudiants auront à mémoriser l’argument général en faveur de la foi chrétienne.

• Que la classe examine les questions marquées du signe ►.

• Il faut poser les questions de révision pendant la leçon et à la fin du cours.

Cette brève leçon introduit quelques arguments qui seront développés dans les leçons 6 à

8. Vous ne comprendrez peut-être pas complètement cette leçon avant d’avoir étudié les leçons suivantes. Pour mieux comprendre l'argument de la foi chrétienne, il faut lire la présente leçon, mémoriser la partie recommandée, étudier les leçons 6 à 8, puis relire cette leçon. Après avoir étudié les arguments des leçons à venir, vous pourrez revenir à cette leçon pour une meilleure compréhension.

## Introduction

Un jour, Li rencontra Jia devant leur appartement, et remarqua aussitôt qu’elle avait l'air contrariée. Après quelques minutes de conversation, Jia lui dit: «Puis-je vous poser une question? Je vous prie de me répondre en toute honnêteté. »

« Bien sûr! », répondit Li devenu inquiet. Il est vrai qu'il discute souvent avec Jia, mais il respectait la foi authentique de son amie chrétienne. Il était évident qu'elle se souciait sincèrement de lui en tant que personne. Il espérait qu'elle n'était pas en colère contre lui. Puis, il demanda: « Y a-t-il un problème? »

« Rien de sérieux, juste quelques réflexions de ma part. Nous discutons souvent à propos de la foi chrétienne, mais désirez-vous vraiment connaitre la vérité? Si vos questions ne sont que des exercices mentaux, vous ne connaitrez jamais vraiment connaître le donneur de vérité. Votre cœur cherche-t-il la vérité?

Li réfléchit quelques instants. Il enviait parfois la foi de Jia en Dieu; mais il ne se sentait pas prêt à accepter la religion de Jia, même si elle répondait à toutes ses questions. Alors, Li lui dit: «Je ne sais pas. Je pense que j'accepterai la vérité même si je ne l'aime pas. Mais je suis encore indécis.»

Jia répliqua: «Je pense que vous devez vous demander si vous êtes vraiment en quête de vérité. Sans honnêteté, nos conversations se limiteront seulement à la satisfaction de votre curiosité intellectuelle. Réfléchis-en et à demain.»

## Mise au point d’une plaidoirie pour la foi chrétienne

Au cas où vous souhaiteriez défendre la foi chrétienne, il est important de disposer d’arguments solides en faveur de l'inspiration de la Bible et la véracité du christianisme. De nos jours, on a tendance à prioriser l’utilité d’une confession religieuse sur son authenticité. Puisque l’absolu n’existe pas, dit-on, l’authenticité d’une religion est du domaine de l’incertitude.

Cependant, nous avons appris dans la leçon 2 que cet argument n'est pas du tout valide. Car, la véracité de notre foi est cruciale. Si le christianisme est en fait une arnaque, les chrétiens font donc preuve d’une grande stupidité en suivant une fausse religion.

Dans cette leçon, nous allons mettre au point un argumentaire pour la foi chrétienne. Nous y verrons que le christianisme est une foi rationnelle, historique et crédible. Cette plaidoirie soutient que:

1. La Bible est la Parole de Dieu ;

2. Jésus est le seul moyen d'accéder au ciel ;

3. La foi chrétienne est crédible.

[[img:/courses/introduction-apologetique/p060_1.webp|]]

Les leçons à venir présenteront les arguments pour chaque étape de cette plaidoirie pour le christianisme. Pour l'instant,vous allez vous familiariser aux différentes étapes (ou blocs) de cette plaidoirie.

Le premier bloc de notre argumentaire est la fiabilité historique du Nouveau Testament. Si les récits bibliques ne sont pas crédibles, le christianisme n’a donc plus de fondements. Mais si le Nouveau Testament est historiquement exact, on a en fait suffisamment de preuves pour croire que Jésus est ressuscité des morts et a accompli de nombreuses prophéties messianiques à son égard.

Les blocs de la prophétie et de la résurrection montrent que Jésus est celui qu’il déclarait être: le Messie, le Fils de Dieu et Dieu incarné. Les blocs « prophétie » et « résurrection » soutiennent la vérité selon laquelle Jésus est Dieu.

L’étape suivante de la plaidoirie stipule que Jésus est infaillible. Puisque Jésus est Dieu, son infaillibilité est donc indéniable ; ce qui implique que Jésus a toujours raison. Et selon ses paroles, la Bible est la Parole de Dieu et qu'il est le seul moyen de parvenir à Dieu.

L’infaillibilité du Christ est la pierre angulaire de notre cause: la crédibilité du christianisme! Jésus, le Fils de Dieu qui s’est fait homme, est mort sur la croix, puis ressuscité des morts afin que nous puissions être pardonnés et réconciliés avec Dieu. C'est le message de la foi chrétienne.

## Question de révision

(1) Quels sont les six blocs qui plaident en faveur de la foi chrétienne?

## La foi chrétienne est-elle crédible?

Les six blocs représentent une série de prémisses menant à une conclusion logique. Les leçons 6 à 8 présentent les arguments pour chacune de ces prémisses. Dans le cas de cette leçon, veuillez mémoriser les prémisses et la conclusion.

Prémisse A: Le Nouveau Testament est authentique historiquement.

C’est le fondement de notre argumentation en faveur de la foi chrétienne. Si le Nouveau Testament n'est pas authentique du point de vue historique, il ne peut y avoir de plaidoirie. Mais s’il s’est avéré digne de confiance, on peut défendre énergiquement pour la crédibilité de la foi chrétienne.

Prémisse B: Jésus a accompli les prophéties messianiques.

La vie, le ministère et la mort de Jésus ont accompli des dizaines de prophéties annoncées des siècles avant sa naissance.

Prémisse C: Jésus est ressuscité des morts.

Sur la base de l’authenticité du Nouveau Testament, nous pouvons nous fier aux preuves que Jésus est ressuscité des morts.

## Prémisse D: La résurrection de Jésus et l'accomplissement de la prophétie

montrent qu'il était le Messie, le Fils de Dieu incarné.

Si Jésus est ressuscité des morts et a accompli les prophéties de l'Ancien Testament concernant le Messie, il doit être le Fils de Dieu.

Prémisse E: Puisque Jésus est Dieu, il est infaillible.

Être infaillible, c'est être sans erreur. Si Jésus est Dieu, ses paroles sont absolument dignes de confiance.

## Prémisse F: Jésus-Christ a enseigné que la Bible est la Parole de Dieu et qu'il est

le seul moyen de parvenir à Dieu.

À plusieurs reprises, Jésus a témoigné que l'Écriture est la Parole de Dieu.44 À plusieurs reprises, Jésus a dit à ses auditeurs qu'il était le seul moyen d'accéder à Dieu.45

## Conclusion: Si Jésus était Dieu, nous devons avoir foi en ses paroles selon lesquelles la Bible est la Parole de Dieu et Jésus est le seul moyen de parvenir à

Dieu. Par conséquent, le christianisme est totalement crédible.

Si toutes les prémisses susmentionnées sont indistinctement valides, la conclusion doit l’être également. Et chaque prémisse repose sur la précédente, en commençant par l’authenticité historique de la Bible.

De prime abord, on aura à étudier les évidences de l’authenticité du Nouveau Testament. Les sceptiques disent: « La Bible a été copiée tellement de fois que l’on ignore actuellement ce qu’aurait été l'original », ou « Les récits du Nouveau Testament sont des mythes développés progressivement au fil du temps. Les événements originaux ne ressemblaient en rien aux récits du Nouveau Testament.»

Pouvez-vous réfuter ces allégations? Ce sont des objections communes à l’authenticité historique du Nouveau Testament. Dans la prochaine leçon, vous allez apprendre à démontrer l’authenticité historique de la Bible à quiconque.

> Je ne suis pas devenu chrétien sur la base d’une quelconque promesse divine m’assurant une vie meilleure que celle que j’avais lorsque j’étais athée. Dieu ne m'a jamais fait une telle promesse … Je suis devenu chrétien parce que les preuves à propos de la divinité de Jésus, le Fils unique de Dieu ressuscité d’entre les morts étaient plus que convaincantes. Le suivre était en fait la décision la plus rationnelle et la plus logique que je pouvais prendre. Lee Strobel

44Matthieu5:18,15:4;Marc12:36;Luc24:44-46.

45Jean14:6.

► Commentez chacune des six prémisses et de la conclusion. Assurez-vous de comprendre pourquoi la conclusion doit être vraie si les prémisses sont vraies. Mémorisez les six prémisses et la conclusion. Elles constituent le fondement des trois prochaines leçons. Vous aurez à écrire ces prémisses et la conclusion pour le test de cette leçon.

## Question de révision

(2) Récitez les six prémisses et la conclusion qui plaident en faveur de la foi chrétienne.

## L’apologétique en action - Le témoignage d'une personne en quête de vérité

Jordan Monge46 était athée pendant tout le lycée. Lorsqu’elle fut approchée par des chrétiens qui voulaient lui parler de la Bible, elle les réduisit en silence en réfutant tous leurs arguments.

En 2008, Jordan s'est rendu à l'Université de Harvard –dont la devise est Veritas, «Vérité» pour poursuivre des études gouvernementales. Ce fut à Harvard que cette étudiante athée se retrouva face à face à la vérité éternelle.

À Harvard, Jordan développa une amitié avec Joseph Porter un autre étudiant qui était un chrétien convaincu. D’une brillance d’esprit inégalée, Porter était un chrétien qui pouvait répondre aux arguments de Monge contre l'existence de Dieu. Argument après argument, le jeune chrétien lui répondait avec respect et attention. Elle n'avait jamais rencontré un chrétien aussi documenté.

Bien qu’athée, Mlle Monge admettait l’existence des lois morales absolues qui régissent l’univers. Joseph lui montra le caractère contradictoire d’une philosophie qui admet l’existence des normes absolues du bien et du mal sans croire en un être qui a mis en place ces absolus. Il lui a également souligné le caractère incohérent d’une théorie qui laisse à croire que l'univers avait été créé par le «Big Bang» sans montrer que quelqu'un ou quelque chose avait provoqué ce Big Bang.

À la lumière de ces arguments, Jordan devint un déiste ; mais elle refusait de croire que Jésus était le Dieu incarné.47 Après de nombreuses lectures sur le sujet, elle finit par apprendre une définition de l’amour selon les chrétiens : c’est «un engagement à assurer inconditionnellement le bonheur de l'autre». Mlle Monge comprit que c'était la raison pour laquelle Dieu condamna son Fils à la mort pour les pécheurs. «Car Dieu a tant aimé le monde qu'il a donné son Fils unique.» Quel amour exceptionnel!

Un jour, Jordan, lisant pour la première fois l'histoire de la crucifixion, se mit à pleurer et réalisa la beauté de l'amour sacrificiel de Dieu.

46AdaptationdutémoignagedeJordanMongepubliédansChristianityToday,mars2013 https://www.christianitytoday.com/ct/2013/march/atheists-dilemma.html.

47Undéisteaccepteun«pouvoirdivin»maisnecroitpasqueDieuserévèledemanièrepersonnelleàl'humanité.Undéiste rejettel'incarnationetd'autresformesderévélationspéciale,maisacceptelarévélationgénéraleàtraverslanature. Au cours des mois qui ont suivi, elle étudia les écrits de fameux chrétiens tels qu'Augustin, Blaise Pascal et C.S. Lewis. Elle commença à comprendre que la foi chrétienne n’est pas seulement agréable, mais elle est aussi digne de confiance. Le jour de Pâques de l’année 2009, Jordan Monge fut baptisée en témoignage à sa nouvelle foi ; et pour la première fois, elle expérimenta Veritas, la vérité.

## Conclusion

Le lendemain matin, Li attendait Jia sur le trottoir. «J'ai réfléchi à votre question. Je ne pense pas que vous puissiez prouver la véracité de la foi chrétienne, car je pense qu’elle est un conte de fée. Cependant, je veux être une personne honnête. Si vous m’en prouvez la véracité, j'admettrai mon erreur et j'essaierai d’y croire.

Jia répondit avec joie: «C'est tout ce que je demande Li. Je crois que le Dieu de la vérité se révélera à tous ceux qui recherchent vraiment la vérité. J'ai étudié les raisons de croire à la foi chrétienne. Avec l’aide de Dieu, je pense pouvoir vous montrer qu'il y a de bonnes raisons de croire que Dieu existe et que Jésus-Christ a vécu, est mort et a été ressuscité afin de nous amener à entretenir une relation avec Dieu. Nous parlerons de la Bible la semaine prochaine et de ses affirmations à propos de Jésus-Christ, le Messie.

## Devoir

(1) L’apologétique et l’intelligence: L’étudiant subira un test basé sur les questions de révision de la leçon 5 au début du prochain cours. Il devra travailler ces questions en prévision à ce test.

(2) L'apologétique et l’émotion : une discussion apologétique avec un incroyant comporte le danger de provoquer une compétition intellectuelle. Cela peut amener le sceptique à penser ques'ilarrive àaccepter lavéracité de lafoichrétienne,il« perd »automatiquement le débat. Demandez à Dieu de vous rendre sensible aux personnes à qui vous témoignez votre foi. Les apologètes doivent communiquer cœur à cœur, pas seulement tête à tête.

(3) L’apologétique et l’action : Après avoir étudié l'argument de la foi chrétienne, partagez ces prémisses avec un incroyant. S’il est possible, communiquez-les à la personne avec qui vous avez parlé lors des leçons précédentes. Demandez-lui la permission de lui démontrer la crédibilité de l’information contenue dans les blocs. N'oubliez pas que votre objectif n'est pas de gagner une dispute, mais de saisir l'occasion de partager la vérité. Prenez des notes sur votre conversation pour un éventuel partage en classe lors de la prochaine séance.

## Leçon 5 Questions de révision

(1) Quels sont les six blocs d’information qui plaident en faveur de la foi chrétienne?

(2) Récitez les six prémisses et la conclusion qui plaident en faveur de la foi chrétienne.

(3) Récitez 1 Thessaloniciens 2:13.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('95fe3515-27fb-55bf-9665-8fde060da6ff:7', '95fe3515-27fb-55bf-9665-8fde060da6ff', 7, $bl$Leçon 6 L’authenticité du Nouveau Testament$bl$, $bl$## Instructions

• Qu’un test basé sur les questions de révision de la leçon 5 soit proposé.

• Que chaque étudiant résume brièvement la conversation tenue dans le cadre du devoir «l’apologétique et l’action» de la leçon 5.

• Les étudiants auront à mémoriser 2 Timothée 3: 16-17.

• Que la classe réponde aux questions marquées du signe ►.

• Il faut poser les questions de révision pendant la leçon et à la fin du cours.

• La présente leçon est très dense et elle contient beaucoup d'informations pertinentes. Il serait profitable de l’enseigner en deux séances.

## Introduction

Jia était assis dans le parc et lisait le récit de la crucifixion et de la résurrection de Jésus. Après son adhésion à la foi chrétienne, laquelle histoire était son récit préféré du Nouveau Testament. Elle avait l’habitude de lire l'Évangile de Jean si souvent qu'elle était capable de narrer l’histoire de la résurrection de mémoire.

En passant près delà, Li put la voir en train de lire la Bible. Il lui demanda «Jia, pourquoi vous n’arrêtez pas de lire ce livre? Il n'est pas plus instructif que les vieilles légendes de la Chine antique.»

Jia répliqua: «Ce récit n’est pas un légende, c'est la Parole de Dieu. Les faits racontés dans ce livre ont été rédigés par des contemporains de Christ. Ce livre me permet aussi de saisir la dimension de l’enseignement et des miracles de Jésus comme si j’en étais un témoin oculaire. J'aime bien ce livre! »

Li lui dit avec un sourire: «Je suis certain que c'est intéressant ! Mais les Évangiles ont été rédigés des années après la mort de Jésus. Nombreuses sont les histoires de la vie de Jésus qui ont été déformées lors de la rédaction du Nouveau Testament. On ne peut donc en tirer aucune information historique valide. C'est un livre religieux, non un document historique. Vous pouvez y « croire » si vous le souhaitez, mais vous ne pouvez pas savoir si le contenu est vrai. »

« Je ne suis pas d'accord! » répondit Jia. «Mon avenir éternel repose sur ce livre qui n’est rien que la vérité. Me permettez-vous de vous présenter des preuves qui parlent en faveur de l’authenticité de ce livre? Certainement j'ai la foi, mais celle-ci s’enracine dans l’histoire. »

► Que répondriez-vous à Li? Peut-on se fier aux récits de la Bible? Comment pouvonsnous savoir que ces histoires sont authentiques?

## La date de rédaction du Nouveau Testament

On a tendance à prioriser la sincérité d’un adepte sur l’objet de sa foi. Nous avions abordé le problème posé par cette conception dans la leçon 2. Même si vous croyez sincèrement que le contenu d’un verre de poison soit de l'eau, le poison vous tuera certainement si vous en buvez. La foi n’est pas suffisante. Il faut qu’elle soit fondée sur la vérité.

Dans la leçon 5, nous avons fait une étude sur l’argument général en faveur le christianisme. Vous y avez appris à défendre le christianisme à partir des informations des ‘blocs’ et des prémisses. Il est maintenant nécessaire d’établir la véracité de toutes les prémisses. Si elles sont correctes, correcte aussi sera la conclusion. Mais il faut de prime abord en démontrer l’exactitude, en commençant avec la première prémisse ou le premier ‘bloc’ de construction.

► Quel serait le sort de la foi chrétienne s’il avait été prouvé que le christianisme du Nouveau Testament était historiquement une arnaque?

Les chrétiens adhèrent à une fausse religion si le Nouveau Testament n'est pas historiquement authentique. Le Nouveau Testament est-il historique? Dans cette leçon, on aura à étudier et à réfuter trois objections assez répandues à propos de l’authenticité du Nouveau Testament.

## Objection 1: La rédaction du Nouveau Testament se situe entre le deuxième et le troisième siècle après la mort du Christ. Et la plupart des histoires du Nouveau

Testament sont des mythes.

Les sceptiques soutiennent que le Nouveau Testament a été écrit entre le deuxième et le troisième siècle après la mort de Jésus. Avant cette période, la transmission des événements de la vie de Jésus se faisait oralement et non à l’écrit. Ce qui n’écarte pas la possibilité d’une quelconque modification des récits. Ceux qui ont de telles objections soutiennent le caractère mythologique de nombreux récits des Évangiles qui furent fabriqués de toute pièce vers la fin du deuxième siècle ap. J.-C.

## Réponse à l'objection #1: La rédaction du Nouveau Testament était complètement achevée soixante ans après la mort de Jésus. La brièveté de cette période ne pouvait pas favoriser la déformation de l’histoire de Jésus en récits

mythologiques.

Il existe des preuves tangibles montrant que le Nouveau Testament a été rédigé par des témoins oculaires de la vie de Jésus. Et des témoins oculaires des faits racontés dans les Évangiles vivaient encore du temps de la rédaction. Si les faits racontés étaient fausses, ces gens seraient les premiers à le savoir.

Nous avons des preuves tangibles qui montrent également que le Nouveau Testament était complet soixante ans après la mort de Jésus. En effet, la plupart des livres du Nouveau Testament ont été rédigés environ trente ans après la mort du Christ. Voici quatre éléments de preuve soutenant notre réponse à la première objection.

[[img:/courses/introduction-apologetique/p067_1.webp|]]

1. Des manuscrits du deuxième siècle ont été découverts. Le papyrus de Jean Rylands48 est un fragment de l'Évangile de Jean retrouvé en Égypte. Cette copie de Jean remonte à 125 ap. J.-C. À moins que le texte original fût rédigé des années avant, la possession et l’acheminement d’une copie en Égypte, qui deviendrait le papyrus de Jean Rylands, n’aurait pas été possible en 125 ans ap. J. –C.

2. Les pères de l'église primitive49 comme Clément et Ignace citaient des livres du Nouveau Testament datant de 100 après J.-C. Preuve justificative montrant que ces livres étaient déjà en circulation à l’époque.

3. De nombreux textes du Nouveau Testament étaient en grande partie complets avant la destruction de Jérusalem par l'armée romaine en l'an 70 de notre ère, car ces textes ne font aucune référence à cet événement historique de l’ère chrétienne, comme si un tel événement ne s’était jamais produit. La destruction de Jérusalem a eu des conséquences majeures sur l’Église. Un auteur qui aurait contribué à la rédaction du Nouveau Testament après l’an 70 sans évoquer la destruction de Jérusalem serait analogue à un historien qui rédige l’histoire de l’Angleterre du XXème siècle sans relater la seconde guerre mondiale.

4. Les épitres de Paul ont été rédigés avant sa mort, au milieu des années soixante, ainsi que le livre Actes des apôtres.50 Or, Actes 1: 1-2 montre que la rédaction de l'Évangile de Luc précède celle du livre des Actes. Ainsi, il est aisé de conclure que l'Évangile de Luc fut rédigé bien avant le milieu des années 60.

Conclusion: Les récits du Nouveau Testament ont été rédigés par des témoins oculaires quelques décennies après la mort de Jésus.

48Image:"P52recto",JohnRylandsLibrary,retrievedfromhttps://commons.wikimedia.org/wiki/File:P52_recto.jpg,public domain.

49Leterme«pèredel’église»désignelesévêquesquiontdirigél'Églisechrétienneaucoursdespremierssièclesdel’ère chrétienne.

50L'empereurromainNéronmouruten68.Selonl'historiendel'Église,Eusèbe,PaulfutexécutépendantlerègnedeNéron.

[[img:/courses/introduction-apologetique/p068_1.webp|Date L'événement 33 ap. JC. L'ascension de Jésus 65 ap. JC. La mort de Paul 70 ap. JC. La destruction de Jérusalem 100 ap. JC. Clément et Ig]]

## Question de révision

(1) Réfutez l'objection ci-après: « La rédaction du Nouveau Testament se situe entre le deuxième et le troisième siècle après la mort du Christ. Et la plupart des histoires du Nouveau Testament sont des mythes.» Pour justifier votre réponse, fournissez au moins trois éléments de preuve.

## L’authenticité du Nouveau Testament: le test bibliographique

Nous avons déterminé la date approximative de la rédaction du Nouveau Testament, mais le texte dont nous disposons actuellement, est-il conforme au texte original? Certains sceptiques avancent que le texte actuel du Nouveau Testament est différent des documents originaux. Il est donc imprudent de faire confiance au Nouveau Testament si nous n'avons pas les textes originaux.

Pour déterminer l’authenticité d’un document historique, on le soumet habituellement à trois tests majeurs. Utilisé pour n'importe quel texte littéraire ancien, ce triple test facilite la vérification de l’authenticité historique d’un document. Le test bibliographique en est le premier des trois.

Le test bibliographique examine la méthode de préservation d’un document et permet de déterminer le degré de fidélité du document par rapport à l’original. Ce test se réalise sur trois aspects:

1. Le temps. Cet aspect évalue le nombre d’années existant entre le document original et les copies disponibles au moment du test. Plus la période de temps est courte, plus les copies disponibles sont crédibles.

2. Le nombre. Cette partie du test s’intéresse au recensement des copies manuscrites du document en question. Plus le nombre de copies est élevé, plus il est possible de rapprocher le texte de l’original.

3. La qualité. Cette opération analyse par comparaison les similitudes et les variations pertinentes des manuscrits existants. Si ces variations sont négligeables, le document est plus ou moins conforme au texte original.

Ces analyses réfutent tous les objections des sceptiques qui discréditent la crédibilité des copies du Nouveau Testament. Considérons une autre objection de ces sceptiques.

## Objection 2: Les copies du Nouveau Testament ne sont pas crédibles en raison de l’énorme intervalle de temps écoulé entre la date de retranscription de ces copies

et celle de la rédaction des manuscrits originaux.

Cette objection met en évidence un fait indéniable dans le domaine de la retranscription d’un document: plus le temps passe,plus élevé est le risque de commettre des erreurs dans les copies. Toutefois, cette objection a tort d’affirmer qu'il y avait une période considérable entre les manuscrits originaux et les copies, et qu’il est impossible de faire confiance au texte actuel du Nouveau Testament.

## Durée

La réfutation d’une telle objection nous oblige à considérer le nombre d’années écoulées entre la date des textes originaux et celle des copies les plus anciens qui sont actuellement disponibles.

## Réponse à l'objection #2: L’intervalle de temps entre les manuscrits originaux et les copies du Nouveau Testament est plus court pour toute autre œuvre littéraire

de l’antiquité.

La période séparant les textes originaux des copies les plus anciennes de la plupart des œuvres grecques classiques est d'environ 1 000 ans. Par exemple, une période de 950 ans sépare l’original des Annales de Tacite de la copie la plus ancienne (la seconde moitié de l’original). En revanche, cette période est environ 150 ans pour la plupart des livres du Nouveau Testament.

[[img:/courses/introduction-apologetique/p069_1.webp|Date L'événement 33 ap. JC. L'ascension de Jésus 60 JC. La plupart des textes originaux du NT 125 JC. Le papyrus Rylands 200 JC. La plupart ]]

Cette chronologie montre que la plupart du Nouveau Testament était déjà en circulation moins de trente ans après l'ascension de Jésus. Par ailleurs, on dispose des copies pour la plupart des livres du Nouveau Testament qui datent 150 ans environ après les manuscrits originaux. Comparez cette période à celle d'autres textes classiques grecs très célèbres.

[[img:/courses/introduction-apologetique/p070_1.webp|Période entre la première Auteurs Œuvres publication et la première copie Platon Tétralogies 1300 ans César Guerres gauloises 950 ans Tacite]]

Il est à souligner cette période relativement courte qui sépare les documents originaux du Nouveau Testament des copies les plus anciennes. Or, personne ne nous encourage à mettre les œuvres de Platon ou de César en question. Si ces écrits ont survécu pendant 1 000 ans sans être falsifiés, pourquoi donc penser que le Nouveau Testament a été falsifié au cours de ces 150 ans?

Les historiens acceptent l’authenticité des autres documents anciens au bout de 1 000 ans. Pourtant, sans aucune raison valable, les sceptiques rejettent l’authenticité du Nouveau Testament, même si le test d’authentification montre que ce Nouveau Testament est plus fiable que d’autres documents anciens.

## Objection 3: Même si la période de temps séparant les textes originaux des plus anciennes copies soit relativement courte, il est impossible de savoir ce qu’aurait été le texte original à cause des nombreuses différences existant entre les manuscrits du Nouveau Testament qui nous sont parvenus. Il y a beaucoup trop

de discordances entre ces manuscrits.

Cette objection à l’authenticité du Nouveau Testament est soutenue d’un commun accord. Partant de cette objection, les mormons affirment, d’une part, que nous avons besoin du livre de Mormon, et d’autre part, les musulmans précisent que nous avons besoin du Coran.

► Que répondriez-vous à un mormon qui pense que nous avons besoin du livre de Mormon parce que le Nouveau Testament n'est pas authentique?

## Réponse à l'objection 3: Le nombre insignifiant de variations constatées dans tous les manuscrits du Nouveau Testament ayant survécu, est la preuve que le texte du Nouveau Testament est crédible. Les aspects du « nombre » et de la

« qualité » du test bibliographique le démontreront.

## Le nombre des copies

La question de nombre correspond à la quantité des plus anciens manuscrits disponibles à des fins de comparaison. Plus il existe de manuscrits, plus il est possible de se rapprocher du texte original. Cette illustration montre l'intérêt d’un grand de nombre de manuscrits.

[[img:/courses/introduction-apologetique/p071_1.webp|]]

Imaginez que le premier X en haut du triangle soit le texte original, et les autres x des copies ultérieures. Même s'il existe de légères différences entre les derniers x, il est évident que chaque copie est un «x». Si vous lisez la quatrième ligne (les dernières copies) vous n’allez pas lire un groupe de «o».

Cela montre l'importance du nombre de copies. Comme nous n'avons plus les manuscrits originaux, nous comptons sur les copies pour découvrir ce qui a été écrit dans le texte original. La meilleure façon de reconstruire l'original est de comparer autant de manuscrits que possible. Si de nombreux manuscrits sont analysés, nous pouvons déterminer la forme originale de chaque texte.

Combien de copies du Nouveau Testament qui sont disponibles? Les chercheurs ont trouvé environ 25 000 fragments et manuscrits, comprenant plus de 5 800 manuscrits grecs, plus de 10 000 manuscrits latins et des milliers de manuscrits rédigés en d'autres langues.

Par ailleurs, il y a des milliers de citations du Nouveau Testament dans les écrits des pères de l'église. On pourrait reconstituer pratiquement tout le Nouveau Testament uniquement avec ces citations.

Comparez ces données à la quantité de manuscrits de la littérature grecque et romaine classique. Après le Nouveau Testament, l’Iliade d’Homère est de loin l’œuvre littéraire de l’antiquité ayant le plus grand nombre de copies actuellement disponibles. Par rapport aux 25 000 exemplaires du Nouveau Testament, il y a environ 1 800 copies de l’Iliade. Ainsi, les preuves de fiabilité des manuscrits du Nouveau Testament sont de loin supérieures à celles de la littérature grecque et romaine classique. Une fois de plus, ces preuves montrent qu’on peut se fier à l’authenticité du Nouveau Testament.

> Le chrétien peut tenir sa Bible et affirmer sans crainte ni hésitation qu'il détient dans sa main la vraie Parole de Dieu transmise dans son intégralité aux générations à travers les siècles. Sir Frederick Kenyon, Director of the British Museum

## La qualité des copies

La question de la qualité examine les différences existantes entre des manuscrits d’un texte ancien. Pour comprendre cette affirmation, considérez l'illustration ci-après.

[[img:/courses/introduction-apologetique/p072_1.webp|]]

Illustration 1

Comme l’exemple précédent, imaginez que le premier X soit le texte original, les autres lettres des copies. Dans cette illustration,les différences sont énormes,puisque «x»devient «z» ou «o». Ces copies ne sont pas de bonne qualité.

Maintenant comparez l’illustration 1 à l’exemple 2 suivant:

[[img:/courses/introduction-apologetique/p072_2.webp|]]

Illustration 2

On voit que les copies ultérieures ont de légères différences. Évidemment, chacune des lettres est «x». Ces copies sont de meilleure qualité.

L'exemple 2 illustre correctement les différences existantes entre les copies du Nouveau Testament. D'après l'examen de milliers d'anciens exemplaires, il s'avère que moins de 1% du Nouveau Testament est substantiellement affecté par des variations minimes d’ordre sémantique (environ 400 mots sur 138 000 mots du NT).51 Bien qu’une variation de l’ordre de 1% ne soit pas négligeable, elle n’affecte pour autant aucun enseignement doctrinal majeur ou valeur morale du Nouveau Testament. En outre, si une importante doctrine est influencée par un texte biblique discutable, elle est aussi rectifiée par d’autres versets qui sont clairs et directs.

51Ilexisteungrandnombredevariantesparmilescopies,maislagrandemajoritéd'entreellessontdesfautesd'orthographe oudesmodificationsd’ordresémantique,quin'affectentpaslesensdutexte.

Sion compare ce fait àd’autre œuvre lalittérature antique grecque etromaine,on découvre que le Nouveau Testament est très authentique. En termes de qualité, le livre d’Homère est l’unique texte ancien qui se rapproche des copies du Nouveau Testament.

Même si ces arguments confirment que les copies soient conformes au texte original, ils ne prouvent pas que la Bible soit la Parole de Dieu. Mais les chrétiens sont convaincus que le Nouveau Testament est constitué de textes inspirés par Dieu au premier siècle de notre ère.

## Questions de révision

(2) Que montre le test bibliographique dans le cadre de son application à un document ancien?

(3) Dressez une liste des trois aspects du test bibliographique relatif à l’authenticité du Nouveau Testament.

(4) Certains disent: « on ne peut pas se confier aux copies du Nouveau Testament, car il y a trop de différence de temps entre les manuscrits originaux et les premières copies survivantes. » Comment la question de la «durée» du test bibliographique répond-elle à cette objection?

(5) Réfutez l'objection suivante: « Même si la période de temps séparant les textes originaux des plus anciennes copies soit relativement courte, il est impossible de savoir ce qu’aurait été le texte original à cause des nombreuses différences existant entre les manuscrits du Nouveau Testament qui nous sont parvenus. Il y a beaucoup trop de discordances entre les manuscrits.»

## L’authenticité du Nouveau Testament: Test de preuves internes

Aprèsavoirexaminéletestbibliographique,certainssceptiquesrépliqueront:«D’accord! On dispose du message rédigé par les auteurs du Nouveau Testament. Mais comment peut-on savoir ce qu'ils ont écrit est objectivementcorrect? Ils ont probablement inventé un mythe.»

## Objection #4: On ne peut pas faire confiance aux récits des auteurs du Nouveau

Testament, car ils ne sont pas des témoins crédibles.

Pour répondre à cette objection, on va examiner les preuves internes et externes de l’authenticité de la Bible. Le test de la preuve interne examine les Ecritures ellesmêmes. Lequel test analyse le texte afin de déterminer si on peut faire confiance à l'auteur. La preuve interne demande: «Peut-on faire confiance au message de l’auteur? Était-il honnête et compétent?» Le test de la preuve externe par contre cherche des informations externes qui corroborent la vérité du Nouveau Testament.

## Réponse à l'objection #4: Le test des preuves internes et externes montrent que

le Nouveau Testament est un récit authentique.

## Preuve interne: témoignage des témoins oculaires

► Lisez 2 Pierre 1:16; 1 Jean 1: 1; Luc 1: 1-4. Qu’est ce ces versets disent sur le témoignage des auteurs?

Le récit des Évangiles est basé sur des témoignages oculaires et auriculaires des gens qui entretenaient des rapports étroits avec Jésus. Donc, ils ont rapporté ce qu'ils ont vu et entendu personnellement.

On peut faire confiance à leurs récits pour deux raisons:

1. L’expérience des disciples avec Christ était la plus sublime de leurs vies. Ce temps vécu avec Christ était si cruciale ; ce pourrait être la raison pour laquelle ils se sont souvenus des détails.

► Pouvez-vous vous rappeler où vous étiez un mardi matin six mois avant d'étudier cette leçon? Probablement non. Mais pouvez-vous vous rappeler où vous étiez lorsque vous avez donné votre vie à Christ et êtes devenu l'enfant de Dieu? Probablement oui ! On se souvient des détails des événements importants plus que ceux de la vie quotidienne.

2. Jésus dit à ses disciples que le Saint-Esprit leur rappellerait tout ce qu'il leur avait dit (Jean 14: 25-26).

## Preuve interne: la présence de témoins vivants

De nombreux témoins étaient vivants lors de la rédaction des Évangiles. Ces gens connaissaient Jésus, et le sauraient si les Évangiles contenaient des histoires imaginaires.

Certains de ces témoins étaient des incroyants. Ces critiques auraient pour but de discréditer les apôtres. Si les auteurs avaient commis une erreur, les opposants le signaleraient. Par exemple, si les dépouilles mortelles de Jésus étaient toujours dans la tombe, il serait simple pour les dirigeants juifs de dire: « Voici le corps! »

Les Évangiles racontent l'histoire de Jésus nourrissant 5 000 hommes,ainsique des femmes et des enfants. Si ce récit était faux, une personne aurait dit: «J'étais présent ce jourlà. Cela ne s'est pas déroulé ainsi. Nous avions tous apporté nos propres déjeuners. »

## Preuve interne: les auteurs sont morts pour leur foi

Les apôtres furent tous tués pour leur foi. Certains d'entre eux subirent la torture et la persécution, et d’autres furent martyrisés.S’il arrive que des gens acceptent de mourir pour ce qu'ils croient être la vérité, ils ne mourront jamais pour une fable.

D’ailleurs,silarésurrection n'avait pas eu lieu,les disciples seraient les premiers àle savoir. Des disciples qui disparaissaient dans la clandestinité après l'arrestation de Jésus sous l’impulsion de la peur n’accepteraient pas de mourir pour une fourberie. La volonté de sacrifier leur vie pour leur foi confirme donc le bien fondé de leur conviction. La crédibilité et la compétence des auteurs des Évangiles constituent une preuve interne témoignant en faveur de l’authenticité du Nouveau Testament.

## « Qu’en est-il des contradictions trouvées dans la Bible? »

Randall McElwain enseignait dans un séminaire en Afrique. L'un des étudiants avait été instruit par des théologiens libérauxquirejettent lavéracité de laBible.Ces libéraux avaient convaincu le jeune étudiant que la Bible est truffée de contradictions. Toni disait à Randall presque tous les jours: «J'ai trouvé une contradiction dans la Bible. Pouvez-vous me l’expliquer? »

Au début, Randall était contrarié et même inquiet de son incapacité à fournir des réponses satisfaisantes aux questions posées par Toni. Mais, au fur et à mesure qu’ils étudiaient, Randall réalisait que ces «contradictions» étaient dues à une mauvaise compréhension de la Bible. À la fin du cours, Toni admettait avec joie que «la Bible est beaucoup plus authentique que je ne le pensais».

Pour aborder les hypothèses de contradiction, on doit appréhender la loi de la noncontradiction. Selon laquelle loi: « Une déclaration ne peut être à la fois vraie et fausse en même temps et dans le même sens. » Ainsi, si une déclaration contredit absolument une autre, au moins l’une de ces déclarations ne peut être vraie.

Pour qu'une déclaration puisse radicalement en contredire une autre,ilne doit y avoir aucun moyen de justification des deux affirmations de manière simultanée. Ce n'est pas une contradiction réelle s'il y a une explication logique possible. Les exemples relevés par Toni étaient des contradictions apparentes et fictives. Considérons maintenant quelques exemples de contradictions apparentes et réelles:

## Une contradiction apparente :

Jeni a dit: «En allant à l’école ce matin, j’ai vu une voiture bleue impliquée dans un accident. »

Robert a dit: «En allant à l’école ce matin, j’ai vu une voiture rouge impliquée dans un accident. »

Toutefois, quelqu’un pourrait prétendre que ces deux histoires se contredisent.

Mais ce n'est qu'une contradiction apparente. Il est possible que Jeni et Robert n’aient pas vu le même accident. Ilest aussipossible que les deux voitures se soient trouvées impliquer dans le même accident; Jeni a vu la voiture bleue et Robert celle qui était rouge. Les deux histoires peuvent être vraies. Donc, ce n'est pas une contradiction réelle.

## Une véritable contradiction :

Jeni a déclaré: «j'ai vu ce matin une vache se faire renverser par une voiture bleue sur le chemin de l'école. »

Robert dit: «J'ai vu le même accident. Mais il ne s’agissait pas d’une voiture bleue qui a renversé une vache, mais d’une voiture rouge heurtant un cheval. »

Cette histoire est une véritable contradiction. Les deux récits ne peuventpas être vrais. L’un des récits au moins est incorrect.

## Une prétendue contradiction dans les évangiles

Voici un exemple tiré des Évangiles. Selon Matthieu, il y avait un ange près du tombeau de Jésus, tandis que Luc parle de deux anges.

► Est-ce une contradiction apparente ou une contradiction réelle? Expliquez votre réponse.

Est-ce absolument une contradiction? Non, car, Matthieu n’affirme pas de manière absolue qu’il y avait «un seul ange» sur la tombe. Il en mentionne juste un seul. On ne peut le condamner d’avoir mentionné qu'un seul ange. Mais Luc, un historien qui avait le gout des détails, a rapporté la présence de deux anges.52

Après 2000 ans d’études, aucun sceptique n’a pu trouver des contradictions réelles dans la Bible. En fait, au fur à mesure que l’on acquiert de nouvelles connaissances sur la science, l’histoire et la Bible, les prétendues contradictions de la Bible se résolvent elles-mêmes. Et la liste des contradictions apparentes donc devient de plus en plus courte.

## Questions de révision

(6) Réfutez l'objection suivante: « On ne peut pas faire confiance aux récits des auteurs du Nouveau Testament, car ils ne sont pas des témoins crédibles.»

(7) Précisez trois raisons qui prouvent que le Nouveau Testament réussit le «test de la preuve interne».

(8) Que dit la loi de la non-contradiction?

(9) Quelqu'un peut-il démontrer une violation réelle de la loi de la non-contradiction dans les Écritures?

## L’authenticité du Nouveau Testament: Le test des preuves externes

Le test de la preuve interne examine la Bible elle-même afin de déterminer le degré d’honnêteté et d’efficacité de l'auteur.Le test de lapreuve externe cherche des informations externes qui rendent témoignage du document. Dans le cas du Nouveau Testament, ce test demande: «Quelles sont les preuves externes à la Bible qui témoigne en faveur de la véracité du Nouveau Testament? »

52Pourunautreexemple,revenezàlaleçon1etlisezlerécitdelaconversationdeJiaetLiaumomentdelacrucifixionde Jésus.Ceciestunautreexempled'unecontradictionapparenteetfictive.

Des preuves fournies par des auteurs chrétiens de l’époque.

La foi des premiers leaders chrétiens était basée sur la vérité des Évangiles. Ces premiers chrétiens ont risqué leur vie pour leur foi à l’instar des apôtres.

Papias connaissait personnellement l'apôtre Jean. C’est lui qui laissait croire que Jean avait témoigné que l'Évangile de Marc était basé sur les souvenirs de Simon Pierre de la vie et du ministère de Jésus. Ceci est une preuve externe montrant que l'Evangile de Marc est une compilation des récits venant des témoins oculaires du ministère de Jésus.

Irénée est né vers l'an 125 de notre ère, moins de quarante ans après la rédaction de l’Évangile de Jean. Irénée a écrit:

« Le fondement sur lequel reposent ces Évangiles est si solide que les hérétiques eux-mêmes en témoignent. De plus, chacun d'eux s'efforce, à partir de ces documents, d'établir sa propre doctrine. »

À en croire Irénée, même les hérétiques de son époque manifestaient un profond respect à l’endroit des Évangiles. L’authenticité de ces documents était sans doute indiscutable.

## Des preuves fournies par des documents non chrétiens

Qu’est ce qu’on saurait sur Jésus et sur le début du christianisme si on ne disposait pas la Bible ? Les preuves externes analysent des documents d’origine laïque confirmant les récits du Nouveau Testament.

Les confirmations tirées des documents historiques non chrétiens ayant rapport à la Bible concernent principalement le Nouveau Testament. Parmi ces écrits, on a:

• La lettre de Pline le Jeune, gouverneur de la Bithynie, à l'empereur Trajan en l'an 112 de notre ère.

• Les œuvres littéraires de Josèphe, un historien juif.

• Les écrits de Tacite, sénateur et historien romain

• Les écrits de Lucian, un écrivain grec du deuxième siècle

• Les écrits de Suétone, un historien romain

• Le Talmud, un commentaire juif sur la loi de Moïse

Ces sources non chrétiennes confirment plusieurs récits du Nouveau Testament:

• Jésus a été crucifié sous Ponce Pilate à la Pâque (Tacite, Josèphe, Talmud).

• Ses disciples ont cru qu'il était ressuscité des morts trois jours plus tard (Josèphe).

• Les dirigeants juifs ont accusé Jésus de magicien et ont cru qu'il était un batard (Talmud).53

• Le christianisme se répandit à Rome (Tacite, Suétone).

• Néron et d'autres dirigeants romains ont persécuté et martyrisé les premiers chrétiens (Tacite).

• Les chrétiens rejetait le polythéisme, adorait le Christ et vivait selon son enseignement (Pline, Lucien).

Touts ces faits historiques sont connus à partir de l’histoire juive et laïque. C’est une confirmation externe de l’authenticité historique du Nouveau Testament.

## Des preuves à l'appui fournies par l'archéologie

L'archéologie constitue une source importante de preuves externes. Dès le XIXème siècle, les archéologues ont pu découvrir plusieurs régions mentionnées dans le Nouveau Testament. À maintes reprises, le résultat de leur étude correspondait exactement au récit du Nouveau Testament.

## L’apologétique en action - Le témoignage de William Ramsay (1851-1939)

[[img:/courses/introduction-apologetique/p078_1.webp|]]

Monsieur William Ramsay était compté parmi les archéologues les plus respectés au début du XXème siècle.54 Il eut pour tuteurs les plus grands érudits de l’époque lorsqu’il étudiait à Aberdeen et à Oxford. Puisque ses professeurs rejetaient la Bible, Ramsay estimait que la Bible n’avait aucune importance en tant que document historique.

Quelque temps après, Ramsay se rendit en Grèce et en Asie mineure en vue d’étudier le monde antique. Au début, il ne s’intéressait pas à lire le rapport biblique sur cette partie du monde, car il supposait que la Bible n'était pas authentique. En revanche, lorsqu’il entama une étude des textes de Luc, l'exactitude du récit l’étonna grandement.

Ramsay passa le reste de sa vie à étudier le livre Actes des apôtres et les épitres pauliniennes. Lorsqu’il entama ces études, beaucoup de villes mentionnées dans les Actes étaientjusqu’alorsinconnues.Mais,RamsayfutconvaincuparlasuitequeActesdesapôtres est un récit objectif du monde antique. William Ramsay écrivit par la suite des livres d’histoire et de géographie sur l'Asie mineure, sur les voyages de l’apôtre Paul, et sur

53MêmelesopposantsdeJésussavaientqu'ilfaisaitdesmiracles(ilsl'appelaientlemagicien)etqu'ilétaitnédefaçon inhabituelle.

54Image:"PortraitofSirWilliamRamsay",retrievedfromtheWellcomeCollection, https://wellcomecollection.org/works/fwfdpnry,licensedunderCCBY4.0,desaturatedfromtheoriginal. beaucoup d’autres sujets. Ce brillant archéologue a pu donc accepter la crédibilité du Nouveau Testament.

## Pièce 1: L’authenticité des textes de Luc

Monsieur William Ramsay utilisa les textes de Luc dans l’étude de la géographie de l'Asie mineure. Il découvrit que la connaissance de Luc en matière d'histoire et de géographie était de loin insurpassable comparativement aux autres auteurs de l’antiquité. Par exemple, Luc mentionne dans ses œuvres environ trente-deux pays, cinquante-quatre villes et neuf îles. Pour chaque cas étudié, Ramsay découvrit que le récit de Luc est complètement exact.

## Pièce 2: Le siège du juge Pilate

Jean 19:13 fait référence à un tribunal où siégeait Pilate pour le jugement de Jésus.

« Pilate, ayant entendu ces paroles, amena Jésus dehors; et il s'assit sur le tribunal, au lieu appelé le Pavé, et en hébreu Gabbatha. »

Les critiques libéraux ont qualifié cette histoire de mythe pendant de nombreuses années. Ils affirmaient que l’on ne peut pas faire confiance à cette histoire, car il n’existe aucune référence à un «pavé en pierre» dans l'histoire juive ou laïque.

Mais les archéologues ont découvert ce pavé, et tous ceux qui visitent Jérusalem peuvent le voir. Lorsque le général romain Titus détruisit Jérusalem, il fit construire des casernes au-dessus du Pavé. Lors de l’effondrement de ces casernes, d'autres bâtiments furent construits au sommet. Puis, le pavé disparut complétement au fil du temps. Les premiers archéologues effectuèrent des fouilles dans les casernes sans en toucher la base. Mais au cours des années 70 du XXème siècle, d’autres archéologues creusèrent sous les casernes et en découvrirent le Pavé. Il a été prouvé que cet espace mentionné dans le Nouveau Testament existait réellement.

## Pièce 3: La piscine de Bethesda

Jean 5 parle de la piscine de Bethesda, laquelle avait cinq portiques. Une fois de plus, comme cette piscine n’apparaissait dans aucun document juif ou laïc, les sceptiques le considéraient comme un mythe. En 1888, des archéologues découvrirent la piscine après avoir creusé à une profondeur de quatre mètres au-dessous du sol, près de l'église Sainte- Anne. Et la piscine avait cinq portiques comme elle est décrite par l’apôtre Jean.

Le Nouveau Testament est authentique du point de vue historique. On n'a pas besoin de craindre que les archéologues réfutent la Bible. Au fur et à mesure que les archéologues creusent des sites, ils trouvent d’autres preuves pouvant soutenir la vérité de la Bible.

## Questions de révision

(10) Citez trois sources qui ont permis au Nouveau Testament de réussir le «test des preuves externe.

(11) Citez deux découvertes archéologiques qui confirment l’exactitude du Nouveau Testament du point de vu historique.

## Conclusion

Jia fit pour Li un exposé des deux tests majeurs qui soutiennent la validité du Nouveau Testament. Elle lui montra que le test bibliographique confirme que le Nouveau Testament que l’on a actuellement contient la même doctrine que celle enseignée par les manuscrits originaux, et que les tests de la preuve interne et externe appuient l’authenticité du Nouveau Testament.

Jia conclut en disant à Li, « on peut choisir de croire aux revendications du Nouveau Testament ou de les rejeter. Toutefois, il est indéniable que le Nouveau Testament est un document historiquement authentique. La preuve de la véracité du Nouveau Testament est beaucoup plus évidente que pour tout autre document de l’antiquité, qu'il soit d’origine occidentale ou chinoise. Le Nouveau Testament est un document historique digne de confiance. »

## Devoir

(1) L’apologétique et l’intelligence. Vous commencerez le prochain cours par un test sur les questions de révision de la leçon 6. Etudiez attentivement ces questions en vue de la préparation du test.

(2) L’apologétique et l’émotion. L’authenticité de la Bible n’a pas seulement une dimension académique. Les chrétiens se réjouissent de pouvoir compter sur la Parole de Dieu pour la révélation de la volonté de Dieu. Dans 2 Timothée 3:16, Paul nous dit que la Parole de Dieu est «utile pour enseigner, pour convaincre, pour corriger, pour instruire dans la justice». Après avoir étudié l’authenticité de la Bible, demandez à Dieu de vous enseigner sa parole. Dans les jours à venir, permettez à Dieu de vous:

• Enseigner, pour mieux comprendre la vérité ;

• Convaincre et de guider votre marche chrétienne ;

• Corriger, en vue de devenir plus semblable au Christ ;

• Former, afin de vivre selon sa volonté.

(3) L’apologétique et l’action. À la fin de la leçon 5, vous avez demandé à un incroyant la permission de partager avec lui les blocs d’information qui soutiennent la foi chrétienne. Parlez de nouveau avec cette personne et partagez les informations que vous avez apprises dans cette leçon. Si elle a déjà entendu parler des contradictions dans la Bible, demandez-lui de vous présenter ces contradictions, puis présentez-lui un exemple de contradiction apparente qui a été résolue. Produisez un rapport sur cette conversation pour le prochain cours.

## Leçon 6 Questions de révision

(1) Réfutez l'objection ci-après: « La rédaction du Nouveau Testament se situe entre le deuxième et le troisième siècle après la mort du Christ. Et la plupart des histoires du Nouveau Testament sont des mythes.» Pour justifier votre réponse, donnez au moins trois éléments de preuve.

(2) Que montre le test bibliographique dans le cadre de son application à un document ancien?

(3) Dressez une liste des trois aspects du test bibliographique relatif à l’authenticité du Nouveau Testament.

(4) Certains disent: « on ne peut pas se confier aux copies du Nouveau Testament, car il y a trop de différence de temps entre les manuscrits originaux et les premières copies survivantes. » Comment la question de la «durée» du test bibliographique répond-elle à cette objection?

(5) Réfutez l'objection suivante: « Même si la période de temps séparant les textes originaux des plus anciennes copies soit relativement courte, il est impossible de savoir ce qu’aurait été le texte original à cause des nombreuses différences existant entre les manuscrits du Nouveau Testament qui nous sont parvenus. Il y a beaucoup trop de discordances entre les manuscrits.»

(6) Réfutez l'objection suivante: « On ne peut pas faire confiance aux récits des auteurs du Nouveau Testament, car ils ne sont pas des témoins crédibles.»

(7) Précisez trois raisons qui prouvent que le Nouveau Testament réussit le «test de la preuve interne».

(8) Que dit la loi de la non-contradiction?

(9) Quelqu'un peut-il démontrer une violation réelle de la loi de la non-contradiction dans les Écritures?

(10) Citez trois sources qui ont permis au Nouveau Testament de réussir le «test des preuves externe.

(11) Citez deux découvertes archéologiques qui confirment l’exactitude du Nouveau Testament du point de vu historique.

(12) Citez 2 Timothée 3:16-17.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('95fe3515-27fb-55bf-9665-8fde060da6ff:8', '95fe3515-27fb-55bf-9665-8fde060da6ff', 8, $bl$Leçon 7 Les prophéties messianiques et la résurrection$bl$, $bl$## Instructions

• Qu’un test basé sur les questions de révision de la leçon 6 soit proposé.

• Que chaque étudiant résume brièvement la conversation tenue dans le cadre du devoir «l’apologétique et l’action» de la leçon 6.

• Les étudiants auront à mémoriser 1 Corinthiens 15: 3-6.

• Que la classe réfléchisse sur les questions marquées du signe ►.

• Il faut poser les questions de révision pendant la leçon et à la fin du cours.

• Remarque: Le test de cette leçon sera un débat organisé dans la prochaine séance. Avant de commencer la leçon, lisez les directives relatives à la tâche «L’apologétique et l’intelligence» à la fin de cette leçon. Les questions de révision de cette leçon aideront les étudiants à se préparer au débat.

## Introduction

Jia était excité. Avec l’aide de Dieu, elle démontra à Li que le Nouveau Testament est authentique. Certainement Li adhérerait bientôt à l’Évangile. C'était plus qu'un problème intellectuel. Jia remercia Dieu pour l'occasion de partager l’Évangile avec son ami. Lors d’une rencontre de Li avec Jia dans un magasin de thé, elle lui dit en souriant: « Avez-vous réfléchi à la conversation de la semaine dernière? »

Li sourit: «Je peux voir que vous êtes très sérieux en ce qui concerne votre livre. Vous m'avez convaincu que les premiers chrétiens croyaient réellement que Jésus est le Messie et qu'il a accompli les miracles qui sont rapportés dans les Évangiles. Je suis convaincu que le Nouveau Testament est un compte rendu authentique de lacroyance de l'église primitive. Toutefois, il y a toujours un problème. Même si les premiers chrétiens croyaient réellement que Jésus était ressuscité, actuellement on sait que la résurrection est impossible.

«Les premiers chrétiens croyaient certainement en la résurrection, mais cela ne la rend pas vrai pour autant. Il ne faut pas oublier que les peuples de l’antiquité croyaient à toutes sortes de mythes. Ils croyaient que la terre était plate; ils croyaient aux fantômes et même en la résurrection. Mais à présent, on vit à l'ère de la science. Jia, vous savez pertinemment que la terre est ronde, n’est-ce pas? Vous savez aussi que les fantômes n'existent pas. Mais comment se fait-il que vous croyez de toute votre âme en la résurrection d’un homme d’entre les morts? »

► Que répondriez-vous à Li? Existe-t-il de preuves historiques suffisantes pour justifier la résurrection de Jésus-Christ?

Dans cette leçon, nous examinerons deux éléments prouvant que Jésus était ce qu'il prétendait être. En premier lieu, nous analyserons la prophétie messianique. Nous montrerons que Jésus a accompli les prophéties qui ont été faites des centaines d'années avant sa naissance. En second lieu, nous examinerons les preuves de la résurrection. Nous verrons que la résurrection est bien plus qu'un simple récit intéressant, mais un événement historique.

## Jésus a-t-il accompli les prophéties messianiques?

► Veuillez répondre à ces deux séries de questions.

Première série:

• Demain quelle sera la condition météorologique de votre ville?

• Qui sera le prochain président de votre pays?

• Dans les vingt prochaines années, l’économie de votre pays va-t-elle s’améliorer ou chuter?

• Qu’avez-vous fait pour répondre à ces questions? Pensez-vous que vos prédictions sont assez pertinentes?

Deuxième série:

• Qui sera le président de votre pays en 2130?

• Où va-t-il naître?

• Comment va-t-il mourir?

• Qu’avez-vous fait pour répondre à maintenant à cette série? En quoi cette série de question est-elle différente de la première?

La prévision de certaines choses dans un futur proche est très simple. En me basant sur la condition météorologique d’aujourd'hui, je peux bien prédire celle de demain. Et en me référant aux actualités politiques, je peux aussi prédire le prochain président.

Mais il est beaucoup plus difficile de prédire un évènement un siècle à l'avance. J’ignore qui vivra en 2130. Je suis incapable de prédire le nom du président de 2130, son lieu de naissance et la cause de son décès.

Les prophéties bibliques traitant la question du Messie font partie de cette deuxième catégorie. Les prophètes prédirent des événements spécifiques des siècles à l'avance, et lesquelles prédictions se sont déroulées exactement comme prévu. Il y a environ soixante prophéties messianiques spécifiques qui ont été accomplies dans la vie de Jésus. Dans cette leçon, nous examinerons douze de ces prophéties. Soulignons que les rabbins juifs qui vivaient avant la naissance de Jésus considéraient ces prédictions comme des prophéties messianiques.

► Divisez la classe en deux groupes. Pour chaque prophétie, demandez à un membre du premier groupe de la lire. Puis, demandez à un membre du deuxième groupe de lire le verset de l'accomplissement de cette prophétie.

[[img:/courses/introduction-apologetique/p085_1.webp|Les prophéties qui sont accomplies dans la vie de Jésus Prophéties Accomplissements De la tribu de Juda - Gen. 49:10 Luc 3:23, 33 De le mais]]

## Est-il possible que ces prophéties se soient accomplies par hasard?

Impossible. Nous avons énuméré douze parmi les nombreuses prophéties accomplies par Jésus. Une estimation très conservatrice de la probabilité pour que ces douze prophéties soient accomplies par hasard est de 1 sur 100 000 000 000 000 000 (1 sur 10 17).

Pour mieux saisir la probabilité précédente, il convient d’imaginer que l’ensemble du territoire de la France soit couvert de pièces de monnaies superposées formant une couche dont l’épaisseur serait de deux pieds. Si vous marquez un «X» sur l’une des pièces en rouge et vous demandez à un homme d’en choisir une au hasard, sa chance de trouver la pièce avec le « X » rouge est de 1 sur 10 17. C’est impossible!

## Est-il possible que Jésus ait accompli ces prédictions délibérément?

Impossible. Jésus pourrait choisir d'être un enseignant ou n’a point ouvert la bouche devant ses accusateurs. Mais il ne pouvait pas choisir sa famille, son lieu de naissance ou la façon dont les Romains transperceraient son corps après la crucifixion.

## Est-il possible que Dieu soit à l’origine de ces prédictions?

Bien sûr que oui ! Si ces prophéties n'étaient pas accomplies par hasard ou par choix personnel de Jésus, les prédictions devaient provenir de quelqu'un qui connait parfaitement l'avenir.55 Ces prédictions devaient découler de Dieu lui-même puisque lui seul connaît l'avenir. Et celui qui a accompli ces prédictions a été choisi par Dieu.

## Questions de révision

(1) Citez trois prophéties messianiques spécifiques qui furent accomplies dans la vie de Jésus.

(2) Que démontre l'accomplissement des prédictions messianiques spécifiques à propos de l'origine des prophéties?

## La résurrection de Jésus-Christ

La résurrection de Jésus est, soit la plus grande farce de l’histoire, soit le miracle le plus glorifié de tous les temps. Le christianisme se tient debout ou s’effondre dépendamment de la réponse à la question: «Jésus est-il physiquement ressuscité des morts?» Paul a dit que si Christ n’est pas ressuscité, notre foi est vaine et nous sommes les plus malheureux de tous les hommes. Pourquoi? Parce que si Christ n’est pas ressuscité, nous n'avons aucune espérance de vie éternelle.56

Pour répondre à l’interrogation «Jésus est-il physiquement ressuscité des morts?» Nous allons examiner trois questions:

1. Jésus est-il mort? Il y a des gens qui ne croient pas que Jésus était réellement mort à la croix.

55Certainssceptiquessoutiennentquecesprophétiesontétéfaites«aprèscoups».Cependant,iln’estpasdifficilede démontrerquecesprophétiesontétéfaitesaumoins200ansavantl'époquedeChrist.LaversionSeptante(traduction grecquedel'AncienTestamentenhébreu)aétéécriteenviron200ansavantJésus-Christ.Silesprophétiesdel'Ancien Testamentontététraduitesd'hébreuengrecavant200av.J.-C.,ellesdoiventavoirétéécritesplustôtquelaversion Septante.

561Cor.15:14-22.

2. La tombe était-elle vide? Certaines personnes prétendent que Jésus n'est pas ressuscité des morts. Ils affirment qu'il y a une autre explication pour la « sépulture vide ».

3. Que s'est-il passé après la résurrection? Existe-t-il des preuves relatives à la résurrection de Jésus en dimanche matin de Pâques?

Les réponses à ces interrogations nous permettront de comprendre qu'il existe suffisamment de preuves pour montrer que Jésus était physiquement ressuscité. Ce n’est pas une légende, mais un fait historique.

## Jésus était-il vraiment mort?

De prime abord, on doit démontrer que Jésus est mort lorsqu’on parle de la résurrection. Des opposants du christianisme, comme les musulmans, rejettent la question de la mort réelle de Jésus. Quelles sont les preuves de la mort de Jésus?

## Perte de sang avant la crucifixion

Jésus fut fouetté par un soldat romain avant la crucifixion. Ce genre de châtiment corporel infligé par les romains était très violent et souvent mortel. Un médecin eut à écrire:

La flagellation romaine consistait généralement en trente-neuf coups de fouet. Le fouet du soldat roman était fait de lanières de cuir tressées munies de petites boules métalliques. Lorsque le fouet rentraient en contact avec la chair du supplicié, ces balles provoquaient des hématomes ou des contusions sévères, qui se transformeraient en de graves blessures sous l’assaut des prochains coups. Le fouet était aussi équipé de morceaux d'os pointus qui aggravaient le châtiment de la flagellation.

Le dos du supplicié serait tellement déchiqueté et les blessures profondes, qu’une partie de la colonne vertébrale devenait parfois visible. Lors du châtiment du fouet, la victime était brutalisée depuis les épaules jusqu’au dos, et elle recevait aussi des coups aux fesses et à l’arrière des jambes.57

Même avant la crucifixion, Jésus avait tellement souffert et perdu tellement de sang qu'il s'était effondré au sol. Les soldats ont dû trouver quelqu'un d'autre pour porter sa croix. Jésus se trouvait déjà dans un état critique avant même d'être suspendu à la croix.

## Preuves de la crucifixion

Un crucifié ne pouvait respirer qu'en se redressant avec les bras pendant qu’il s’appuyait sur ses jambes. Les soldats romains avaient donc l’habitude de briser les jambes d’un

57AdaptationdeLeeStrobel,TheCaseforChrist(MI:Zondervan,1998),p.195.

condamné qui était crucifié depuis un certains temps pour lui ravir son point d’appui. Cela provoqua la mort par asphyxie de la victime.

Or, les dirigeants juifs ne voulurent pas laisser Jésus sur la croix pendant la célébration de la Pâque. C’est pourquoi les soldats vinrent pour briser les jambes de Jésus et des deux brigands. Toutefois, ils ne brisèrent pas les jambes de Jésus parce qu’il était déjà mort. Les soldats romains affectés à la crucifixion savaient parfaitement déterminer si une victime était morte. Ils ne pouvaient donc se tromper sur la mort de Jésus.58

Une façon pour les soldats romains de confirmer qu’un crucifié était réellement mort, consistait à percer au moyen d’une lance le côté de la victime. Le sang et l'eau qui y coulèrent était le signe du décès. Si la personne était encore en vie, seul du sang y sortirait. Mais lorsque le soldat perça le côté de Jésus, « aussitôt il sortit du sang et de l'eau ».59 Ce fut la confirmation de la mort de Jésus au soldat.

Après cela, le centurion confirma auprès de Pilate que Jésus était bel et bien mort. Le corps de Jésus fut enroulé dans un drap de lin pur et déposé dans un sépulcre. Personne n’avait le moindre doute à l’égard de la mort de Jésus.

## Le sépulcre était-il vide?

Les historiens juifs et romains ont tous admis que Jésus était mort crucifié. La question suivante concerne le sépulcre vide. Les apôtres soutinrent que Jésus sortit physiquement du sépulcre. Ils prêchèrent une résurrection physique. Le sépulcre était en fait réellement vide.

Les Évangiles confirment la réalité du sépulcre vide. La garde romaine ainsi que les dirigeants juifs ne pouvaient le nier. Si l'histoire de la résurrection avait été une invention des disciples, il aurait été facile pour les dirigeants romains ou juifs de signaler la présence du cadavre - et cela aurait été la fin du christianisme. Mais, la nouvelle du sépulcre vide avait plutôt inspiré beaucoup de gens à croire en Christ.

Les incroyants ont essayé d’expliquer le sépulcre vide, en affirmant que:

Les disciples avaient volé le corps.

Lorsqu’ils découvrirent le sépulcre vide les dirigeants juifs pensèrent que les disciples avaient volé le corps de Jésus.60 Tryphon, un écrivain juif du deuxième siècle, eut à dire:

58Jean19:31-33.

59Jean19:34.

60Matt.28:11-15.

« Jésus est ce trompeur galiléen que nous avons crucifié ; mais ses disciples qui vinrent de nuit dérober son corps du sépulcre, trompent maintenant les hommes en proclamant qu'il fut ressuscité des morts et monté au ciel. »61

► Une telle explication est-elle correcte?

Il existe au moins deux éléments de preuve contre cette théorie.

En premier lieu, pour arriver à voler le corps, les disciples auraient dû maîtriser une garde romaine bien entraînée, rouler une grosse pierre et disparaitre avec le corps, ces mêmes disciples qui s’étaient enfuis de peur lors de l’arrestation de Jésus. Il est inconcevable qu’ils aient maintenant le courage de faire face à la garde romaine.

Les gardes romains étaient passibles de la peine de mort s'ils manquaient à leur devoir. Ils avaient donc toutes les raisons du monde d'être vigilants. Il n'y a aucune raison de croire qu'ils furent maîtrisés par des faibles disciples ou qu'ils s’étaient endormis dans l'exercice de leurs fonctions.

En second lieu, si les disciples avaient volé le corps, ils sauraient que l'histoire de la résurrection est un mensonge. Pour reprendre Josh McDowell, on dirait «qui meurt volontiers pour un mensonge? » Il y a effectivement des gens qui sont morts pour un mensonge qu’ils croyaient être la vérité; toutefois, très peu de gens acceptent de mourir sciemment pour un mensonge.

Pour admettre la thèse du corps volé, il faut croire que onze hommes sacrifiaient leur vie pour une histoire qu’ils savaient fausse. Ils n’en tirèrent ni richesse ni prestige; mais ils en obtinrent plutôt la persécution et la mort. Veuillez réfléchir un instant sur la fin des disciples sur la terre:

• Pierre fut crucifié.

• André fut crucifié.

• Matthieu fut décapité.

• Jacques, fils d'Alphée, fut crucifié.

• Philippe fut crucifié.

• Simon fut crucifié.

• Thomas fut exécuté par des lances.

• Barthélemy fut crucifié.

• Jacques, fils de Zébédée, fut exécuté par l'épée.

Ces hommes donnèrent leur vie en ayant la conviction que Jésus fut ressuscité des morts. Ils n’étaient pas morts pour un mensonge.

61CitédansJustinMartyr,DialoguewithTrypho.

Les autorités romaines ou juives avaient déplacé le corps.

Certains sceptiques laissent entendre que les Romains ou les Juifs avaient déplacé le corps de Jésus. Ils affirment que les Romains ou les Juifs avaient caché le corps pour qu’il soit introuvable pour les chrétiens.

► Est-ce une explication correcte? Pourquoi ?

Cette explication se révèle complètement illogique. Les Juifs voulaient détruire cette nouvelle religion, tandis que les Romains voulaient maintenir la paix entre juifs et chrétiens à Jérusalem. Alors que la religion chrétienne se mit à se répandre partout, les Romains ou les Juifs auraient pu dévoiler le corps qu’ils avaient caché en vue de prouver que Jésus reposait encore au sépulcre. Ils avaient toutes sortes de motivations pour réfuter la résurrection de Jésus. Mais ils n’avaient aucun intérêt à dissimuler le corps de Jésus.

## Jésus n’était pas vraiment mort. Il était juste inconscient au moment de

l’ensevelissement.

La «théorie de l'évanouissement» est très populaire chez de nombreux musulmans actuellement. Ils soutiennent que Jésus n’était pas mort à la croix ; mais il s’était évanoui à cause de la douleur et de son hémorragie. Les soldats, croyant que Jésus était mort, permirent son ensevelissement. Une fois dans la tombe, Jésus redevint conscient, sortit du sépulcre se montra à ses disciples qui crurent en une sorte de résurrection.

► Est-ce une explication correcte? Pourquoi ?

Pour que cette théorie soit vraie, tous ces faits devraient l’être également:

• Jésus devrait survivre à une terrible flagellation et hémorragie à la croix.

• Il devrait tromper des soldats entrainés à tuer et à confirmer un décès.

• Aprèss'êtreréveillé de son «syncope»,cet hommetotalement affaiblidevrait pousser de l’intérieur l’immense pierre qui fermait le sépulcre.

• Il devrait vaincre les gardes romains affectés au sépulcre.

• Tout en se trouvant dans cet état d'affaiblissement, il devrait avoir l’air si puissant que ses disciples seraient convaincus qu'il était le Seigneur de la vie et le conquérant de la Mort.

Cela ne correspond à aucune information lue sur la crucifixion et la résurrection. La seule explication sensée à tous ces faits, est que Jésus se soit ressuscité comme il l'a affirmé.

## Question de révision

(3) Citez trois explications que les sceptiques fournissent au sépulcre vide. Pour chaque explication, donnez une raison pour laquelle l'explication est insuffisante.

## Que s'est-il passé après la résurrection?

La preuve de la résurrection ne se termine pas au sépulcre. Jésus se montra à des centaines de personnes dans les jours qui suivirent sa résurrection. Cette dernière transforma leurs vies - et continue de transformer des vies actuellement.

## La preuve des apparitions de Jésus après la résurrection

Une des listes les plus complètes des apparitions post-résurrection est celle de Paul dans 1 Corinthiens 15:3-8. Paul a rédigé cette liste vers l'an 55 de notre ère, vingt à vingt-cinq ans après la résurrection. Cette liste comprend Pierre, les douze disciples et Jacques.

Pauly asouligné qu’un groupe de plus de 500 personnesvinrent Jésus ressuscité.Laplupart de ces personnes étaient encore vivantes à l’époque. Si le récit de Paul était fictif, elles pourraient en signaler l’erreur! Mais Pauln'eut pas peur que ces gens contestent son œuvre, puisqu’il disait vrai.

Les quatre Évangiles rendent compte du témoignage de ceux qui virent le Christ après la résurrection. Ces premiers chrétiens risquaient leur vie pour leur témoignage. Beaucoup sont morts pour leur foi.Silarésurrection n'avait pas eu lieu,ils l'auraientsu.Ils ne seraient pas morts pour ce qu'ils savaient être une fable.

L'un desimportants aspects des apparitions de Jésus après larésurrectionest letémoignage des femmes en tant que premiers témoins. Marie de Magdala, Marie la mère de Jacques et Salomé furent parmi les premières personnes qui allèrent au sépulcre.62 À l’heure actuelle, cela pourrait ne pas sembler important, pourtant au premier siècle de notre ère, c’était une preuve tangible de la vérité des Évangiles.

À l’époque, le témoignage d'une femme n’était pas admis dans les tribunaux. En raison de leur faible statut social, les femmes ne jouissaient aucun droit juridique. Dans un premier temps, même les disciples rejetèrent le témoignage de ces femmes.63

Si les auteurs de l’Évangile avaient inventé cette histoire, ils n’auraient pas pris des femmes pour des témoins du sépulcre vide. L’auteur qui raconterait des fictions aurait mentionné des gens jouissant la confiance et le respect de la société, comme des chefs religieux, pour témoigner en faveur de la résurrection. Mais, les rédacteurs des Évangiles rédigèrent l'histoire de façon objective et véridique.

On accorde une grande importance aux témoins oculaires dans la recherche historique. La même chose devrait être vraie lorsqu’on étudie la vérité historique de la résurrection. Ces femmes sont les premiers témoins oculaires. Leur témoignage devrait être considéré comme une preuve important de la vérité de la résurrection.

62Matthieu1-10;Marc16:1-11;Luc24:1;Jean20:11-18.

63Luc24:11.

## La preuve des vies transformées

L’impact que la résurrection exerça sur des hommes et des femmes en est une preuve convaincante. Au premier siècle, beaucoup de gens qui furent convaincus de la vérité de la résurrection se virent transformer par le Christ ressuscité. Voici deux noms qui illustrent ce point.

Paul, le plus grand ennemi du christianisme était devenu son plus grand défenseur. Il voyageait à travers l’Empire romain pour témoigner la vérité de la résurrection.

Jacques, le demi-frère de Jésus, était sceptique pendant la vie terrestre de Jésus. Cependant, le fait de voir Jésus vivant après la résurrection le convainquit de la véracité de sa prétention d'être le Messie. Jacques devint le responsable de l'église de Jérusalem.

## L’impact continuel dans l'église

Pour célébrer la résurrection chaque semaine, les premiers chrétiens ont dû adorer durant le premier jour de la semaine au lieu du septième. Puisque la résurrection avait eu lieu le premier jour de la semaine, ils tenaient leur culte le premier jour de la semaine. Et ils fêtaient la Pâques pour commémorer la résurrection corporelle de Jésus.

[[img:/courses/introduction-apologetique/p092_1.webp|]]

L'art des premiers siècles témoigne de la conviction chrétienne que «Jésus est le Seigneur».Sur la pièce de la photo ci-contre, des symboles populaires dans l'église primitive y sont gravés.64

Au premier plan sont entrecroisées deux lettres de l'alphabet grec: χ (chi) et ρ (rho), qui sont les deux premières lettres du mot grec « Christòs » ou «Christ ». Puis, de chaque côté de ces lettres, on peut voir α (alpha) et ω (oméga), les premières et dernières lettres de l'alphabet grec, qui indiquent que Jésus est le commencement et la fin de toutes choses.

Le symbole du poisson retrouvé sur les murs des catacombes résument l’essentiel des croyances des premiers chrétiens. Le mot grec pour poisson était ἰχθύς (ichthus). Chaque lettre rappelait aux premiers chrétiens un aspect de la foi en Jésus de Nazareth. Le symbole du poisson était donc devenu un credo simple pour les premiers chrétiens: Jésus-Christ, Fils de Dieu et notre Sauveur.

64Image:"CE30928Moneda",takenbyAngelM.FelicísimoonFeb7,2016,retrievedfrom https://www.flickr.com/photos/elgolem/24386520264,licensedunderCCBY2.0,croppedanddesaturatedfromtheoriginal.

[[img:/courses/introduction-apologetique/p093_1.webp|st en tant que Seigneur vivant. La]]

ἰ = Iesous (Jésus) χ = Christos (Christ) θ = Theou (de Dieu ύ = Uios (Fils) ς = Soter (Sauveur)65

Vous pouvez constater à quel point les premiers chrétiens valorisèrent Jésus-Christ. Ils adorèrent Christ en tant que Seigneur vivant. La meilleure explication de leur culte d’adoration est la résurrection physique de Jésus, celui qui avait vaincu la mort en tant que Seigneur de la vie.

## Questions de révision

(4) Quelle est l’importance de la mention des femmes parmi les premiers témoins de la résurrection dans les Évangiles?

(5) Quelle est l’importance de la célébration annuelle de la Pâques et l’adoration au premier jour de la semaine pour l’église primitive?

## Que prouvent la prophétie et la résurrection à propos de Jésus?

Les prophéties messianiques qui se sont accomplies dans la vie de Jésus démontrent qu'il était le Messie annoncé. Bien avant la naissance de Jésus, les rabbins juifs étaient d’avis que ces prophéties se referaient au Messie. Le fait que les prophéties concernant le Messie se soient accomplies dans les moindres détails des centaines d'années après, est la preuve que Dieu les avait inspirées, qu’il s’est chargé de la naissance de Jésus et l’a envoyé comme le Messie juif.

► Quelle est l’importance de la résurrection de Christ pour la foi chrétienne?

La résurrection de Christ est au cœur de la foi chrétienne, car elle prouve que Jésus est ce qu'il prétend être : le Fils de Dieu, Dieu incarné. Le pouvoir de ressusciter les morts appartient à Dieu seul, et il ne ressusciterait pas un menteur. Plus loin, on abordera la prétention de Jésus à propos de sa divinité. La résurrection est un témoignage de la véracité de la revendication de Jésus.

La résurrection justifie l'affirmation de Jésus selon laquelle sa mort «justifiera beaucoup d’hommes».

Sa résurrection prouve qu’il a le pouvoir sur la mort. Pour cette raison, il est capable de donner la vie à ses disciples comme il l'avait promis.

> « Si on présentait les preuves de la résurrection de Christ par devant un tribunal impartial, l’audience jugerait à coup sûr, en référence à ces preuves, que la résurrection de Jésus-Christ d’entre les morts est un fait historique indéniable. » Professor Simon Greenleaf, Fondateur de la Harvard Law School

65Image:"ICTHUS",retrievedfromhttps://commons.wikimedia.org/wiki/File:ICTHUS.gif,publicdomain.

## L’apologétique en action - Le témoignage de Simon Greenleaf (1783-1853)

Simon Greenleaf66 était l’un des fondateurs de la Harvard Law School. Pendant plusieurs décennies, son ouvrage intitulé Treatise on the Law of Evidence67 a été considéré comme la plus grande contribution dans le domaine du droit traitant la question de la preuve.

[[img:/courses/introduction-apologetique/p094_1.webp|]]

Greenleaf était également un agnostique juif qui croyait que la résurrection de Jésus-Christ était un conte de fée. Lorsqu'un étudiant lui mit en défi de s’argumenter, Greenleaf entreprit une étude en vue de prouver que la résurrection n'était qu'un mythe.

Mais au bout du chemin, il fut convaincu que la résurrection est un fait historique.

Après avoir accepté le caractère indéniable des preuves de la résurrection, Greenleaf devint un chrétien convaincu. Ses écrits ont inspiré certains des plus grands apologistes modernes, notamment Josh McDowell et Lee Strobel, que nous avons étudiés dans le cadre de ce cours.

Après avoir investigué les preuves sur la résurrection de Christ, Greenleaf écrivit:

## « Si on présentait les preuves de la résurrection de Christ par devant un tribunal impartial, l’audience jugerait à coup sûr, en référence à ces preuves, que la résurrection de Jésus-Christ d’entre les morts est un fait historique indéniable.»

Le livre le plus célèbre de Greenleaf est titré The Testimony of the Evangelists: The Gospels Examined by the Rules of Evidence. Dans ce livre, Greenleaf a appliqué les règles de l’argumentation juridique utilisées dans un tribunal. Il a conclu que tout tribunal équitable reconnaîtrait les Évangiles comme des pièces à conviction. Ce juriste chevronné du début du XIXe siècle admettait qu’un examen des preuves historiques montre que la résurrection de Jésus-Christ est un fait et non une fiction.

## Conclusion

« Li, répondit Jia, Je comprends votre hésitation à croire en la résurrection de Christ. Cela semble impossible! Pourtant vous ignorez les preuves historiques justifiant la véracité de ce récit. Il est faux de croire que les peuples de l’antiquité s’attendirent à la résurrection des défunts. En fait, la croyance aux fantômes était répandue, mais ceux qui avaient de telles croyances, ne crurent pas que lesquels fantômes furent des morts ressuscitées. Personne ne croyait qu’un fantôme était réellement un individu ressuscité.

«Les peuples de l’antiquité sans aucun doute ne disposaient pas la somme des connaissances scientifiques modernes, mais ils croyaient que les morts restent morts. La

66Image:"SimonGreenleaf",retrievedfromhttps://commons.wikimedia.org/wiki/File:Simon_Greenleaf.jpg,publicdomain. 67Traitésurledroitdelapreuve résurrection était un choc pour les disciples. Aucun disciple ne s'attendait à voir Jésus vivant. Les disciples n’y crurent qu'après avoir été confrontés à des preuves tangibles confirmant qu’«il n'est point ici, il est ressuscité».68

«L'apôtre Paul, un Juif qui se fut battu contre la foi chrétienne, fut devenu un croyant après avoir rencontré le Christ ressuscité. Il ne faut pas oublier que Paul rédigea ses épitres alors que des centaines de personnes qui assistèrent à la mort de Jésus étaient encore vivantes. Si le témoignage de Paul était fictif, elles le sauraient! Mais Paul écrivit ses paroles sans crainte d’être contredit:

… Je vous ai enseigné avant tout, comme je l'avais aussi reçu, que Christ est mort pour nos péchés,selon les Écritures; qu'ilaété enseveli, et qu'il est ressuscité le troisième jour, selon les Écritures; et qu'il est apparu à Céphas, puis aux douze.

Ensuite, il est apparu à plus de cinq cents frères à la fois, dont la plupart sont encore vivants, et dont quelques-uns sont morts.

Ensuite, il est apparu à Jacques, puis à tous les apôtres.

Après eux tous, il m'est aussi apparu à moi, comme à l'avorton.69

> … Les modernistes aiment s'imaginer qu'ils sont les premiers dans l'histoire à remarquer que les morts restent morts. Mais les disciples savaient aussi que les morts restent morts. Même les messies morts restaient morts. Tout le monde le savait. À vrai dire, ils croyaient en une résurrection à la fin des temps, mais pas en une résurrection immédiate. La Pâques était une surprise… C’est le fondement de l’Église, de la foi chrétienne, de la vie et de l’espérance chrétienne, de l’amour, de la joie et du témoignage. La Pâques n’est pas de l’ordre de la probabilité ou de l’impossibilité. Elle s’était réellement produite. Adapté d'un sermon de Pâques de N.T. Wright, 11 avril 2009

«Li, Paul savait que Jésus-Christ était ressuscité des morts. Ce Jésus est le Fils de Dieu qui est mort pour nos péchés et qui a manifesté sa puissance sur la mort par sa résurrection. Celui qui croit en Jésus peut aussi avoir la victoire sur la mort. Nous pouvons tous avoir la vie éternelle!

## Devoir

(1) L’apologétique et l’intelligence. Vous commencerez le prochain cours par un test sur les questions de révision de la leçon 7. Etudiez attentivement ces questions en vue de la préparation du test.

(2) L'apologétique et l’émotion. Dans Romains 1: 4, Paul affirme que la résurrection de Jésus confirmait qu’il était le Fils de Dieu. Ensuite, dans Romains 6, Paul montre que celui qui« est mort avec Christ » est uni à lui lors de sa résurrection. Cela a une conséquence

68Matt.28:6.

691Cor.15:3-8.

capitale sur la vie chrétienne quotidienne. On est maintenant «morts au péché, et comme vivants pour Dieu en Jésus Christ» (Rom. 6:11).

Réfléchissez à votre vie chrétienne quotidienne. Rencontrez-vous souvent des épreuves dans certains domaines de votre vie? Si c'est le cas, méditez sur la vérité de Romains 6. Vous êtes mort au péché et vit désormais pour Dieu. Grâce à la résurrection, vous pouvez vivre quotidiennement dans la victoire sur le péché. Cette semaine, prenez le temps de remercier Dieu quotidiennement pour la victoire perpétuelle sur le péché.

(3) L’apologétique et l’action. À la fin de la leçon 5, vous avez demandé à un incroyant la permission de partager avec lui les blocs d’information qui soutiennent la foi chrétienne. Parlez de nouveau avec cette personne et partagez les informations que vous avez apprises dans cette leçon. Demandez-lui si vous pouvez partager les preuves relatives à la vérité de la résurrection de Christ. Avant votre séance, demandez à Dieu de préparer son cœur pour la vérité. Puis, produisez un rapport sur cette conversation pour le prochain cours.

## Leçon 7 Questions de révision

(1) Citez trois prophéties messianiques spécifiques qui furent accomplies dans la vie de Jésus.

(2) Que démontre l'accomplissement des prédictions messianiques spécifiques à propos de l'origine des prophéties?

(3) Citez trois explications que les sceptiques fournissent au sépulcre vide. Pour chaque explication, donnez une raison pour laquelle l'explication est insuffisante.

(4) Quelle est l’importance de la mention des femmes parmi les premiers témoins de la résurrection dans les Évangiles?

(5) Quelle est l’importance de la célébration annuelle de la Pâques et l’adoration au premier jour de la semaine pour l’église primitive?

(6) Écrivez Corinthiens 15: 3-6.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('95fe3515-27fb-55bf-9665-8fde060da6ff:9', '95fe3515-27fb-55bf-9665-8fde060da6ff', 9, $bl$Leçon 8 La prétention divine de Jésus$bl$, $bl$## Instructions

• Qu’un test basé sur les questions de révision de la leçon 7 soit proposé.

• Que chaque étudiant résume brièvement la conversation tenue dans le cadre du devoir «l’apologétique et l’action» de la leçon 7.

• Les étudiants auront à mémoriser Jean 20: 30-31.

• Que la classe réfléchisse sur les questions marquées du signe ►.

• Il faut poser les questions de révision pendant la leçon et à la fin du cours.

## Introduction

«Avec un peu d’hésitation Li dit à Jia: « J'ai beaucoup réfléchi à notre conversation. Si Jésus est vraiment ressuscité des morts, c’est miracle extraordinaire! Je dois admettre que vous m’avez prouvé que la résurrection était un fait historique et non un mythe. Tout cela m’impressionne énormément. J'espère que vous ne serez pas offensé d'avoir encore une autre question à répondre.

« Bien sûr que non, » répondit Jia. «Je n'essaie pas de chercher d’avoir raison dans ce dialogue, mais de partager avec vous la chose la plus importante de ma vie. Quelle est donc la question? »

«Tous vos affirmations sont logiques. Mais comment cela prouve-t-il que Jésus est Dieu? Un grand homme? Sans doute! Un excellent professeur? Certainement! Peut-être même plus grand que Bouddha. Mais mon Dieu! Pourquoi vous refusez d’accepter le fait qu'il était juste un excellent professeur? Pourquoi devez-vous dire que Jésus est Dieu?

► Que répondriez-vous à Li? Comment savons-nous que Jésus est Dieu?

## Jésus a-t-il prétendu être Dieu?

Kenneth Copeland est un éminent promoteur du mouvement évangélique de la prospérité. SelonCopeland,Christestvenuàluidansunevision etluiaparléencestermes:

Ne sois pas offensé lorsque des gens vous mésestiment et parlent contre toi. Ils ont parlé ainsi de moi. Ne devraient-ils te faire subir le même traitement? Plus tu seras comme moi, plus ils penseront de cette manière. Ils m'ont crucifié pour avoir prétendu que je suis Dieu. Mais je n’avais pas prétendu de l’être. J’ai juste prétendu que je marchais avec lui et qu'il était en moi.70

Copeland dit que Jésus n'a pas prétendu être Dieu. Beaucoup d’autres partagent l’avis de Copeland. Ils affirment que Jésus n'a pas prétendu être Dieu. Est-ce vrai? Ou est-ce que Jésus a vraiment fait valoir son côté divin?

► Que répondriez-vous à Kenneth Copeland? Jésus a-t-il prétendu être Dieu?

Si Jésus a prétendu être Dieu, il est le seul leader d'une grande religion mondiale à faire une telle revendication. Mahomet ainsi que Bouddha n'a jamais prétendu être Dieu. SiJésus prétendêtre Dieu,cette affirmation différencie le christianisme des autresgrandes religions. Ainsi, nous aurons à examiner les affirmations de Jésus en deux sections: les affirmations prononcées au cours de son ministère et celles faites lors de son procès.

## Qu'est-ce que Jésus a affirmé au cours de son ministère?

Jésus a prétendu être le « Je suis » de l'Ancien Testament.

Jésus a dit: « … avant qu'Abraham fût, Je suis. »71 Lorsqu'un auditoire juif a entendu ces paroles, il a su que c’est Jésus qui a transmis la révélation de Dieu au milieu d’un buisson ardent à Moïse. Dans cette histoire, Moïse demanda: « Mais s’ils me demandent quel est son nom? » Dieu a répondu: « C'est ainsi que tu répondras aux enfants d'Israël: Celui qui s'appelle Je suis m'a envoyé vers vous. »72 Lorsque Jésus a dit: «Je suis», ses auditeurs ont su qu'il prétendait être Dieu.

Jésus a prétendu être un avec le Dieu le Père.

Jésus a dit: «Moi et le Père nous sommes un.» Lorsqu'il a fait cette déclaration, des Juifs ont ramassé des pierres pour le lapider. Pourquoi? Parce qu'ils savaient que Jésus prétendait être Dieu; « ... Toi, qui es un homme, tu te fais Dieu. »73 Ils ne pas tentaient de lapider Jésus parce qu'il était un excellent enseignant ni pour ses bonnes œuvres, mais parce qu'il prétendait être Dieu.

En déclarant que «Jésus n'a jamais prétendu être Dieu», Kenneth Copeland montre qu’il ne comprend pas l'enseignement de Jésus la façon dont les auditeurs juifs l’avaient compris. Même les ennemis de Jésus savaient qu'il prétendait être Dieu.

Le Bouddha insista sur le fait qu'il indiquerait à ses disciples «le chemin». Mais Jésus n'a pasdit: «Jevais vous montrer le chemin.»Aucontraire,Jésusadit: «Je suis lechemin».74

70KennethCopeland,citeparHankHanegraaff,ChristianityinCrisis,(Oregon:HarvestHouse,1993),pp.137-138. 71Jean8:58 72Exode3:14 73Jean10:30,33 74Jean14:6 Vous pouvez rejeter la prétention divine de Jésus, mais vous ne devez pas nier que Jésus l’a revendiquée. Jésus a prétendu être Dieu.

Jésus a prétendu posséder des attributs divins.

► Lisez ces versets, puis dressez la liste des attributs revendiquées par Jésus.

Matthieu 18:20 __________________

Jean 17:5, 24 __________________

Jésus a revendiqué les attributs ou les caractéristiques de Dieu. Il a prétendu être omniprésent et immuable. Seul Dieu possède ces attributions. Lorsque Jésus a fait ces déclarations, son auditoire savait qu'il affirmait avoir des attributs qui n'appartiennent qu'à Dieu.

Jésus a revendiqué le pouvoir d'accomplir des œuvres divines.

Jésus a revendiqué le pouvoir de pardonner les péchés. Dans Marc 2, Jésus a dit à un paralytique: «Mon enfant, tes péchés sont pardonnés.» Les auditeurs juifs se sont plaints: «Qui peut pardonner les péchés, si ce n'est Dieu seul?» En réponse, Jésus a prouvé qu'il était capable de pardonner. Il a guéri le paralytique.75 La guérison était un témoignage du pouvoir divin de Jésus.

Jésus a revendiqué le pouvoir de donner la vie éternelle à ceux qui croient en lui. Jésus a dit à ses auditeurs qu'il est «descendu du ciel». Il a déclaré que «quiconque voit le Fils et croit en lui ait la vie éternelle; et je le ressusciterai au dernier jour».76

Lorsque les Juifs ont demandé à Jésus de « clarifier » sa nature, Jésus a répondu: «Je vous l'ai dit, et vous ne croyez pas». Mais pour ceux qui croient: «Je leur donne la vie éternelle ; et elles ne périront jamais. »77 Seul Dieu peut donner la vie éternelle. Jésus a prétendu être Dieu en faisant la promesse de la vie éternelle.

## Qu'est-ce que Jésus a déclaré lors de son procès?

AuprocèsdeJésus,ilaprétenduêtreDieu. Aprèsletémoignage desassistants,lesouverain sacrificateur demanda à Jésus: «Es-tu le Christ, le Fils du Dieu béni?», « Jésus répondit: Je le suis. Et vous verrez le Fils de l'homme assis à la droite de la puissance de Dieu, et venant sur les nuées du ciel. »

Dès que le souverain sacrificateur entendit la revendication divine de Jésus, il «déchira ses vêtements, et dit: Qu'avons-nous encore besoin de témoins?».78

75Marc2:1-12 76Jean6:40 77Jean10:24-28 78Marc14:61-64 La réponse de Jésus contenait trois parties:

• « Es-tu le Christ? Je le suis. »

• « Es-tu le Fils du Dieu béni? Je le suis. »

• « Vous verrez le Fils de l'homme ... »

« Es-tu le Christ? » Jésus a prétendu être le Messie.

Le mot « Christ » est une traduction du mot grec « Messie ». Jésus a prétendu être Dieu en affirmant être le Messie. Jérémie avait promis un jour où le nom du Messie sera « l'Éternel notre justice».79 Esaïe avait prophétisé que le Messie serait appelé «Dieu puissant».80 Lorsque Jésus a déclaré: « Je suis le Christ ». Il a confirmé ces noms (« l'Éternel notre justice » et « Dieu puissant »).

«Es-tu le Fils du Dieu béni?» Jésus a prétendu être le Fils de Dieu.

Jésus appelait souvent Dieu son «père». Jésus prétendait-il être un fils de Dieu, dans le sens que, nous sommes tous des fils de Dieu? Non. Jésus a prétendu être le Fils unique de Dieu.

Jésus a dit: « Car Dieu a tant aimé le monde qu'il a donné son Fils unique. »81 Être le Fils unique de Dieu signifie qu’il a eu une relation particulière avec Dieu le Père. Jésus a également dit qu’il est dans le sein du Père.82 C’était une relation très particulière, une relation Père-Fils.

Jésus a affirmé que lui et le Père sont un.83 En fait, Jésus a dit que nous devons honorer le Fils à l’instar du Père.84 Lorsque Jésus affirmait être le Fils de Dieu, il affirmait être de même essence avec Dieu le Père. Cela veut dire qu'il est Dieu le Fils, possédant la même nature que le Père. C'est pourquoiles dirigeants juifs s’opposaient àl'affirmationde Jésus déclarant qu'il est le Fils de Dieu.

« Vous verrez le Fils de l'homme. » Jésus a prétendu être le Fils de l'homme.

En réponse à l’interrogation du souverain sacrificateur, Jésus a dit: «Vous verrez le Fils de l'homme assis à la droite de la puissance de Dieu, et venant sur les nuées du ciel.» Il s'agissait d'une référence au livre de Daniel de l'Ancien Testament.

Daniel a dit: « Je regardai pendant mes visions nocturnes, et voici, sur les nuées des cieux arriva quelqu'un de semblable à un fils de l'homme. »85 Le terme « Fils de l'homme » était

79Jérémie23:6 80Esaïe9:6 81Jean3:16 82Jean1:18 83Jean10:30 84Jean5:23 85Daniel7:13 un titre messianique. Le souverain sacrificateur sut que Jésus prétendait être le Messie lorsqu’il entendit sa réponse.

## Conclusion

Jésus n’était pas condamné pour ses actes. Il n'a pas été crucifié pour avoir guéri les gens ou pour leur avoir enseigné à aimer leur prochain. Jésus a été crucifié pour avoir révélé sa nature. Les personnes qui ont entendu parler de Jésus savaient qu'il prétendait être Dieu. Ceux qui disent: «Jésus n'a jamais prétendu être Dieu» ne comprennent pas les paroles de Jésus, pas plus que le peuple juif qui l'a entendu parler au cours de son ministère terrestre.

Jésus a certainement prétendu être Dieu. Et il a démontré ses revendications à travers ses œuvres. Non seulement Jésus a guéri le paralytique pour montrer qu'il avait le pouvoir de lui pardonner, il a également fait beaucoup d'autres miracles, montrant son pouvoir sur la nature et même sur la mort. Jésus a ressuscité Lazare d'entre les morts, se faisant appeler « la résurrection et la vie ». La propre résurrection de Jésus prouve particulièrement qu'il était ce qu'il disait être, le Dieu incarné.

## Questions de révision

(1) Citez quatre déclarations faites au cours de son ministère montrant que Jésus prétendait être Dieu.

(2) Citez trois déclarations faites lors de son procès montrant que Jésus prétendait être Dieu.

## L’apologétique en action - Le dialogue de Chuck Colson (1931-2012)

[[img:/courses/introduction-apologetique/p101_1.webp|]]

Chuck Colson était un membre du cabinet du Président Richard Nixon dans la Maison Blanche.86 Mais M. Colson réalisa que sa vie était dépourvue de sens. Un jour, assis dans son bureau à la Maison Blanche, il se demanda: «Qu'est-ce que la vie? Il doit y avoir plus de choses dans la vie que celles-là. » Ce jour-là, Chuck Colson se rendit compte qu'il ignorait le véritable sens de la vie.

En 1972,après sadémission àlaMaison-Blanche,Chuck Colson rencontra Tom Phillips qui dirigea une grande entreprise à l’époque. Colson remarquaque Tom semblait plus enpaix que par le passé. Lorsque Colson lui en demanda la raison, Tom lui précisa qu'il avait donné sa vie à Christ.

Deux ans plus tard, Chuck Colson se trouvait dans une terrible situation. Il apprit qu'il serait envoyé en prison à cause de certains actes qu’il avait commis alors qu'il travaillait pour le

86Image:"ChuckColson",NixonPresidentialLibrary,retrievedfrom https://commons.wikimedia.org/wiki/File:Chuck_Colson.jpg,publicdomain.

gouvernement. Ilrendit visite de nouveau àTom Phillips au milieu de cette tourmente. Puis, Phillips partaga l'Évangile avec Chuck Colson. Ce soir-là, en rentrant chez lui, Colson arrêta sa voiture et demanda à Dieu de lui pardonner ses péchés.

Chuck Colson continua de servir Dieu fidèlement après avoir purgé sa peine. En effet, il consacra sa vie à exercer un ministère auprès des détenus. Il a passé près de quarante ans dans le ministère. Il a voyagé partout dans le monde en vue de visiter des détenus dans des plus mauvais centres d’incarcération de la planète terre. Il a fondé Prison Fellowship, une organisation qui continue d’atteindre des détenus avec l’Évangile.

En 1984, Chuck Colson a prononcé un discours lors de la Convention Nationale des Médias Religieux américains, dans lequel il a parlé des preuves relatives à la véracité des Évangiles. Dans son discours, M. Colson a affirmé que Watergate l’a convaincu que la résurrection avait effectivement eu lieu comme les Évangiles l’avaient rapportée. Voici une partie du discours de M. Colson:

«Quelle est la preuve de la résurrection de Jésus? Ce sont les récits des apôtres en tantquetémoinsoculaires. LesonzeapôtresetPaulsontalléspartoutdanslemonde, pendant 40 ans, pour proclamer la résurrection de Jésus d’entre les morts. Ils n’ont jamais renoncé au message de la résurrection littérale de Jésus-Christ, malgré la persécution, les châtiments corporels, la prison et finalement l’expérience du martyre.

«Où en est le rapport de tout cela avec Watergate? Ehrlichman, Haldeman, Mitchell et moi-même (des autorités de la Maison Blanche sous Nixon) avions cru aveuglement dans le Président. Nous avions eu à notre disposition des pouvoirs et privilèges imaginables. Pourtant,même avec les privilèges dubureau le plus puissant du monde, la menace de la prison était si alarmant, que les personnes impliquées ont abandonné l’un après l’autre leur chef en vue de sauver leur peau.

«Comment cela soutient-il la vérité de la résurrection? Tout simplement, Watergate met à nue la nature humaine. Personne ne peut jamais me faire croire que onze êtres humains ordinaires subiraient des flagellations, la prison et la mort sans renoncer à ce que Jésus-Christ soit ressuscité des morts.

«Seule une rencontre avec le Dieu vivant aurait pu garder ces hommes inébranlables. Sinon, l’apôtre Pierre aurait renié Jésus une fois de plus afin de sauver sa propre vie. Et il l'avait déjà fait trois fois.

«Ces preuves sont pertinentes. Ces hommes ont tenu à ce témoignage parce qu'ils avaient vu Christ ressuscité d'entre les morts. Et s'il est ressuscité, cela prouve qu’il est effectivement Dieu.87

## La décision: Jésus est-il Dieu?

Une autre façon d'aborder les prétentions de Jésus-Christ est de tenir compte des alternatives suivantes. Le Nouveau Testament présente Jésus comme un homme qui prétendait être Dieu. Que devons-nous faire avec cela? Il existe cinq points de vue, dont une seule pourrait être vraie: Jésus était soit une légende, soit un gourou, soit un menteur, soit un lunatique ou un seigneur.

## Jésus était-il une légende?

Jésus aurait-il pu être une légende? Certains critiques soutiennent que Jésus n'existait pas et que le Jésus historique n'a pas dit ou accomplit ce que le Nouveau Testament prétend qu’il avait accomplit.

► Est-il possible que le Nouveau Testament ne soit pas fiable et que les Évangiles ne soient que des légendes?

L’histoire de Jésus ne peut nullement être une légende. Nous avons vu que le Nouveau Testament est authentique du point vue historique. Cette authenticité est démontrée par le test bibliographique relatif aux preuves internes et externes. Le Nouveau Testament fournie une image précise de Jésus, de sa nature, de ses œuvres et de ses déclarations. Jésus n'était pas une légende.

## Jésus était-il un gourou?

Jésus pourrait-il être un gourou ou un mystique oriental? Certains sceptiques soutiennent que Jésus était semblable aux professeurs de théologie hindoue. Ils affirment que Jésus enseignait que nous sommes tous des dieux.

► Est-il possible que Jésus soit un gourou oriental qui croyait que tout être humain est un dieu?

Jésus était un Juif éduqué dans une culture strictement monothéiste.88 Les Juifs ne croiraient pas que nous sommes tous des dieux. Tous les enfants juifs devaient mémoriser le Shema : «Écoute, Israël! L'Éternel, notre Dieu, est le seul Éternel.»89

L'enseignement de Jésus n'avait rien en commun avec celui d'un mystique oriental, car, c’était l'enseignement d'un rabbin juif qui croyait en un Créateur transcendant.

87Adaptationd’undiscoursprononcéparChuckColsonlorsdelaConventionNationaledesRadiodiffuseursReligieuxen février1984.

88MonothéisteestlefaitdeseconfierenunseulDieutranscendant.

89Deut.6:4

## Jésus était-il un menteur?

Jésus pourrait-il être un menteur? Des sceptiques soutiennent que Jésus savait qu'il n'était pas d’essence divine. Ils affirment que Jésus a menti à ses disciples. Ils croient que Jésus est semblable à Jim Jones, le leader d’une secte étasunienne qui a conduit 900 personnes à se suicider en Guyane, ou à Shoko Asahara, le leader d’une secte japonaise quiapoussé ses adeptes àfaire une attaque terroriste en faisant usage du gaz sarin dans le métro de Tokyo.

► Est-il possible que Jésus soit un menteur qui a trompé ses disciples?

Peter Kreeft a affirmé que Jésus ne pouvait pas être un menteur à cause de son caractère. Il était «désintéressé, aimant, attentionné, compatissant et passionné par l'enseignement de la vérité».90 Même les adversaires de Jésus n'ont trouvé aucune accusation à prononcer contre lui. Ainsi, ils ont dû trouver de faux témoins lors de son procès.

> J'essaie d'empêcher quiconque de croire la plus folle des choses que les gens disent souvent: je suis prêt à accepter Jésus comme un grand professeur moral, mais je rejette sa revendication d'être Dieu. C'est la seule chose qu'on ne doit pas dire. Quelqu’un qui était tout simplement un homme et qui aurait prononcé les paroles de Jésus, n’aurait pas été un grand professeur de morale, mais un fou, le diable de l'enfer. Vous devez faire votre choix. Ou cet homme était et est le Fils de Dieu, ou il était un écervelé ou quelque chose de pire. Vous pouvez l'enfermer comme un fou, lui cracher dessus et le tuer en démon ou vous pouvez tomber à ses pieds et l'appelez Seigneur et Dieu. Mais n’assortissez pas de telles absurdités condescendantes sur le fait qu'il soit un grand enseignant humain. C.S. Lewis, Mere Christianity

Kreeft a soutenu que Jésus ne pouvait pas être un menteur, car il n'avait aucune motivation pour mentir. «Les menteurs dissimilent la réalité pour des motivations typiquement personnelles,comme l'argent,lagloire,le plaisir ou le pouvoir. Jésus arenoncé àlarichesse de ce monde et même à la vie. » Au contraire, l'affirmation de Jésus d'être« Dieu lui apportait la haine, le rejet, l'incompréhension, la persécution, la torture et la mort ».91

Jésus ne pouvait pas être un menteur en raison de la résurrection. Si nous acceptons que la Bible est authentique d’un point de vue historique, nous devons accepter également la résurrection du Christ comme vraie. Seul Dieu peut ressusciter les morts, et Dieu n'aurait pas ressuscité Jésus d'entre les morts s'il était un menteur.

## Jésus était-il un lunatique?

Des personnes affirmeraient que Jésus n'a pas menti, mais Jésus savait véritablement qu'il était le Fils de Dieu. Dans la citation ci-contre de C.S. Lewis a montré que l’être humain ordinaire qui se croit être Dieu est fou.

90PeterKreeft,HandbookonChristianApologetics,(IL:InterVarsityPress,1994),p.160.

91Ibid.

► En se basant sur la vie de Jésus dépeinte dans les Évangiles, est-il possible que Jésus soit un fou qui croyait à tort qu'il était Dieu?

Seule une personne atteinte de maladie mentale pourrait croire qu’elle est le Créateur Tout- Puissant. Imaginez que vous ayez rencontré quelqu'un dans la rue qui vous dit et croit réellement qu’il est Napoléon Bonaparte ou Alexandre le Grand. Vous sauriez que cette personne souffre d’une maladie mentale.

Si Jésus était une personne ordinaire qui croyait être Dieu, il était en fait une malade mentale. Pourtant les psychologues affirment que Jésus ne montrait aucun signe de maladie mentale. La personnalité de Jésus était parfaitement équilibrée.

L'enseignement de Jésus dévoile la dimension de sa sagesse personnelle. Ses compassions pour ceux qui étaient éprouvés est le témoignage d'un amour pour autrui que l’on n'attend pas d'une personne souffrant de maladie mentale. Il est un fait certain que Jésus n’était pas un écervelé.

## Jésus était-il Seigneur?

Si Jésus n'était pas une légende, un gourou, un menteur ou un lunatique, la seule option envisageable est qu'ilétait exactement ce qu'ilprétendait être.Jésus estSeigneur. À l’instar des disciples après la résurrection de Jésus, nous devons l’adorer en tant que Seigneur et Dieu.

Après l’examen de ces cinq points de vue, notre conclusion est cohérente avec l'argument général du christianisme que nous avons appris précédemment. Du point de vue historique, le Nouveau Testament est authentique, nous avons suffisamment de raisons de croire que Jésus est ressuscité des morts et a accompli des dizaines de prophéties messianiques. Ces deux éléments montrent que Jésus est ce qu’il a prétendu être: le Fils de Dieu, Dieu est venu dans la chair.

Dans cette leçon, nous avons vu que Jésus est le personnage divin qu'il prétend être. Nous devons admettre que Jésus est une autorité infaillible parce qu’il est Dieu. Il est absolument digne de confiance. Nous devons donc accepter sa prétention d'être le seul moyen de parvenir à Dieu le Père. Nous devons également accepter son affirmation selon laquelle la Bible provient de Dieu et que le christianisme est crédible. Notre réaction à cette vérité est tout ce qui compte à présent.

## Questions de révision

(3) Quelles sont les cinq points de vue à considérer dans la prétention de Jésus être Dieu?

(4) Présentez brièvement le problème des quatre premiers points de vue.

## Conclusion

« Li, dit Jia, nous nous trouvons à un moment crucial. Nous avons trouvé des preuves de l'existence de Dieu, sur la création et sur l’authenticité du Nouveau Testament. Et conformément à ses affirmations, nous avons trouvé des preuves montrant que Jésus est Dieu. »

Li, dans nos échanges, nous avons découvert que:

• Le Nouveau Testament est authentique du point de vue historique et digne de confiance.

• Jésusestressuscitédesmortsetaaccomplides dizainesde prophétiesmessianiques.

• La résurrection de Christ et l'accomplissement de la prophétie montrent que Jésus est Dieu conforment à sa prétention: être le Messie, le Fils de Dieu, le Dieu incarné.

• En tant que Fils de Dieu, Jésus est une autorité infaillible.

• Jésus-Christ a révélé que la Bible est la Parole de Dieu et qu'il est le seul moyen de parvenir à Dieu.

«Une seule conclusion est possible en raison de la véracité de toutes ces éléments. Si Jésus est Dieu, nous devons croire en sa parole: la Bible est la Parole de Dieu et Jésus est le seul moyen de parvenir à Dieu. Par conséquent, le christianisme est véritable.

«Li, voici ma question: Voulez-vous croire? Êtes-vous prêt à soumettre votre vie à l'autorité de Jésus, le Fils unique de Dieu? »

Li répondit larmes aux yeux: «Jia, vous vous souvenez de m'avoir parlé de Thomas, incrédule? » C'est ce que je suis. J’ai besoin de beaucoup de preuves. Mais la semaine dernière, je lisais l’histoire de Thomas dans votre Bible. Après avoir vu de ses yeux les preuves, Thomas lui répondit: Mon Seigneur et mon Dieu!92 Lorsque les yeux de Thomas furent ouverts, il découvrit la vérité et y crut.

«Jia, j'ai trouvé les preuves - et je crois. En lisant l’histoire de Thomas, Dieu m'a ouvert les yeux sur la vérité biblique. J'étais aveugle, mais maintenant je vois! Je suis prêt à donner ma vie à Jésus. Voulez-vous prier avec moi? »

## Devoir

(1) L’apologétique et l’intelligence. Le devoir de cette leçon sera différent des autres. Les réponses des questions seront débattues en classe au lieu d’être présentées par écrit. Le professeur du cours jouera le rôle d’un «sceptique». Il se fera passer pour un incroyant qui

92Jean20:28 rejette la vérité de la résurrection. Les étudiants lui présenteront les preuves de la résurrection qu’ils ont apprises dans le cadre de cette leçon.93

Par exemple, si le «sceptique» croit que Jésus n'est pas réellement mort à la croix, vous donnerez des raisons pour lesquelles nous pouvons être convaincus que Jésus était mort. Si le sceptique déclare que l'histoire de la résurrection a été inventée par les disciples, vous pouvez présenter le témoignage des femmes pour justifier la crédibilité de l'histoire. Lors de la préparation de ce débat, organisez les informations de cette leçon pour qu’elles puissent vous aider à répondre aux interrogations que les sceptiques peuvent avoir sur la résurrection.

(2) L'apologétique et l’émotion. Des chrétiens disent actuellement que: «Je crois», pourtant c’est uniquement une décision mentale. Dans l’Évangile de Jean, le mot « croire » implique une volonté d'obéir. Sinousne marchons pas dans l’obéissance,nous necroyons pas. Avezvous la foi? Vivez-vous en pleine obéissance? Si vous ne le faites pas, engagez-vous à vivre dans l'obéissance complète à Dieu.

(3) L’apologétique et l’action. Partagez à un incroyant la prétention de Jésus d’être Dieu. Avant de le présenter la déclaration de Jésus, demandez: «Que pensez-vous de Jésus? Si Jésus n'est pas Dieu, qui est-il d’après vous?» Montrez-lui que la seule possibilité raisonnable est que Jésus était le Fils de Dieu (Dieu le Fils), comme il l'a affirmé. Prenez des notes dans le cadre de votre conversation afin de les partager avec la classe lors de la prochaine séance.

## Leçon 8 Questions de révision

(1) Citez quatre déclarations faites au cours de son ministère montrant que Jésus prétendait être Dieu.

(2) Citez trois déclarations faites lors de son procès montrant que Jésus prétendait être Dieu.

(3) Quelles sont les cinq points de vue à considérer dans la prétention de Jésus être Dieu?

(4) Présentez brièvement le problème des quatre premiers points de vue.

(5) Écrivez les cinq prémisses et la conclusion de l'argument général du christianisme.

(6) Écrivez Jean 20: 30-31.

93NOTEAL’ENSEIGNANT:Votrerôledansledébatconsisteàprésenterlesargumentscontrelarésurrectionfourniedans cetteleçon.Assurez-vousquechaqueétudiantalapossibilitéderépondreàaumoinsundesarguments.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('95fe3515-27fb-55bf-9665-8fde060da6ff:10', '95fe3515-27fb-55bf-9665-8fde060da6ff', 10, $bl$Leçon 9 L'unicité du christianisme dans un monde de religions$bl$, $bl$## Instructions

• Avant de commencer la leçon 9, faites le débat recommandé à la leçon 8. Selon la taille de la classe, ce débat peut se dérouler pendant une séance complète. Veuillez ne pas précipiter cette activité. C’est le moment de vous assurer que les étudiants peuvent appliquer les informations de la leçon 8.

• Que chaque étudiant résume brièvement la conversation tenue dans le cadre du devoir «l’apologétique et l’action» de la leçon 8.

• Les étudiants auront à mémoriser Actes 4: 11-12.

• Que la classe réfléchisse sur les questions marquées du signe ►.

• Il faut poser les questions de révision pendant la leçon et à la fin du cours.

## Introduction

À l'Exposition universelle de 1893 à Chicago, un Parlement des religions donnait la parole aux représentants de chacune des grandes religions du monde. Des orateurs de différente religion tentèrent de convaincre l'auditoire que leur religion était la meilleure.

Le dernier intervenant était Joseph Cook, un pasteur représentant la foi chrétienne. Juste avant l’intervention de Cook, l’orateur hindou attaqua le christianisme comme «la pire des religions» parce qu’elle qualifie l’homme de «pécheur».

Au lieu de s’attaquer à une autre religion, Joseph Cook commença par raconter l’histoire de Lady Macbeth de la superbe pièce de Shakespeare. Il raconta comment Lady Macbeth, motivée par la jalousie et l’ambition, persuada son mari d'assassiner dans leur château le roi Duncan, alors que ce dernier était leur hôte.

Bientôt, Lady Macbeth fut tourmentée par la culpabilité. Le jour, Lady Macbeth était pleine d’ambition et d’audace. Mais la nuit, toute somnambule, elle se déambulerait dans le palais, se lavant plusieurs fois les mains et criant: «Souillées ! Elles sont souillées! Ces mains seront-elles jamais propres?»

Joseph Cook demanda aux représentants de chaque religion: «Y a-t-il quelque chose dans votrereligionquipeuteffacerlaculpabilitéetpurifierlesmainsdeLadyMacbeth?»Personne ne dit mot. « Aucune religion ne peut ôter le sang sur les mains de Lady Macbeth.» Le révérend Cook se tourna ensuite vers l'auditoire et conclut: «mais le sang de Jésus-Christ, le Fils de Dieu, nous purifie de tout péché! »

Dans cette leçon, on verra que le christianisme est différent de toutes les autres religions. La différence entre l'Évangile et les autres religions est la suivante: les chrétiens croient que Dieu est venu dans notre monde en la personne de son Fils, Jésus-Christ, afin de pardonner nos péchés et de rétablir son image en nous.

## Le christianisme est-il la seule vraie foi?

Une question souvent adressée aux chrétiens est la suivante: «Toutes les religions ne sontelles pas les mêmes? Ne sont-elles pas des voies différentes qui mènent au même objectif? Tant que vous trouvez la voie qui vous convient, c’est suffisant!

► Comment réagiriez-vous à un hindou qui déclare que: «Le christianisme et l'hindouisme sont deux chemin conduisant vers le même objectif»?

La discussion ci-après aidera à mieux saisir ce qui distingue le christianisme de toutes les autres visions du monde.

Il existe cinq grandes croyances relatives à l'existence et à la nature de Dieu: l'athéisme, le panthéisme, le panenthéisme, le polythéisme et le monothéisme.

L'athéisme professe que Dieu n’existe pas. Il rejette tout ce qui relève du surnaturel.

Le panthéisme soutient qu'il existe un être divin, mais lequel être n'est pas distinct du monde. Le dieu des panthéistes n'est pas un être personnel qui a conçu l'univers. Il est un esprit identique à l'univers. L'hindouisme est un exemple de religion panthéiste.

Le panenthéisme enseigne que Dieu est distinct du monde mais qu'il dépend du monde pour son existence. Il existe une interdépendance entre Dieu et le monde.

Le polythéisme professe qu'il y a beaucoup de dieux. Le mormonisme est un exemple de religion polythéiste. En revanche, la Bible enseigne qu'il n'y a qu'un seul être divin.

Ainsi parle l'Éternel, roi d'Israël et son rédempteur, l'Éternel des armées: Je suis le premier et je suis le dernier, et hors moi il n'y a point de Dieu.94

Avant moi il n'a point été formé de Dieu, Et après moi il n'y en aura point.95

Aucune des conceptions mondaines qu’on vient de mentionner ne permet pas de rétablir la communion entre l'homme et Dieu. Ces croyances sont contredites par la Bible et par des preuves philosophiques et scientifiques. Les preuves étudiées dans ce cours révèlent un

94Esa44:6.

95Esa43:10.

Dieu intelligent, transcendant, souverain, immuable, spirituel, qui a créé l'univers et qui interagit avec l'humanité.

Le monothéisme professe qu'il y a un être transcendant, immuable, personnel et divin.

Le déisme est une variante du monothéisme qui croie en l’existence d’un Dieu transcendant, immuable et intelligent qui a conçu l'univers. Toutefois, le dieu du déisme n'est plus impliqué dans les activités humaines après avoir conçu l'univers; il n'est pas venu dans le monde pour expier nos péchés ; il ne s'est pas révélé à l’humanité de manière personnelle. Le déisme ne peut fournir le salut puisqu’il ne présente aucune voie pour le pardon ou la réconciliation avec Dieu.

Les trois plus grandes religions monothéistes sont le judaïsme, l'islam et le christianisme. Ces religions soutiennent que Dieu intervient dans le monde pour y apporter le salut.

Le judaïsme fut fondé par Dieu, Abraham et Moïse et accompli en Christ. À l'exception des juifs messianiques (chrétiens), le judaïsme l'accomplissement des prophéties messianiques. Le système sacrificiel juif était l’hombre d’un sacrifice ultime pour le péché : lapersonne de Jésus.C’est pourquoi,les Juifs modernes n'ont aucune base pour le pardon s'ils rejettent Jésus. D’ailleurs, ils ne font même pas de sacrifices pour l’instant.

> moderne rejette Jésus comme

L'islam prit naissance au VIIème siècle à La Mecque et à Médine. Mahomet créa une fausse religion qui est une perversion du judaïsme et du christianisme. Il existe plusieurs points de jonction dans les doctrines de ces religions puisqu’elles ont la même origine. Cependant, depuis ses débuts, l'islam a détourné beaucoup gens de la vérité relative à la divinité du Christ, de sa mort et de sa résurrection.

L'islam n'a aucune base suffisante pour le pardon parce qu'il ne reconnait pas la notion d'expiation substitutive.

En Islam, on ne peut être pardonné que si ses bonnes actions soient supérieures aux mauvaises. Cependant, on sait qu'aucune bonne œuvre, même si on en fait beaucoup, ne pourrait jamais compenser le péché contre un Dieu infiniment saint.

Seul le christianisme dispose d’un moyen d’expiation des péchés. On a besoin d'un médiateur pour combler le fossé entre l'homme et Dieu. Le péché nous a éloignés de Dieu, toutefois un médiateur qui était à la fois Dieu et homme a assuré l'expiation et apporté la réconciliation.96 En tant que Dieu, Jésus était le représentant de Dieu auprès de l'homme. Et en tant qu’homme, il représentait l’humanité devant Dieu. Il était le médiateur divinhumain qui, par sa mort et sa résurrection, a uni Dieu et l'homme.

Jésus devait être à la fois Dieu et homme pour accomplir ses œuvres. Pour l’expiation du péché, un sacrifice mortel était incontournable. Jésus ne pouvait pas mourir s’il n’était pas

961Tim2:5;2Cor5:18-21.

humain. Et seulement en tant que Dieu, Jésus pourrait être une expiation adéquate pour nos péchés contre un Dieu infini. Par ailleurs, Jésus devait être divin pour détruire la mort et le péché par la puissance de sa résurrection.

La mort expiatoire et la résurrection de Jésus, le Dieu-homme différencie le christianisme de toute autre religion. Le christianisme est la seule religion qui offre à l'homme un moyen de pardon et de réconciliation à Dieu par la foi. Le christianisme est la seule religion qui offre un moyen de restauration de l'homme à l'image de Dieu. C'est pourquoi Jésus a dit qu'il est le chemin, la vérité et la vie. Nul ne vient au Père que par lui.97

## Questions de révision

(1) Quelles sont les cinq principales croyances relatives à l'existence et à la nature de Dieu? Définissez-les.

(2) Quelle est la différence entre le christianisme et les autres grandes religions ?

## La doctrine de la Trinité est-elle importante pour la foi chrétienne?

Si Jésus est Dieu,est ce que cela implique qu'il existe plus qu’un seul Dieu? Non. La doctrine de la Trinité enseigne qu'il y a trois personnes dans le même être divin appelé Dieu. Ces trois personnes sont le Père, le Fils (Jésus) et le Saint-Esprit. Il y a plusieurs raisons qui motivent les chrétiens à défendre la doctrine de la Trinité contre ceux qui s'y opposent.

La doctrine de la Trinité (un Dieu qui se révèle en trois personnes) est une caractéristique distinctive du christianisme. Cette doctrine différencie le christianisme du judaïsme et de l'islam, les deux autres principales religions monothéistes.

L'islam rejette la doctrine de la Trinité, même si les musulmans croient en un Dieu unique et transcendant. Les musulmans soutiennent que Dieu ne peut pas avoir de fils, c’est-àdire, ils rejettent Jésus en tant que Fils de Dieu ou Dieu le Fils. Une partie du problème est que les musulmans pensent que la filiation implique une paternité physique naturelle. Ce n'est pas la doctrine chrétienne de la filiation de Jésus. Il n'y a jamais eu un moment où le Fils n’était pas. Cette filiation n'est pas physique; elle fait plutôt référence à une relation privilégiée que Jésus développe avec le Père durant toute l’éternité. Jésus était le Fils avant d'avoir été conçu par le Saint-Esprit et né de la vierge Marie pour vivre sur la planète terre en tant qu'être humain.

Certains non-croyants pensent que les chrétiens sont tri-théistes.98 Tel n'est pas le cas. Les chrétiens sont monothéistes. Ils croient dans l’existence d’un seul Dieu, mais en trois personnes quipartagent exactement lamême nature.Elles ne sont pas des dieux distincts.

97Jean14:6.

98Untri-théistecroitentroisdieuxdistincts.

## La justification biblique de la Trinité

Voici un exemple biblique de la doctrine chrétienne selon laquelle un seul Dieu s’est révélé être trois personnes: le Père, le Fils et le Saint-Esprit. Les principes ci-après sont tous enseignés dans la Bible. Ceci constitue la base de la doctrine de la Trinité.

Principes 1 : Il existe un seul Dieu.

« Écoute, Israël! L'Éternel, notre Dieu, est le seul Éternel. »99

«Car je suis Dieu, et il n'y en a point d'autre, Je suis Dieu, et nul n'est semblable à moi.100

Principe 2 : Le Père, le Fils et le Saint-Esprit sont tous appelés Dieu dans la Bible.

« … Dieu le Père… »101

« … La Parole était Dieu… La parole a été faite chair».102

« … Pourquoi Satan a-t-il rempli ton cœur, au point que tu mentes au Saint Esprit?... Ce n'est pas à des hommes que tu as menti, mais à Dieu ».103

## Principe 3 : Ces trois personnes entretiennent des relations entre elles et avec le

monde en tant que personnes distinctes.

Au baptême de Jésus104:

• Le fils a été baptisé.

• Le Saint-Esprit est descendu comme une colombe.

• Le Dieu Père a parlé du ciel en disant: « Tu es mon Fils bien-aimé, en toi j'ai mis toute mon affection. »

Le Père, le Fils et le Saint-Esprit ne pourraient pas être la même personne, car ils agissent chacun dans des situations différentes en même temps.

Vers la fin de son ministère, Jésus a dit qu'il demanderait au Père de nous envoyer «un autre Consolateur», le Saint-Esprit.105 Trois personnes distinctes sont impliquées dans cette demande.

99Deut6:4.

100Esa46:9.

101Gal1:1.

102Jean1:1,14.

103Actes5:3-4 104Marc1:10-11.

105Jean15:26.

## Conclusion : le seul vrai Dieu de la Bible s'est révélé et manifesté en trois

personnes distinctes: le Père, le Fils et le Saint-Esprit. Dieu est un dans sa nature, mais trois dans la personne.

Même si le concept Trinité n’est pas mentionné pas dans la Bible, la doctrine de la Trinité est basée sur des affirmations bibliques claires. L’existence de trois personnes distinctes est évidente dans la Bible. Chacune de ces personnes est désignée comme le Dieu unique de l'univers.

Ce n'est pas une contradiction, car les chrétiens n’affirment pas que Dieu soit en même temps une personne et trois personnes. Ils ne soutiennent pas non plus que Dieu soit à la fois un et trois dieux. Mais les chrétiens affirment que Dieu est un en essence et trois en personne.

[[img:/courses/introduction-apologetique/p114_1.webp|Trinité. mpose de Si vous vers. eur, de en un. Si de ces z plus vement ou phénomène. S'il n'y avait]]

## Une illustration de la trinité

L'univers est l'une des meilleures illustrations de la Trinité.

L’ensemble de l’univers physique (= uni d'un) se compose de trois aspects essentiels - espace, temps et matière. Si vous supprimiez l'un de ces trois, vous n'auriez plus un univers.

[[img:/courses/introduction-apologetique/p114_2.webp|La matière est de]]

L’espace est faite de longueur, de largeur et de hauteur - trois en un. Si vous supprimiez l'une dimensions, vous d'espace.

Le temps est composé du passé, du présent et du futur - trois en un. Si vous supprimiez l'un de ces aspects, vous n'auriez plus le temps.

> n'auriez

La matière est de l'énergie en mouvement produisant des phénomènes - trois en un. S'il n'y avait pas d'énergie, il ne pourrait y avoir aucun mouvement ou phénomène. S'il n'y avait pas de mouvement, il n'y aurait pas non plus d'énergie ou de phénomènes.106

L'idée de «trois en un» fait partie intégrante de la nature même de l'univers. Se pourrait-il que Dieu ait créé son univers pour refléter sa nature trinitaire ? Je crois que Dieu a mis ses empreintes digitales sur la création. De même que l'univers est espace, temps et matière, Dieu existe en tant que Père, Fils et Saint-Esprit.

106Pourplusd'informations,veuillezconsulterTrinityintheUniversedeNathanWood.Michigan:KregelPublications,

[[img:/courses/introduction-apologetique/p115_1.webp|nité nient généralement la divinité de Jésus.]]

## Diagramme traditionnel de la Trinité

La doctrine biblique de la Trinité fut enseignée parl’Églisedepuis letempsdesapôtres.L’Église s’est servie de ce diagramme pour illustrer la Trinité.

## La doctrine de la Trinité est importante

pour la doctrine chrétienne.

Certains pensent qu'il n'est pas nécessaire de croire en la doctrine de la Trinité, mais ils ont tort. La doctrine de la Trinité est le fondement des principauxenseignements de l’Évangile.Par exemple, ceux qui rejettent la doctrine de la Trinité nient généralement la divinité de Jésus. Mais si le Jésus en qui vous croyez n'est pas Dieu, ce Jésus que vous avez est incapable de vous sauver!

Si on rejette que le Père, le Fils et le Saint-Esprit soient distincts, on rejette les caractéristiques personnelles ou relationnelles de Dieu. Par exemple, Dieu ne serait pas un Dieu d’amour de toute éternité s'il devait attendre jusqu'à ce qu'il ait créé le monde pour aimer quelqu'un. Mais si Dieu est plus qu’une seule personne, ces personnes pourraient s'aimer de toute éternité.

## Le Père, le Fils et le Saint-Esprit sont des personnes vivant en relation les unes les

autres.

Le Père, le Fils et le Saint-Esprit ne sont pas des entités impersonnelles. Ils possèdent chacun une personnalité et ont des relations personnelles les uns avec les autres. On les appelle des personnes parce qu'ellesvivent en relation les unes les autres.Chaque personne de la Trinité peut se désigner comme «je» et désigner l’autre membre de la Trinité comme «vous». Même si le Père, le Fils et le Saint-Esprit sont un seul Dieu, ils sont des personnes distinctes qui s'aiment, se partagent, se parlent et vivent les uns pour les autres. Ce fait prouve donc qu'ils sont effectivement des personnes.

La doctrine de la Trinité affecte la personnalité et les relations humaines.

La Trinité est la source de notre personnalité. Dieu nous a créés à son image. À l'instar de la Trinité, nous pouvons nous unir aux autres et à Dieu. L’esprit, la volonté et les émotions que nous possédons nous en rendent donc capables.

La Trinité influe sur nos relations avec les autres et avec Dieu. Étant donné que les personnages de la Trinité vivent dans un amour réciproque, nous devons aussi vivre dans un cadre d’amour avec les autres. C’est ainsi que Dieu nous a créés. Nous sommes créés à l’image de Dieu. Nous avons été faits pour aimer les autres à l’instar des membres de la Trinité.

► Pouvez-vous expliquer la doctrine de la Trinité à un musulman qui croit que les chrétiens croient en trois dieux?

## Questions de révision

(3) Quels sont les trois principes et conclusions qui présentent les preuves bibliques de la doctrine de la Trinité?

(4) Quels sont les trois aspects de l'univers qui illustrent la doctrine de la Trinité?

## Comment les chrétiens devraient-ils réagir face à l'animisme?

De nombreux non-croyants d’Afrique manifestent une révérence, parfois mêlée de crainte à l’endroit des esprits. Ces gens demandent souvent au chrétien: «Pourquoi devrais-je faire confiance à un Dieu invisible quand ma famille a rencontré l'esprit de nos ancêtres? La puissance et l’existence de ces dieux sont manifestes. Pourquoi devrait-on adorer un Dieu invisible? »

La vision des « Animismes (religion tribale) » ou encore « religion traditionnelle » représente un défi majeur pour l'apologétique chrétienne. Lorsqu’on essaie d'évangéliser en milieu animiste, il est peu probable de trouver des questions comme «Quels sont les preuves authentifiant le texte de la Bible?» Ou «Quel est l'argument cosmologique de l'existence de Dieu?

Randall McElwain a interrogé un groupe de pasteurs africains un jour: «Comment prouvezvous l'existence de Dieu aux incroyants?» Ils ont répondu en riant. « En Afrique, tout le monde est assez intelligent pour savoir qu’il existe un Dieu! Seuls les américains et les occidentaux sont assez stupides pour douter de l'existence de Dieu. Notre peuple ne demande pas « Existe-t-il un Dieu? » Ils demandent: « Quel est le dieu le plus puissant? »

Comment un apologiste chrétien devrait-il réagir face à l'animisme? On va examiner quatre questions:

1. Qu'est ce que l'animisme?

2. Quelle est la différence entre l'animisme et le christianisme?

3. L'animisme et le christianisme peuvent-ils être mélangés?

4. Quelle est la meilleure façon de communiquer l’Évangile aux animistes?

## Qu'est ce que l'animisme?

L'animisme présente les forces naturelles et les ancêtres comme des êtres vivants aux identités distinctes. Les «esprits de la nature» habitent des objets comme des animaux, des plantes et des pierres. Les «esprits des ancêtres» sont des membres de la famille décédés. Ils sont souvent traités avec respect en tant que membres honorés du groupe.

La plupart de ces religions tribales soutiennent que ces esprits sont limités. Leur puissance découle de leur spiritualité. Ils sont souvent imprévisibles et peuvent causer de grands dommages aux humains. Ils fonctionnent de façon invisible, car ils n'ont pas de corps, mais ils ne sont pas tout-puissants. Pour cette raison, ils peuvent être contrôlés par un sorcier ou une autre figure religieuse. Ils peuvent parfois être contrôlés par des phrases «magiques» ou des talismans.

De nombreuses pratiques animistes sont axées sur la satisfaction du monde des esprits. Que ce soit de l'argent brulé en offrande aux ancêtres ou des sacrifices aux esprits de la nature, les animistes tentent de satisfaire le monde des esprits.

## Quelle différence qui existe entre l'animisme et le christianisme?

On vit dans la peur en guise dans l’amour.

Probablement laplus grande différence quiexiste entre l'animisme et le christianisme réside dans la relation entre ladivinité et l'homme.Au seinde l'animisme,le rapport entre l'homme et les esprits de la nature ou les ancêtres est une relation de peur. Les animistes vivent souvent dans une peur constante de la méchanceté des ancêtres. Il n'y a pas de place pour une relation basée sur l’amour. Le but de la plupart des animistes consiste à honorer suffisamment les esprits afin d’éviter des ennuis. L’usage des offrandes et les prières est de satisfaire les exigences des esprits. Les sorciers ou les chamans sont payés pour contrôler le monde des esprits.

En revanche, les chrétiens adorent un Dieu qui entretient une relation d'amour avec son peuple. Adam et Eve marchèrent dans le jardin avec Dieu. Dieu envoya son Fils vivre parmi les hommes et mourir pour payer la dette du péché. Christ a déjà satisfait la juste colère de Dieu. Le péché des hommes provoqua la colère de Dieu, mais Dieu fournit une expiation par le don de son Fils unique.107

Puisque Jésus a déjà payé le prix de notre péché, notre relation avec Dieu ne peut pas être une relation de crainte, mais d'amour. Si nous répondons à son offre de salut gratuit, Dieu a promis que nous passerions l'éternité en sa présence. On n'a pas à vivre dans la crainte. On peut vivre dans une relation d'amour.

Fatalité au lieu d'espoir.

Les animistes voient la mort comme une source de terreur. Il n'y a aucune promesse de vie après la mort. Il n'y a aucune promesse de réunion avec la famille. Il n'y a pas d'espoir d'un Dieu de grâce. En revanche, les chrétiens s’attendent à une éternité dans la présence d’un Dieu d’amour. Pour le chrétien, la vie avance vers un avenir de joie sans fin.

107Jean3:16.

Esprits lointains au lieu d'un Dieu personnel.

Une autre différence entre l'animisme et le christianisme réside dans l'accent qui est mis par l'animisme sur les esprits au lieu sur Dieu. Même les animistes qui croient dans l’existence d’un Dieu suprême accordent plus d'attention aux esprits qu'à Dieu.

En revanche, les chrétiens devraient accorder leur attention à Dieu et non au monde des esprits. La Bible parle de la réalité du monde des esprits. Toutefois, elle ne donne pas de détails sur ce monde. La Bible ne donne aucune indication sur la manière d’invoquer les esprits (bons ou mauvais). Il n’y a aucune information sur la façon dont on peut utiliser le pouvoir des esprits comme aide. Pourquoi? Parce que Dieu est l’unique source du pouvoir et du savoir.

## L'animisme et le christianisme peuvent-ils être mélangés?

Des chrétiens croient qu’il est possible d’associer la foi chrétienne aux religions traditionnelles des peuples animistes, même si le christianisme est la véritable religion. Le mélange du vrai christianisme et d'autres religions s'appelle le syncrétisme.

Des «églises indépendantes» africaines ont mélangé le message chrétien avec la croyance religieuse tribale africaine. Souvent, ce syncrétisme a débuté par une tentative sincère de contextualisation de l'Évangile pour les Africains. Des pasteurs africains ont reconnu l'échec des missionnaires occidentaux à communiquer l'Evangile en Afrique sans le «bagage» culturel de l’occident. Ces pasteurs souhaitent que les chrétiens africains louent avec des quantiques africains, portent des habits africains et adorent véritablement à l’instar des africains.

Bien que ces efforts aient amorcé avec de bonnes intentions, des églises ont adopté des pratiques contraires à l'Évangile. Dans ce «christianisme syncrétiste», Dieu se trouve très loin à l’instar des dieux païens. Les ancêtres sont considérés comme des médiateurs entre les fidèles et Dieu. Les pasteurs mettent peu d'accent sur la mort expiatoire du Christ, mais insistent sur le pouvoir du monde des esprits, sur les guérisons miraculeuses et sur l'interprétation des rêves.108

Le syncrétisme serait acceptable si toutes les religions étaient équivalentes. Cependant, comme on l’a déjà vu, il existe qu'un seul chemin menant à Dieu. L'humanité ne peut venir à Dieu que par Jésus-Christ. Tous les autres chemins sont faux, car ils ne mènent pas à Dieu. On ne peut pas suivre simultanément un faux et le vrai chemin.

Imaginez que je vous offre une tasse de liquide, et je vous dit que: «Cette tasse contient deux boissons mélangées. L’une des boissons est très saine, mais elle est mélangée à un poison mortel qui vous tuera. Je les ai mélangées en vue d’obtenir une nouvelle boisson. « Allez-vous la boire? » Certainement non! Car, le poison a détruit la pureté de la boisson.

108WinfriedCorduan.NeighboringFaiths.(IL:IntervarsityPress,1998),pg.156.

De même, il est impossible d'adorer Dieu et d’aimer les fausses religions en même temps. Paul a dit: «Vous ne pouvez boire la coupe du Seigneur, et la coupe des démons; vous ne pouvez participer à la table du Seigneur, et à la table des démons.»109

Dans l'Ancien Testament,des gens en Israëlvoulurent adorer l’Eternelparallèlement àBaal, un faux dieu.Élie leur demanda: «Jusqu'àquandclocherez-vous des deuxcôtés? Sil'Éternel est Dieu, allez après lui; si c'est Baal, allez après lui! »110

Dans les doctrines, dans l’organisation des cultes et dans le mode de vie, soit on suit Christ, soit on suit des faux dieux. On ne peut pas faire les deux.

## Quelle est la meilleure façon de communiquer l'Évangile aux animistes?

Puisque la peur est l’élément clé de l’animisme, les chrétiens doivent présenter aux animismes le pouvoir de Dieu sur la peur. Un chrétien peut aider un animiste à surmonter la peur des esprits dans la manifestation de l'amour du Christ et dans la transmission avec sagesse de la bonne nouvelle de l'Évangile. Tant que cette crainte ne sera pas surmontée, des animistes auront du mal à répondre à l'Evangile. Par leur amour pour leurs voisins animistes et leur assurance certaine dans le vrai Dieu, les chrétiens doivent les orienter vers l'amour de Dieu qui chasse la crainte. Jean a écrit: «La crainte n'est pas dans l'amour, mais l'amour parfait bannit la crainte; car la crainte suppose un châtiment, et celui qui craint n'est pas parfait dans l'amour. »111

## Jésus-Christ délivre de la peur

Jean Seamands a raconté l'histoire de la tribu Iban en Malaisie. Cette tribu animiste vivait constamment dans la peur des rêves, des rongeurs et même de certains oiseaux. Lorsqu'un groupe de chrétiens chinois est arrivé en Malaisie après la rébellion des boxeurs, les Ibans ont été étonnés de les voir se promener sans crainte dans la forêt. Ils ont demandé: «N'avez-vous pas peur des mauvais esprits?» Les chrétiens chinois ont répondu: «Non! Notre Dieu est vivant. Il nous aime et il est plus puissant que toute autre force.» Actuellement, il y a des milliers de chrétiens Ibans. Leur premier témoignage est généralement le suivant: «Jésus-Christ m'a délivré de la peur. »112

Puisque l’Évangile ne se limite pas aux modes de vie occidentaux,les chrétiens ne doivent pas confondre l'Évangile avec la culture occidentale. Au début du XXème siècle, des missionnaires ont essayé d’établir une «petite Bretagne» dans d’autres pays. Des gens en costumes et cravates occidentaux chantaient des hymnes occidentaux alors qu'ils étaient assis sur des bancs dans une église de style occidental surmonté d’un clocher. On doit

1091Cor10:21.

1101Rois18:21 1111Jean4:18.

112UnegrandepartieducontenudecettesectionestuneadaptationJohnT.Seamands,TellItWell,(KansasCity:Beacon HillPress,1981).

apporter l'Évangile en faisant usage d’une communication efficace avec ceux qu’on essaie d'atteindre.

Enfin, puisque le syncrétisme affaiblit souvent l’Évangile, les chrétiens doivent communiquer clairement le message de la foi. Nous devons présenter aux animistes un Dieu personnel qui les aime et qui désire une relation. Les chrétiens doivent présenter aux animistes la mort expiatoire de Christ pour le péché ainsi que sa victoire sur la mort lors de sa résurrection.

On ne doit pas remplacer le message ultime de la vie du Christ, à savoir, sa mort expiatoire et sa résurrection, par des efforts visant à impressionner les animistes, par des miracles et des prodiges, ou par des techniques de prière pour «forcer» Dieu à répondre aux requêtes. Le Dieu créateur n'est pas un esprit tribal à manipuler; il est le souverain de l'univers. Lorsqu’on enseigne que Dieu peut être manipulé à l'aide des techniques de prière et de «rites religieux», on le met au même au niveau qu’un dieu tribal. Celui qui fait l’œuvre d’un évangéliste auprès des animistes ne doit jamais affaiblir l'Évangile pour impressionner un public.

## Jésus-Christ est plus puissant que les démons

Les animistes qui entendent l'Évangile pour la première fois comparent généralement la puissance du Dieu chrétien à celle de leurs esprits tribaux. Pour les animistes, la démonstration de la puissance de Dieu est source de témoignage. Bien que le chrétien ne doive pas essayer de manipuler Dieu pour qu’il travaille conformément à notre plan, on doit être réceptif pour permettre à son Esprit d’œuvrer à travers notre vie pour la manifestation de sa puissance.

Un missionnaire aux Philippines rendit visite à une petite fille qui avait attrapé une maladie mystérieuse. Cette fille fit partie d’une tribu qui avait récemment entendu l'Évangile pour la première fois. Dans le village, tout le monde savait que la fille souffrait d’une maladie démoniaque. Satan attaqua le village parce que des gens avaient répondu à la prédication de l'Évangile.

Lemissionnairedéclara:«Je pouvait sentirlapuissancedumal.»Lespasteursmissionnaires et philippins intercédèrent pour la fille au nom de Jésus-Christ. Ils chantèrent des cantiques louant la puissance du nom de Jésus et son sang versé. La fille fut délivrée sur-le-champ. Sa guérison fut un grand témoignage pour cette tribu animiste. Ils virent que Dieu était plus puissant que leurs esprits tribaux. Ils ne craignirent plus les esprits après cette délivrance.

## Questions de révision

(5) Définir animisme. Quelle est la plus grande différence entre l’animisme et le christianisme?

(6) Définir syncrétisme. Pourquoi les chrétiens rejettent-ils le syncrétisme?

## Qu'en est-il de ceux qui n'ont jamais entendu l'Évangile?

La Bible enseigne que Jésus est le seul moyen d'accéder au ciel. Cela suscite une interrogation très difficile. Qu'en est-il de la personne qui meurt sans entendre l'Évangile? Y a-t-il un espoir pour cette personne? Peut-elle être sauvée?

Je répondrais volontiers par l’affirmatif. Certes, ma réponse ne repose pas sur un enseignement biblique direct, mais sur un ensemble de vérités bibliques qui ont un rapport indirect avec la question. L’Eternel est un Dieu juste et d’amour qui ne veut pas que personne périsse. Il a fourni à chacun dans le monde un moyen de salut, et le Saint-Esprit est dans le monde appelant tous à Christ par divers moyens. Je crois que si une personne qui n’a pas accès à la Bible répond à la révélation générale de la création et de la conscience en cherchant Dieu de tout cœur,Dieu luirévélerasuffisamment d'informations pour le salut. Cette information peut provenir d'un missionnaire, d'un ange, de rêves ou d'une révélation directe de Dieu.

Cette révélation spéciale peut être limitée. Il n'y a pas d'enseignement biblique selon lequel tout le contenu historique de l'Évangile soit nécessaire pour parvenir au salut en Christ. La foi qui sauve peut être basée sur une compréhension limitée du contenu de la Bible.

L'objet de la foi de cette personne est toujours Christ, bien qu'elle puisse ne pas connaître le nom de Jésus ou la doctrine de la Trinité. Ce croyant peut simplement comprendre que le Dieu créateur a d'une manière ou d'une autre fourni un moyen de combler le fossé entre l'homme et Dieu. Sans une révélation complète de l'Évangile, ce chercheur peut mettre sa foi en celui qui est envoyé pour combler cette lacune.

Cela ne signifie pas que les gens peuvent croire tout ce qu'ils veulent. Par la grâce de Dieu, le chercheur doit abandonner les faux dieux qui l'entourent, reconnaître son impuissance et tendre la main au vrai Dieu créateur. Lorsque ce pécheur apprend plus sur le Christ, il doit embrasser les vérités de l'Évangile. Il ne peut pas rejeter les doctrines chrétiennes de base.

## La doctrine de la grâce prévenante est importante pour cette question. La grâce

prévenante est définie comme «la grâce qui précède le salut». La Bible enseigne que cette grâce est offerte à tous dans le monde. Paul a écrit: « Car la grâce de Dieu, source de salut pour tous les hommes, a été manifestée. »113 La grâce prévenante est universelle, mais elle est également résistible.

Si la grâce de Dieu, la source du salut, est accessible à «tous les hommes», cela implique que Dieu fournira le moyen de répondre à la grâce. Si quelqu'un réagit à la grâce prévenante, peu importe à quel point il est éloigné des influences missionnaires, Dieu lui donnera tôt ou tard une lumière et une grâce spéciale.

113Tite2:11.

Cette grâce peut permettre au chercheur d'exercer sa foi en Jésus. Cette grâce est efficace même si le chercheur n'a pas entendu tout le message de l'Évangile ou si Dieu le révèle la vérité par l'intermédiaire d'un ange ou des rêves. L’Éternel, le Dieu créateur, sauvera quiconque le cherche de tout son cœur.114

Personne ne se tiendra devant Dieu et dira honnêtement qu'il lui était impossible de trouver le vrai Dieu et de faire confiance à Jésus. Si nous ne cherchons pas Dieu, nous réaliserons au jugement que nous avons eu l'occasion de rechercher le vrai Dieu. Si on cherche réellement Dieu de tout son cœur,onaurait suffisamment de vérité pour se confier en Christ pour le salut.

L'évangélisation est toujours importante. Bien qu'il soit possible pour une personne non évangélisée d’invoquer la miséricorde de Dieu, mais il est toujours important pour les chrétiens de prêcher la parole de Dieu activement. En écoutant l'Évangile, il est beaucoup plus probable que quelqu'un réponde à la vérité. Les chrétiens qui partagent l'Évangile ne font pas que transmettre un message; ils parlent à la conscience des pécheurs et essaient de motiver les pécheurs à donner leur cœur à Dieu.

Puisque Dieu attire quiconque vers lui,chacun auralapossibilité de le chercher et le trouver. La prière des chrétiens pour les incroyants et la prédication de l’Évangile facilite la réponse à Dieu. La doctrine de la grâce prévenante devrait inciter les chrétiens à évangéliser d’avantage, car on sait que Dieu est à l'œuvre dans tous les cœurs. Si Dieu sauve des gens en dehors du travail d’évangélisation, ne fera-t-il pas plus si nous intercédons et évangélisons les âmes perdues?

Les missionnaires eurent trouvé de nombreux cas dans lesquels Dieu a préparé des gens non évangélisées à l'Évangile. Les missionnaires furent capables de mettre en relation l'Évangile à des éléments de culture d’un peuple. Cela a permis aux gens de saisir et de répondre à l'Évangile plus facilement. Pour en savoir plus à ce sujet, veuillez lire les livres de Don Richardson, Eternity in Their Hearts et Peace Child.

► Existe-t-il des éléments dans votre culture montrant que la grâce de Dieu travaillait à la préparation de la voie pour l'Evangile?

## Question de révision

(7) Qu’est ce que la doctrine de la grâce prévenante?

114Jer29:13.

## L’apologétique en action - La conversion de Lamin Sanneh (1942-2019)

Le Dr. Lamin Sanneh115 est professeur de missiologie et d'histoire à Yale University. Dans le cadre de ses études, le professeur Sanneh avait étudié l’arabe et la culture islamique en Angleterre et à Beyrouth au Liban. Il était professeur et à Harvard et à Yale.

Originaire de Gambie, le Dr Sanneh a été élevé dans la foi musulmane la plus stricte. Il appréciait l’atmosphère joyeuse du Ramadan qui était pour lui une occasion de montrer sa dévotion pendant cette période de jeûne. Jeune homme, Lamin, était un musulman très engagé qui appréciait la discipline de sa foi islamique.

En lisant le Coran, Sanneh était souvent attiré par ce que le Coran enseignait sur Jésus. Il enseigne que Jésus était un prophète et un messager de Dieu, mais qu’il n'était pas mort à la croix. Sanneh s'est intéressé à la vie de Jésus. Cependant, il avait peur que cet intérêt ne l'éloigne de l'islam. Il a demandé à Dieu de le protéger de son intérêt pour Jésus.

Mais, l'intérêt de Sanneh pour Jésus augmente de plus en plus. Il ne pouvait pas contourner cette question, « Qui est mort à la croix? » Le Coran enseigne que Jésus n'était pas mort, mais Dieu avait mis quelqu'un d'autre à la place de Jésus. Sanneh voulait savoir l’identité de ce substitut de Jésus. Dans ses réflexions, il se dit: « il se peut que Jésus fût réellement mort à la croix par la permission de Dieu. Si oui, pourquoi Dieu a-t-il permis à Jésus de mourir? »

Le Dr Sanneh s’est mis à réfléchir à sa propre vie, car il avait vécu une tragédie dans sa famille. Il a demandé: «Et si Dieu permettait à Jésus de souffrir en tant qu’un homme? Et si Jésus mourait à la croix pour vaincre la mort?» Mais en fin de compte, il a compris que la croix était la voie nécessaire pour que Dieu puisse venir dans notre monde.

C'est par la suite que le Dr Sanneh a reçu un exemplaire de la Bible. Mais l'esprit de Dieu avait ouvert les yeux de Sanneh à la nécessité d'un Sauveur. Quand Sanneh a reçu une copie de la Bible et il se mettait à lire Actes et Romains. Il a appris que Dieu a fourni un moyen de justification qui n’est pas l’ascétisme, mais la grâce et la foi. Il a donc compris que ce n'est que par la grâce qu’on peut être libéré de son incapacité à plaire à un Dieu parfait.

Le professeur Sanneh est devenu croyant parce que Dieu lui avait ouvert les yeux sur le besoin d'un Sauveur. Dieu a ensuite utilisé sa Parole pour montrer à Lamin Sanneh le chemin qui mène à lui.

115AdaptationdeLaminSanneh,“Jesus,MoreThanaProphet”inKellyMonroe,FindingGodatHarvard:Spiritual JourneysofChristianThinkers,(MI:Zondervan,1996).

## Devoir

(1) L’apologétique et l’intelligence. Faites un test sur les questions de révision de la leçon

9. Etudiez attentivement ces questions en vue de la préparation du test.

(2) L'apologétique et l’émotion. Une grande partie du contenu de cette leçon traite des questions animistes ou musulmanes. Connaissez-vous des gens qui font partie de l'une de ces religions? Si c'est le cas, leur partager l'Évangile est plus complexe que préparer une liste de questions et de réponses. Pour être efficace, le témoignage doit être découlé de la puissance du Saint-Esprit. Commencez à prier pour que Dieu :

• Vous donne l'occasion de partager l'Évangile avec votre ami animiste ou musulman

• Vous donne l'onction pour partager l'Évangile avec la puissance du Saint-Esprit et de la clarté.

(3) Apologétique et l’action. Partagez l’Évangile à un animiste ou à un musulman. Si vous prêchez un animiste, l’amour parfait de Dieu dissipera toute crainte. Si vous partagez l’Évangile à un musulman, montrez le que Dieu est trinitaire.

## Leçon 9 Questions de révision

(1) Quelles sont les cinq principales croyances relatives à l'existence et à la nature de Dieu? Définissez-les.

(2) Quelle est la différence entre le christianisme et les autres grandes religions ?

(3) Quels sont les trois principes et conclusions qui présentent les preuves bibliques de la doctrine de la Trinité?

(4) Quels sont les trois aspects de l'univers qui illustrent la doctrine de la Trinité?

(5) Définir animisme. Quelle est la plus grande différence entre l’animisme et le christianisme?

(6) Définir syncrétisme. Pourquoi les chrétiens rejettent-ils le syncrétisme?

(7) Qu’est ce que la doctrine de la grâce prévenante?

(8) Écrivez Actes 4: 11-12.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('95fe3515-27fb-55bf-9665-8fde060da6ff:11', '95fe3515-27fb-55bf-9665-8fde060da6ff', 11, $bl$Pour une étude approfondie$bl$, $bl$Ce cours est une introduction à l’étude de l’apologétique. Si vous souhaitez approfondir vos connaissances, vous pouvez consulter ces ouvrages ci-après.

Craig, William Lane. On Guard. David C. Cook, 2010.

Geisler, Norman and Frank Turek. I Don’t Have Enough Faith to be an Atheist. Crossway Books, 2004.

Ham, Ken. The New Answers Book: Over 25 Questions on Creation/Evolution and the Bible.

Master Books, 2006.

Little, Paul. Know Why You Believe. Intervarsity Press, 2008.

McDowell, Josh. More than a Carpenter. Tyndale Momentum, 2009.

McDowell, Josh. The New Evidence That Demands a Verdict. Thomas Nelson, 1999. McDowell, Sean. A New Kind of Apologist: Adopting Fresh Strategies; Addressing the Latest Issues; Engaging the Culture. Harvest House, 2016.

Qureshi, Nabeel. No God but One: Allah or Jesus? Zondervan, 2016.

Palau, Luis. God Is Relevant: Finding Strength and Help in Today’s World. Multnomah,

Strobel, Li. The Case for Christ. Zondervan, 2013.

Strobel, Li. The Case for Faith. Zondervan, 2014.

Zacharias, Ravi. Jesus Among Other Gods: The Absolute Claims of the Christian Message.

Thomas Nelson, 2000.

Zacharias, Ravi and Norman Geisler. Who Made God?: And Answers to Over 100 Other Tough Questions of Faith. Zondervan, 2003.$bl$);

insert into public.manual_books (id, title, author, category, description, published, sort) values ('23e3ae8a-d966-58fb-9d0e-f0f8701fc9f9', $bl$Apologétique : comment défendre sa foi$bl$, $bl$Richard Chouinard$bl$, 'course', null, true, 1271)
  on conflict (id) do update set title = excluded.title, author = excluded.author, category = excluded.category, description = excluded.description, published = excluded.published, sort = excluded.sort;
delete from public.manual_chapters where book_id = '23e3ae8a-d966-58fb-9d0e-f0f8701fc9f9';
insert into public.manual_chapters (id, book_id, number, title, content) values ('23e3ae8a-d966-58fb-9d0e-f0f8701fc9f9:1', '23e3ae8a-d966-58fb-9d0e-f0f8701fc9f9', 1, $bl$Comment défendre sa foi$bl$, $bl$[[img:/courses/apologetique-diaporama/p001.webp|Apologétique Comment défendre sa foi]]

Apologétique

Comment défendre sa foi

[[img:/courses/apologetique-diaporama/p002.webp|Leçon 1 : Introduction et fondements bibliques Leçon 2 : Visions du monde Leçon 3 : Réponses aux objections à la foi chrétienne Leçon 4 : Ré]]

Leçon 1 : Introduction et fondements bibliques

Leçon 2 : Visions du monde

Leçon 3 : Réponses aux objections à la foi chrétienne

Leçon 4 : Réponses aux objections à la foi chrétienne

Leçon 5 : Contradictions dans les visions non bibliques

Leçon 6 : Raisons suffisantes pour la foi chrétienne

Leçon 7 : La foi chrétienne expliquée

Leçon 8 : La foi chrétienne expliquée

Leçon 9 : Le témoignage personnel et l’Église

[[img:/courses/apologetique-diaporama/p003.webp|Le cours suivra principalement deux livres : Croire, expliquer, vivre de Yannick Imbert La raison est pour Dieu de Tim Keller]]

Le cours suivra principalement deux livres :

Croire, expliquer, vivre

de Yannick Imbert

La raison est pour Dieu

de Tim Keller

[[img:/courses/apologetique-diaporama/p004.webp|Introduction]]

Introduction

[[img:/courses/apologetique-diaporama/p005.webp|Définition de l’apologétique Vient du mot grec apologia, utilisé dans la Bible ➢ apo = « pour », « en faveur de » ➢ logia = « parole » Une a]]

Définition de l’apologétique

Vient du mot grec apologia, utilisé dans la Bible

➢ apo = « pour », « en faveur de »

➢ logia = « parole »

Une apologie est une défense (avant d’être une excuse ou une

éloge)

[[img:/courses/apologetique-diaporama/p006.webp|Définition de l’apologétique 2 Timothée 4.16-17 : « Dans ma première défense (apologia), personne ne m'a assisté, mais tous m'ont abandonné.]]

Définition de l’apologétique

2 Timothée 4.16-17 : « Dans ma première défense (apologia),

personne ne m'a assisté, mais tous m'ont abandonné. Qu'il ne

leur en soit pas tenu compte! C'est le Seigneur qui m'a assisté et

qui m'a fortifié, afin que la prédication soit portée par moi à sa

plénitude et entendue de tous les païens. Et j'ai été délivré de la

gueule du lion. »

L’apologétique = la défense de la foi chrétienne

[[img:/courses/apologetique-diaporama/p007.webp|Définition de l’apologétique 1 Pierre 3.15-16 : « ... soyez toujours prêts à vous défendre contre quiconque vous demande raison de l'espéran]]

Définition de l’apologétique

1 Pierre 3.15-16 : « ... soyez toujours prêts à vous défendre

contre quiconque vous demande raison de l'espérance qui est en

vous : mais faites-le avec douceur et crainte, en ayant une bonne

conscience, afin que là même où l'on vous calomnie, ceux qui

diffament votre bonne conduite en Christ soient confondus. »

➢ être prêt... quiconque

➢ espérance

➢ ayant un bon témoignage

[[img:/courses/apologetique-diaporama/p008.webp|Définition de l’apologétique Pourquoi questionnerait-on notre foi? 1 Pierre 4.4 : « Ils trouvent étrange que vous ne couriez pas avec eux ve]]

Définition de l’apologétique

Pourquoi questionnerait-on notre foi?

1 Pierre 4.4 : « Ils trouvent étrange que vous ne couriez pas

avec eux vers ce débordement de débauche, et ils vous

calomnient »

Luc 21.12 : « on vous livrera aux synagogues, on vous jettera en

prison, on vous mènera devant des rois et devant des

gouverneurs, à cause de mon nom »

[[img:/courses/apologetique-diaporama/p009.webp|Définition de l’apologétique Pourquoi questionnerait-on notre foi? 2 Corinthiens 5.11a : « Connaissant donc la crainte du Seigneur, nous che]]

Définition de l’apologétique

Pourquoi questionnerait-on notre foi?

2 Corinthiens 5.11a : « Connaissant donc la crainte du

Seigneur, nous cherchons à convaincre les hommes »

[[img:/courses/apologetique-diaporama/p010.webp|Légitimité de l’apologétique Certains chrétiens s’opposent à l’apologétique : L’apologétique serait une tentative de prouver Dieu par des ef]]

Légitimité de l’apologétique

Certains chrétiens s’opposent à l’apologétique :

L’apologétique serait une tentative de prouver Dieu par

des efforts humains, par des raisonnement humains, une

« religion des œuvres ».

➢ elle est plutôt la démonstration en paroles et en pratique

d’une intelligence renouvelée par le Saint-Esprit

(Romains 12.2)

[[img:/courses/apologetique-diaporama/p011.webp|Légitimité de l’apologétique Selon Spurgeon, quel est le meilleur moyen de défendre un lion qui est en cage contre ceux qui l’attaquent? Lai]]

Légitimité de l’apologétique

Selon Spurgeon, quel est le meilleur moyen de défendre un

lion qui est en cage contre ceux qui l’attaquent? Laisser

sortir le lion! Dieu n’a pas besoin de nous pour le défendre.

➢ en effet, c’est Dieu qui donne la foi

➢ en effet, nous ne devons pas chercher à redorer l’image

de Dieu en utilisant la philosophie

➢ mais Dieu confie à son peuple le mandat de proclamer,

reprendre, exhorter, encourager, réfuter et défendre

[[img:/courses/apologetique-diaporama/p012.webp|Légitimité de l’apologétique L’apologétique chercherait à trouver un terrain d’entente avec le non-chrétien. Les débats, discussions ou écha]]

Légitimité de l’apologétique

L’apologétique chercherait à trouver un terrain d’entente

avec le non-chrétien. Les débats, discussions ou échanges de

points de vue sont contraire à la nature de l’Évangile.

➢ la Bible contient de nombreux exemples de défense de

Dieu, et non seulement de prédication

➢ donner raison au non-chrétien sur la part de vérité qu’il

déclare n’implique pas forcément une dilution de

l’Évangile

[[img:/courses/apologetique-diaporama/p013.webp|Caractéristiques d’une bonne apologétique • sert l’évangélisation (1 Co 2.1-2) • biblique (2 Tm 4.2) • sans honte (Ro 1.16) • témoignage d’u]]

Caractéristiques d’une bonne apologétique

• sert l’évangélisation (1 Co 2.1-2)

• biblique (2 Tm 4.2)

• sans honte (Ro 1.16)

• témoignage d’une vie consacrée (Ro 12.1)

• négative et positive :

➢ réponse aux accusations et objections

➢ présentation en faveur de la foi chrétienne

• adaptée à la personne rencontrée

[[img:/courses/apologetique-diaporama/p014.webp|Caractéristiques d’une bonne apologétique Évangélisation Explosive adresse le salut par les œuvres : a) « Si vous mourez aujourd’hui, avez-v]]

Caractéristiques d’une bonne apologétique

Évangélisation Explosive adresse le salut par les œuvres :

a) « Si vous mourez aujourd’hui, avez-vous la vie éternelle? »

b) « Que répondriez-vous à Dieu pour entrer au ciel? »

c) Présentation de l’évangile :

1. Grâce 4. Jésus

2. Homme 5. Foi

3. Dieu

[[img:/courses/apologetique-diaporama/p015.webp|Exemples bibliques d’apologétique Dieu : • accusé par Satan d’être méchant et menteur (Genèse 3.1-5) ➢ la suite du récit prouve le contraire]]

Exemples bibliques d’apologétique

Dieu :

• accusé par Satan d’être méchant et menteur (Genèse 3.1-5)

➢ la suite du récit prouve le contraire

• à la question de Job : « pourquoi? »

➢ il répond : « je suis le créateur »

[[img:/courses/apologetique-diaporama/p016.webp|Exemples bibliques d’apologétique • sa fidélité à l’alliance est questionnée (Juges 1.28-36) ➢ il s’explique en Juges 2.1-3 • à l’époque de]]

Exemples bibliques d’apologétique

• sa fidélité à l’alliance est questionnée (Juges 1.28-36)

➢ il s’explique en Juges 2.1-3

• à l’époque de Gédéon, Baal semble plus puissant (Jg 6 à 8)

➢ par le signe de la toison, il montre qu’il est plus fort que

Baal, le « dieu » qui contrôle la pluie et la rosée (6.36-40)

➢ Baal ne peut même pas punir Gédéon d’avoir détruit

son autel (6.31)

[[img:/courses/apologetique-diaporama/p017.webp|Exemples bibliques d’apologétique Les prophètes présentent un choix : Dieu ou les idoles? • l’Éternel existe réellement, car il accomplit se]]

Exemples bibliques d’apologétique

Les prophètes présentent un choix : Dieu ou les idoles?

• l’Éternel existe réellement, car il accomplit ses prophéties

➢ Esdras 1.1-2

• contrairement aux idoles, il entend les prières et peut agir

➢ 1 Rois 18.22-39

➢ Jérémie 10.1-16

[[img:/courses/apologetique-diaporama/p018.webp|Exemples bibliques d’apologétique Les quatre Évangiles veulent convaincre que Jésus est le Fils de Dieu, le Christ attendu, le moyen de réde]]

Exemples bibliques d’apologétique

Les quatre Évangiles veulent convaincre que Jésus est le Fils

de Dieu, le Christ attendu, le moyen de rédemption de Dieu

➢ Matthieu 1.22-23

➢ Marc 1.1-3

➢ Luc 1.1-4

➢ Jean 20.30-31

[[img:/courses/apologetique-diaporama/p019.webp|Exemples bibliques d’apologétique Jésus : • prend la défense de la doctrine de la résurrection face aux Sadducéens (Matthieu 22.24-33) ➢ rem]]

Exemples bibliques d’apologétique

Jésus :

• prend la défense de la doctrine de la résurrection face aux

Sadducéens (Matthieu 22.24-33)

➢ remet en cause leur présupposition que s’il y a une

résurrection, le mariage doit continuer

➢ cite le Pentateuque (reconnu par les Sadducéens)

➢ utilise la logique : Dieu est le Dieu des vivants

[[img:/courses/apologetique-diaporama/p020.webp|Exemples bibliques d’apologétique Jésus : • démontre souvent que toutes les options proposées sont invalides et qu’il en existe une autre •]]

Exemples bibliques d’apologétique

Jésus :

• démontre souvent que toutes les options proposées sont

invalides et qu’il en existe une autre

• utilise l’argument a fortiori (« à plus forte raison »)

➢ Jean 7.22-24, Luc 13.10-17

• démontre qu’une accusation est absurde

➢ Matthieu 12.24-27

[[img:/courses/apologetique-diaporama/p021.webp|Exemples bibliques d’apologétique Jésus : • s’appuie constamment sur l’autorité des Écritures ➢ selon lui, même les signes et miracles ne se]]

Exemples bibliques d’apologétique

Jésus :

• s’appuie constamment sur l’autorité des Écritures

➢ selon lui, même les signes et miracles ne servent à rien

sans la reconnaissance des Écritures (Luc 16.31)

[[img:/courses/apologetique-diaporama/p022.webp|Exemples bibliques d’apologétique Les apôtres : • Pierre argumente devant les Juifs (Actes 2.14-40) a) établit la crédibilité des témoignage]]

Exemples bibliques d’apologétique

Les apôtres :

• Pierre argumente devant les Juifs (Actes 2.14-40)

a) établit la crédibilité des témoignages (dont les Écritures

et le Saint-Esprit)

b) rappelle les miracles de Jésus

c) expose que les souffrances, la mort et la résurrection de

Jésus avaient été prophétisées

[[img:/courses/apologetique-diaporama/p023.webp|Exemples bibliques d’apologétique Les apôtres : • Étienne présente sa défense face aux accusations de blasphème (Actes 6.11-7.56) ➢ Dieu et]]

Exemples bibliques d’apologétique

Les apôtres :

• Étienne présente sa défense face aux accusations de

blasphème (Actes 6.11-7.56)

➢ Dieu et le Christ ressuscité sont un seul et même Dieu

➢ ne pas croire en Jésus ressuscité, c’est rejeté Dieu et le

Saint-Esprit

[[img:/courses/apologetique-diaporama/p024.webp|Exemples bibliques d’apologétique Les apôtres : • un des plus pertinents pour nous : le séjour de Paul à Athènes (semaine prochaine...)]]

Exemples bibliques d’apologétique

Les apôtres :

• un des plus pertinents pour nous : le séjour de Paul à

Athènes (semaine prochaine...)

[[img:/courses/apologetique-diaporama/p025.webp|]]$bl$);

insert into public.manual_books (id, title, author, category, description, published, sort) values ('264077f3-d562-5ea1-9027-56d8cb896ae8', $bl$Les fondements de l’apologétique$bl$, $bl$John Frame$bl$, 'course', null, true, 1272)
  on conflict (id) do update set title = excluded.title, author = excluded.author, category = excluded.category, description = excluded.description, published = excluded.published, sort = excluded.sort;
delete from public.manual_chapters where book_id = '264077f3-d562-5ea1-9027-56d8cb896ae8';
insert into public.manual_chapters (id, book_id, number, title, content) values ('264077f3-d562-5ea1-9027-56d8cb896ae8:1', '264077f3-d562-5ea1-9027-56d8cb896ae8', 1, $bl$Introduction$bl$, $bl$Les fondements de l’apologétique1

John Frame

N’ayez aucune crainte des autres et ne vous laissez pas troubler. Mais sanctifiez, dans vos cœurs le Christ, comme votre Seigneur. Soyez toujours prêts à vous défendre face à tous ceux qui vous demandent de Justifier l’espérance qui est en vous. Mais faitesHe avec douceur et respect. Ayez une conscience pure afin que ceux qui médisent de votre bonne conduite de chrétiens aient à rougir de leurs calomnies.

(1 Pierre 3.15-16)

Définitions

L’apologétique chrétienne cherche à servir Dieu et l’Eglise en aidant les croyants à réaliser le mandat de 1 Pierre 3.15-16. Nous pouvons définir cela comme la discipline qui montre aux chrétiens comment donner les raisons de leur espérance.

Je crois que nous pouvons distinguer trois aspects de l’apologétique, que nous discuterons en détail dans les prochains chapitres :

1. L’apologétique en tant que démonstration ! se donne pour mission de présenter une base rationnelle à la foi, de « démontrer la vérité du christianisme ». Jésus et les apôtres ont souvent présenté des preuves aux personnes qui avaient des difficultés à croire que l’évangile était vrai. Notez Jean 14.11 ; 20.24-31 ; 1 Corinthiens 15.1-11. Les croyants eux-mêmes peuvent douter, et à ce stade l'apologétique s'avère utile pour eux en dehors de son rôle dans le dialogue avec les incroyants. Autrement dit, l'apologétique confronte l’incroyance qui se cache dans le croyant, comme dans le non-croyant.

2. L’apologétique défensive ! s’attache à répondre aux objections des incroyants. Paul décrit sa mission comme « …la défense et l’affermissement de l’Évangile » (Ph 1.7 ; cf v.16). L’« affermissement » peut se référer au premier aspect de l’apologétique, mais la « défense » vise plus spécifiquement à répondre aux objections. Une bonne partie des écrits de Paul dans le Nouveau Testament sont apologétiques dans ce sens. Pensez aux temps qu’il passe à répondre aux objecteurs (réels ou imaginaires), dans sa lettre aux Romains. Pensez au nombre de fois où Jésus a affaire aux objections des autorités religieuses dans l’évangile de Jean.

3. L’apologétique offensive : a pour but de dénoncer la folie (Ps 14.1 ; 1Co 1.18 — 2.16) de la pensée non croyante. En regard de l’importance du deuxième aspect, 1l n’est pas surprenant que certains définissent l’apologétique comme « la défense de la foi ». Mais cette définition peut se révéler trompeuse. Dieu appelle son peuple, non seulement à répondre aux objections des non croyants, mais aussi à combattre le mensonge. Paul déclare : « ….nous renversons les faux raisonnements ainsi que tout ce qui se dresse

*Tiré de J. Frame, « APOLOGETICS TO THE GLORY OF GOD », P&R Publishing, 1995, chapitre 1. prétentieusement contre la connaissance de Dieu, et nous faisons prisonnière toute pensée pour l’amener à obéir au Christ. » (2 Co 10.5) Selon les Ecritures, la pensée non chrétienne est «folie» (1 Co 1.18-2.16; 3.18-23), et l’une des fonctions de l’apologétique est d’exposer cette folie pour ce qu’elle est.

Ces trois types d’apologétique son liés. C’est-à-dire que chacune d’elles, pleinement et correctement, inclut les deux autres, de telle sorte que chacune est une façon de regarder à l’ensemble de l'entreprise apologétique. Pour donner une explication complète de la logique de la foi (1), il faut défendre cette logique contre les objections

(2) et les propositions alternatives (3) avancées par les incroyants. De même, une explication complète de 2 devra inclure 1 et 3, et une explication complète de 3 devra inclure 1 et 2. Ainsi, dans un sens les trois formes d’apologétique sont équivalentes. Mais néanmoins 1l est bon pour nous de distimguer ces perspectives, car elles représentent précisément différentes emphases qui se complètent et se renforcent les unes les autres. Par exemple, un argument pour l’existence de Dieu (perspective 1) qui ne tient pas en compte des objections des non croyants à cet argument (2) ou à la façon dont les incroyants eux-mêmes se satisfont avec d’autres visions du monde (3) souffrira sur ce point d’une faiblesse dans son argumentation. Ainsi, 1l est souvent utile en apologétique de se demander si un argument de type 1 peut être amélioré par arguments complémentaires de type 2 ou 3 ou par les deux.

Présuppositions

Notre verset-clé (1 Pi 3.15) commence par nous dire : « sanctifiez dans vos cœur le Christ, commre votre Seigneur ». L’apologète doit être un croyant en Christ, confessant la seigneurie du Christ (cf. Rm 10.9 ; 1 Cor 12,3 ; Phil 2.11).

Certains théologiens présentent l’apologétique comme si elle devait faire exception à ce commandement. Ils prétendent que lorsque nous argumentons avec les incroyants, nous ne devons pas le faire sur la base de critères ou de normes dérivés de la Bible. Argumenter de la sorte serait biaisé, disent-ils. Nous devons plutôt présenter à l’incroyant une argumentation qui ne soit pas orientée, qui ne construit pas sur des hypothèses religieuses (qu’elles soient pour ou contre), l’argumentation doit rester neutre. Nous devons utiliser des critères et de normes que l’incroyant lui-même peut accepter. Ainsi, la logique, les faits, l’expérience, la raison, en tant que tel doivent devenir la source de la vérité. La révélation divine, en particulier l’Ecriture, est systématiquement exclue.

Ce raisonnement peut apparaître comme du simple bon sens puisque Dieu et l’Ecriture sont précisément le sujet en question, il ne faut évidemment rien présupposer sur ces questions dans notre argumentation. Ce serait un raisonnement circulaire. Ce serait également couper court à l’évangélisation, car si nous demandons à l’incroyant de présupposer l’existence de Dieu et l’autorité de l’Ecriture afin de pouvoir entrer dans le débat, il ne sera jamais d’accord. La entre croyant et incroyant sera impossible. Nous devons par conséquent éviter de lui demander une telle chose et chercher à argumenter sur une base neutre. Nous pouvons même faire valoir à l’incroyant que notre argumentation ne présuppose que des critères qu’il accepte luimême sans problème (comme la logique, les faits, la cohérence, ou autre).

Ce genre d’apologétique est parfois appelée « méthode traditionnelle, ou classique », parce qu’elle peut revendiquer de nombreux avocats à travers l’histoire de l’Eglise, en particulier les apologètes du deuxième siècle (Justin Martyr, Athénagoras, Théophile et Aristide) ; Thomas d’Aquin, le grand penseur du treizième siècle et ses disciples, toujours très nombreux aujourd’hui ; Joseph Butler (1692-1752) et tous ceux qui l’ont suivi, ainsi que, il faut le reconnaître, la grande majorité des apologètes de notre temps”.

En disant que les apologètes traditionnels adoptent la « neutralité », Je ne prétends pas qu’ils cherchent à mettre de côté leurs convictions chrétiennes lorsqu’ils font de l’apologétique. En effet, un grand nombre d’entre eux pensent que le type d’apologétique qu’ils mettent en œuvre est cautionné par l’Ecriture et, par conséquent, permet tout-à-fait d’«honorer le Christ comme Seigneur… ». Pourtant ils le font en demandant à l'incroyant de penser de manière neutre au cours de la rencontre apologétique, et ils cherchent à développer une argumentation neutre, sans présupposés spécifiquement bibliques.

Je suis lomn de vouloir dire que cette tradition est sans valeur. Mais sur un point précis, celui de la neutralité, Je crois que cette position n’est pas biblique. Le raisonnement de Pierre, dans le verset-clé, est très différent. Pour Pierre, l’apologétique ne fait certamement pas exception à notre confession de la seigneurie plénière du Christ. Au

Mon ami R.C. Sproul, dans une correspondance, insiste sur le fait que la tradition classique, notamment celle de Thomas d'Aquin …et de Sproul (!) ne prétend pas à la «neutralité», mais en appelle plutôt à la révélation de Dieu, sa révélation dans la nature en général, dans l'histoire et dans la conscience. (Cf. la discussion sur Rm 1, plus loin dans ce chapitre). Pourtant, à cet égard Thomas d’Aquin ne distingue pas entre la révélation naturelle et la révélation spéciale, mais plutôt entre la raison et la foi, à savoir entre le raisonnement sans l’aide de la révélation et le raisonnement avec son aide. En outre, (contrairement à Sproul, il est intéressant de le noter) il avait très peu conscience des effets du péché sur le raisonnement humain, de sorte qu'il était en mesure d'utiliser les points de vue et les arguments du philosophe païen Aristote sans esprit critique, à quelques exceptions notables. Contrairement à Calvin, T. d'Aquin ne crois pas que l'on a besoin « des lunettes de l'Écriture » pour interpréter correctement la révélation de Dieu dans la nature. À mon avis, T. d'Aquin considérait le raisonnement d'Aristote comme n’étant ni pro, ni anti-chrétien, mais neutre. Quant à Sproul, je n'ai rien à redire au sujet de son exposé sur les effets du péché sur le raisonnement incroyant en Rm 1. Il rejette clairement la neutralité de la pensée incroyante (Cf. R.C. Sproul, J. Gerstner et A. Lindsley : Classical Apologetics, Zondervan ed., 1984, pp. 39-63) et reconnaît ainsi que la rencontre apologétique entre croyant et incroyant ne s’opère pas entre deux parties qui cherchent à penser de façon neutre, mais entre un incroyant qui est orienté contre la vérité et un croyant qui cherche à corriger cette orientation et qui, par conséquent, est inévitablement orienté dans la direction opposée. Mais je ne trouve pas cette discussion cohérente avec le traitement de la question de l’autonomie des pages 231-240 du livre précité. Encourager l'incroyant à penser de façon autonome, c’est l'encourager à penser sans la correction de la révélation, par conséquent à penser d’une manière «neutre» (ce qui revient en réalité à penser d’une manière désobéissante en remplaçant les normes de Dieu par celle de l’incroyant). J'ai l'impression que les trois auteurs de ce livre ne sont pas entièrement d'accord entre eux. En comparant les livres et les articles de ces messieurs écrit indépendamment, je dirais que le traitement de Rm 1, est l'œuvre de Sproul et les pages 231 à 240 celle de Gerstner,). Je suis heureux d'accueillir R.C. Sproul en tant que présuppositionaliste honoraire mais j'espère qu'il continuera de discuter de ce sujet avec ses collègues.

contraire, la situation apologétique est particulièrement une situation où 1l faut « sanctifier le Christ comme Seigneur » en parlant et en vivant d’une façon qui exalte sa seigneurie et encourage les autres à faire de même. Dans le contexte plus large de l’épître, Pierre appelle ses lecteurs à faire ce qui est droit, en dépit de l’opposition des incroyants (v.13-14). Il nous appelle à ne pas avoir peur et ne défend certainement pas l’idée qu’en apologétique nous devons exposer quelque chose de moins que la vérité, il est loin d’avoir peur que la vérité elle-même puisse être rejetée.

Pierre nous dit, au contraire, que la seigneurie de Jésus (et par conséquent la vérité de sa parole, car comment pourrions-nous l’appeler « Seigneur » et ne pas faire ce qu’il dit ? - Luc 6.46) est notre présupposition ultime. Une présupposition ultime est une conviction fondamentale, une vérité ultime. Nous faisons confiance à Jésus-Christ comme une question de vie ou de mort éternelle. Nous faisons confiance à sa sagesse au-delà de toute autre sagesse. Nous faisons confiance à ses promesses plus qu’à toutes les autres. Il nous appelle à lui donner toute notre fidélité et à ne pas la donner à un autre. (Dt 6.4ss ; Mt 6.24 ; 12.30 ; In 14.6 ; Ac 4,12). Nous obéissons à sa loi, même s1 elle entre en conflit avec une loi inférieure (Ac 5.29). Puisque nous le croyons plus que nous croyons autre chose, il (et donc sa parole) est le seul critére la seule normeultime de la vérité. Quelle norme aurait-elle plus d’autorité ? Quelle norme serait-elle plus connue de nous (voir Rm1.19-21) ? Quelle autorité pourrait-elle ultimement valider toutes les autres autorités ?

La seigneurie du Christ est non seulement ultime et indiscutable, non seulement audessus et au-delà de toute autre autorité, mais aussi sur tous les domaines de la vie humaine. En 1 Corinthiens 10.31 nous lisons : « Soit donc que vous mangiez, soit que vous buviez, et quoi que vous fassiez, faites tout pour la gloire de Dieu » (cf. Rm 14.23 ; 2 Co 10.5 ; Col 3.17, 23 ; 2 Tm 3.16-17), L’exigence du Seigneur sur nous est totale. En tout ce que nous faisons, nous devons chercher à lui plaire. Aucun domaine de la vie n’est neutre*.

Il est certain que ce principe inclut le domaine de la pensée et de la connaissance. La crainte du Seigneur est le commencement de la sagesse, nous dit l’auteur des Proverbes (1.7 ; c£ Ps 111.10 ; Pr 9.10). Ceux qui ne sont pas conduits à la cramte de Dieu par la nouvelle naissance ne peuvent même pas voir le royaume de Dieu (Jn 3.3).

La question n’est pas que les incroyants soient seulement ignorants de la vérité. En effet, Dieu s’est révélé lui-même à chaque personne avec une indubitable clarté, à la fois dans la création (Ps 19 ; Rm 1. 18-21) et dans la nature même de l’homme (Gn 1.26 ss). En un sens, l’incroyant connaît Dieu (Rm 1.21). À un certain niveau de sa conscience, cette connaissance subsiste. Mais en dépit de cette connaissance, l’incroyant déforme intentionnellement la vérité pour l’échanger contre un mensonge (Rm 1.18-232 ; 1 Co 18 à 2.16 [notez spécialement le v.14] ; 2 Cor 4.4). Par conséquent, le non chrétien est

* pensez à la fameuse remarque de Kuyper: De tout le territoire de la création, Jésus dit: « C’est à moi ». égaré (Tite 3.3). Il connaît Dieu (Rm 1.21) et en même temps 1l ne le connaît pas (1 Co 1.21 ; 2.14). De toute évidence, ces faits soulignent que la révélation de Dieu doit gouverner notre approche apologétique. L’incroyant ne peut pas (parce qu’il ne veut pas) venir à la foi en dehors de l’évangile biblique du salut. Nous ne connaîtrions rien de la condition de l’incroyant en dehors des Ecritures. Et nous ne pourrions pas y faire face apologétiquement à moins que nous ne soyons disposés à écouter les principes apologétiques propres à l’Ecriture.

Mais cela signifie non seulement que l’apologéte doit « sanctifier (ou reconnaître) Jésus comme Seigneur », mais également que son argumentation doit présupposer cette seigneurie. Notre argumentation doit exposer cette connaissance, cette sagesse, fondée sur « la crainte du Seigneur », et non exposer la folie de l’incroyance. Par conséquent, l’argumentation apologétique n’est pas plus neutre qu’une autre activité humaine. Dans l’argumentation apologétique comme en tout ce que nous faisons, nous devons présupposer la vérité de la Parole de Dieu. Ou nous acceptons l’autorité de Dieu, ou nous ne l’acceptons pas, et ne pas le faire est un péché. Peu importe que nous discutions avec des non chrétiens (et peut-être spécialement avec eux, parce qu’ainsi nous rendons témoignage) nous devons rester fidèles à la révélation de notre Dieu.

Affirmer au non-croyant que nous pouvons raisonner avec lui sur une base neutre est un mensonge. Même si cette affirmation pouvait contribuer à attirer son attention, c’est un mensonge. C’est en effet un mensonge de la pire espèce, car 1l falsifie le cœur même de l'Évangile —lequel affirme que Jésus-Christ est Saigneur. D’une part, il n'y a pas de neutralité. Nous témoignons soit de la sagesse de Dieu soit de la folie du monde. Il n'y a rien entre les deux. D'autre part, même si la neutralité était possible, cette voie nous serait interdite.

Argumentation circulaire ?

Cela signifie-t-il que nous sommes obligés de nous en tenir à une argumentation circulaire ? Seulement dans un sens. Nous n’avons pas à utiliser des arguments tels que « La Bible est vraie ; par conséquent, la Bible est vraie ». Mais 1l est tout-à-fait légitime, comme nous pouvons le voir, d’argumenter sur la base d’une évidence, telle que, par exemple, le témoignage des cinq cent témoimns de la résurrection (1 Co 15.6). Le témoignage visuel peut être utilisé comme suit dans une argumentation : « Si les apparitions de Jésus après la résurrection sont bien attestées, alors la résurrection est un fait ». Sur la base d’une définition raisonnable de la circularité ceci n’est pas une argumentation circulaire. Pourtant une certaine circularité devient évidente lorsqu’on demande : « Quel est votre critère ultime pour juger de ce qui est bien attesté? », ou « Quelle conception générale de la connaissance humaine vous autorise à fonder votre raisonnement sur le témoignage de témoins oculaire d'un fait miraculeux? La philosophie empiriste de David Hume, pour ne citer qu’un exemple, n’autorise pas ce genre d’argument. Le fait est que le chrétien présuppose ici une épistémologie chrétienne —une conception de la connaissance, du témoignage, du témoin, des apparences et des faits, qui est assujettie à l’Ecriture. En d’autres termes, 1l utilise des normes scripturaires pour démontrer des conclusions scripturaires.

Est-ce que cette procédure mérite pour autant d’être condamnée pour sa « circularité » ? En réalité, tout le monde raisonne de la même manière. Toutes les philosophies doivent utiliser leurs propres normes lorsqu’elles veulent démontrer leurs conclusions. Sans cela, elles seraient tout simplement incohérentes. Ceux qui croient que la raison humaine est l’autorité ultime (les rationalistes) doivent présupposer l’autorité de la raison dans leurs argumentations pour le rationalisme. Les empiristes, qui croient que l’expérience des sens est ultime doivent présupposer cela en argumentant pour leur philosophie. Et les sceptiques doivent être sceptiques avec leur propre scepticisme (ce qui, bien sûr, est le talon d’Achille du scepticisme). Le fait est que lorsqu’on argumente pour un critère ultime, que ce soit l’Ecriture, le Coran, la raison humaine, les sens, ou autre, il est nécessaire d’utiliser un critère compatible avec cette conclusion. Si c’est cela la circularité, alors tout le monde est coupable de circularité.

Ce fait élimme-t-il la possibilité de communication entre croyant et incroyant ? On pourrait le penser. Le chrétien argumente sur la base du critère biblique que la résurrection est un fait. Le non chrétien réplique qu’il ne peut accepter ce critère et qu’il ne peut accepter la résurrection, à momns qu’on la lui prouve, dit-il, sur la base des critères empiristes de Hume. Nous répondons que nous ne pouvons pas accepter les présuppositions de Hume. L’incroyant affirme qu’il n’accepte pas les nôtres. Est-ce que cela coupe court à la conversation ?

Certainement pas, pour plusieurs raisons.

Pour commencer, comme Je l’ai dit, l’Ecriture nous dit que Dieu s’est lui-même clairement révélé à l’incroyant, dans la mesure où l’incroyant connaît Dieu (Rm 1.21). Bien qu’il refoule cette connaissance (21ss), 1l garde, à un certain niveau de sa conscience, la mémoire de cette révélation. Et c’est contre cette mémoire qu’il pèche, et c’est à cause de cette mémoire qu’il est tenu responsable pour ces péchés. À ce niveau il sait que l’empirisme est faux et que la norme de l’Ecriture est juste. Nous dirigeons notre témoignage apologétique non vers son épistémologie, qu’elle soit empiriste, rationaliste, ou autre, mais vers sa mémoire de la révélation de Dieu et vers l’épistémologie implicite sur laquelle se fonde cette révélation. Pour ce faire, afin de chercher à établir une communication porteuse de sens, non seulement nous pouvons, mais nous devons utiliser des critères chrétiens, plutôt que ceux de l’épistémologie des incroyants. Ainsi, lorsque l’incroyant affirme «je ne peux accepter vos présuppositions », nous répondons : D’accord, alors parlons-en, peut-être les trouverezvous plus acceptables si nous approfondissons la question (comme vous espérez que vos présupposés deviendront plus acceptables pour moi). En attendant, nous allons simplement continuer à utiliser nos présupposés respectifs au sujet de certaines questions que nous n’avons pas encore abordées.

Deuxièmement, notre témoignage à l’incroyant n’est Jamais seul. Si Dieu choisit d’utiliser notre témoignage pour attemdre son but, il ajoute toujours un élément supranaturel à ce témoignage, le Saint-Esprit, qui travaille dans et avec la parole (Rm 15.18-19 ; 1 Co 2, 4-5, ; 2 Co 3.15-18 ; 1 Thess 1.5 [cf. 2. 13] ; 2 Thess 2.13-14). Si pour différentes raisons nous avons des doutes au sujet de notre capacité à communiquer, nous n’avons pas besoin de douter de la capacité du Saint-Esprit. Et si$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('264077f3-d562-5ea1-9027-56d8cb896ae8:2', '264077f3-d562-5ea1-9027-56d8cb896ae8', 2, $bl$Pages 7 à 12$bl$, $bl$notre témoignage est fondamentalement son outil, alors notre stratégie doit être dictée par sa Parole, non par notre soi-disant bon sens.

Troisièmement, il s'agit en fait de ce que nous faisons dans des cas comparables qui ne sont pas normalement considérés comme religieux. Imaginez une personne, appelons-là Oscar, souffrant d’une paranoïa qui l’entraine à vivre dans un monde imaginaire, un monde dans lequel Oscar est persuadé que tout le monde veut le tuer. Disons qu’Oscar présuppose cette horreur, au pomnt que tout ce qui pourrait prouver le contraire est tordu et transformé pour s'adapter à ses conclusions.

Par exemple, chaque bonne action devient la preuve, dans la perspective d'Oscar, d’un complot machiavélique pour l'attraper par surprise et plonger un couteau entre ses côtes. Oscar fait ce que font les incroyants, selon Romains 1.21ss. —il remplace la vérité par le mensonge. Comment pouvons-nous l'aider ? Quelles présuppositions, quels critères, quelles normes devrions-nous employer ? Certainement pas les siennes, elles nous conduiraient à entrer dans le jeu de sa paranoïa. Certainement pas des critères «neutres », 1l n'en existe aucun. Nous devons soit accepter soit rejeter son présupposé.

Il s’agit bien entendu de raisonner selon la vérité telle que nous la percevons, même si elle entre en conflit avec ses présuppositions les plus profondes. Peut-être répondra-t-il : « Attend, il me semble que nous raisonnons sur la base d’hypothèses différentes qui ne mènent à rien ». Mais à d’autres occasions, notre raisonnement [fondé sur la vérité] peut percer ses défenses. Après tout, Oscar est un être humaimn. Nous pouvons penser qu’à un certain niveau de sa conscience, il sait que tout le monde n’est pas là pour le tuer. A un certain niveau, il est capable d’entendre et d’être changé. Après tout, les paranoïaques peuvent parfois retrouver la raison. Nous lui disons la vérité, espérant que cela se produise, sachant que si des paroles doivent aider dans cette situation et lui apporter la guérison, elles dorvent communiquer la vérité, et non rajouter à sa confusion.

Je considère par conséquent qu'une approche « présuppositionnelle » de l'apologétique est légitimée non seulement par les Écritures, mais aussi par le bon sens !

Quatrièmement, l’apologétique chrétienne peut prendre bien des formes. Si un imcroyant objecte à la « circularité » des argumentations apologétiques évidentialistes, le chrétien peut simplement opter pour un autre genre d’argumentation, telle qu’une apologétique « offensive », dirigée contre la propre vision du monde ou épistémologie de l’incroyant. Cette apologétique sera également circulaire, au sens noté plus haut, mais de manière moins évidente. Elle pourrait être présentée à la manière socratique, comme une série de questions : Comment rendez-vous compte de l’universalité des lois de la logiques ? Comment arrivez-Vvous à juger que la vie humaine est digne d'être vécue ?, etc. Ou, peut-être, à la manière du prophète Nathan avec le ro1 David (2 Sam 11 et 12), Nous pouvons éventuellement raconter une parabole, comme celle du riche insensé (Luc 12. 6-21). Ceux qui pensent que le présuppositionalisme élimine la communication entre croyant et incroyant sous-estiment la capacité de Dieu à chercher le cœur de l’incroyant. Ils sous-estiment aussi la diversité et la richesse d’une apologétique biblique, la créativité que Dieu nous a donnée en tant que ses porte-paroles, et les nombreuses formes que peut prendre une apologétique biblique.

En dernier lieu, j’ai distingué, dans mon livre « Doctrine of the Knowledge of God » et ailleurs, entre argumentation circulaire « étroite » et «large ». Un exemple de la première serait, « La Bible est la Parole de Dieu parce qu’elle est la Parole de Dieu ». En soi, ce peut-être une manière de dire « La Bible est la Parole de Dieu parce qu’elle dit qu’elle l’est». Il y a une profonde vérité clairement affirmée dans cette argumentation étroite, à savoir, qu’il n’existe aucune autorité au-dessus de l’Ecriture par laquelle l’Ecriture pourrait être jugée et qu’en dernière analyse, nous devons croire l’Fcriture sur ses propres dires. Toutefois, une telle argumentation comporte des inconvénients évidents. L’incroyant la balayera d’un revers de main, à moins qu’elle ne soit accompagnée d’une longue explication. Dans une certaine mesure nous pouvons surmonter ces difficultés en passant à une argumentation plus large, en disant : « La Bible est la Parole de Dieu à cause de certaines évidences », puis, préciser quelles sont ces évidences. Dans un sens l’argumentation est toujours circulaire, parce que l’apologète choisi, évalue et formule ces évidences sous le contrôle de l’Ecriture. Mais cette argumentation a tendance à plus retenir l’attention de l’incroyant et à être plus persuasive. La « circularité » dans ce sens-là peut être aussi large que l'univers entier ; car tous les faits témoignent de la vérité de Dieu.

La responsabilité de Dieu et la nôtre.

La relation de la souveraineté divine à la responsabilité humaine est l’un des grands mystères de la foi chrétienne. De toute façon il est clair que dans l'Écriture les deux sont réelles et importantes. La théologie calviniste est connue pour sons accent sur la souveraineté divine avec sa conception de Dieu qui « opère en tout selon le conseil de sa volonté » (Ep Mais le calvimisme met au moins autant l’accent sur la responsabilité humaine.

Autant l’accent ? Beaucoup ne seraient pas disposés à dire cela du calvinisme. Mais considérons l’accent calviniste sur l’autorité de la loi de Dieu -une vision plus positive de la loi que dans toute autre tradition théologique évangélique. Pour le calviniste l’être humain a des devoirs devant Dieu. Adam a failli à son devoir et a plongé le genre humain dans le péché et la misère. Mais Jésus a rempli son devoir et apporté un salut éternel à son peuple. Bien que Dieu soit souverain, l’obéissance humaine est de la plus grande importance. Dieu veut remplir et soumettre la terre, mais seulement à travers l’effort de l’homme (Gn 1.28-30). Il veut rassembler dans son église ses élus de toutes les nations, mais seulement à travers la prédication fidèle des hommes (Mt 28.18-20 ; Ac 18; Rm 10.13-15). Le salut n’est accordé aux hommes que par la seule grâce souveraine de Dieu, sans l’effort de l’homme ; nous recevons ce salut par grâce et devons pourtant le « mettre en œuvre avec crainte et tremblement » (Ph 2.12) — non en dépit, mais à cause, du fait que « c’est Dieu qui opère en vous le vouloir et le faire pour son bon plaisir » (Ph 2.13). Nous voyons que, de manière générale, la grâce de Dieu n’exclut pas, mais engage la responsabilité humaine. C’est en effet la souveraineté de Dieu qui donne un fondement à la responsabilité humaine, qui donne leur liberté et leur importance aux choix et aux actions des hommes, qui décrète un rôle important à l'homme au sein du plan de Dieu pour l'histoire.

Il est important, en apologétique, de garder l’équilibre entre la souveraineté divine et l’obéissance des hommes. Nous avons déjà vu que l’apologétique est inopérante en dehors d’un élément supranaturel, à savoir le témoignage du Samnt-Esprit. Dans ce sens, l’apologétique est une œuvre souveramme de Dieu. C’est lui qui persuade l’esprit et le cœur mcroyant. Mais 1l y a aussi place pour l’apologète humain. C’est la même que celle du prédicateur dont 1l est question dans Romains 10.14. En effet, l’apologète est un prédicateur.

Apologétique et prédication ne sont pas deux choses différentes. Les deux cherchent à atteindre les incroyants pour Christ. La prédication est apologétique parce qu’elle vise à persuader. L’apologétique est prédication parce qu’elle présente l’évangile, visant la conversion et la sanctification. Cependant, les deux activités présentent des perspectives ou des accents différents. L’apologétique met l’accent sur la persuasion rationnelle, tandis que la prédication met l’accent sur la recherche d’un changement religieux dans la vie des gens. Mais s1 la persuasion rationnelle est une persuasion du cœur, alors c’est la même chose qu’un changement religieux. Dieu est celui qui persuade et converti, mais il travaille à travers notre témoignage. D'autres termes sont également à peu près synonyme (ou proches dans leurs perspectives): Témoignage, enseignement, évangélisation, argumentation, etc.

Une autre façon de le dire : L’Esprit est celui qui convertit, mais ordinairement 1l travaille avec la parole. La foi causée par l’Esprit est confiance en un message, une promesse de Dieu. De même que la terre a été faite par l’Esprit et la parole (Gn 1.2-3 ; Ps 33.6 [souffle=Esprit], de même Dieu recrée l’être humain pécheur par sa parole et son Esprit (Jn3.3ss), Rm 1.16 ; Je 1.18 ; 1 Pi 1.23). Comme vous l’avons vu, l’œuvre de l’Esprit est nécessaire mais elle travaille en nous illummant et en nous persuadant de croire la parole de Dieu (1 Cor 2.4 ; 1 Th 1.5). Ainsi, comme jJe l’ai déjà indiqué, l’Esprit est nécessaire, mais le prédicateur-apologète aussi est nécessaire. Le travail du prédicateur-apologète consiste à présenter la parole. Et son travail ne consiste pas seulement à lire la parole, mais à la prêcher, c’est-à-dire à l’exposer, à l’appliquer à ses auditeurs, à exposer sa beauté, sa vérité, sa rationalité. Le prédicateur-apologète cherche à combattre la fausse impression de l’incroyant et à lui présenter la parole telle qu’elle est réellement. C’est à ce témoignage que l’Esprit rend aussi témoignage.

Cette discussion suffira pour répondre à ceux qui s’opposent à l’apologétique de peur que ce soit une tentative de «se prendre pour Dieu ». Une telle concurrence entre l’œuvre de Dieu et la nôtre ne s’impose pas, aussi longtemps que nous reconnaissons à la fois la souveraineté ultime de Dieu et de sa volonté d'utiliser des agents humaimns pour accomplir son dessein. L’apologétique bien comprise ne se prend pas pour Dieu ; il s’agit simplement de la mise en pratique de la vocation divine adressée aux humains.

Notre discussion sur la souveraineté divine et la responsabilité humaine peut aussi nous aider à répondre à ceux qui insistent sur le fait que la Bible n’a pas besoin d’être défendue. On cite parfois Charles Spurgeon qui aurait dit: « Défendre la Bible ? ...autant défendre un lion ! ». Certes, 1l est tout-à-fait vrai que l’Ecriture, assistée par l’Esprit, est puissante (Rm 1.16 ; Hé 4.12-13). Et elle se défend en justifiant ce qu’elle dit. Pensez à tous les « donc » dans l’Ecriture, comme en Romains 8.1 et 12.1. L’Ecriture ne dit pas seulement que nous devons croire et faire certaines choses ; elle nous dit de faire cela pour certaines raisons. L’Ecriture se défend elle-même, en montrant sa logique propre. Et naturellement, lorsque nous, prédicateur humain, exposons l’Ecriture, nous devons aussi mettre en évidence sa logique. Ainsi, nous défendons l’Ecriture en utilisant la propre défense de l’Ecriture. En effet, non seulement l’Ecriture se défend elle-même, mais elle attaque le péché et l’incroyance ! Pourtant, chose remarquable, l’Ecriture elle-même nous appelle à prendre sa défense (Phil 1.7, 16, 27 ; 2 Tm 42 ; 1 Pi 3.15). Défendre la Bible revient simplement, au bout du compte, à la présenter telle qu’elle est. Présenter sa vérité, sa beauté et sa bonté, c’est l’appliquer aux auditeurs de notre temps, et, bien-sûr, appliquer sa logique. Lorsque ce message est prêché de sorte que les gens comprennent, la Bible se défend elle-même. Mais la Bible ne peut pas se défendre elle-même contre ceux qui n’ont Jamais entendu son message. La diffusion de ce message est une tâche humaine, la tâche des défenseurs humains. Ecoutons l’apôtre Paul : « prêche la parole, insiste en toute occasion, favorable ou non, convaincs, reprends, exhorte, avec toute patience et en instruisant. » (2 Tm 4.2).

Sdla Scriptura

L’argument qui consiste à dire : «la Bible n’a pas besoin d’être défendue » peut aussi être utilisé un peu différemment : comme une manière d’invoquer le principe protestant de la Scriptura, la suffisance de l’Ecriture. Certains craignent que l’apologétique (qui s’est parfois tristement signalée dans l’histoire pour avoir injecté des notions philosophiques non bibliques dans la théologie chrétienne) cherche peut-être à soumettre l'Écriture au jugement de quelque chose au-delà de l'Écriture. C’est, bien sûr, un grand danger pour l’apologétique «traditionnelle », et cela peut arriver involontairement même à un apologète qui se voudrait « présuppositionnel ». Mais lorsque l’apologétique est présuppositionnelle de manière conséquente —.-à-d. lorsqu’elle reconnait franchement que ses propres méthodes sont soumises aux normes bibliques- elle évitera à ce danger.

La sola Criptura, après tout, ne nécessite pas d’exclure les données extrabibliques, même de la théologie. Elle exige simplement que dans la théologie et dans toutes les autres disciplines, la plus haute autorité, le standard suprême soit l’Ecriture et l’Ecriture seule. Comme le dit la Confession de foi de Westminster (1.6) c’est en tant que « tout le Conseil de Dieu » que rien ne peut être ajouté à l’Ecriture. On ne peut pas s’opposer à la mention de données extrabibliques en apologétique, aussi longtemps que ces données ne sont pas présentées comme « Conseil de Dieu », et élevées au même niveau que l’Fcriture. La pensée humaine, même en théologie, exige l’usage de données extra bibliques car nous avons toujours affaire avec le monde contemporain dans lequel Dieu nous a placés. Visiblement, la physique, la sociologie, la géologie, la psychologie, la médecine, etc, doivent répondre à des données qui sont en dehors des Écritures. La théologie doit faire la même chose, parce qu’elle n'est pas une simple /ecture de l'Écriture, mais une application de l'Écriture aux besoins humains. La théologie, par conséquent, est toujours en danger d'élever la conception personnelle que se fait le théologien des besoins hurains à une position d'autorité égale, voir plus élevée que les Ecritures. Mais à travers la prière et la méditation de la Parole de Dieu, ce danger peut être évité.

Par conséquent, défendre la Bible selon ses propres normes, même lorsque nous utilisons des données extrabibliques dans la méthode de défense, n’est pas ajouter quelque chose à l’Ecriture en tant que notre norme suprême. C’est simplement exposer, comme nous l’avons vu précédemment, la rationalité de l’Ecriture.

Il est parfois difficile de nous débarrasser de l'idée que nous affirmons la vérité de l'Écriture sur la base de faits extérieurs à l'Écriture. Nous élevons ces faits (en fin de compte notre propre collecte de faits) à une position d’autorité supérieure à celle de l'Écriture. Il semble que nous mesurons l’Ecriture à l’aune de ces faits, que nous jugeons l’Ecriture en fonction de leur autorité (jugée plus élevée). Van Til lui-même semblait cramdre cela, mais pas toujours. Mais ce n’est pas nécessairement le cas. Quand je dis, «il y a un dessein dans le monde ; par conséquent, Dieu existe », je pourrai en réalité tirer la prémisse de l'Écriture elle-même! (Il est certain que l’Ecriture enseigne qu’il y a un dessemn dans le monde !). En m’adressant au non croyant, Je peux m’adresser à la connaissance qu’il a reçu, selon Romains 1.18ss., de par la création. En effet, quand je dis cela, je peux très bien exprimer la certitude de mon cœur que ce dessein est inintelligible en dehors du Dieu biblique, et donc que la simple existence d’un dessein suppose sa réalité. Ce n’est pas que mon concept de dessein est quelque chose par lequel je juge la Bible ; Mais plutôt, la Bible me dit que ce doit être vrai s1 le dessein existe.

Pourquoi ne pas utiliser les données extrabibliques historiques ou scientifiques pour confirmer l'enseignement biblique? Certamns diront que faire cela implique que nous faisons plus confiance en ces données qu’en la Bible, que nous les considérons comme plus crédible. Et encore une fois, ma réponse est négative. J'ai beaucoup plus confiance dans la vérité de l'histoire biblique que j'en ai, par exemple, dans la fiabilité de l’historien Flavius Josèphe. Mais 1l lui arrive de confirmer les déclarations bibliques, et Je pense qu'il est parfaitement légitime de le mentionner dans les discussions apologétiques. La question n'est pas que Josèphe ait plus d'autorité que, par exemple, Luc. C'est plutôt que même le non chrétien Josèphe reconnaît dans certains pomts les faits bibliques que les Ecritures rapportent. Et les sceptiques modernes, souvent plus disposés à croire même les momns fiables des historiens non chrétiens de préférence à la Parole de Dieu, doivent prendre note que même les historiens non chrétiens des premiers siècles étaient, comme on pouvait s’y attendre, en accord avec la vérité de l'Ecriture.

De nouveau, ce genre d’argument n’ajoute rien à l’Ecriture dans le sens qu’il compromettrait le principe de la Sriptura. Tl n’ajoute rien à notre répertoire de vérité faisant souverainement autorité qui se trouve dans la Bible et nulle part ailleurs. En outre, dans un sens, des arguments comme l'argument causal ou l'argument de Josèphe, même s'ils portent sur des données extrabibliques, visent simplement à communiquer l'Écriture «telle qu'elle est réellement ». Après tout, pour bien voir l’Écriture, il est utile de la voir dans ses différents contextes le contexte de sa culture contemporaine (avec des auteurs comme Josèphe), le contexte de l'univers dans sa globalité (y compris sa cause et son but). Bien voir l’Écriture c’est voir comment elle s'intègre dans ces contextes et comment elle les éclaire. En ce sens, un argument de causalité ou un argument historique approprié ne va pas au-delà de l'Écriture. Tl montre simplement l'applicabilité de la vérité scripturaire dans une certaine région du monde, et par conséquent présente la Bible dans toute sa signification.

Je conclus que nous pouvons utiliser les données extrabibliques en apologétique, mais non en tant que critères indépendants auxquels l’Ecriture devrait se mesurer. Il serait ridicule d'imaginer que la Parole de Dieu devrait être considérée comme fausse si elle n’arrivait pas à se mettre d'accord avec Josèphe, Eusèbe ou Papias —ou avec une théorie anthropologiste quelconque au sujet du «premier homme » ! C’est précisément le contraire qui est vrai. Nous devons simplement présenter l’Ecriture telle qu’elle est, c’est-à-dire, comme étant parfois d’accord avec d’autres écrits en parfois non. Nous devons nous attendre à cela, si la Parole de Dieu veut s’introduire dans un monde de finitude et de péché. Et ce fait même, peut, par la grâce de Dieu, être convaincant. Notre mission est de présenter la Bible telle qu'elle est, et pour ce faire nous devons fréquemment nous y référer dans des contextes différents.

Sdla Scriptura et révélation naturelle

Relier l’Ecriture à son contexte c’est la relier à la révélation naturelle. La révélation naturelle est la révélation de Dieu dans tout ce qu’il a fait (Psaumes 19.1ss ; 104.1ss ; Rm 1.18ss), y compris les êtres humains, créés à son image Gn 1.27 ; 9.6 ; Jc 3.9). Tout être humain est environné par la révélation de Dieu, même à l’intérieur de lui-même. Ceci inclus, bien sûr, l’incroyant. Comme je l’ai déjà dit, l’incroyant connait Dieu clairement (Rm 1.21) mais il cherche à repousser cette connaissance de multiples façons.

La révélation naturelle révèle la puissance et la nature éternelle de Dieu (Rm 1.20). Elle révèle aussi ses normes morales (Rm 1.32) et sa colère contre le péché (même verset ; cf v.18) Pourtant, elle ne révèle pas le plan de Dieu pour le salut, qui apparaît spécifiquement à travers la prédication de Christ (Rm 10.17 ; cf. v 13-15). Nous ne connaissons la prédication de Christ dans sa forme définitive que par les Ecritures, et sur l’autorité de l’Ecriture nous continuons de prêcher l’évangile au monde.

Pourquoi avons-nous besoin de deux formes de révélations ? D'une part, la parole divine directe réduit la « phase d'apprentissage ». Même avant la chute Adam avait besoin d’entendre la parole directe de Dieu pour compléter et interpréter la révélation de Dieu dans la nature. Il n'avait pas besomn de tout comprendre par lui-même ; dans bien des cas cela aurait pu prendre beaucoup de temps, et dans certains cas cela aurait été impossible pour un esprit fini. Ainsi, en tant que serviteur attentif de l’alliance, Adam acceptait cette aide avec reconnaissance. Il acceptait l’interprétation du monde que Dieu lui fournissait, jusqu’à ce qu’il prenne la tragique décision d’accepter l’interprétation que lui proposait Satan.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('264077f3-d562-5ea1-9027-56d8cb896ae8:3', '264077f3-d562-5ea1-9027-56d8cb896ae8', 3, $bl$Pages 13 à 17$bl$, $bl$Mais après la chute, au moins deux raisons pour lesquelles la parole divine spéciale a été rendue nécessaire se sont ajoutées. L’une était que l'homme a besomn d'une promesse de salut, une promesse qu’il n’est pas possible de déduire de la seule révélation naturelle. L’autre était de remédier à notre interprétation pervertie de la révélation naturelle. Romams 1.21-32 met clairement en évidence ce que font les gens avec la révélation naturelle lorsqu'ils sont laissés sans une autre parole de Dieu: Ils la répriment, lui désobéissent, la changent contre le mensonge, la dévaluent, et honorent ceux qui se rebellent contre elle.

Ainsi, Dieu nous a donné l’Ecriture, ou «révélation spéciale », à la fois comme complément de la révélation naturelle (en y ajoutant le message du salut) et comme correctif de notre utilisation pervertie de la révélation naturelle. Comme l’a dit Calvin, le chrétien devrait regarder la nature avec les « lunettes de l’Ecriture ». Si même avant la chute Adam avait besoin d’interpréter le monde conformément à l’énoncé verbal de Dieu, combien plus en avons-nous besoin maintenant !

L’idée n’est pas que l’Ecriture soit plus divine ou ai plus d’autorité que la révélation naturelle. La révélation naturelle est jusqu'au moindre détail la parole de Dieu et possède une autorité absolue. La différence consiste en ce que l’Ecriture est un énoncé verbal divin que Dieu nous accorde pour compléter et corriger notre représentation de son monde. Nous devons humblement accepter son assistance. En faisant cela, nous ne donnons pas à l’Ecriture plus d’autorité que n’en aurait la révélation naturelle ; nous laissons plutôt la Parole (avec son Esprit omniprésent) corriger notre interprétation de la révélation naturelle.

Pour permettre à l'Écriture de faire ce travail de correction, nous devons accepter le principe que notre croyance, réglée par l'enseignement de l'Écriture, doit primer sur ce que l’on pourrait croire de la seule révélation naturelle. Dieu a donné l’Ecriture comme la « Constitution » de l’alliance avec son peuple, et si tel est le cas, elle doit l'emporter sur toutes les autres sources de connaissance. Il est faux, par exemple, de suggérer (comme beaucoup le font) que « les deux livres de la nature et de l'Ecriture » doivent être lus côte-à-côte, comme étant d’importance égale en tous pomnts. Ce genre d'argument a été employé pour justifier une acceptation relativement peu critique de l’évolution, de la psychologie séculière, etc. L’Écriture est alors empêchée de faire son œuvre corrective, de protéger le peuple de Dieu de la sagesse du monde (cf. 1 Co 2,6 à 16). D’où, sola Lriptura.

Toutefois, la révélation naturelle, droitement comprise à travers « les lunettes de l’Fcriture », est d’une immense valeur pour le chrétien et, spécialement pour l’apologète. Quand nous regardons la nature avec l’aide de Dieu, nous voyons que les cieux proclament réellement la gloire de Dieu (Ps 19.1), Nous voyons quelques-unes des façons très intéressantes dans lesquelles les êtres humains reflètent l’image de Dieu. Nous voyons que Dieu est celui qui fournit la structure rationnelle du monde et de l'esprit humain, de sorte que les deux structures sont adaptées l’une à l’autre. Nous voyons à travers la science l’étonnante sagesse du plan de Dieu (Ps 104). Nous voyons à travers l’histoire et les arts quels maux arrivent quand les gens abandonnent Dieu et quelles bénédictions (..et quelles persécutions ! Marc 10.30) accompagnent ceux qui lui sont fidèles.

Les apologètes traditionnels n’ont pas toujours compris la nature de la révélation de Dieu. Thomas d’Aquin n’a pas distingué entre révélation naturelle et révélation spéciale, mais entre raisonnement avec et raisonnement sans l’assistance de la révélation. Il est facile de comprendre comment de telles conceptions peuvent être caractérisées comme « autonomes » ou « neutres ». D’autres apologètes traditionnels, cependant, ont fait grand cas du concept de révélation naturelle, décrivant même leur méthode comme celle qui présente la révélation naturelle (d’une certaine manière en dehors de la révélation spéciale) au non croyant.

Il n’y a certainement aucune objection à présenter la révélation naturelle aux non croyants. Nous devons cependant veiller à ce que nos déclarations au sujet de la révélation naturelle soient en accord avec l’enseignement scripturaire —que nous regardions la nature à travers «les lunettes de l’Ecriture ». Présenter la révélation naturelle au non croyant n’est pas une invitation à raisonner d’une manière neutre ou autonome ou à ignorer les Ecritures. Par conséquent, dans un sens, révélation naturelle et spéciale ne doivent jamais être séparées dans la discussion apologétique.

L’usage d’évidences extrabibliques peut, par conséquent, être considéré comme faisant partie d'un usage fidèle de l’Ecriture elle-même. C’est une réponse obéissante à la vision du monde propre à l’Ecriture. Dans l’enseignement de l’Ecriture, la nature pointe vers Dieu ; ainsi, l’apologète chrétien obéissant peut montrer au non croyant les nombreuses façons dont la nature révèle Dieu, sans revendiquer la neutralité et sans approuver le critère non chrétien de vérité. Ainsi, alors que nous faisons appel à la révélation naturelle, nous faisons inévitablement appel à l’Ecriture en même temps. En effet, l’objectif même de l’Ecriture (comme je l’ai souligné dans mon Doctrine of the Knowledge of God) consiste à appliquer, à utiliser l’Ecriture pour éclairer des situations et des personnes en dehors d’elle. « L’observation de la création à la lumière de l’Ecriture » et « l’application de l'Écriture à la création » sont une seule et même activité, vue sous des perspectives différentes.

Admettre cette approche n’oblige pas à mettre en concurrence présupposés et évidences. Notre présupposé scripturaire permet l’utilisation des évidences, et l’évidence n’est rien de plus que l’application de l’Ecriture à notre situation. L’utilisation des évidences n’est pas contraire au Scriptura, mais un accomplissement de ce principe.

Valeur

Quelle est l’utilité, le but, la valeur de l’apologétique ? Puisque l’apologétique et la prédication sont liées par une même perspective, le bénéfice des deux est le même. De même que prêcher amène à la conversion du perdu et à l’édification des saints, 1l en est de même pour l’apologétique.

Le travail spécifique de donner une justification intellectuelle a son utilité dans ces contextes plus larges. Pour le croyant, l’apologétique donne l’assurance dans la foi car elle expose la rationalité de l’Ecriture elle-même. Cette rationalité donne également au croyant un fondement intellectuel, une base pour la foi une base pour prendre les bonnes décisions dans la vie. L’apologétique n’est pas en elle-même la fondation, mais elle expose et décrit la fondation présentée dans l’Ecriture, ainsi que la manière dont nous devrions, selon l’Ecriture, nous appuyer sur cette fondation.

Pour toucher l’incroyant, Dieu peut utiliser le raisonnement apologétique pour écarter les arguments par lesquels le sujet résiste à la conversion. L’apologétique peut aussi fournir des preuves qui permettent d’induire un changement de conviction. Nous ne voulons pas dire que l’incroyant manque d’évidence, 1l est entouré d’évidences, tant dans la création (Ps 19.1 ss.; Rm 1.18 ss.), qu’en lui-même (Rm 1.26 ss.) qui plaident en faveur de l’existence de Dieu, et il y a de nombreuses évidences dans les Écritures de la vérité des autres doctrines chrétiennes. Mais un apologète peut formuler cette évidence de manière à attirer l'attention de l’incroyant, 1l peut l’appliquer aux objections particulières du non croyant.

Pour ceux qui ne viennent jJamais à la foi, l’apologétique peut encore faire l’œuvre de Dieu. Là encore, comme pour la prédication, elle ajoute à leur condamnation. Le refus de se repentir et de croire, en dépit d’une présentation fidèle de la vérité, conduit l’incroyant à une condamnation plus sévère (Luc 12.47 ss.).

Dangers

Jacques nous met en garde « Ne soyez pas nombreux à vouloir être docteurs, mes frères, car vous savez que nous subirons un jugement plus sévère » (Je 3.1). Si nous n’enseignons pas, nos erreurs n’affectent que nous-mêmes ; mais si nous le faisons, nos erreurs affectent aussi les autres. C’est pourquoi les erreurs de ceux qui enseignent sont plus graves et doivent être jugées plus sévèrement. L’apologète est, comme nous l’avons dit, un enseignant ; par conséquent, l’avertissement des Ecritures au sujet des enseignants s’applique aussi aux apologètes.

Peut-on être plus précis ? Dans notre verset-thème, 1 Pierre 3.15-16, Pierre exhorte les apologètes à avoir une conscience pure afin que ceux qui médisent de votre bonne conduite de chrétiens aient à rougir de leurs calomnies. T1 est intéressant que Pierre n’exhorte pas les apologètes à être intelligents et compétents (même si ces qualités sont certamement utiles) mais à mener une vie cohérente avec leur foi. Il nous indique un critère pratique pour une disciplime que nous avons tendance à considérer comme théorique.

Le fait est que toute présentation apologétique comporte une dimension pratique importante. Notre communication avec les incroyants ne se limite pas seulement à ce que nous disons, mais aussi à la façon dont nous vivons devant eux. S1 notre vie contredit notre doctrine, alors notre apologétique est hypocrite et perd toute crédibilité. Mais si notre vie est cohérente avec notre doctrine, ceux qui veulent donner de nous une mauvaise image perdront leur crédibilité. Ils auront, en fin de compte du moins, à rougir.

Pour être encore plus précis : les apologètes sont sujets aux mêmes péchés que tous les autres, mais avec le temps on constate qu’ils l’ont particulièrement étés dans deux domaines. Pour reprendre les termes d’Ephésiens 4.15 qui nous exhorte à dire la vérité avec amour, nous pouvons dire que les apologètes ont parfois été coupables de parler faussement et parfois de parler sans amour. Le premier domaine est souvent condamné dans la polémique du Nouveau Testament contre les faux docteurs (2 Tm 3; 2 P1 2; etc.). Il est à remarquer que de nombreuses hérésies soient à des motivations apologétiques. Quelqu’un pensera «si je veux présenter le christianisme plus efficacement, Je me dois de montrer qu’il est compatible avec les mouvements intellectuels de mon époque, je dois présenter un christianisme “intellectuellement respectable’». C’est ainsi que certaines doctrines chrétiennes sont menacées, remplacées par des doctrimes philosophiques plus populaires. Les Apologètes du deuxième siècle (Justin, Aristide, Athénagoras) étaient pour la plupart des chrétiens très engagés, mais 1ls ont compromis la doctrine de la création en l’accommodant à la notion philosophique gnostique d’un continuum de l’être entre Dieu et le monde. Ce qui a conduit à un concept de Dieu quasi impersonnel (l’être inconnaissable au sommet de l’échelle) et à une conception subordinationiste de la Trinité (Le Fils et l’Esprit subordonnés à Dieu le Père, afin qu'ils puissent interagir avec le monde, ce que le Père ne pouvait faire). Des motivations similaires sont évidentes chez Clément d’Alexandrie et Origène, chez Thomas d’Aquin, et plus près de nous, chez Schleirmacher dans ses Discours aux personnes cultivées d'entre ses et chez les nombreux théologiens modernes, de Bultmann à Tillich et à Pannenberg qui veulent montrer à «l’homme moderne » la pertinence intellectuelle du christianisme. Très souvent la motivation apologétique a conduit à des compromis doctrinaux. Cela ne signifie pas que la motivation apologétique soit fausse ; comme nous l’avons vu, la motivation en soi est scripturaire. Mais les exemples historiques et les avertissements explicites de l’Ecriture nous conduisent à être très prudents. Aussi ne soyez pas apologète à moins que votre loyauté première ne soit réservée à Dieu —t non à la respectabilité intellectuelle, ni à la vérité dans l’abstrait, ni à l’incroyant en tant que tel, ni à une quelconque tradition philosophique.

D'autres péchés contribuent à ces échecs, par exemple, un amour « mal orienté », le fait de sous-estimer le péché de l'homme (comme si le non croyant avait juste besoin d’un meilleur argument), l'ignorance de la révélation de Dieu (spécialement du présuppositionalisme biblique), et l’orgueil intellectuel.

Le travers opposé dénoncé dans Ephésiens 4.15 consiste à parler sans amour. Malheureusement bien des personnes ergoteuses ou querelleuses sont attirées par la discipline apologétique. Elles ne sont satisfaites que si elles sont au milieu d'une controverse ; et s’il n’y en a aucune à l’horizon, elles en créent une, discutaillant sur des questions sans importance ou qui pourraient être résolues paisiblement. L’Ecriture parle

* (1799. trad. nouvelle en français par Bernard Reymond. Paris, Van Dieren Éditeur, 2004) souvent de cet esprit, et toujours négativement. Proverbes 13.10 ; 18.6 ; 19.13 ; 26.21 ; Habacuk 1.3 ; Romains 2.8 ; 1 Corinthiens 1.11 ; 11.16 ; Philippiens 1.16 ; Tite 3.9. Nous ferions bien de méditer ces passages avant de commencer une carrière en apologétique!

Selon Proverbes 13.1 ce genre de dispute provient de l'orgueil. Lorsque quelqu’un est trop arrogant pour demander l’avis des autres, il aura tendance à s’entêter jusqu'à ce qu'il réalise qu’il s’est mis dans une impasse. Loin d’être sages, ces gens sont stupides (Pr 18.6) et d’inspiration charnelle et démoniaque, (Jacques 3.13-16). Jacques continue en disant, «La sagesse d’en-haut est d'abord pure, ensuite pacifique, modérée, conciliante, pleine de miséricorde et de bons fruits, sans partialité sans hypocrisie. Le fruit de la justice est seré dans la paix par les artisans de paix » (17-18). Paul, de même, nous dit que la « connaissance » sans amour n’est pas la véritable connaissance : « ….NOUuS Savons que fous, nous avons de connaissance. La connaissance mais l'amour édifie S quelqu'un pense connaître quelque chose il n'a pas encore connu comme il faut connaître. Mais s& quelqu'un aime Dieu, celui-là est connu de lui ». (1 Co 8.1-3).

Défendre la foi chrétienne avec un esprit agressif c’est défendre un christianisme agressif — un hybride autodestructeur. Le vrai christianisme, le christianisme que nous sommes appelés à défendre par la parole et la vie, affirme : « Heureux ceux qui procurent la paix, car ils seront appelés fils de Dieu ! » (Mt 5.9), et, « s'il est possible, autant que cela dépend de vous, Soyez en paix avec tous les » Rm (12.18).

Ecoutons Pierre, dans notre texte de base, exhorter à la douceur et au respect (1P 3.16). La « douceur » est le chemin de l’amour et de la paix, un trait diamétralement opposé à celui de l’agressivité. Dans les milieux comme le mien qui insistent (à juste titre, à mon de vue) sur une orthodoxie militante, la douceur est peut-être la plus négligée des vertus bibliques, est-il possible d'être militant et doux en même temps? Bien sûr. Le Seigneur Jésus lui-même et ses apôtres nous en montrent la voie.

« Respect » (NBS, TOB, Semeur, etc.) traduit le grec phobos Certaines versions traduisent plus littéralement par « crainte » (Darby, Colombe), elles ont peut-être l'intention de le comprendre avec le sens de « révérence » (comme pour la cramte de Dieu), ou peut-être veulent-elles faire allusion au danger spirituel lié à la situation, (dans le sens de « soyez sur vos gardes »). « Respect » signifie traiter l’incroyant pour que ce qu'il est : une personne créée en image de Dieu. Ce qui implique de ne pas le dénigrer mais de l’écouter, de ne pas le rabaisser mais de prendre au sérieux ses questions et ses idées. Toutes ses manières de traduire et de comprendre sont possibles et s’accordent avec d'autres enseignements scripturaires. L’essentiel est que nous devons relier la discussion à Dieu et à ses intentions, plutôt que de permettre à nos sentiments personnels de nous dicter la manière dont nous devons approcher notre interlocuteur incroyant.$bl$);

insert into public.manual_books (id, title, author, category, description, published, sort) values ('4afcbc38-3d84-5693-a830-cfc051f6fad6', $bl$La théorie des figures dans l’exégèse biblique ancienne$bl$, $bl$Louis Panier (CADIR-Lyon)$bl$, 'course', null, true, 1290)
  on conflict (id) do update set title = excluded.title, author = excluded.author, category = excluded.category, description = excluded.description, published = excluded.published, sort = excluded.sort;
delete from public.manual_chapters where book_id = '4afcbc38-3d84-5693-a830-cfc051f6fad6';
insert into public.manual_chapters (id, book_id, number, title, content) values ('4afcbc38-3d84-5693-a830-cfc051f6fad6:1', '4afcbc38-3d84-5693-a830-cfc051f6fad6', 1, $bl$Présentation$bl$, $bl$LA THÉORIE DES FIGURES DANS L'EXÉGÈSE BIBLIQUE ANCIENNE

FIGURES EN DEVENIR

Louis PANIER (CADIR-Lyon) présente ici en quoi et comment la théorie sémiotique des figures rejoint la lecture biblique pratiquée par les Pères de l'Eglise et comment elle peut éclairer celle-ci. La Bible en effet oblige à se poser des questions d'interprétation qu'une autre littérature ne fait pas toujours aussi nettement apparaître. La clôture du corpus biblique et son articulation en deux Testaments instaurent une position de lecture de l'Ancien telle que ce Premier Testament se trouve constitué comme parcours de figures à lire et à interpréter. L'intimation à une pareille lecture procède d'un événement : le Christ, qui pourtant n'est pas le signifié des figures de l'Ancien mais ne peut être dit lui-même que par les figures, celles-ci advenant dès lors qu'au long d'un parcours elles sont reprises identiques et différentes. Tout ceci engage une méthodologie de la lecture et une théorie des figures que L. Panier élabore en relisant des oeuvres d'Origène et d'Augustin. Cet article, qui fit l'objet d'une intervention au Colloque "Linguistique et Sémiotique III" tenu à Limoges les 2-3-4 décembre 1993, a été déjà publié dans : Jacques Fontanille (dir.), Devenir, Pulim, Limoges, 1995, p. l47-157.

Les textes du corpus biblique sur lesquels travaille l'équipe du CADIR nous ont sensibilisés à la dimension discursive des textes et au statut proprement discursif des grandeurs figuratives. Il y a en effet dans le corpus biblique, dans sa variété, dans sa clôture et dans sa structure, de quoi susciter une théorie du figuratif susceptible d'intéresser toute entreprise de sémiotique littéraire.

L'élaboration d'une théorie du figuratif est d'ailleurs l'une des caractéristiques des plus andennes exégèses bibliques dans le christianisme (il suffit de citer ici Origène, Augustin ou Grégoire). Les recherches sémiotiques du CADIR nous ont donné l'occasion de côtoyer ces auteurs et... de faire d'heureuses rencontres. Sans doute la préoccupation sémiotique qui est la nôtre nous rend-elle particulièrement aptes à entendre dans l'exégèse antique - souvent classée parmi les objets de musée et dépréciée pour cause d'allégorisme impénitent - des questions et des suggestions qui croisent nos hypothèses et peuvent les enrichir. C'est en particulier le cas pour la théorie du figuratif. Il s'agira dans les pages qui suivent çle présenter succinctement quelques axes majeurs de cette théorie de la figure biblique, telle au moins qu'un sémioticien peut l'aborder, et de rappeler quelques textes de la littérature patristique.

Le titre de cette communication associe la figure et le devenir, non pas parce que le devenir se trouverait, comme thème, diversement figurativisé dans les textes, mais parce que, dans le corpus biblique, il n 'y a de figure qu'en devenir, et cela sous deux aspects fondamentaux :

1) La figure est prise dans le devenir de ses reprises et déformations, dans un parcours intratextuel qui joint de multiples lieux du corpus. C'est d'ailleurs ce dynamisme interprétatif qui définit le statut de la figure : la figure n'est telle ici qu'en raison de sa reprise ailleurs.

2) La figure est prise dans le devenir qui conduit à ce que les auteurs anciens (et le Nouveau Testament lui-même) appellent "l'accomplissement de la figure" : terme du parcours des figures, clôture ou pli dans le corpus, acte où le discours trouve réellement son ancrage et la plénitude qui l'excède, cet accomplissement s'applique à l'avènement historique du Christ, à sa naissance, à sa mort et à sa résurrection, bref, à ce qu'il est convenu d'appeler, en théologie chrétienne, l'incarnation du Verbe.

Mon propos n'est pas d'exposer la théologie chrétienne traditionnelle, mais de noter les questions et propositions sémiotiques sous-jacentes à ce discours théologique. Il ne faut pas oublier d'ailleurs que les premiers traités de sémiotique de notre ère ont été élaborés par ces auteurs anciens : théorie du texte et de la figure chez Origène (dans le traité Des Principes, vers l'an 200), théorie des signes (plus connue) chez Augustin (dans le De Doctrina Christina vers l'an 400). Il n'est pas question d'exposer ici dans leur détail ces théories - sans doute déjà connues - mais de voir comment elles répondent à la particularité discursive du texte biblique, et au devenir discursif qui s'y déroule; et comment elles nouent autour d'une conception de ['énonciation ce que la sémiotique la plus récente articule entre le langage et la perception, comme l'a souligné l'article précédent de François Martin.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('4afcbc38-3d84-5693-a830-cfc051f6fad6:2', '4afcbc38-3d84-5693-a830-cfc051f6fad6', 2, $bl$1. LES APORIES SÉMIOTIQUES DU CORPUS BIBLIQUE : NÉCESSITÉ DE LA FIGURE$bl$, $bl$Le corpus biblique, dans la tradition chrétienne, comporte deux ensembles, Ancien Testament et Nouveau Testament (c'est-à-dire la version grecque dite des Septante, les livres bibliques récents en grec et les écrits chrétiens du 1er siècle). On peut certes considérer - comme on le fait d'ordinaire - ces deux Testaments comme deux parties complémentaires d'un ensemble, la seconde n'étant qu'une "suite" ou un "ajout" chronologiquement daté par rapport au premier1. Les choses sont plus complexes. Les lecteurs des premiers siècles sont pris entre deux principes de lecture difficiles à harmoniser.

## 1.1. Unité du corpus

Dans la diversité des livres qui le composent (diversité d'époques, de genres, et même de langues), la Bible est une dans sa globalité. Sa diversité doit être référée d'une part à l'unicité d'une instance d'énonciation : l'auteur de l'Ecriture, dit-on alors, c'est Dieu, ou l'Esprit Saint; et d'autre part à la polarité d'une unique référence : toute l'Ecriture parle du Christ, il est le "trésor caché dans les Ecritures"2. Cette unité n'est pas celle d'un sens fixé, d'un message à jamais répétable comme thème ou comme doctrine, elle est intimation à lire et à parcourir le texte en toutè son étendue, et dans le foisonnement de ses réseaux figuratifs, selon une ligne directrice, une orientation énonciative (la "règle de la foi" dit-on alors) qui empêche la dispersion dans la dissémination du sens. L'un et le multiple s'accordent grâce à la clôture du corpus qui définit et délimite le champ de la signifiance, et grâce à l'orientation énonciative qui en dynamise le parcours.

L'étendue délimitée du corpus autorise (et exige) la signifiance intertextuelle des grandeurs figuratives, et le traitement, par la lecture, des reprises et répétitions. Tel est le premier axe selon lequel les figures sont mises en devenir.

## 1.2. Structures et tensions des grandeurs figuratives

La seconde règle de constitution du corpus biblique touche à sa structure et en particulier à l'articulation des deux Testaments. Le Nouveau Testament n'est pas, je l'ai dit plus haut, la suite chronologique du premier, ni un complément abolissant la pertinence du précédent. L'écriture du Nouveau Testament présuppose une position de lecture de l'Ancien Testament, c'est-à-dire une instance d'énonciation, telle que l'Ancien Testament dans son ensemble se trouve instauré véritablement comme texte et comme réseau ou parcours de figures à lire. Une phrase souvent répétée après Augustin énonce cette règle : "Novum Testamentum in Vetere latet ; Vetus Testamentum in Novo patet"3. (Le Nouveau Testament est latent dans l'Ancien ; l'Ancien Testament est patent - manifeste - dans le Nouveau). Il y a dans l'Ancien et dans le Nouveau Testament la nécessaire articulation de deux plans, celui de l'immanence et celui de la manifestation. La structure du corpus biblique est donc traitée comme structure sémiotique. Elle engage chez les premiers commentateurs tout à la fois une méthodologie de la lecture et une réflexion théorique sur les figures, deux points que je vais développer maintenant.

## Notes

Voir Jean Calloud, "le texte à lire", in CADIR, Le Temps de la lecture. Exégèse biblique et sémiotique. Mélanges offerts à Voir Irénée de Lyon, Adversus Haereses, 4, 26, 1. Voir Jean Calloud, art. cit., pp. 40-41. Sur cette formule, on pourra lire Henri de Lubac, L'Ecriture dans la tradition, Paris, Aubier, 1966, pp. 108-109. Cette expression se retrouve d'ailleurs dans la Constitution Dei Verbum du Concile Vatican Il (IV,
16) : "Deus ... ira sapienter deposuit, ut Novum in Vetere lateret et in Novo vetus patet", qui renvoie à Augustin, Quaestiones in Heptateuchum, 2, 73 P.L., 34, 623.$bl$);
insert into public.manual_chapters (id, book_id, number, title, content) values ('4afcbc38-3d84-5693-a830-cfc051f6fad6:3', '4afcbc38-3d84-5693-a830-cfc051f6fad6', 3, $bl$2. LE DOUBLE DEVENIR DES FIGURES$bl$, $bl$## 2. 1. Une méthodologie de la lecture

La structure globale du corpus biblique engage (et justifie) une lecture figurative des textes, une lecture selon la règle des figures. Si l'Ancien Testament est constitué comme texte à partir du Nouveau Testament, les Ecritures sont le "trésor" des figures dont on devra suivre les parcours et les reprises au sein même de l'Ancien Testament (reprises de l'Exode, de la Création, de la Loi ...)4 et dont on trouvera les correspondances, les harmoniques, dans les écrits du Nouveau Testament. On peut citer les parallèles entre l'arbre du jardin d'Eden et la Croix, entre les puits creusés par Isaac et les apôtres du Christ... On connaît les richesses des commentaires patristiques et les surprises étonnantes que réserve et annonce la rencontre (et parfois le choc) des figures. Le travail de la lecture opère entre les figures, dans la vibration ou l'oscillation du sens manifestée par les reprises et les transformations figuratives. La figure n'est donc pas l'illustration (ou la concrétisation) d'un thème que le commentateur décoderait au nom d'une conceptualisation préalable. Elle est un point d'application pour le travail de la lecture (Origène parle de la lecture comme d'un "exercice de la foi" au sens gymnastique du terme) et pour le désir du lecteur; elle est dans sa reprisemême ce point saillant du texte à partir duquel peut émerger un sujet, saisi par la surprise ou par le plaisir et le charme5).

## 2.2. Une réflexion théorique

La conception du corpus biblique que je viens de rappeler brièvement entraîne l'élaboration d'une théorie particulière de la figure, théorie qui a accompagné la lecture biblique et la théologie, au moins pendant quinze siècles, jusqu'au temps de la Renaissance (et peut-être encore chez Pascal dont on connaît les réflexions sur les figures), théorie susceptible d'intéresser encore les sémioticiens du xxe siècle.

Les figures bibliques ne se confondent pas avec le caractère figuratif du discours biblique (on parle de villes, de guerres, de la mer ...). La figure comme telle est un effet de la clôture et de la structuration du corpus. Ces deux dispositifs textuels posent un terme au devenir interne du discours biblique (et installent les figures dans ce devenir) ; ils articulent dans une structure sémiotique (immanence/manifestation) les deux composantes du corpus, l'Ecriture vétérotestamentaire et les écrits du Nouveau Testament et ils adossent l'ensemble du texte à un événement énonciatif 6 qui met un terme (achèvement, accomplissement et plénitude) au jeu des figures, et qui met en cause un corps humain mortel. Cet acte énonciatif "donne corps" aux figures, et dans la théologie ancienne un rapport intime est toujours reconnu entre l'accomplissement des Ecritures7 et l'incarnation de la Parole (on peut dire aussi bien : "le Verbe s'est fait chair" que "Les Ecritures sont accomplies"). Cet événement (événement du Christ mais aussi lecture) pose une instance réelle corrélative du discours des figures, qui n'est pas le signifié ultime des figures, mais qui ne peut être dite que par figures. Mais revenons au devenir discursif des figures dans le texte biblique. Tout élément figuratif (correspondant à une grandeur du monde naturel) n'est pas de soi figure, il ne l'est que par l'accident d'une reprise qui est tout à la fois répétition et déformation. Par là s'indique au lecteur une tension, constitutive de la figure : celle-ci est interprétable8, et à interpréter dans le champ discursif ouvert par le texte, du fait du "défaut de sens" qui l'affecte. S'il y a reprise, en effet, c'est que la figure ne tient pas en elle-même la plénitude de son sens, ou que le signifié qu'elle manifeste n'est pas à prendre comme une totalité. La tension énonciative qui cause le devenir des figures diffère le sens (et son "bouclage") au profit d'un enchaînement figuratif révélateur d'un plan immanent qui est celui de la signification (et que des auteurs comme Origène situent comme niveau du "sens spirituel").

La figure advient comme telle parce qu'il y a reprise de la figure, identique et différente, "deutérose". La figure est toujours reconnue "aprèscoup", à partir de sa répétition déformée, d'un appel ou d'une mémoire (reconnaissable mais différente, même et autre). Le parcours de la figure, son devenir intratextuel, est ainsi tendu entre ce "défaut de sens" initial, après coup révélé, qui diffère et suspend le sens, et l'accomplissement énonciatif dans un corps marqué par cette chaîne de figures. Ce qui fait la figure, ou la constitue comme telle, c'est ici l'accident de la reprise que signale le suspens du signifié.

Mais le suspens peut venir aussi d'une impossibilité du sens (par rapport au monde du savoir commun, ou par rapport à la présomption de moralité du texte biblique)9. Ce qui manque ici au sens (ou à son acceptabilité) crée l'attente d'une figure qui ailleurs l'interprète. Ce qui résiste au savoir commun devient l'indicateur (ou le témoin) de la figure, c'est-à-dire de ce qu'il faut lire ("spirituellement") en articulant la chaîne des figures et leur devenir. Le suspens du signifié inscrit dans ces grandeurs représentatives (figuratives) un "vide" (une perte) qui instaure la figure comme figure, son devenir dans l'enchaînement discursif du corpus et la postulation de son accomplissement énonciatif (plutôt que de son exactitude référentielle et historique). Le travail de la figure ne se fait pas sans lecteur, et plus précisément, sans résistance au lecteur.

Je citerai à titre d'exemple un passage d'Origène dans le traité Des Principes : "Cependant, si dans tous les détails de ce revêtement, c'est-à-dire le récit historique, avait été maintenue la cohérence de la loi et préservé son ordre, notre compréhension aurait suivi un cours continu et nous n'aurions pu croire qu'à l'intérieur ·des Saintes Ecritures était enfermé un autre sens en plus de ce qui était indiqué de prime abord. Aussi la Sagesse divine fit-elle en sorte de produire des pierres d'achoppement et des interruptions dans la signification du récit historique, en introduisant au milieu des impossibilités et des discordances ; il faut que la rupture dans la narration arrête le lecteur par l'obstacle de barrières - pour ainsi dire - afin de lui refuser le chemin et le passage de cette signification vulgaire, de nous repousser et de nous chasser pour nous ramener au début de l'autre voie : ainsi peut s'ouvrir par l'entrée d'un étroit sentier débouchant sur un chemin plus noble et plus élevé, l'espace immense de la science divine" (IV,2,9).

Augustin, de son côté, témoigne de cette nécessité des obstacles pour l'entrée dans la lecture lorsqu 'il introduit ainsi son commentaire du Psaume 118 :

"Bien que mes frères eussent grand'peine à supporter que l'explication de ce Psaume ... manquât seule à mes commentaires, et qu'ils me pressassent vivement d'acquitter cette dette, cependant, je me suis longtemps défendu d'obéir à leurs sollicitations et à leurs ordres; parce que, toutes les fois que j'ai tenté de m'y appliquer, ce travail a dépassé les forces de mon esprit. En effet, plus ce Psaume semble d'un accès facile, plus il me paraît profond, à tel point que je ne saurais le démontrer. Dans les autres Psaumes où se rencontrent des difficultés, si parfois le sens est caché par quelque obscurité, du moins cette obscurité est manifeste; mais ici l'on ne s'aperçoit même pas de l'obscurité : car tel est ce Psaume à la surface, qu'il semble n'avoir besoin que d'être entendu et lu, et non d'être expliqué ... " (Discours sur le Ps 118. Prologue, édition et traduction L. Vivès).

Ce qu'on appelle donc "figures", dans le corpus biblique structuré comme on l'a dit plus haut, ce ne sont pas, comme on le croit souvent des termes d'un sens littéral qui seraient à lire "au sens figuré", ou allégoriquement; bien au contraire, pourrait-on dire, ce sont des figures parce que le "propre" leur manque, ce sont des tupoi. Le propre manque aux figures, et n'advient que par la grâce d'un acte énonciatif qui les accomplit. La lecture de l'Ancien Testament dans le Nouveau n'est pas un décodage du sens figuré caché sous les grandeurs figuratives que sont les personnages, les lieux, les actions ... pris au "sens littéral". Même si l'exégèse ancienne et médiévale s'est livrée souvent au décodage allégorique, ce n'est pas là véritablement sa règle de lecture. Le Nouveau Testament n'est pas une allégorisation de l'Ancien. Parce qu'il présuppose, avec la venue du Christ, l'accomplissement des figures, l'écrit néotestamentaire dévoile (plutôt qu'il ne le re-figure) le propre des figures de l'Ancien Testament. La figure est ainsi la manifestation voilée qui s'attache à l'accomplissement réel que constitue la venue du Christ et que réalise à son tour, et à sa manière, l'acte de la lecture. Accomplissant les Ecritures et autorisant la lecture, l'avènement du Christ institue le caractère figuratif du texte. La théorie des "quatre sens de l'Ecriture" dans l'exégèse ancienne10 n'est pas régie seulement par la polysémie des grandeurs figuratives, elle est régie par cette absence du "propre" des figures, qui ne peut être mieux manifesté que par la multiplicité des sens et par l'étoilement des parcours figuratifs. La multiplicité des sens atteste l'unicité réelle de l'acte énonciatif où les figures trouvent accomplissement ; bon nombre de textes patristiques affirment cette nécessaire articulation de l'unique et du multiple.

On peut donc considérer que les figures instaurées par le devenir discursif intratextuel sont liées à une double référence : a) référence au monde naturel qu'elles représentent à la manière de signes : il y a des montagnes, des mers, des villes, des guérisons ... et b) référence à l'acte énonciatif qui les soutient en tant qu'elles sont prises dans le parcours de leur devenir. Cette seconde référence se trouve manifestée par le parcours intratextuel des figures, en quoi consiste le travail de la lecture pour qui s'y applique et s'y risque.

Origène cite (Des Principes, IV, 2,6) ce passage de la Première Epître aux Corinthiens (10,11) où Paul, commentant divers épisodes racontés dans l'Exode et dans les Nombres, écrit: "Cela leur arrivait à titre de figure (tupikôs), mais a été écrit pour nous vers qui sont avancées les fins des siècles". Origène développe alors cette référence énonciative du côté de ce qui, dans les textes bibliques, serait dévoilement d'une structure du sujet pris dans l'énonciation :

"L'Esprit Saint illuminait les ministres de la vérité, prophètes et apôtres, pour faire connaître les mystères des événements et des causes qui se produisent dans les hommes et qui les concernent. Par hommes, j'entends les âmes placées dans des corps" (Des Principes, IV, 2,7).

Ce double axe référentiel des figures bibliques est théorisé de façon assez subtile par Augustin dans le De Doctrina Christiana, par la conjugaison d'une théorie du signe (signum) et d'une théorie de la chose (res).

Le De Doctrina Christiana - écrit entre 396 et 427 - constitue un véritable discours de la méthode en exégèse11, et un traité de sémiotique articulé à une théologie et à une anthropologie. De ce texte, souvent, les théologiens ne retiennent que la théorie des choses, et les sémioticiens la théorie des signes, qui ouvre le livre II 12.

Je ne développerai pas ici la typologie des signes proposée par Augustin, mais je soulignerai qu'elle est indissociable de la théorie des choses qu'on trouve au livre l : "Tout signe est aussi une chose, sans quoi il ne serait rien du tout" (l, II, 2) et le statut de la chose ne doit pas être oublié lorsqu'il s'agit de l'interprétation des figures.

Les signes sont définis relativement au sujet qui les reçoit par la fonction de renvoi du sensible à l'intelligible. Les choses, quant à elles, sont définies relativement au sujet par leur répartition entre ce dont il s'agit d'user et ce dont il faut jouir, l'usage étant (et devant être) au service (et en direction) de la jouissance. Il y a renvoi dans le signe (et entre les signes) entre sensible et intelligible, il y a renvoi et relation d'ordre parmi les choses entre l'usage et la jouissance. Les deux dispositifs ne sont pas sans rapports, sans que soit posé leur isomorphisme; l'un et l'autre attestent une place, une position particulière de l'homme, parmi les signes (et devant pouvoir les interpréter)13, parmi les choses, entre l'usage et la jouissance (et devant les articuler).

"Parmi les choses donc, les unes sont dont il faut jouir (fruendum est), les autres dont il faut user (utendum est), d'autres qui sont "jouies" et "usées" ... Nous qui jouissons et usons, nous sommes placés (constitua) entre les unes et les autres" (1, III, 3). Les deux dispositifs attestent d'autre part une polarisation singulière, puisque le système des choses atteste une chose (la chose par excellence), seul objet de la seule jouissance, cause de toutes les autres choses, et limite de la signifiance. Chez Augustin, dans de De Doctrina Christiana, cette chose est... la Trinité elle-même. Il n'y a pas de nom qui lui convienne et chacune des trois instances de sa structure - car c'est bien de structure qu'il s'agit - n'est définissable que parce qu'elle n'est aucune des deux autres (I, V, 5). Tracé entre le dispositif des choses et celui des signes, il faut supposer cet axe - anthropologique et théologique chez Augustin - tendu, pour les humains, vers cette chose qui fait limite et fondement et à la saisie du monde et à sa signifiance. Faut-il alors supposer que dans la lecture des figures se conjoignent l'usage des choses, en devenir vers (et à partir de) la jouissance, et la signifiance, en devenir vers son accomplissement ? La théorie patristique des figures telle que j'ai essayé de la décrire trop brièvement conduit à la question anthropologique du sujet, d'un sujet de l'interprétation, posé à la croisée des choses et des signes, du monde et du langage, de la perception et de la parole, de la jouissance et de la signifiance. Les questions soulevées par cette sémiotique ancienne rejoignent peut-être les interrogations les plus récentes d'une sémiotique sensible à la question du sujet et de sa fonction dans la saisie du monde et dans le langage.

Louis PANIER

## Notes

Paul Beauchamp appelle "deutérose" ce phénomène de reprise des figures. (L'un et l'autre testament. Essai de lecture, Paris, Seuil, 1976, p. 150s). Voir également Le Récit la lettre et le corps, Paris, Cerf, 1982, où P. Beauchamp élabore une théorie de la figure biblique. Pour Origène (Des Principes, IV, 1,6) la surprise qui le frappe atteste une "Inspiration divine" dans le lecteur. "Celui qui observe avec tout le zèle et le respect convenables les paroles prophétiques, pendant même qu’il lit et qu’il examine avec ardeur, certainement, parce qu'il est frappé dans son esprit et dans son coeur de quelque inspiration divine, reconnaîtra que les paroles lues ne sont pas d'origine humaine, mais qu'elles sont parole de Dieu". Augustin, quant à lui, reconnaît sans pouvoir l'expliquer dit-il, qu’il y a plus de "charme" dans le discours des figures bibliques (dans le Cantique des cantiques en l'occurrence) que dans le discours doctrinal de la théologie (voir en particulier De Doctrina Christiana, 11, 6, 7-8). La figure entretient dans le texte, et pour le lecteur, une obscurité salutaire qui maintient ouvert son désir et l'empêche de connaître l'ennui de la satiété. Tous les auteurs anciens - depuis le ch. 24 de l'Evangile de Luc - s'accordent pour dire que le Christ est le référent de toute l'Ecriture (qui parle de lui), et qu'il est également le lecteur de cette Ecriture, en tant qu ' il est corps vivant ayant connu la mort. On trouvera au ch. 24 de l'Evangile de Luc le récit des disciples d'Emmaüs, et de leur rencontre du Christ ressuscité qui "commençant par Moïse et parcourant tous les prophètes, leur interpréta dans toutes les Ecritures ce qui le concernait" (24,27). Sur l'accomplissement des Ecritures, voir Fr. Martin, "Parole, Ecriture, Accomplissementdans l'Evartgile de Matthieu", Sémiotique et Bible, nO 50-51-52-53-54 (1988-89)' Voir Ivan Almeida, "Sémiotique abductive Epistémologie de l'individuel qualitatif', Poetica et Analytica, 5, sept. 1988, où la figure est définie précisément à partir de son interprétabilité. L'aventure des filles de Loth, ou les moeurs des patriarches sont des exemples "classiques" de ce suspens du sens, de cette nécessaire reprise, en figures, des données figuratives. Voir Henri de Lubac, Exégèse médiévale. Les quatre sens de l 'Ecriture, Paris, Aubier-Montaigne, tomes 1 et II, 1959, tome III, 1961, tome IV, 1964. Voir également Pier Cesare Bori, L'Interprétation infinie, Paris, Cerf, 1991. Texte et traduction : Bibliothèque Augustinienne. OEuvres de saint Augustin, 11/2, Paris, Brepols, 1997. "On ne porte plus attention ici sur ce que les choses sont en elles-mêmes, mais sur le fait qu'elles sont des signes, c'est-à- dire qu'elles signifient. Un signe est une chose qui, en plus de l'aspect qu'elle apporte aux sens, fait venir d'elle-même quelque chose dans la pensée" (11, 1, 1). Sur cette théorie des signes, on pourra lire : B.D. Jackson, Semantics and H emeneutics in Saint Augustin 's De Doctrina Christina, thèse de doctorat, Université de Yale, 1967. Recension dans Revue d'études augustiniennes, 1968, XIV, 3-4, 238-240 ; B.D. Jackson : "The theory of signs in saint Augustin' s De Doctrina Christiana", in Revue d'études augustiniennes, 1969, XV, 1 2 ; J. Engels, "La doctrine du signe chez saint Augustin", in Studia Patristica VI; T. Todorov, Théories du symbole, Paris Seuil, 1977, 34-58. Lorsqu ' il met en rapport les païens, les juifs et les chrétiens, Augustin définit d' ailleurs ces demiers par leur capacité et leur liberté d'interprétation. Les païens ne distinguent pas les signes des choses, les juifs sont asservis aux signes, les chrétiens interprètent les signes (à partir de l'événement de l'accomplissement des figures). Voir De Doctrina Christiana, III, VII, Il - IX, 13)$bl$);
