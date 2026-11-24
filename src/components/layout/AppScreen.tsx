import type { ReactNode } from "react";

/** Standard mobile screen frame: title block, scrollable body, room for the tab bar. */
export function AppScreen({
  title,
  subtitle,
  action,
  children,
}: {
  title: string;
  subtitle?: string;
  action?: ReactNode;
  children: ReactNode;
}) {
  return (
    <div className="mx-auto w-full max-w-lg px-5 pb-28 pt-8">
      <header className="sticky top-0 z-30 -mx-5 bg-background px-5 py-3 grid grid-cols-[minmax(0,1fr)_auto] items-start gap-3">
        <div className="min-w-0">
          <h1 className="truncate font-display text-3xl font-semibold">{title}</h1>
          {subtitle ? (
            <p className="mt-1 text-sm text-muted-foreground">{subtitle}</p>
          ) : null}
        </div>
        {action}
      </header>
      <div className="mt-4 hairline-gold" />
      <div className="mt-6 space-y-4">{children}</div>
    </div>
  );
}

/** Placeholder block used while real Bible data and licences are not connected yet. */
export function PlaceholderCard({ label, text }: { label: string; text: string }) {
  return (
    <section className="card-premium p-5">
      <p className="text-xs font-semibold uppercase tracking-[0.18em] text-muted-foreground">
        {label}
      </p>
      <p className="mt-2 text-sm leading-relaxed text-muted-foreground">{text}</p>
    </section>
  );
}
