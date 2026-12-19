/** Programme « Comprendre la Bible » : 4 volets, 35 disciplines. Les cours sont des livres Manuel de catégorie `course`, rattachés ici uniquement. */
export type PillarId = "interpretation" | "theologie" | "predication" | "histoire";
export type Discipline = { num: number; slug: string; pillar: PillarId; title: string; definition: string; verse: string; courses: string[] };

export const PILLARS: PillarId[] = ["interpretation", "theologie", "predication", "histoire"];

const d = (num: number, slug: string, pillar: PillarId, title: string, definition: string, verse: string, courses: string[] = []): Discipline =>
  ({ num, slug, pillar, title, definition, verse, courses });

export const DISCIPLINES: Discipline[] = [
  d(1, "semantique", "interpretation", "Sémantique", "Étude du sens des mots, des expressions et des phrases dans leur contexte biblique.", "Néhémie 8:8", ["aabf4d69-40ed-533b-aa59-ba4affa77d26"]),
  d(2, "exegese", "interpretation", "Exégèse biblique", "Analyse rigoureuse d’un texte pour en dégager le sens voulu par l’auteur et compris par ses premiers lecteurs.", "Luc 24:27", ["756dc892-9f4b-45bf-9e28-129305894d3f", "fa1df5b5-cf52-58ce-a355-cac9d9081489"]),
  d(3, "hermeneutique", "interpretation", "Herméneutique biblique", "Science des principes et des méthodes qui permettent d’interpréter correctement la Bible et de l’appliquer aujourd’hui.", "2 Timothée 2:15", ["88b9660b-c17c-4fe2-b2fa-fec024e05f92", "55d1d049-4de3-4e88-ba00-5d1a1e76b0e2", "625785eb-0030-458f-9635-1f7c9d3b62c2", "d6a118bc-fb2a-5dbe-8d2d-e1de1c79b92a"]),
  d(4, "critique-textuelle", "interpretation", "Critique textuelle", "Comparaison des manuscrits anciens pour retrouver la forme la plus fidèle du texte original.", "Psaumes 12:7", ["e00a4142-978f-4a70-86e7-28dee12ee8ed", "26effa01-a50f-53a6-a080-f2ae634c384a"]),
  d(5, "philologie", "interpretation", "Philologie biblique", "Étude des langues originales de la Bible — hébreu, araméen et grec — et de leurs textes.", "Jean 19:20", ["a23dc9bf-070e-530a-abdb-2e4426352aaa", "7d5e319c-6657-5bd6-bff7-abca0d57614e"]),
  d(6, "linguistique", "interpretation", "Linguistique", "Étude du fonctionnement des langues bibliques : sons, formes, structures et communication.", "Actes 2:8", ["47a2232f-02be-5e36-8698-304ff958ffdb", "b47ccfdf-d3b0-528c-a45b-1ba36f7f5714"]),
  d(7, "syntaxe", "interpretation", "Syntaxe", "Étude de l’ordre et des relations des mots dans la phrase, qui orientent le sens du texte.", "Galates 3:16"),
  d(8, "etymologie", "interpretation", "Étymologie", "Étude de l’origine et de l’histoire des mots, à utiliser avec prudence pour l’interprétation.", "Genèse 2:23", ["f397cdad-29f7-5c86-aee9-46281c75a15c"]),
  d(9, "lexicographie", "interpretation", "Lexicographie", "Élaboration et usage des dictionnaires et lexiques des langues bibliques.", "Proverbes 25:11", ["a68e7522-de7c-5746-ac09-af20314f4e12"]),
  d(10, "pragmatique", "interpretation", "Pragmatique", "Étude de ce que l’auteur cherche à accomplir par ses paroles : exhorter, promettre, avertir, consoler.", "Ésaïe 55:11"),
  d(11, "theologie-biblique", "theologie", "Théologie biblique", "Étude du développement progressif de la révélation à travers l’histoire du salut, livre après livre.", "Hébreux 1:1-2", ["2914cda6-6471-57cb-a413-7a22c8d24230"]),
  d(12, "theologie-systematique", "theologie", "Théologie systématique", "Organisation de l’enseignement de toute l’Écriture par grands thèmes doctrinaux.", "Actes 20:27", ["ffa01920-cb71-545e-9294-d61d6cdf93ea", "f28addc3-ffb4-5ca6-8fbe-f5d3b9dc4887", "57e5cfe3-fd8a-5545-82ec-d8bff716ea42", "e428a6cf-33e7-51ed-9a43-02c20c0cc48c"]),
  d(13, "theologie-dogmatique", "theologie", "Théologie dogmatique", "Exposé ordonné des doctrines que l’Église confesse comme vérités de la foi.", "Jude 1:3", ["2e779e80-e8d0-5db7-a075-3734e2b6981f", "050290e8-6db6-5d32-a6c6-664c4d829ef6", "d6cbc512-29e9-50a5-83e5-ef45a5b85e4a"]),
  d(14, "theologie-historique", "theologie", "Théologie historique", "Étude de la manière dont l’Église a compris et formulé la doctrine au fil des siècles.", "Hébreux 13:7", ["09cb0704-f671-5d26-a4c1-d4560effa3d3", "91040f41-1a67-5387-b489-b8d1b8ac7971", "86412d99-43c3-5d80-b669-5e9bbb86256a"]),
  d(15, "christologie", "theologie", "Christologie", "Étude de la personne et de l’œuvre de Jésus-Christ, vrai Dieu et vrai homme.", "Matthieu 16:15-16", ["d87e4381-60e0-52d6-b427-10833777f8b2", "6d134c17-ea08-5047-aae3-735b721701bd"]),
  d(16, "pneumatologie", "theologie", "Pneumatologie", "Étude de la personne et de l’œuvre du Saint-Esprit.", "Jean 14:26", ["b35cc87c-3c9f-5674-b264-1ea900092908"]),
  d(17, "soteriologie", "theologie", "Sotériologie", "Étude du salut : grâce, foi, rédemption, justification et sanctification.", "Éphésiens 2:8", ["6b4eb936-6bee-5a3a-a404-5bdf4f8aeab4"]),
  d(18, "eschatologie", "theologie", "Eschatologie", "Étude des derniers temps : retour de Christ, résurrection, jugement et éternité.", "1 Thessaloniciens 4:16", ["693cd12a-f8f2-5c60-a3fd-4f2d7ce8f456"]),
  d(19, "ecclesiologie", "theologie", "Ecclésiologie", "Étude de l’Église : nature, mission, ministères, ordonnances et gouvernement.", "Matthieu 16:18", ["1dab6b15-5899-597f-bdae-92f2627376a9"]),
  d(20, "angelologie", "theologie", "Angélologie", "Étude des anges : leur nature, leur rôle et leur ministère selon l’Écriture.", "Hébreux 1:14", ["58094086-020d-5cf1-947c-f32568a6f7de"]),
  d(21, "demonologie", "theologie", "Démonologie", "Étude biblique de Satan, des démons et de la victoire de Christ sur eux.", "1 Jean 3:8", ["55714b09-0ab0-554a-8edd-4faa59a7d87a"]),
  d(22, "anthropologie", "theologie", "Anthropologie biblique", "Étude de l’homme selon la Bible : création à l’image de Dieu, chute et restauration.", "Genèse 1:27", ["5b40e21b-9278-5f4b-86f7-ef74b2470363", "20f8aeaa-6fd8-5fb9-bba2-2f4dbcda42b7"]),
  d(23, "homiletique", "predication", "Homilétique", "Art de préparer et de prêcher un message biblique fidèle et clair.", "2 Timothée 4:2", ["c38ff2a9-6608-50bb-992e-880764e9506f"]),
  d(24, "didactique", "predication", "Didactique biblique", "Méthodes pour enseigner la Bible de façon efficace selon le public.", "Matthieu 28:20", ["0b795cf6-e5f0-5c68-9a36-010e0bfc3711", "30e2d37e-572a-5db0-91de-856e1642460d", "d0623b05-8c48-5650-ade6-9d54a0500e98"]),
  d(25, "catechese", "predication", "Catéchèse", "Instruction organisée des croyants dans les fondements de la foi.", "Luc 1:4", ["4fd96151-3518-5c1a-92c0-78198ff9b818"]),
  d(26, "rhetorique", "predication", "Rhétorique biblique", "Étude de la composition et des procédés littéraires par lesquels les auteurs bibliques persuadent.", "Actes 17:22", ["0b50e104-56b8-58f5-9d2c-c00c6e1d1909"]),
  d(27, "apologetique", "predication", "Apologétique", "Défense raisonnée de la foi chrétienne face aux questions et objections.", "1 Pierre 3:15", ["95fe3515-27fb-55bf-9665-8fde060da6ff", "23e3ae8a-d966-58fb-9d0e-f0f8701fc9f9", "264077f3-d562-5ea1-9027-56d8cb896ae8"]),
  d(28, "parenese", "predication", "Parénèse", "Exhortation morale et pratique adressée aux croyants pour une vie digne de l’Évangile.", "Romains 12:1", ["10486836-130b-55b7-b300-a26ff1e5b73c"]),
  d(29, "typologie", "predication", "Typologie biblique", "Étude des personnes, événements et institutions de l’Ancien Testament qui préfigurent Christ.", "1 Corinthiens 10:11", ["4afcbc38-3d84-5693-a830-cfc051f6fad6"]),
  d(30, "archeologie", "histoire", "Archéologie biblique", "Étude des vestiges matériels qui éclairent le monde et les récits de la Bible.", "Josué 4:7", ["8af86935-d9e8-543a-8b8b-54fa18f72835", "fa4560e2-d41e-5ec1-b026-1d2ffed21462", "e36c59ed-fdf7-59e2-983a-3842c9a536b4"]),
  d(31, "geographie", "histoire", "Géographie biblique", "Étude des lieux, régions, routes et reliefs des terres bibliques.", "Deutéronome 8:7", ["836db8f5-c2c2-5661-892d-8a39cfe16381"]),
  d(32, "chronologie", "histoire", "Chronologie biblique", "Établissement de l’ordre et de la datation des événements bibliques.", "Galates 4:4", ["1ebab199-ea2a-5e89-8a96-8a85333abd94"]),
  d(33, "histoire", "histoire", "Histoire biblique", "Récit suivi de l’histoire d’Israël, de Jésus et de l’Église primitive.", "Romains 15:4", ["78fc4fee-7aa6-5d2c-8174-6131c3aff328", "f4231480-38b0-5fd0-bedd-580702948784"]),
  d(34, "critique-historique", "histoire", "Critique historique", "Examen du contexte, des sources et de la composition des textes bibliques.", "Luc 1:3", ["0ca70f80-f422-5f5b-b0a5-53c54b06c8bf"]),
  d(35, "sociologie", "histoire", "Sociologie biblique", "Étude des structures sociales, familles, coutumes et cultures du monde biblique.", "Ruth 4:7", ["e8c77c0b-a23c-588d-8e71-bd859a2df6d7"]),
];

export const disciplineBySlug = (slug: string) => DISCIPLINES.find((x) => x.slug === slug);
export const disciplinesOf = (pillar: PillarId) => DISCIPLINES.filter((x) => x.pillar === pillar);
export const isPillar = (v: string): v is PillarId => (PILLARS as string[]).includes(v);
