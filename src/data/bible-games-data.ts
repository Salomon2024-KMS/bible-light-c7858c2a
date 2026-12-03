export type HeroId = "jesus" | "moses" | "david" | "joseph" | "samson";

export interface TrueFalseItem {
  id: string;
  statement: string;
  isTrue: boolean;
  ref: string;
  explanation: string;
}

export interface GuessVerseItem {
  id: string;
  ref: string;
  before: string;
  missing: string;
  after: string;
  distractors: [string, string, string];
}

export interface HeroProfile {
  id: HeroId;
  name: string;
  title: string;
  tagline: string;
  ref: string;
}

export interface HeroQuestionItem {
  id: string;
  hero: HeroId;
  q: string;
  options: [string, string, string, string];
  answer: number;
  ref: string;
  explanation: string;
}

export const HERO_PROFILES: HeroProfile[] = [
  { id: "jesus", name: "Jésus", title: "Le Sauveur du monde", tagline: "Miracles, paraboles, croix et résurrection", ref: "Évangiles" },
  { id: "moses", name: "Moïse", title: "Le libérateur d'Israël", tagline: "Buisson ardent, Mer Rouge et Sinaï", ref: "Exode – Deutéronome" },
  { id: "david", name: "Roi David", title: "L'homme selon le cœur de Dieu", tagline: "De berger face à Goliath à roi d'Israël", ref: "1 & 2 Samuel, Psaumes" },
  { id: "joseph", name: "Joseph", title: "De la citerne au palais", tagline: "Songes, fidélité en Égypte et pardon", ref: "Genèse 37 – 50" },
  { id: "samson", name: "Samson", title: "Le juge naziréen", tagline: "Force divine, épreuves et délivrance", ref: "Juges 13 – 16" },
];

