import { useEffect, useMemo, useState } from "react";
import { createFileRoute, Link } from "@tanstack/react-router";
import { useServerFn } from "@tanstack/react-start";
import { Lock, Star, Trophy, ShieldAlert } from "lucide-react";
import { AppScreen } from "@/components/layout/AppScreen";
import { meta } from "@/components/layout/SignInGate";
import { useI18n } from "@/i18n/I18nProvider";
import type { TranslationKey } from "@/i18n/locales";
import { useAuth } from "@/hooks/useAuth";
import { supabase } from "@/integrations/supabase/client";
import data from "@/data/mcreveil-quiz.json";
import { LEVEL_SIZE, doneCount, isPass, key, merge, passed, unlocked, type Progress } from "@/lib/academy";
import { submitQuizAttempt } from "@/lib/quiz.functions";

export const Route = createFileRoute("/academie")({
  staticData: { sitemap: true },
  head: () => meta("Académie & Quiz — 450 défis bibliques", "15 parties, 5 niveaux chacune : progressez du débutant au Grand Maître avec 450 questions bibliques expliquées."),
  component: Academy,
});

type QQ = { q: string; options: string[]; answers: number[]; explanation: string; part: number; level: number };
const ALL = data as QQ[];
const LS = "bible-light.academy";
const POLES = [0, 1, 2];
const shuffle = <T,>(a: T[]) => [...a].sort(() => Math.random() - 0.5);

