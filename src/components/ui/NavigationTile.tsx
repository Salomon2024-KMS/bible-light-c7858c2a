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
      className="group flex aspect-square min-w-0 flex-col items-center justify-center gap-2 rounded-lg border border-border bg-card px-2 py-2 text-card-foreground transition-colors hover:border-gold focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-ring focus-visible:ring-offset-2 focus-visible:ring-offset-background sm:gap-3 sm:px-3 motion-reduce:transition-none"
    >
      <span aria-hidden="true" className="medallion grid h-14 w-14 shrink-0 place-items-center rounded-full sm:h-16 sm:w-16">
        <Icon size={38} />
      </span>
      <span className="flex min-h-10 w-full items-center justify-center break-words text-center text-sm font-medium leading-5 tracking-normal">
        {title}
      </span>
    </Link>
  );
}