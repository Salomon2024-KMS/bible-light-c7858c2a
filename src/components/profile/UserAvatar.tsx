import { useState } from "react";
import { UserRound } from "lucide-react";

/** Modern circular user avatar: displays the user's photo when available, or a sleek silhouette placeholder. */
export function UserAvatar({
  src,
  size = "sm",
  name,
}: {
  src?: string | null | undefined;
  /** When given and no photo loads, shows a coloured initial like Google. */
  name?: string | undefined;
  size?: "sm" | "md" | "lg";
}) {
  const dims =
    size === "lg"
      ? "h-20 w-20"
      : size === "md"
        ? "h-12 w-12"
        : "h-9 w-9";
  const iconSize =
    size === "lg"
      ? "h-10 w-10"
      : size === "md"
        ? "h-6 w-6"
        : "h-[18px] w-[18px]";

  const [failed, setFailed] = useState<string | null>(null);
  if (src && failed !== src) {
    return (
      <img
        src={src}
        onError={() => setFailed(src)}
        alt=""
        referrerPolicy="no-referrer"
        className={`${dims} shrink-0 rounded-full object-cover ring-2 ring-gold/30`}
      />
    );
  }

  const initial = name?.trim().charAt(0).toUpperCase();
  if (name && initial) {
    let h = 0;
    for (const c of name) h = (h * 31 + c.charCodeAt(0)) % 360;
    return (
      <span aria-hidden="true" style={{ backgroundColor: `hsl(${h} 55% 42%)` }}
        className={`grid ${dims} shrink-0 place-items-center rounded-full font-semibold text-white ${size === "sm" ? "text-sm" : "text-lg"}`}>
        {initial}
      </span>
    );
  }

  return (
    <span
      aria-hidden="true"
      className={`grid ${dims} shrink-0 place-items-center rounded-full border border-border/80 bg-gradient-to-br from-secondary via-muted to-accent text-foreground/80 shadow-sm`}
    >
      <UserRound className={iconSize} strokeWidth={1.75} />
    </span>
  );
}