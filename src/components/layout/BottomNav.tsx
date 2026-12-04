import { Link, useLocation } from "@tanstack/react-router";
import { BookOpen, Home, Library, GraduationCap, User } from "lucide-react";
import { useI18n } from "@/i18n/I18nProvider";
import type { TranslationKey } from "@/i18n/locales";

type NavItem = {
  to: "/" | "/bible" | "/recherche" | "/manuel" | "/etude" | "/profil";
  icon: typeof Home;
  key?: TranslationKey;
  label?: string;
  exact?: boolean;
};

const items: NavItem[] = [
  { to: "/bible", icon: BookOpen, key: "nav.bible" },
  { to: "/manuel", icon: Library, label: "Manuel" },
  { to: "/", icon: Home, key: "nav.home", exact: true },
  { to: "/etude", icon: GraduationCap, key: "nav.study" },
  { to: "/profil", icon: User, key: "nav.profile" },
];


export function BottomNav() {
  const { t } = useI18n();
  const location = useLocation();

  if (location.pathname === "/auth" || location.pathname === "/admin" || location.pathname === "/projection") return null;

  return (
    <nav className="fixed inset-x-0 bottom-0 z-40 border-t border-border bg-card/90 backdrop-blur-xl">
      <ul className="mx-auto grid max-w-lg grid-cols-5 px-1 pb-[env(safe-area-inset-bottom)]">
        {items.map(({ to, icon: Icon, key, label, exact }) => (
          <li key={to}>
            <Link
              to={to}
              activeOptions={{ exact: Boolean(exact) }}
              className="group flex flex-col items-center gap-1 py-2.5 text-muted-foreground transition-colors data-[status=active]:text-foreground"
            >
              <span className="relative grid h-9 w-9 shrink-0 place-items-center rounded-xl transition-all group-data-[status=active]:bg-accent group-data-[status=active]:shadow-gold">
                <Icon className="h-[18px] w-[18px]" strokeWidth={1.8} />
              </span>
              <span className="text-[10px] font-medium tracking-wide">{label ?? (key ? t(key) : "")}</span>
            </Link>
          </li>
        ))}
      </ul>
    </nav>
  );
}
