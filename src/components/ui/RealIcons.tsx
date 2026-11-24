import bible from "@/assets/icons/bible.png";
import plan from "@/assets/icons/plan.png";
import globe from "@/assets/icons/globe.png";
import academy from "@/assets/icons/academy.png";
import dictionary from "@/assets/icons/dictionary.png";
import lamp from "@/assets/icons/lamp.png";
import commentary from "@/assets/icons/commentary.png";
import magnifier from "@/assets/icons/magnifier.png";
import names from "@/assets/icons/names.png";
import passage from "@/assets/icons/passage.png";
import people from "@/assets/icons/people.png";
import map from "@/assets/icons/map.png";
import hourglass from "@/assets/icons/hourglass.png";
import calendar from "@/assets/icons/calendar.png";
import templates from "@/assets/icons/templates.png";
import guide from "@/assets/icons/guide.png";
import journal from "@/assets/icons/journal.png";
import prayer from "@/assets/icons/prayer.png";
import trophy from "@/assets/icons/trophy.png";
import stats from "@/assets/icons/stats.png";
import offline from "@/assets/icons/offline.png";
import flame from "@/assets/icons/flame.png";
import clock from "@/assets/icons/clock.png";
import openbook from "@/assets/icons/openbook.png";
import ai from "@/assets/icons/ai.png";
import harp from "@/assets/icons/harp.png";
import song from "@/assets/icons/song.png";
import brainAsset from "@/assets/brain-memory.png.asset.json";

export type RealIcon = (p: { size?: number; className?: string }) => React.ReactElement;

/** Object-style illustrated icons (navy, gold, ivory) — no glow, no shadows. */
const make = (src: string): RealIcon =>
  function Icon({ size = 40, className = "" }) {
    return <img src={src} alt="" aria-hidden width={size} height={size} loading="lazy" decoding="async" draggable={false} className={`object-contain ${className}`} style={{ width: size, height: size }} />;
  };

export const RI = {
  bible: make(bible), plan: make(plan), globe: make(globe), academy: make(academy),
  dictionary: make(dictionary), lamp: make(lamp), commentary: make(commentary),
  magnifier: make(magnifier), names: make(names), passage: make(passage), people: make(people),
  map: make(map), hourglass: make(hourglass), calendar: make(calendar), templates: make(templates),
  guide: make(guide), journal: make(journal), prayer: make(prayer), trophy: make(trophy),
  stats: make(stats), offline: make(offline), flame: make(flame), clock: make(clock),
  openbook: make(openbook), ai: make(ai), harp: make(harp), song: make(song), brain: make(brainAsset.url),
};