function Academy() {
  const { t } = useI18n();
  const { user } = useAuth();
  const submitAttempt = useServerFn(submitQuizAttempt);
  const [pr, setPr] = useState<Progress>({});
  const [play, setPlay] = useState<{ p: number; l: number; qs: QQ[]; rescue?: boolean } | null>(null);
  const [i, setI] = useState(0);
  const [picks, setPicks] = useState<number[]>([]);
  const [reveal, setReveal] = useState<number | null>(null);
  const [score, setScore] = useState(0);
  const [ad, setAd] = useState(false);

  useEffect(() => { try { setPr(JSON.parse(localStorage.getItem(LS) ?? "{}")); } catch { /* empty */ } }, []);
  useEffect(() => {
    if (!user) return;
    supabase.from("quiz_progress").select("data").eq("user_id", user.id).maybeSingle().then(({ data: row }) => {
      setPr((cur) => { const m = merge(cur, (row?.data as Progress) ?? {}); localStorage.setItem(LS, JSON.stringify(m)); return m; });
    });
  }, [user]);

  const save = (next: Progress) => {
    setPr(next);
    localStorage.setItem(LS, JSON.stringify(next));
  };
  const done = doneCount(pr);
  const pct = Math.round((done / 75) * 100);
  const lvl = (n: number) => t(`acad.lvl.${n}` as TranslationKey);

  const start = (p: number, l: number) => {
    setPlay({ p, l, qs: shuffle(ALL.filter((q) => q.part === p && q.level === l)) });
    setI(0); setScore(0); setPicks([]); setReveal(null);
  };
  const startRescue = () => {
    if (!play) return;
    const pool = ALL.filter((q) => q.part === play.p && q.level !== play.l);
    setPlay({ ...play, qs: shuffle(pool).slice(0, 2), rescue: true });
    setI(0); setScore(0); setPicks([]); setReveal(null);
  };

  const banner = !user && (
    <div className="card-premium mb-4 flex gap-3 border border-gold/50 p-4">
      <ShieldAlert className="h-5 w-5 shrink-0 text-gold" />
      <div className="text-sm">
        <p className="font-semibold">{t("acad.account.title")}</p>
        <p className="mt-1 text-muted-foreground">{t("acad.account.body")}</p>
        <Link to="/auth" className="mt-3 inline-block rounded-xl bg-gold px-4 py-2 text-xs font-semibold text-gold-foreground">{t("acad.account.cta")}</Link>
      </div>
    </div>
  );

  if (play) {
    const q = play.qs[i];
    if (!q) {
      const total = play.qs.length;
      const ok = play.rescue ? score === total : isPass(score, total);
      return (
        <AppScreen title={t("acad.title")} subtitle={t(`acad.part.${play.p}` as TranslationKey)}>
          {banner}
          <div className="card-premium p-6 text-center">
            <Trophy className="mx-auto h-10 w-10 text-gold" />
            <p className="mt-3 font-display text-3xl">{score} / {total}</p>
            <p className="mt-2 text-sm text-muted-foreground">{ok ? t("acad.win") : play.rescue ? t("acad.rescue.fail") : t("acad.fail")}</p>
            <div className="mt-5 text-left">
              <p className="mb-2 text-xs text-muted-foreground">{t("acad.review")}</p>
              {play.qs.map((qq, n) => {
                const good = qq.answers.includes(picks[n] ?? -1);
                return (
                  <button key={n} type="button" onClick={() => setReveal(reveal === n ? null : n)} className={`mb-2 block w-full rounded-xl border p-3 text-left text-sm ${good ? "border-primary/60" : "border-destructive/60"}`}>
                    <span className={`text-xs font-semibold ${good ? "text-primary" : "text-destructive"}`}>{good ? t("acad.correct") : t("acad.wrong")}</span>
                    <p className="mt-1">{qq.q}</p>
                    {reveal === n && (
                      <div className="mt-2 text-xs">
                        <p className="font-semibold text-gold">{t("acad.answer")} : {qq.answers.map((a) => qq.options[a]).join(" / ")}</p>
                        <p className="mt-1 whitespace-pre-line text-muted-foreground">{qq.explanation}</p>
                      </div>
                    )}
                  </button>
                );
              })}
            </div>
            <div className="mt-5 flex flex-col gap-2">
              {!ok && !play.rescue && (
                <button className="rounded-xl bg-gold px-4 py-3 text-sm font-semibold text-gold-foreground" onClick={() => startRescue()}>{t("acad.rescue")}</button>
              )}
              <button className="rounded-xl bg-primary px-4 py-3 text-sm font-semibold text-primary-foreground" onClick={() => start(play.p, play.l)}>{t("acad.retry")}</button>
              <button className="rounded-xl border px-4 py-3 text-sm" onClick={() => setPlay(null)}>{t("acad.back")}</button>
            </div>
          </div>
        </AppScreen>
      );
    }
    const pick = (k: number) => {
      const nextScore = score + (q.answers.includes(k) ? 1 : 0);
      const nextPicks = [...picks, k];
      setScore(nextScore);
      setPicks(nextPicks);
      setI(i + 1);
      if (i + 1 === play.qs.length) {
        if (user) {
          void submitAttempt({
            data: {
              part: play.p,
              level: play.l,
              rescue: !!play.rescue,
              answers: play.qs.map((qq, idx) => ({ q: qq.q, pick: nextPicks[idx] ?? -1 })),
            },
          })
            .then((res) => save(res.progress))
            .catch(() => undefined);
        } else {
          const total = play.qs.length;
          const ok = play.rescue ? nextScore === total : isPass(nextScore, total);
          if (ok && !passed(pr, play.p, play.l)) {
            const val = play.rescue ? Math.ceil(LEVEL_SIZE * 0.7) : nextScore;
            save({ ...pr, [key(play.p, play.l)]: Math.max(pr[key(play.p, play.l)] ?? 0, val) });
          } else if (!play.rescue && nextScore > (pr[key(play.p, play.l)] ?? 0)) {
            save({ ...pr, [key(play.p, play.l)]: nextScore });
          }
        }
      }
    };
    return (
      <AppScreen title={play.rescue ? t("acad.rescue") : `${t(`acad.part.${play.p}` as TranslationKey)}`} subtitle={`${lvl(play.l)} — ${i + 1} / ${play.qs.length}`}>
        <div className="mb-3 h-1.5 overflow-hidden rounded-full bg-muted"><div className="h-full bg-gold" style={{ width: `${(i / play.qs.length) * 100}%` }} /></div>
        <div key={i} className="card-premium p-5">
          <p className="font-display text-lg">{q.q}</p>
          <div className="mt-4 flex flex-col gap-2">
            {q.options.map((o, k) => (
              <button key={k} onClick={() => pick(k)} className="rounded-xl border p-3 text-left text-sm hover:border-gold">{o}</button>
            ))}
          </div>
        </div>
        <p className="mt-4 text-xs text-muted-foreground">{t("quiz.mcreveil.source")}</p>
      </AppScreen>
    );
  }

  return (
    <AppScreen title={t("acad.title")} subtitle={t("acad.subtitle")}>
      {banner}
      <div className="card-premium mb-6 p-5">
        <div className="flex items-baseline justify-between"><span className="font-display text-3xl text-gold">{pct} %</span><span className="text-sm text-muted-foreground">{done} / 75 {t("acad.levels")}</span></div>
        <div className="mt-3 h-2 overflow-hidden rounded-full bg-muted"><div className="h-full bg-gold" style={{ width: `${pct}%` }} /></div>
      </div>
      <div className="card-premium mb-6 border border-gold/50 p-5 text-center">
        <Trophy className="mx-auto h-8 w-8 text-gold" />
        <p className="mt-2 font-display text-lg">{t("acad.diploma.title")}</p>
        {done >= 75 ? (
          <>
            {user?.email ? <p className="mt-2 font-display text-2xl text-gold">{user.user_metadata?.["full_name"] ?? user.email}</p> : null}
            <p className="mt-2 text-sm text-muted-foreground">{t("acad.diploma.body")}</p>
            <button type="button" onClick={() => window.print()} className="mt-4 rounded-xl bg-gold px-4 py-2 text-xs font-semibold text-gold-foreground">{t("acad.diploma.print")}</button>
          </>
        ) : <p className="mt-2 text-sm text-muted-foreground">{t("acad.diploma.locked")}</p>}
      </div>
      {POLES.map((pole) => (
        <section key={pole} className="mb-6">
          <h2 className="font-display text-xl font-semibold">{t(`acad.pole.${pole}` as TranslationKey)}</h2>
          <div className="mt-3 flex flex-col gap-3">
            {[0, 1, 2, 3, 4].map((j) => {
              const p = pole * 5 + j;
              const n = [0, 1, 2, 3, 4].filter((l) => passed(pr, p, l)).length;
              return (
                <div key={p} className="card-premium p-4">
                  <div className="flex justify-between text-sm"><span className="font-semibold">{p + 1}. {t(`acad.part.${p}` as TranslationKey)}</span><span className="text-muted-foreground">{n * 20} %</span></div>
                  <div className="mt-3 grid grid-cols-5 gap-2">
                    {[0, 1, 2, 3, 4].map((l) => {
                      const open = unlocked(pr, p, l); const best = pr[key(p, l)] ?? 0;
                      return (
                        <button key={l} disabled={!open} onClick={() => start(p, l)} title={lvl(l)}
                          className={`flex flex-col items-center rounded-lg border p-2 text-xs ${passed(pr, p, l) ? "border-gold bg-gold/15" : open ? "" : "opacity-40"}`}>
                          {open ? <span className="font-semibold">{l + 1}</span> : <Lock className="h-3.5 w-3.5" />}
                          <span className="flex">{[0, 1, 2].map((s) => <Star key={s} className={`h-2.5 w-2.5 ${best >= [5, 6, 6][s]! && (s < 2 || best === 6) && passed(pr, p, l) && s <= (best === 6 ? 2 : 0) ? "fill-gold text-gold" : "text-muted-foreground"}`} />)}</span>
                        </button>
                      );
                    })}
                  </div>
                </div>
              );
            })}
          </div>
        </section>
      ))}
      <div className="card-premium p-4 text-xs text-muted-foreground">
        {[0, 1, 2, 3, 4].map((l) => <p key={l}>{t("acad.level")} {l + 1} — {lvl(l)}</p>)}
        <p className="mt-2">{t("acad.rule")}</p>
        <p className="mt-2">{t("quiz.mcreveil.source")}</p>
      </div>
    </AppScreen>
  );
}
