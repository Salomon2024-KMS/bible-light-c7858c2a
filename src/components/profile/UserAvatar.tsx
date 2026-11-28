import { UserRound } from "lucide-react";

/** Modern circular user avatar: displays the user's photo when available, or a sleek silhouette placeholder. */
export function UserAvatar({
  src,
  size = "sm",
}: {
  src?: string | null | undefined;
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

  if (src) {
    return (
      <img
        src={src}
        alt=""
        referrerPolicy="no-referrer"
        className={`${dims} shrink-0 rounded-full object-cover ring-2 ring-gold/30`}
      />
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