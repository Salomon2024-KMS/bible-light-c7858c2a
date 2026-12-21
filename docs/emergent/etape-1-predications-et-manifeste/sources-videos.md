# Toutes les sources de vidéos fournies par le propriétaire

Relevé du 21 décembre 2026. Le nombre indiqué est celui des vidéos visibles ce jour-là.

## Dr Myles Munroe
| Source | Adresse | Vidéos | Règle |
|---|---|---|---|
| PSF — « Prédications de Dr. Myles Munroe en anglais/français » | <https://youtube.com/playlist?list=PLa_GTJG37yEewogjqOeVtvYnNaMsn7kcJ> | 67 (61 actives) | déjà dans l'application |
| Real Edification — « Dr Myles Munroe » | <https://www.youtube.com/playlist?list=PLK4vI-LlxqLDQ1cxX7IWoSoKnPpc4_1fb> | 168 (162 actives) | tout prendre |
| Maryline Orcel — « Myles Munroe en français - predication » | <https://www.youtube.com/playlist?list=PLwp4cOuW36nSxXFfZhk5xwVt9PGFgs8P6> | 84 | tout prendre sauf extraits de moins d'une minute et doublons |

## Évangéliste Jacques Amessan
| Source | Adresse | Vidéos |
|---|---|---|
| La Maison de Sagesse et d'Adoration — vidéos | <https://www.youtube.com/@lamaisondesagesse/videos> | 446 |
| La Maison de Sagesse et d'Adoration — directs | <https://www.youtube.com/@lamaisondesagesse/streams> | 180 |
| JACQUES AMESSAN LIVE — chaîne | <https://www.youtube.com/@JACAMESSANLIVE> et <https://www.youtube.com/channel/UC-H5EQ30NTRRbCz-lG-VLXA> | 38 vidéos + 56 directs |
| Collectif Des Frères en Christ (C Frères C) | <https://www.youtube.com/@cfr%C3%A8resc/videos> | 33 |

Vidéos citées par le propriétaire pour contrôle (elles doivent être présentes) :
- « JÉSUS LE STOÏCIEN QUI A TOUCHÉ THÉOPHILE » (1 h 50) — <https://www.youtube.com/live/XS4Ih7phcHQ>
- « (1) LA PLACE DES LIVRES DANS LA CROISSANCE SPIRITUELLE ET SOCIALE » (1 h 37) — <https://youtu.be/lpUGgzW0n0s>

## Dr Athom's Mbuma
| Source | Adresse | Vidéos |
|---|---|---|
| Église Plénitude — « Prédications du pasteur Athoms Mbuma » | <https://www.youtube.com/playlist?list=PLxU_YB0r_HwqD4CoU6o7g_Gkqg2w9aqX4> | 17 |
| Phila-Cité d'Exaucement — « EXOUSIA » | <https://www.youtube.com/playlist?list=PL3h7YyLNi6CSb62DBaSh2n3JAKodV9Fku> | 10 |
| 33 liens transmis le 19 décembre | liste dans `catalogues/athoms-mbuma.md` (première source) | 32 retenus |
| Phila-Cité d'Exaucement — chaîne | <https://www.youtube.com/@phila_cite_dexaucement> | 650 vidéos + 1 572 directs |
| Phila CE — « Dr. Athom's Mbuma \| Prédications » | <https://www.youtube.com/playlist?list=PL3h7YyLNi6CRmjYi-ZjDnT-OltOzgBbmY> | 163 (148 actives) |

## Apôtre Michael Orokpo
| Source | Adresse | Vidéos | Langue |
|---|---|---|---|
| Les Généraux de Dieu — « Apostle Michael Orokpo » | <https://youtube.com/playlist?list=PLfg8BOfWWCzk65pku_g8kJ4dCIKaXtk7D> | 47 | français (doublage) — déjà dans l'application |
| PSF — « Pasteur Michael Orokpo » | <https://www.youtube.com/playlist?list=PLa_GTJG37yEeXpOY6aoGt4NY6nrvU8XFg> | 35 | français |
| Apostle Michael Orokpo Messages — chaîne | <https://www.youtube.com/channel/UCe9ZEVTQXBHv1t63eFEKRug> | 68 | anglais, sans piste française ni sous-titres |

## Pasteur Médard Dienda
Aucune vidéo fournie à ce jour. Il figure dans le Manifeste et dans « À propos de l'application ». Ne pas lui créer d'espace de prédications sans liens du propriétaire.

## Comment refaire un relevé
```sh
yt-dlp --flat-playlist -J "<adresse de la playlist ou de l'onglet /videos ou /streams>" > releve.json
```
Chaque entrée donne l'identifiant, le titre et la durée en secondes. Une entrée sans durée est une vidéo privée ou supprimée.
