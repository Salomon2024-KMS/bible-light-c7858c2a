import { useEffect, useState } from "react";
import { createFileRoute } from "@tanstack/react-router";
import { ArrowLeft, BookOpen, CheckCircle2, Trophy, Users, XCircle } from "lucide-react";
import { AppScreen } from "@/components/layout/AppScreen";
import { Button } from "@/components/ui/button";
import { meta } from "@/components/layout/SignInGate";
import { useI18n } from "@/i18n/I18nProvider";
import { HERO_PROFILES, type HeroId } from "@/data/bible-games-data";
import { buildQuizRound, isQuizAnswerCorrect, QUIZ_CATEGORIES, type QuizCategory, type QuizQuestion } from "@/lib/quiz-rounds";

export const Route = createFileRoute("/quiz")({
  staticData: { sitemap: true },
  head: () => meta("Quiz biblique", "Grand Quiz de 450 questions, Vrai ou Faux, héros de la foi, livres et Évangiles : des défis bibliques en français avec réponses et explications."),
  component: QuizPage,
});

const ICONS = { mcreveil: Trophy, truefalse: CheckCircle2, heroes: Users, books: BookOpen, jesus: BookOpen };

function QuizPage() {
  const { t } = useI18n();
  const [cat, setCat] = useState<QuizCategory | null>(null);
  const [hero, setHero] = useState<HeroId>("jesus");
  const [qs, setQs] = useState<QuizQuestion[]>([]);
  const [i, setI] = useState(0);
  const [picks, setPicks] = useState<number[]>([]);
  const [selected, setSelected] = useState<number | null>(null);
  const [reveal, setReveal] = useState<number | null>(null);
  const [score, setScore] = useState(0);
  const q = qs[i];
  const done = cat !== null && qs.length > 0 && i >= qs.length;

  useEffect(() => {
    if (!done || !cat) return;
    try {
      const key = `bible-light.quiz.${cat}`;
      localStorage.setItem(key, String(Math.max(score, Number(localStorage.getItem(key) ?? 0))));
    } catch { /* The round stays playable when browser storage is unavailable. */ }
  }, [done, cat, score]);

  const start = (category: QuizCategory, chosenHero: HeroId = hero) => {
    setCat(category); setHero(chosenHero);
    setQs(buildQuizRound(category, chosenHero));
    setI(0); setScore(0); setPicks([]); setSelected(null); setReveal(null);
  };
  const exit = () => { setCat(null); setQs([]); setSelected(null); };
  const choose = (choice: number) => {
    if (!q || selected !== null) return;
    setSelected(choice);
    setPicks((prev) => [...prev, choice]);
    if (isQuizAnswerCorrect(q, choice)) setScore((s) => s + 1);
  };
  const title = cat ? t(`quiz.cat.${cat}`) : t("quiz.title");

  return (
    <AppScreen title={t("quiz.title")} subtitle={t("quiz.subtitle")}>
      {!cat ? (
        <div className="grid grid-cols-2 gap-3">
          {QUIZ_CATEGORIES.map((category) => {
            const Icon = ICONS[category];
            return (
              <Button key={category} variant="outline" onClick={() => category === "heroes" ? (setCat(category), setQs([])) : start(category)} className="surface-dawn h-auto min-h-24 justify-start whitespace-normal border-border p-4 text-left shadow-none">
                <Icon className="shrink-0 text-gold" />
                <span className="font-display text-base font-semibold">{t(`quiz.cat.${category}`)}</span>
              </Button>
            );
          })}
        </div>
      ) : cat === "heroes" && qs.length === 0 ? (
        <div className="space-y-4">
          <Button variant="ghost" onClick={exit}><ArrowLeft />{t("quiz.other")}</Button>
          <p className="font-semibold">{t("games.heroes_title")}</p>
          <div className="grid grid-cols-2 gap-3">
            {HERO_PROFILES.map((profile) => (
              <Button key={profile.id} variant="outline" className="h-auto min-h-16 whitespace-normal shadow-none" onClick={() => start("heroes", profile.id)}>{t(`quiz.hero.${profile.id}`)}</Button>
            ))}
          </div>
        </div>
      ) : done ? (
        <div className="space-y-4">
          <div className="space-y-3 py-3 text-center">
            <p className="font-display text-4xl text-gold">{score} / {qs.length}</p>
            <div className="flex flex-wrap justify-center gap-2">
              <Button onClick={() => start(cat)}>{t("quiz.again")}</Button>
              <Button variant="outline" onClick={exit}>{t("quiz.other")}</Button>
            </div>
          </div>
          {qs.map((question, n) => {
            const correct = isQuizAnswerCorrect(question, picks[n] ?? -1);
            return (
              <Button key={n} variant="outline" onClick={() => setReveal(reveal === n ? null : n)} className={`block h-auto w-full whitespace-normal p-3 text-left shadow-none ${correct ? "border-primary/60" : "border-destructive/60"}`}>
                <span className={`text-xs font-semibold ${correct ? "text-primary" : "text-destructive"}`}>{correct ? t("acad.correct") : t("acad.wrong")}</span>
                <span className="mt-1 block">{question.q}</span>
                {reveal === n && <span className="mt-2 block text-xs">
                  <span className="block font-semibold text-gold">{t("acad.answer")} : {question.answers.map((a) => question.options[a]).join(" / ")}</span>
                  {question.explanation && <span className="mt-1 block whitespace-pre-line text-muted-foreground">{question.explanation}</span>}
                </span>}
              </Button>
            );
          })}
        </div>
      ) : q ? (
        <div className="space-y-4">
          <div className="flex items-center justify-between gap-2">
            <Button variant="ghost" size="icon" onClick={exit} aria-label={t("quiz.other")} title={t("quiz.other")}><ArrowLeft /></Button>
            <p className="text-xs text-muted-foreground">{title} · {i + 1}/{qs.length}</p>
          </div>
          <p className="text-base font-semibold leading-relaxed">{q.q}</p>
          <div className={cat === "truefalse" ? "grid grid-cols-2 gap-3" : "space-y-2"}>
            {q.options.map((option, choice) => (
              <Button key={choice} variant="outline" disabled={selected !== null} onClick={() => choose(choice)} className={`h-auto min-h-12 w-full justify-start whitespace-normal px-4 py-3 text-left shadow-none disabled:opacity-100 ${selected !== null && isQuizAnswerCorrect(q, choice) ? "border-primary bg-primary/10" : selected === choice ? "border-destructive bg-destructive/10" : "border-border"}`}>
                {option}
              </Button>
            ))}
          </div>
          {selected !== null && (
            <div className="space-y-3 border-t border-border pt-4">
              <p className="flex items-center gap-2 font-semibold">
                {isQuizAnswerCorrect(q, selected) ? <CheckCircle2 className="size-4 text-primary" /> : <XCircle className="size-4 text-destructive" />}
                {t("acad.answer")} : {q.answers.map((a) => q.options[a]).join(" / ")}
              </p>
              {q.explanation && <p className="whitespace-pre-line text-sm text-muted-foreground">{q.explanation}</p>}
              <Button className="w-full" onClick={() => { setI((n) => n + 1); setSelected(null); }}>{i + 1 >= qs.length ? t("games.see_results") : t("quiz.next")}</Button>
            </div>
          )}
        </div>
      ) : null}
      <p className="pt-3 text-[11px] text-muted-foreground">{cat === "mcreveil" ? t("quiz.mcreveil.source") : cat === "jesus" ? t("quiz.gospels.source") : t("quiz.sources")}</p>
    </AppScreen>
  );
}
