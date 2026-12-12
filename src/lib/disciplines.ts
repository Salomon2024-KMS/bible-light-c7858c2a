/** Programme « Comprendre la Bible » : 4 volets, 35 disciplines. Les cours sont des livres Manuel de catégorie `course`, rattachés ici uniquement. */
export type PillarId = "interpretation" | "theologie" | "predication" | "histoire";
export type Discipline = { num: number; slug: string; pillar: PillarId; title: string; definition: string; verse: string; courses: string[] };

export const PILLARS: PillarId[] = ["interpretation", "theologie", "predication", "histoire"];

const d = (num: number, slug: string, pillar: PillarId, title: string, definition: string, verse: string, courses: string[] = []): Discipline =>
  ({ num, slug, pillar, title, definition, verse, courses });

export const DISCIPLINES: Discipline[] = [
  d(1, "semantique", "interpretation", "Sémantique", "Étude du sens des mots, des expressions et des phrases dans leur contexte biblique.", "Néhémie 8:8"),
  d(2, "exegese", "interpretation", "Exégèse biblique", "Analyse rigoureuse d’un texte pour en dégager le sens voulu par l’auteur et compris par ses premiers lecteurs.", "Luc 24:27", ["756dc892-9f4b-45bf-9e28-129305894d3f"]),
  d(3, "hermeneutique", "interpretation", "Herméneutique biblique", "Science des principes et des méthodes qui permettent d’interpréter correctement la Bible et de l’appliquer aujourd’hui.", "2 Timothée 2:15", ["88b9660b-c17c-4fe2-b2fa-fec024e05f92", "55d1d049-4de3-4e88-ba00-5d1a1e76b0e2", "625785eb-0030-458f-9635-1f7c9d3b62c2"]),
  d(4, "critique-textuelle", "interpretation", "Critique textuelle", "Comparaison des manuscrits anciens pour retrouver la forme la plus fidèle du texte original.", "Psaumes 12:7", ["e00a4142-978f-4a70-86e7-28dee12ee8ed"]),
  d(5, "philologie", "interpretation", "Philologie biblique", "Étude des langues originales de la Bible — hébreu, araméen et grec — et de leurs textes.", "Jean 19:20"),
  d(6, "linguistique", "interpretation", "Linguistique", "Étude du fonctionnement des langues bibliques : sons, formes, structures et communication.", "Actes 2:8"),
  d(7, "syntaxe", "interpretation", "Syntaxe", "Étude de l’ordre et des relations des mots dans la phrase, qui orientent le sens du texte.", "Galates 3:16"),
  d(8, "etymologie", "interpretation", "Étymologie", "Étude de l’origine et de l’histoire des mots, à utiliser avec prudence pour l’interprétation.", "Genèse 2:23"),
  d(9, "lexicographie", "interpretation", "Lexicographie", "Élaboration et usage des dictionnaires et lexiques des langues bibliques.", "Proverbes 25:11"),
  d(10, "pragmatique", "interpretation", "Pragmatique", "Étude de ce que l’auteur cherche à accomplir par ses paroles : exhorter, promettre, avertir, consoler.", "Ésaïe 55:11"),
  d(11, "theologie-biblique", "theologie", "Théologie biblique", "Étude du développement progressif de la révélation à travers l’histoire du salut, livre après livre.", "Hébreux 1:1-2"),
  d(12, "theologie-systematique", "theologie", "Théologie systématique", "Organisation de l’enseignement de toute l’Écriture par grands thèmes doctrinaux.", "Actes 20:27"),
  d(13, "theologie-dogmatique", "theologie", "Théologie dogmatique", "Exposé ordonné des doctrines que l’Église confesse comme vérités de la foi.", "Jude 1:3"),
  d(14, "theologie-historique", "theologie", "Théologie historique", "Étude de la manière dont l’Église a compris et formulé la doctrine au fil des siècles.", "Hébreux 13:7"),
  d(15, "christologie", "theologie", "Christologie", "Étude de la personne et de l’œuvre de Jésus-Christ, vrai Dieu et vrai homme.", "Matthieu 16:15-16"),
  d(16, "pneumatologie", "theologie", "Pneumatologie", "Étude de la personne et de l’œuvre du Saint-Esprit.", "Jean 14:26"),
  d(17, "soteriologie", "theologie", "Sotériologie", "Étude du salut : grâce, foi, rédemption, justification et sanctification.", "Éphésiens 2:8"),
  d(18, "eschatologie", "theologie", "Eschatologie", "Étude des derniers temps : retour de Christ, résurrection, jugement et éternité.", "1 Thessaloniciens 4:16"),
  d(19, "ecclesiologie", "theologie", "Ecclésiologie", "Étude de l’Église : nature, mission, ministères, ordonnances et gouvernement.", "Matthieu 16:18"),
  d(20, "angelologie", "theologie", "Angélologie", "Étude des anges : leur nature, leur rôle et leur ministère selon l’Écriture.", "Hébreux 1:14"),
  d(21, "demonologie", "theologie", "Démonologie", "Étude biblique de Satan, des démons et de la victoire de Christ sur eux.", "1 Jean 3:8"),
  d(22, "anthropologie", "theologie", "Anthropologie biblique", "Étude de l’homme selon la Bible : création à l’image de Dieu, chute et restauration.", "Genèse 1:27"),
  d(23, "homiletique", "predication", "Homilétique", "Art de préparer et de prêcher un message biblique fidèle et clair.", "2 Timothée 4:2"),
  d(24, "didactique", "predication", "Didactique biblique", "Méthodes pour enseigner la Bible de façon efficace selon le public.", "Matthieu 28:20"),
  d(25, "catechese", "predication", "Catéchèse", "Instruction organisée des croyants dans les fondements de la foi.", "Luc 1:4"),
  d(26, "rhetorique", "predication", "Rhétorique biblique", "Étude de la composition et des procédés littéraires par lesquels les auteurs bibliques persuadent.", "Actes 17:22"),
  d(27, "apologetique", "predication", "Apologétique", "Défense raisonnée de la foi chrétienne face aux questions et objections.", "1 Pierre 3:15"),
  d(28, "parenese", "predication", "Parénèse", "Exhortation morale et pratique adressée aux croyants pour une vie digne de l’Évangile.", "Romains 12:1"),
  d(29, "typologie", "predication", "Typologie biblique", "Étude des personnes, événements et institutions de l’Ancien Testament qui préfigurent Christ.", "1 Corinthiens 10:11"),
  d(30, "archeologie", "histoire", "Archéologie biblique", "Étude des vestiges matériels qui éclairent le monde et les récits de la Bible.", "Josué 4:7"),
  d(31, "geographie", "histoire", "Géographie biblique", "Étude des lieux, régions, routes et reliefs des terres bibliques.", "Deutéronome 8:7"),
  d(32, "chronologie", "histoire", "Chronologie biblique", "Établissement de l’ordre et de la datation des événements bibliques.", "Galates 4:4"),
  d(33, "histoire", "histoire", "Histoire biblique", "Récit suivi de l’histoire d’Israël, de Jésus et de l’Église primitive.", "Romains 15:4"),
  d(34, "critique-historique", "histoire", "Critique historique", "Examen du contexte, des sources et de la composition des textes bibliques.", "Luc 1:3"),
  d(35, "sociologie", "histoire", "Sociologie biblique", "Étude des structures sociales, familles, coutumes et cultures du monde biblique.", "Ruth 4:7"),
];

export const disciplineBySlug = (slug: string) => DISCIPLINES.find((x) => x.slug === slug);
export const disciplinesOf = (pillar: PillarId) => DISCIPLINES.filter((x) => x.pillar === pillar);
export const isPillar = (v: string): v is PillarId => (PILLARS as string[]).includes(v);