export const TRUE_FALSE_QUESTIONS: TrueFalseItem[] = [
  { id: "tf1", statement: "La Bible protestante compte 66 livres au total : 39 dans l'Ancien Testament et 27 dans le Nouveau.", isTrue: true, ref: "Canon biblique", explanation: "39 livres de la Genèse à Malachie et 27 livres de Matthieu à l'Apocalypse font bien 66 livres." },
  { id: "tf2", statement: "Moïse est entré en Terre promise avec Josué après les 40 ans dans le désert.", isTrue: false, ref: "Deutéronome 34:4-5", explanation: "Dieu fit voir le pays à Moïse depuis le mont Nébo, mais c'est Josué qui y fit entrer le peuple." },
  { id: "tf3", statement: "Le premier miracle de Jésus fut de changer l'eau en vin aux noces de Cana.", isTrue: true, ref: "Jean 2:1-11", explanation: "Jean précise que ce fut le commencement des miracles que fit Jésus, à Cana en Galilée." },
  { id: "tf4", statement: "Jonas passa sept jours et sept nuits dans le ventre du grand poisson.", isTrue: false, ref: "Jonas 2:1", explanation: "Jonas demeura trois jours et trois nuits dans le ventre du poisson." },
  { id: "tf5", statement: "Le Psaume 119 est le chapitre le plus long de toute la Bible.", isTrue: true, ref: "Psaume 119", explanation: "Il compte 176 versets répartis en 22 strophes acrostiches selon l'alphabet hébreu." },
  { id: "tf6", statement: "L'apôtre Paul est né dans la ville de Jérusalem.", isTrue: false, ref: "Actes 22:3", explanation: "Paul déclare lui-même être né à Tarse en Cilicie, même s'il a été élevé à Jérusalem aux pieds de Gamaliel." },
  { id: "tf7", statement: "Noé avait trois fils nommés Sem, Cham et Japhet.", isTrue: true, ref: "Genèse 6:10", explanation: "Les trois fils de Noé entrèrent dans l'arche avec lui et leurs femmes." },
  { id: "tf8", statement: "Goliath mesurait environ deux mètres et portait un bouclier en or.", isTrue: false, ref: "1 Samuel 17:4-5", explanation: "Goliath mesurait six coudées et un empan (près de 2,90 m) et portait une armure d'airain." },
  { id: "tf9", statement: "Jésus a choisi douze apôtres pour être avec lui et prêcher l'Évangile.", isTrue: true, ref: "Marc 3:14", explanation: "Il en établit douze pour les avoir avec lui et pour les envoyer prêcher." },
  { id: "tf10", statement: "Le livre des Actes des Apôtres a été écrit par l'apôtre Pierre.", isTrue: false, ref: "Actes 1:1", explanation: "Les Actes ont été écrits par Luc, l'auteur du troisième Évangile, adressés à Théophile." },
  { id: "tf11", statement: "Abraham était prêt à offrir son fils Isaac en sacrifice sur le mont Morija.", isTrue: true, ref: "Genèse 22:2-13", explanation: "L'ange de l'Éternel arrêta sa main et pourvut un bélier retenu dans un buisson." },
  { id: "tf12", statement: "Ruth était une femme israélite originaire de Bethléem.", isTrue: false, ref: "Ruth 1:4, 22", explanation: "Ruth était Moabite ; elle accompagna sa belle-mère Naomi jusqu'à Bethléem." },
  { id: "tf13", statement: "Daniel a été jeté dans la fosse aux lions sous le règne du roi Darius.", isTrue: true, ref: "Daniel 6:16-22", explanation: "Dieu envoya son ange fermer la gueule des lions et Daniel en sortit sain et sauf." },
  { id: "tf14", statement: "Élie est mort de vieillesse et a été enterré près du Jourdain.", isTrue: false, ref: "2 Rois 2:11", explanation: "Élie monta au ciel dans un tourbillon, séparé d'Élisée par un char de feu et des chevaux de feu." },
  { id: "tf15", statement: "Jésus a été baptisé par Jean-Baptiste dans le fleuve Jourdain.", isTrue: true, ref: "Matthieu 3:13-17", explanation: "L'Esprit de Dieu descendit comme une colombe et une voix du ciel proclama qu'il était le Fils bien-aimé." },
  { id: "tf16", statement: "Salomon a demandé à Dieu de longues années et d'immenses richesses en songe à Gabaon.", isTrue: false, ref: "1 Rois 3:9-12", explanation: "Salomon demanda un cœur intelligent pour juger le peuple ; Dieu lui accorda en plus richesse et gloire." },
  { id: "tf17", statement: "Lazare était dans le tombeau depuis quatre jours lorsque Jésus le ressuscita.", isTrue: true, ref: "Jean 11:17, 43-44", explanation: "À l'appel de Jésus « Lazare, sors ! », le mort sortit les pieds et les mains liés de bandes." },
  { id: "tf18", statement: "Judas Iscariote a livré Jésus pour cinquante pièces d'argent.", isTrue: false, ref: "Matthieu 26:15", explanation: "Les principaux sacrificateurs lui payèrent trente pièces d'argent." },
  { id: "tf19", statement: "Le Saint-Esprit est descendu sur les disciples le jour de la Pentecôte.", isTrue: true, ref: "Actes 2:1-4", explanation: "Des langues semblables à des langues de feu se posèrent sur chacun d'eux et ils furent remplis du Saint-Esprit." },
  { id: "tf20", statement: "Le livre d'Esther mentionne le nom de Dieu plus de vingt fois.", isTrue: false, ref: "Livre d'Esther", explanation: "Bien que la providence divine soit partout visible, le nom de Dieu n'est pas cité explicitement dans Esther." },
  { id: "tf21", statement: "Jésus a nourri cinq mille hommes avec cinq pains et deux poissons.", isTrue: true, ref: "Matthieu 14:17-21", explanation: "Après que tous eurent mangé à satiété, on emporta douze paniers pleins des morceaux qui restaient." },
  { id: "tf22", statement: "Jacob a lutté toute la nuit avec un ange et a reçu le nouveau nom d'Israël.", isTrue: true, ref: "Genèse 32:24-28", explanation: "Israël signifie « celui qui lutte avec Dieu »." },
  { id: "tf23", statement: "Les murs de Jéricho se sont effondrés après que les Israélites en eurent fait le tour trois jours.", isTrue: false, ref: "Josué 6:15-20", explanation: "Ils firent le tour de la ville pendant sept jours, et sept fois le septième jour." },
  { id: "tf24", statement: "Pierre a renié Jésus trois fois avant que le coq ne chante.", isTrue: true, ref: "Luc 22:60-61", explanation: "Aussitôt le coq chanta, le Seigneur se retourna et regarda Pierre qui pleura amèrement." },
  { id: "tf25", statement: "Étienne est reconnu comme le premier martyr chrétien dans les Actes des Apôtres.", isTrue: true, ref: "Actes 7:59-60", explanation: "Lapidé hors de la ville, Étienne pria pour que Dieu n'impute pas ce péché à ses bourreaux." },
  { id: "tf26", statement: "L'apôtre Jean a écrit l'Apocalypse alors qu'il était prisonnier à Rome.", isTrue: false, ref: "Apocalypse 1:9", explanation: "Jean se trouvait dans l'île appelée Patmos, à cause de la parole de Dieu et du témoignage de Jésus." },
  { id: "tf27", statement: "Zachée monta sur un sycomore parce qu'il était de petite taille pour voir Jésus.", isTrue: true, ref: "Luc 19:3-4", explanation: "Jésus leva les yeux et lui dit qu'il devait demeurer dans sa maison ce jour-là." },
  { id: "tf28", statement: "Job a perdu tous ses enfants et ses biens, mais sa femme l'a toujours encouragé à bénir Dieu.", isTrue: false, ref: "Job 2:9-10", explanation: "Sa femme lui dit : « Maudis Dieu, et meurs ! », mais Job demeura intègre." },
  { id: "tf29", statement: "Le fruit de l'Esprit dans Galates 5 commence par l'amour, la joie et la paix.", isTrue: true, ref: "Galates 5:22", explanation: "Viennent ensuite la patience, la bonté, la bénignité, la fidélité, la douceur et la tempérance." },
  { id: "tf30", statement: "L'arche de l'alliance contenait les tables de la loi, la manne et la verge d'Aaron.", isTrue: true, ref: "Hébreux 9:4", explanation: "L'épître aux Hébreux rappelle ces trois éléments conservés dans l'arche." },
  { id: "tf31", statement: "Saul de Tarse a eu sa rencontre avec Jésus sur le chemin de Jéricho.", isTrue: false, ref: "Actes 9:3-5", explanation: "Une lumière venant du ciel resplendit autour de lui alors qu'il approchait de Damas." },
  { id: "tf32", statement: "Néhémie était échanson du roi Artaxerxès avant de rebâtir les murailles de Jérusalem.", isTrue: true, ref: "Néhémie 1:11; 2:1-5", explanation: "Il obtint du roi l'autorisation de retourner reconstruire les remparts de Jérusalem." },
  { id: "tf33", statement: "Dans la parabole du fils prodigue, c'est le fils aîné qui part gaspiller son héritage.", isTrue: false, ref: "Luc 15:12-13", explanation: "C'est le plus jeune fils qui demanda sa part de bien et partit dans un pays éloigné." },
  { id: "tf34", statement: "Débora était à la fois prophétesse et juge en Israël.", isTrue: true, ref: "Juges 4:4", explanation: "Elle siégeait sous le palmier de Débora et les enfants d'Israël montaient vers elle pour être jugés." },
  { id: "tf35", statement: "Le prophète Ésaïe a annoncé la naissance d'un enfant appelé Emmanuel.", isTrue: true, ref: "Ésaïe 7:14", explanation: "Emmanuel signifie « Dieu avec nous » (Matthieu 1:23)." },
  { id: "tf36", statement: "Jésus a marché sur la mer Morte pour rejoindre ses disciples dans la barque.", isTrue: false, ref: "Matthieu 14:25; Jean 6:19", explanation: "Jésus a marché sur les eaux de la mer de Galilée (lac de Tibériade)." },
  { id: "tf37", statement: "Timothée a été instruit dans les saintes lettres dès son enfance par sa mère Eunice et sa grand-mère Loïs.", isTrue: true, ref: "2 Timothée 1:5; 3:15", explanation: "Paul loue la foi sincère qui habitait d'abord son aïeule Loïs et sa mère Eunice." },
  { id: "tf38", statement: "C'est Caïn qui fut agréé par Dieu pour son offrande des fruits de la terre.", isTrue: false, ref: "Genèse 4:4-5", explanation: "L'Éternel porta un regard favorable sur Abel et sur son offrande, et non sur celle de Caïn." },
  { id: "tf39", statement: "Jésus a prié au jardin de Gethsémané la nuit avant sa crucifixion.", isTrue: true, ref: "Matthieu 26:36-39", explanation: "Il y pria : « Toutefois, non pas ce que je veux, mais ce que tu veux. »" },
  { id: "tf40", statement: "L'apôtre Thomas a cru immédiatement à la résurrection sans demander à voir Jésus.", isTrue: false, ref: "Jean 20:25-28", explanation: "Thomas voulut voir la marque des clous ; huit jours plus tard, face à Jésus, il confessa : « Mon Seigneur et mon Dieu ! »" },
];

