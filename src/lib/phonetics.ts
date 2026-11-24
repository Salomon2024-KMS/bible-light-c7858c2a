// Convertit une translittération savante (hébreu/grec) en prononciation
// approximative écrite avec l'alphabet français, pour aider la lecture.
// Ex. : ʼĕlôhîym → « é-lo-him », agápē → « a-ga-pé ».

const CHAR_MAP: Record<string, string> = {
  "ʼ": "", "ʿ": "", "ʾ": "", "'": "", "`": "", "’": "",
  "ā": "a", "â": "a", "á": "a", "ă": "a", "à": "a",
  "ē": "é", "ê": "é", "é": "é", "ě": "é",
  "ĕ": "é", "ə": "é", "ᵉ": "é", "è": "é",
  "ī": "i", "î": "i", "í": "i", "ĭ": "i",
  "ō": "o", "ô": "o", "ó": "o", "ŏ": "o",
  "ū": "ou", "û": "ou", "ú": "ou",
  "ḥ": "kh", "ḫ": "kh",
  "ṭ": "t", "ṣ": "s", "ś": "s", "š": "ch",
  "ẓ": "ts", "ḏ": "d", "ḡ": "g", "ḇ": "v", "ḵ": "kh", "p̄": "f",
  "ü": "u", "ë": "é", "ï": "i", "ö": "o",
};

export function frenchPhonetic(translit: string | null | undefined): string | null {
  if (!translit) return null;
  let s = translit.toLowerCase().trim();

  // Caractère par caractère (diacritiques et signes spéciaux)
  s = Array.from(s).map((c) => CHAR_MAP[c] ?? c).join("");

  // Groupes de lettres — l'ordre compte
  const groups: Array<[string, string]> = [
    ["sh", "§"],       // placeholder pour ne pas le confondre avec ch
    ["sch", "§"],
    ["tsh", "ts"],
    ["ch", "kh"],      // hébreu ḥet / grec khi
    ["th", "t"],       // grec thêta
    ["ph", "f"],       // grec phi
    ["rh", "r"],
    ["dh", "d"],
    ["bh", "b"],
    ["gh", "g"],
    ["ay", "aï"],
    ["ey", "éï"],
    ["oy", "oï"],
    ["uy", "oui"],
  ];
  for (const [from, to] of groups) s = s.split(from).join(to);
  s = s.split("§").join("ch");

  // Lettres simples restantes
  s = s.split("y").join("i");
  s = s.split("w").join("ou");
  s = s.split("x").join("ks");

  // Nettoyage : tirets/espaces normalisés, doublons de voyelles identiques
  s = s.replace(/[^a-zàâäéèêëîïôöùûüçkh-]+/g, "");
  s = s.replace(/-+/g, "-").replace(/^-|-$/g, "");
  if (!s) return null;

  return s.charAt(0).toUpperCase() + s.slice(1);
}
