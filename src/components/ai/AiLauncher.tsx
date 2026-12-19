import { useEffect, useRef, useState } from "react";
import { useLocation, useNavigate } from "@tanstack/react-router";
import { motion, useDragControls } from "motion/react";
import logo from "@/assets/bible-light-logo.png.asset.json";
import { Button } from "@/components/ui/button";
import { useI18n } from "@/i18n/I18nProvider";
import { useAiLauncherEnabled } from "@/lib/ai-launcher-pref";

const STORAGE_KEY = "bible-light.ai-launcher-position";
const SIZE = 45;
const EDGE = 12;
const BOTTOM_NAV = 92;

type Position = { x: number; y: number };

function clampPosition(position: Position): Position {
  return {
    x: Math.min(Math.max(position.x, EDGE), Math.max(EDGE, window.innerWidth - SIZE - EDGE)),
    y: Math.min(Math.max(position.y, EDGE), Math.max(EDGE, window.innerHeight - SIZE - BOTTOM_NAV)),
  };
}

function defaultPosition(): Position {
  return clampPosition({ x: window.innerWidth - SIZE - 20, y: window.innerHeight - SIZE - 112 });
}

function snapToEdge(position: Position): Position {
  const right = Math.max(EDGE, window.innerWidth - SIZE - EDGE);
  return clampPosition({ ...position, x: position.x + SIZE / 2 < window.innerWidth / 2 ? EDGE : right });
}

export function AiLauncher() {
  const { t } = useI18n();
  const navigate = useNavigate();
  const location = useLocation();
  const dragControls = useDragControls();
  const moved = useRef(false);
  const [position, setPosition] = useState<Position | null>(null);
  const enabled = useAiLauncherEnabled();

  useEffect(() => {
    const saved = window.localStorage.getItem(STORAGE_KEY);
    try {
      const parsed = saved ? (JSON.parse(saved) as Position) : null;
      setPosition(parsed && Number.isFinite(parsed.x) && Number.isFinite(parsed.y) ? clampPosition(parsed) : defaultPosition());
    } catch {
      setPosition(defaultPosition());
    }

    const keepInView = () => setPosition((current) => current ? clampPosition(current) : defaultPosition());
    window.addEventListener("resize", keepInView);
    return () => window.removeEventListener("resize", keepInView);
  }, []);

  if (!enabled || !position || location.pathname.startsWith("/ia") || location.pathname === "/projection" || location.pathname === "/projection/studio" || location.pathname.startsWith("/live") || location.pathname.startsWith("/appels/") || location.pathname.startsWith("/communaute/")) return null;

  return (
    <motion.div
      drag
      dragControls={dragControls}
      dragMomentum={false}
      dragElastic={0}
      onDragStart={() => { moved.current = true; }}
      onDragEnd={(_, info) => {
        const next = snapToEdge({ x: position.x + info.offset.x, y: position.y + info.offset.y });
        setPosition(next);
        window.localStorage.setItem(STORAGE_KEY, JSON.stringify(next));
        window.setTimeout(() => { moved.current = false; }, 0);
      }}
      initial={false}
      animate={{ x: position.x, y: position.y }}
      transition={{ type: "spring", stiffness: 300, damping: 28 }}
      className="fixed left-0 top-0 z-50 touch-none"
    >
      <Button
        type="button"
        size="icon"
        aria-label={t("ai.launcher")}
        title={t("ai.launcher")}
        onPointerDown={() => { moved.current = false; }}
        onClick={() => {
          if (!moved.current) void navigate({ to: "/ia" });
        }}
        className="ai-live-launcher relative h-[45px] w-[45px] overflow-hidden rounded-full bg-primary p-1 text-primary-foreground shadow-lifted"
      >
        <img src={logo.url} alt="" className="h-full w-full rounded-full object-cover" draggable={false} />
        <span className="sr-only">{t("ai.launcher")}</span>
      </Button>
    </motion.div>
  );
}