export const GUESS_VERSE_BANK: GuessVerseItem[] = [
  { id: "gv1", ref: "Jean 3:16", before: "Car Dieu a tant aimé le monde qu'il a donné son Fils unique, afin que quiconque croit en lui ne périsse point, mais qu'il ait la vie", missing: "éternelle", after: ".", distractors: ["paisible", "abondante", "nouvelle"] },
  { id: "gv2", ref: "Psaume 23:1", before: "L'Éternel est mon", missing: "berger", after: " : je ne manquerai de rien.", distractors: ["rocher", "bouclier", "guide"] },
  { id: "gv3", ref: "Philippiens 4:13", before: "Je puis tout par celui qui me", missing: "fortifie", after: ".", distractors: ["protège", "conduit", "console"] },
  { id: "gv4", ref: "Proverbes 3:5", before: "Confie-toi en l'Éternel de tout ton cœur, et ne t'appuie pas sur ta", missing: "sagesse", after: ".", distractors: ["force", "richesse", "pensée"] },
  { id: "gv5", ref: "Josué 1:9", before: "Fortifie-toi et prends courage. Ne t'effraie point et ne t'épouvante point, car l'Éternel, ton Dieu, est", missing: "avec toi", after: " dans tout ce que tu entreprendras.", distractors: ["devant toi", "pour toi", "autour de toi"] },
  { id: "gv6", ref: "Romains 8:28", before: "Nous savons, du reste, que toutes choses concourent au", missing: "bien", after: " de ceux qui aiment Dieu.", distractors: ["salut", "bonheur", "repos"] },
  { id: "gv7", ref: "Psaume 119:105", before: "Ta parole est une", missing: "lampe", after: " à mes pieds, et une lumière sur mon sentier.", distractors: ["flamme", "étoile", "source"] },
  { id: "gv8", ref: "Jean 14:6", before: "Jésus lui dit : Je suis le chemin, la vérité, et la", missing: "vie", after: ". Nul ne vient au Père que par moi.", distractors: ["lumière", "paix", "porte"] },
  { id: "gv9", ref: "Matthieu 11:28", before: "Venez à moi, vous tous qui êtes fatigués et chargés, et je vous donnerai du", missing: "repos", after: ".", distractors: ["secours", "courage", "pardon"] },
  { id: "gv10", ref: "Ésaïe 41:10", before: "Ne crains rien, car je suis avec toi ; ne promène pas des regards inquiets, car je suis ton", missing: "Dieu", after: ".", distractors: ["Roi", "Père", "Sauveur"] },
  { id: "gv11", ref: "Jérémie 29:11", before: "Car je connais les projets que j'ai formés sur vous, dit l'Éternel, projets de", missing: "paix", after: " et non de malheur.", distractors: ["joie", "gloire", "grâce"] },
  { id: "gv12", ref: "Matthieu 6:33", before: "Cherchez premièrement le", missing: "royaume", after: " et la justice de Dieu ; et toutes ces choses vous seront données par-dessus.", distractors: ["visage", "chemin", "secours"] },
  { id: "gv13", ref: "2 Timothée 1:7", before: "Car ce n'est pas un esprit de", missing: "timidité", after: " que Dieu nous a donné, mais un esprit de force, d'amour et de sagesse.", distractors: ["crainte", "faiblesse", "doute"] },
  { id: "gv14", ref: "Psaume 46:2", before: "Dieu est pour nous un", missing: "refuge", after: " et un appui, un secours qui ne manque jamais dans la détresse.", distractors: ["palais", "rempart", "trésor"] },
  { id: "gv15", ref: "Romains 6:23", before: "Car le salaire du péché, c'est la mort ; mais le don gratuit de Dieu, c'est la vie", missing: "éternelle", after: " en Jésus-Christ notre Seigneur.", distractors: ["véritable", "céleste", "parfaite"] },
  { id: "gv16", ref: "Éphésiens 2:8", before: "Car c'est par la", missing: "grâce", after: " que vous êtes sauvés, par le moyen de la foi.", distractors: ["prière", "loi", "charité"] },
  { id: "gv17", ref: "1 Corinthiens 13:13", before: "Maintenant donc ces trois choses demeurent : la foi, l'espérance, la", missing: "charité", after: " ; mais la plus grande de ces choses, c'est la charité.", distractors: ["bonté", "vérité", "sagesse"] },
  { id: "gv18", ref: "Psaume 27:1", before: "L'Éternel est ma", missing: "lumière", after: " et mon salut : de qui aurais-je crainte ?", distractors: ["couronne", "forteresse", "bannière"] },
  { id: "gv19", ref: "Jean 8:32", before: "Vous connaîtrez la vérité, et la vérité vous", missing: "affranchira", after: ".", distractors: ["guérira", "relèvera", "bénira"] },
  { id: "gv20", ref: "Hébreux 11:1", before: "Or la", missing: "foi", after: " est une ferme assurance des choses qu'on espère, une démonstration de celles qu'on ne voit pas.", distractors: ["prière", "grâce", "vérité"] },
  { id: "gv21", ref: "Psaume 91:1", before: "Celui qui demeure sous l'abri du", missing: "Très-Haut", after: " repose à l'ombre du Tout-Puissant.", distractors: ["Seigneur", "Créateur", "Roi"] },
  { id: "gv22", ref: "Matthieu 5:14", before: "Vous êtes la", missing: "lumière", after: " du monde. Une ville située sur une montagne ne peut être cachée.", distractors: ["force", "voix", "joie"] },
  { id: "gv23", ref: "Actes 1:8", before: "Mais vous recevrez une", missing: "puissance", after: ", le Saint-Esprit survenant sur vous, et vous serez mes témoins.", distractors: ["sagesse", "couronne", "promesse"] },
  { id: "gv24", ref: "1 Jean 4:8", before: "Celui qui n'aime pas n'a pas connu Dieu, car Dieu est", missing: "amour", after: ".", distractors: ["justice", "esprit", "vérité"] },
  { id: "gv25", ref: "Psaume 37:4", before: "Fais de l'Éternel tes", missing: "délices", after: ", et il te donnera ce que ton cœur désire.", distractors: ["louanges", "pensées", "attentes"] },
  { id: "gv26", ref: "Proverbes 18:10", before: "Le nom de l'Éternel est une", missing: "tour forte", after: " ; le juste s'y réfugie, et se trouve en sûreté.", distractors: ["source vive", "grande porte", "haute muraille"] },
  { id: "gv27", ref: "Romains 10:17", before: "Ainsi la foi vient de ce qu'on", missing: "entend", after: ", et ce qu'on entend vient de la parole de Christ.", distractors: ["lit", "voit", "prie"] },
  { id: "gv28", ref: "2 Corinthiens 5:17", before: "Si quelqu'un est en Christ, il est une nouvelle", missing: "créature", after: ". Les choses anciennes sont passées.", distractors: ["personne", "alliance", "lumière"] },
  { id: "gv29", ref: "Matthieu 28:20", before: "Et voici, je suis avec vous tous les jours, jusqu'à la fin du", missing: "monde", after: ".", distractors: ["temps", "siècle", "voyage"] },
  { id: "gv30", ref: "Apocalypse 3:20", before: "Voici, je me tiens à la", missing: "porte", after: ", et je frappe. Si quelqu'un entend ma voix et ouvre la porte, j'entrerai chez lui.", distractors: ["fenêtre", "route", "barrière"] },
];

