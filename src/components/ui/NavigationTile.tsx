import { Link, type LinkProps } from "@tanstack/react-router";
import type { ReactNode } from "react";

export type NavigationTileProps = {
  to: NonNullable<LinkProps["to"]>;
  icon: (props: { size?: number }) => ReactNode;
  title: string;
};

/** Shared square navigation for the home and study tools. */
export function NavigationTile({ to, icon: Icon, title }: NavigationTileProps) {
  return (
    <Link
      to={to}
      className="group flex min-w-0 flex-col items-center gap-2 rounded-lg text-foreground transition-transform active:scale-95 focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-ring focus-visible:ring-offset-2 focus-visible:ring-offset-background motion-reduce:transition-none"
    >
      <span aria-hidden="true" className="grid aspect-square w-full max-w-[88px] shrink-0 place-items-center rounded-2xl border border-border bg-card transition-colors group-hover:border-gold sm:max-w-24">
        <span className="grid aspect-square w-3/4 place-items-center rounded-full bg-secondary text-gold">
          <Icon size={34} />
        </span>
      </span>
      <span className="block min-h-10 w-full min-w-0 break-words text-center text-[13px] font-medium leading-5 tracking-normal">
        {title}
      </span>
    </Link>
  );
}