export const HERO_QUESTIONS: HeroQuestionItem[] = [
  // JÉSUS (12)
  { id: "hj1", hero: "jesus", q: "Dans quelle ville Jésus est-il né selon les prophéties de Michée ?", options: ["Bethléem", "Nazareth", "Capernaüm", "Jéricho"], answer: 0, ref: "Matthieu 2:1-6", explanation: "Jésus naquit à Bethléem en Judée, accomplissant Michée 5:1." },
  { id: "hj2", hero: "jesus", q: "Combien de jours Jésus a-t-il jeûné dans le désert avant d'être tenté ?", options: ["7 jours", "21 jours", "40 jours", "50 jours"], answer: 2, ref: "Matthieu 4:2", explanation: "Après avoir jeûné quarante jours et quarante nuits, il eut faim." },
  { id: "hj3", hero: "jesus", q: "Sur quelle montagne Jésus a-t-il prononcé les Béatitudes ?", options: ["Le mont Sinaï", "Une montagne en Galilée", "Le mont Carmel", "Le mont Hermon"], answer: 1, ref: "Matthieu 5:1-2", explanation: "Voyant la foule, Jésus monta sur la montagne en Galilée pour enseigner ses disciples." },
  { id: "hj4", hero: "jesus", q: "Quel est le nom du pharisien qui vint trouver Jésus de nuit ?", options: ["Nicodème", "Gamaliel", "Caïphe", "Siméon"], answer: 0, ref: "Jean 3:1-2", explanation: "Jésus enseigna à Nicodème la nécessité de naître de nouveau." },
  { id: "hj5", hero: "jesus", q: "Qui Jésus a-t-il ressuscité à Béthanie quatre jours après sa mort ?", options: ["Jaïrus", "Lazare", "Bartimée", "Étienne"], answer: 1, ref: "Jean 11:43-44", explanation: "Lazare, frère de Marthe et de Marie, sortit du tombeau à la voix de Jésus." },
  { id: "hj6", hero: "jesus", q: "Combien de lépreux revinrent remercier Jésus après avoir été guéris sur dix ?", options: ["Un seul", "Deux", "Cinq", "Aucun"], answer: 0, ref: "Luc 17:15-17", explanation: "Un seul, un Samaritain, revint sur ses pas en glorifiant Dieu." },
  { id: "hj7", hero: "jesus", q: "Quelle femme oignit les pieds de Jésus d'un parfum de nard pur à Béthanie ?", options: ["Marie de Béthanie", "Salomé", "Élisabeth", "Anne"], answer: 0, ref: "Jean 12:3", explanation: "Marie prit une livre de parfum de nard pur de grand prix et oignit les pieds de Jésus." },
  { id: "hj8", hero: "jesus", q: "Sur quel animal Jésus fit-il son entrée triomphale à Jérusalem ?", options: ["Un cheval blanc", "Un ânon", "Un chameau", "Un mulet"], answer: 1, ref: "Matthieu 21:5-7", explanation: "Cela accomplit Zacharie 9:9 : « Voici, ton roi vient à toi, plein de douceur, et monté sur un âne. »" },
  { id: "hj9", hero: "jesus", q: "Quel disciple a coupé l'oreille du serviteur du souverain sacrificateur ?", options: ["Jacques", "Jean", "Simon Pierre", "André"], answer: 2, ref: "Jean 18:10; Luc 22:51", explanation: "Simon Pierre frappa Malchus, mais Jésus toucha son oreille et le guérit." },
  { id: "hj10", hero: "jesus", q: "Qui a été réquisitionné pour aider Jésus à porter sa croix ?", options: ["Joseph d'Arimathée", "Simon de Cyrène", "Barabbas", "Cléopas"], answer: 1, ref: "Marc 15:21", explanation: "Les soldats forcèrent Simon de Cyrène, qui revenait des champs, à porter la croix." },
  { id: "hj11", hero: "jesus", q: "À qui Jésus ressuscité est-il apparu en premier selon l'Évangile de Jean ?", options: ["À Pierre", "À Marie de Magdala", "À Thomas", "À Jean"], answer: 1, ref: "Jean 20:14-16", explanation: "Jésus l'appela par son nom « Marie ! » près du tombeau vide." },
  { id: "hj12", hero: "jesus", q: "Depuis quel mont Jésus est-il monté au ciel lors de l'Ascension ?", options: ["Le mont des Oliviers", "Le mont Thabor", "Le mont Sion", "Le mont Nébo"], answer: 0, ref: "Actes 1:9-12", explanation: "Les disciples revinrent ensuite à Jérusalem depuis la montagne appelée des Oliviers." },

  // MOÏSE (12)
  { id: "hm1", hero: "moses", q: "Dans quel fleuve la mère de Moïse déposa-t-elle la caisse de jonc ?", options: ["Le Jourdain", "Le Nil", "L'Euphrate", "Le Tigre"], answer: 1, ref: "Exode 2:3", explanation: "Elle posa la caisse parmi les roseaux sur le bord du fleuve, le Nil." },
  { id: "hm2", hero: "moses", q: "Qui surveillait de loin ce qui allait arriver au bébé Moïse ?", options: ["Sa sœur Marie (Myriam)", "Sa tante", "La fille de Pharaon", "Séphora"], answer: 0, ref: "Exode 2:4", explanation: "Sa sœur se tint à quelque distance pour savoir ce qui lui arriverait." },
  { id: "hm3", hero: "moses", q: "Dans quel pays Moïse s'enfuit-il après avoir tué un Égyptien ?", options: ["Canaan", "Madian", "Moab", "Assyrie"], answer: 1, ref: "Exode 2:15", explanation: "Il demeura au pays de Madian où il épousa Séphora, fille de Jéthro." },
  { id: "hm4", hero: "moses", q: "Quel signe extraordinaire attira Moïse vers Dieu au mont Horeb ?", options: ["Une nuée de feu", "Un buisson en feu qui ne se consumait pas", "Une source surgissant du roc", "Un arc-en-ciel"], answer: 1, ref: "Exode 3:2", explanation: "L'ange de l'Éternel lui apparut dans une flamme de feu, au milieu d'un buisson qui ne brûlait point." },
  { id: "hm5", hero: "moses", q: "Quel nom Dieu révéla-t-il à Moïse depuis le buisson ardent ?", options: ["Je suis celui qui suis", "Le Dieu des armées", "Le Rocher d'Israël", "Le Très-Haut"], answer: 0, ref: "Exode 3:14", explanation: "Dieu dit à Moïse : « Je suis celui qui suis. C'est ainsi que tu répondras aux enfants d'Israël. »" },
  { id: "hm6", hero: "moses", q: "Qui fut désigné par Dieu pour parler à la place de Moïse devant Pharaon ?", options: ["Josué", "Caleb", "Son frère Aaron", "Hur"], answer: 2, ref: "Exode 4:14-16", explanation: "Aaron servit de porte-parole à Moïse devant le peuple et devant Pharaon." },
  { id: "hm7", hero: "moses", q: "Combien de plaies Dieu envoya-t-il sur l'Égypte avant la sortie d'Israël ?", options: ["7", "10", "12", "3"], answer: 1, ref: "Exode 7 – 12", explanation: "Dix plaies frappèrent l'Égypte, de l'eau changée en sang jusqu'à la mort des premiers-nés." },
  { id: "hm8", hero: "moses", q: "Quelle mer s'ouvrit en deux lorsque Moïse étendit sa main ?", options: ["La mer Morte", "La mer Rouge", "La Méditerranée", "La mer de Galilée"], answer: 1, ref: "Exode 14:21-22", explanation: "Les enfants d'Israël entrèrent au milieu de la mer à sec, les eaux formant une muraille." },
  { id: "hm9", hero: "moses", q: "Quelle nourriture Dieu fit-il tomber du ciel chaque matin dans le désert ?", options: ["Des figues", "La manne", "Du pain d'orge", "Du miel"], answer: 1, ref: "Exode 16:14-15, 31", explanation: "La maison d'Israël donna à cette nourriture le nom de manne ; elle avait le goût d'un gâteau au miel." },
  { id: "hm10", hero: "moses", q: "Sur quelle montagne Moïse reçut-il les deux tables des Dix Commandements ?", options: ["Le mont Sinaï", "Le mont Carmel", "Le mont Sion", "Le mont Garizim"], answer: 0, ref: "Exode 19:20; 31:18", explanation: "Dieu donna à Moïse les deux tables du témoignage, écrites du doigt de Dieu." },
  { id: "hm11", hero: "moses", q: "Que fit Moïse en voyant le peuple adorer le veau d'or en descendant du mont ?", options: ["Il s'enfuit", "Il brisa les tables de la loi", "Il pria en silence", "Il construisit un autre autel"], answer: 1, ref: "Exode 32:19", explanation: "Sa colère s'enflamma et il jeta de ses mains les tables qui se brisèrent au pied de la montagne." },
  { id: "hm12", hero: "moses", q: "Quel serpent Moïse éleva-t-il sur une perche pour guérir ceux qui le regardaient ?", options: ["Un serpent d'or", "Un serpent d'airain", "Un serpent d'argent", "Un serpent de pierre"], answer: 1, ref: "Nombres 21:8-9", explanation: "Quiconque avait été mordu et regardait le serpent d'airain conservait la vie (évoqué par Jésus en Jean 3:14)." },

  // ROI DAVID (12)
  { id: "hd1", hero: "david", q: "De quel père David était-il le plus jeune fils ?", options: ["Isaï (Jessé)", "Saül", "Samuel", "Boaz"], answer: 0, ref: "1 Samuel 16:11", explanation: "David était le plus jeune des fils d'Isaï de Bethléem et gardait les brebis." },
  { id: "hd2", hero: "david", q: "Quel prophète vint à Bethléem pour oindre secrètement le jeune David ?", options: ["Nathan", "Élie", "Samuel", "Gad"], answer: 2, ref: "1 Samuel 16:13", explanation: "Samuel prit la corne d'huile et l'oignit au milieu de ses frères ; l'Esprit de l'Éternel saisit David." },
  { id: "hd3", hero: "david", q: "De quel instrument David jouait-il pour apaiser le roi Saül ?", options: ["La trompette", "La harpe", "La flûte", "Le tambourin"], answer: 1, ref: "1 Samuel 16:23", explanation: "Lorsque David prenait la harpe et en jouait, Saül respirait plus à l'aise et se trouvait soulagé." },
  { id: "hd4", hero: "david", q: "Combien de pierres polies David choisit-il dans le torrent avant d'affronter Goliath ?", options: ["Une seule", "Trois", "Cinq", "Sept"], answer: 2, ref: "1 Samuel 17:40", explanation: "David choisit cinq pierres polies, mais une seule suffit à terrasser le géant philistin." },
  { id: "hd5", hero: "david", q: "Qui était le meilleur ami de David, fils du roi Saül ?", options: ["Abner", "Jonathan", "Joab", "Absalom"], answer: 1, ref: "1 Samuel 18:1-3", explanation: "L'âme de Jonathan fut attachée à l'âme de David et ils firent alliance ensemble." },
  { id: "hd6", hero: "david", q: "Pourquoi David refusa-t-il de tuer Saül dans la caverne d'En-Guédi ?", options: ["Saül était trop armé", "Saül était l'oint de l'Éternel", "David n'avait pas d'épée", "Jonathan l'en empêcha"], answer: 1, ref: "1 Samuel 24:6-7", explanation: "David coupa seulement le pan du manteau de Saül, refusant de porter la main sur l'oint de l'Éternel." },
  { id: "hd7", hero: "david", q: "Quelle ville David fit-il capitale de son royaume après Hébron ?", options: ["Jérusalem", "Samarie", "Bethléem", "Silo"], answer: 0, ref: "2 Samuel 5:5-9", explanation: "David régna sept ans et demi à Hébron, puis trente-trois ans à Jérusalem (la cité de David)." },
  { id: "hd8", hero: "david", q: "Que fit David en faisant monter l'arche de l'Éternel à Jérusalem ?", options: ["Il resta au palais", "Il dansa de toute sa force devant l'Éternel", "Il jeûna sept jours", "Il construisit une tour"], answer: 1, ref: "2 Samuel 6:14", explanation: "David dansait de toute sa force devant l'Éternel, revêtu d'un éphod de lin." },
  { id: "hd9", hero: "david", q: "Quel prophète vint reprendre David après sa faute avec Bath-Schéba ?", options: ["Samuel", "Nathan", "Ésaïe", "Jérémie"], answer: 1, ref: "2 Samuel 12:1-7", explanation: "Nathan utilisa la parabole de la brebis du pauvre pour amener David à la repentance." },
  { id: "hd10", hero: "david", q: "Quel célèbre psaume de repentance David composa-t-il après la visite de Nathan ?", options: ["Psaume 23", "Psaume 51", "Psaume 91", "Psaume 150"], answer: 1, ref: "Psaume 51:1-12", explanation: "« Ô Dieu ! crée en moi un cœur pur, renouvelle en moi un esprit bien disposé. »" },
  { id: "hd11", hero: "david", q: "Pourquoi Dieu ne permit-il pas à David de bâtir lui-même le Temple ?", options: ["Par manque d'or", "Parce qu'il avait versé beaucoup de sang dans les guerres", "Parce qu'il était trop âgé", "Parce que le peuple s'y opposait"], answer: 1, ref: "1 Chroniques 22:8", explanation: "Dieu confia la construction du Temple à son fils Salomon, homme de repos et de paix." },
  { id: "hd12", hero: "david", q: "Comment commence le plus célèbre psaume attribué à David ?", options: ["L'Éternel est mon berger", "Louez l'Éternel", "Mon âme bénit l'Éternel", "Heureux l'homme"], answer: 0, ref: "Psaume 23:1", explanation: "Le Psaume 23 célèbre la fidélité et la conduite tendre de Dieu comme berger." },

  // JOSEPH (12)
  { id: "hjo1", hero: "joseph", q: "Qui étaient le père et la mère de Joseph ?", options: ["Isaac et Rébecca", "Jacob et Rachel", "Abraham et Sara", "Jacob et Léa"], answer: 1, ref: "Genèse 30:22-24", explanation: "Rachel mit au monde Joseph, puis plus tard son frère cadet Benjamin." },
  { id: "hjo2", hero: "joseph", q: "Quel cadeau particulier Jacob offrit-il à Joseph ?", options: ["Une bague d'or", "Une tunique de plusieurs couleurs", "Un troupeau de brebis", "Une épée"], answer: 1, ref: "Genèse 37:3", explanation: "Israël aimait Joseph plus que tous ses autres fils et lui fit une tunique de plusieurs couleurs." },
  { id: "hjo3", hero: "joseph", q: "Dans le premier songe de Joseph, que faisaient les gerbes de ses frères ?", options: ["Elles brûlaient", "Elles se prosternaient devant sa gerbe", "Elles s'envolaient", "Elles disparaissaient"], answer: 1, ref: "Genèse 37:7", explanation: "Ce songe annonçait l'élévation future de Joseph en Égypte." },
  { id: "hjo4", hero: "joseph", q: "Pour combien de pièces d'argent Joseph fut-il vendu aux marchands ?", options: ["10 pièces", "20 pièces", "30 pièces", "50 pièces"], answer: 1, ref: "Genèse 37:28", explanation: "Ses frères le vendirent pour vingt sicles d'argent à des Ismaélites en route vers l'Égypte." },
  { id: "hjo5", hero: "joseph", q: "Chez quel officier égyptien Joseph fut-il placé comme intendant ?", options: ["Potiphar", "Pharaon", "Jéthro", "Abimélec"], answer: 0, ref: "Genèse 39:1-4", explanation: "Potiphar, chef des gardes de Pharaon, vit que l'Éternel faisait prospérer tout ce que Joseph touchait." },
  { id: "hjo6", hero: "joseph", q: "Pourquoi Joseph fut-il injustement jeté en prison ?", options: ["Pour vol", "À cause de la fausse accusation de la femme de Potiphar", "Pour rébellion", "Pour avoir fui"], answer: 1, ref: "Genèse 39:7-20", explanation: "Joseph refusa de pécher contre Dieu et fut calomnié par la femme de son maître." },
  { id: "hjo7", hero: "joseph", q: "De quels deux prisonniers Joseph interpréta-t-il les songes en prison ?", options: ["Deux soldats", "Le chef des échansons et le chef des panetiers", "Deux gouverneurs", "Deux prêtres"], answer: 1, ref: "Genèse 40:1-8", explanation: "L'échanson fut rétabli trois jours plus tard, exactement comme Joseph l'avait annoncé." },
  { id: "hjo8", hero: "joseph", q: "Que représentaient les sept vaches grasses et les sept vaches maigres du rêve de Pharaon ?", options: ["7 guerres et 7 victoires", "7 années d'abondance suivies de 7 années de famine", "7 tribus et 7 rois", "7 fleuves et 7 déserts"], answer: 1, ref: "Genèse 41:25-30", explanation: "Joseph conseilla à Pharaon de stocker le blé durant les sept années d'abondance." },
  { id: "hjo9", hero: "joseph", q: "Quel rang Pharaon accorda-t-il à Joseph après l'interprétation des songes ?", options: ["Chef des armées", "Gouverneur de toute l'Égypte, second après Pharaon", "Scribe royal", "Chef des prisonniers"], answer: 1, ref: "Genèse 41:40-43", explanation: "Pharaon ôta son anneau de sa main et le mit au doigt de Joseph." },
  { id: "hjo10", hero: "joseph", q: "Quel objet Joseph fit-il cacher dans le sac de son jeune frère Benjamin ?", options: ["Des pièces d'or", "Sa coupe d'argent", "Un anneau", "Un manteau"], answer: 1, ref: "Genèse 44:2", explanation: "Cette épreuve révéla le changement de cœur de ses frères, prêts à se sacrifier pour Benjamin." },
  { id: "hjo11", hero: "joseph", q: "Dans quelle région fertile d'Égypte la famille de Jacob fut-elle installée ?", options: ["Gosen", "Thèbes", "Alexandrie", "Sinaï"], answer: 0, ref: "Genèse 47:6", explanation: "Pharaon leur accorda la meilleure partie du pays, la contrée de Gosen." },
  { id: "hjo12", hero: "joseph", q: "Quelle parole de pardon célèbre Joseph adressa-t-il à ses frères après la mort de Jacob ?", options: ["Vous aviez médité de me faire du mal : Dieu l'a changé en bien", "Je ne vous reverrai plus", "Payez votre dette", "Retournez en Canaan"], answer: 0, ref: "Genèse 50:20", explanation: "Joseph reconnut la main souveraine de Dieu pour sauver la vie à un peuple nombreux." },

  // SAMSON (12)
  { id: "hs1", hero: "samson", q: "À quelle tribu d'Israël appartenait Samson ?", options: ["Juda", "Dan", "Benjamin", "Lévi"], answer: 1, ref: "Juges 13:2", explanation: "Son père Manoach était de Tsorea, de la famille des Danites." },
  { id: "hs2", hero: "samson", q: "Quel vœu particulier fut imposé à Samson dès le sein de sa mère ?", options: ["Le vœu de silence", "Être naziréen (consacré à Dieu)", "Ne jamais se marier", "Rester au tabernacle"], answer: 1, ref: "Juges 13:5", explanation: "Le rasoir ne devait point passer sur sa tête, car l'enfant était consacré à Dieu dès le ventre de sa mère." },
  { id: "hs3", hero: "samson", q: "Quel animal féroce Samson déchira-t-il à mains nues près de Thimna ?", options: ["Un ours", "Un jeune lion", "Un loup", "Un léopard"], answer: 1, ref: "Juges 14:5-6", explanation: "L'Esprit de l'Éternel saisit Samson et il déchira le lion sans rien avoir à la main." },
  { id: "hs4", hero: "samson", q: "Que trouva Samson plus tard dans le cadavre du lion ?", options: ["Des pièces d'or", "Un essaim d'abeilles et du miel", "Des pierres précieuses", "Des oiseaux"], answer: 1, ref: "Juges 14:8", explanation: "Cet événement lui inspira la célèbre énigme : « De celui qui mange est sorti ce qui se mange. »" },
  { id: "hs5", hero: "samson", q: "Comment Samson incendia-t-il les moissons des Philistins ?", options: ["Avec des flèches enflammées", "Avec trois cents renards portant des flambeaux", "Avec un feu de camp", "Avec des chars"], answer: 1, ref: "Juges 15:4-5", explanation: "Il attacha des flambeaux entre les queues des renards et les lâcha dans les blés." },
  { id: "hs6", hero: "samson", q: "Avec quelle arme insolite Samson battit-il mille Philistins à Léchi ?", options: ["Une fronde", "Une mâchoire d'âne fraîche", "Un bâton de berger", "Un bouclier"], answer: 1, ref: "Juges 15:15", explanation: "Il trouva une mâchoire d'âne encore fraîche et en frappa mille hommes." },
  { id: "hs7", hero: "samson", q: "Que fit Samson à minuit lorsqu'il fut encerclé dans la ville de Gaza ?", options: ["Il escalada la tour", "Il arracha les portes de la ville et les porta sur une montagne", "Il négocia sa sortie", "Il creusa un tunnel"], answer: 1, ref: "Juges 16:3", explanation: "Il saisit les battants de la porte avec les poteaux et la barre, et les porta au sommet de la montagne en face d'Hébron." },
  { id: "hs8", hero: "samson", q: "Quelle femme les chefs des Philistins payèrent-ils pour découvrir le secret de la force de Samson ?", options: ["Dalila", "Jézabel", "Athalia", "Jaël"], answer: 0, ref: "Juges 16:4-5", explanation: "Chaque prince des Philistins promit mille cent sicles d'argent à Dalila." },
  { id: "hs9", hero: "samson", q: "Combien de tresses de cheveux furent rasées à Samson pendant son sommeil ?", options: ["Trois", "Cinq", "Sept", "Douze"], answer: 2, ref: "Juges 16:19", explanation: "Après la rupture de son signe de consécration, sa force l'abandonna." },
  { id: "hs10", hero: "samson", q: "Quel travail humiliant les Philistins imposèrent-ils à Samson en prison à Gaza ?", options: ["Casser des pierres", "Tourner la meule", "Garder les troupeaux", "Creuser un puits"], answer: 1, ref: "Juges 16:21", explanation: "Après lui avoir crevé les yeux, ils le lièrent de chaînes d'airain et il tournait la meule dans la prison." },
  { id: "hs11", hero: "samson", q: "Que fit Samson avant de renverser les deux colonnes du temple de Dagon ?", options: ["Il invoqua l'Éternel en priant", "Il chanta un cantique", "Il appela son père", "Il garda le silence"], answer: 0, ref: "Juges 16:28-30", explanation: "« Seigneur Éternel ! souviens-toi de moi, je te prie ; ô Dieu ! donne-moi de la force seulement cette fois. »" },
  { id: "hs12", hero: "samson", q: "Combien d'années Samson a-t-il été juge en Israël ?", options: ["10 ans", "20 ans", "40 ans", "7 ans"], answer: 1, ref: "Juges 15:20; 16:31", explanation: "Samson jugea Israël pendant vingt ans au temps des Philistins." },
];