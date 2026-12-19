import { useEffect, useRef, useState } from "react";
import { createFileRoute } from "@tanstack/react-router";
import { ArrowLeft, BookOpen, CheckCircle2, Lock, Trophy, Users } from "lucide-react";
import { AppScreen } from "@/components/layout/AppScreen";
import { Button } from "@/components/ui/button";
import { meta } from "@/components/layout/SignInGate";
import { useI18n } from "@/i18n/I18nProvider";
import { HERO_PROFILES, type HeroId } from "@/data/bible-games-data";
import {
  buildQuizStage, isQuizAnswerCorrect, isStagePassed, QUIZ_CATEGORIES, quizStageCount, quizStageQuestions, recordStageScore,
  stageBest, stageCleared, stagePassMark, stageUnlocked, type QuizCategory, type QuizQuestion, type StageProgress,
} from "@/lib/quiz-rounds";

export const Route = createFileRoute("/quiz")({
  staticData: { sitemap: true },
  head: () => meta("Quiz biblique", "Grand Quiz de 450 questions, Vrai ou Faux, héros de la foi, livres et Évangiles : des défis bibliques en français avec réponses et explications."),
  component: QuizPage,
});

const STAGES_KEY = "bible-light.quiz-stages";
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
  const [stage, setStage] = useState<number | null>(null);
  const [progress, setProgress] = useState<StageProgress>({});
  const [heroPicked, setHeroPicked] = useState(false);
  const answerLocked = useRef(false);
  const q = qs[i];
  const done = cat !== null && qs.length > 0 && i >= qs.length;

  useEffect(() => {
    try { setProgress(JSON.parse(localStorage.getItem(STAGES_KEY) ?? "{}") as StageProgress); } catch { /* Progress starts empty when storage is unavailable. */ }
  }, []);

  useEffect(() => {
    if (!done || !cat || stage === null) return;
    setProgress((current) => {
      const next = recordStageScore(current, cat, hero, stage, score);
      try { localStorage.setItem(STAGES_KEY, JSON.stringify(next)); } catch { /* The stage stays playable when browser storage is unavailable. */ }
      return next;
    });
  }, [done, cat, hero, stage, score]);

  useEffect(() => {
    if (selected === null) return;
    const timer = window.setTimeout(() => {
      setI((n) => n + 1);
      setSelected(null);
      answerLocked.current = false;
    }, 300);
    return () => window.clearTimeout(timer);
  }, [selected]);

  const open = (category: QuizCategory) => { setCat(category); setHeroPicked(category !== "heroes"); setStage(null); setQs([]); };
  const start = (n: number, chosenHero: HeroId = hero) => {
    if (!cat) return;
    setStage(n);
    setQs(buildQuizStage(cat, chosenHero, n));
    answerLocked.current = false;
    setI(0); setScore(0); setPicks([]); setSelected(null); setReveal(null);
  };
  const toStages = () => { setStage(null); setQs([]); setSelected(null); answerLocked.current = false; };
  const exit = () => { setCat(null); toStages(); };
  const choose = (choice: number) => {
    if (!q || !cat || answerLocked.current) return;
    answerLocked.current = true;
    setSelected(choice);
    setPicks((prev) => [...prev, choice]);
    if (isQuizAnswerCorrect(q, choice)) setScore((s) => s + 1);
  };
  const stageCount = cat ? quizStageCount(cat, hero) : 0;
  const passedNow = done && isStagePassed(score, qs.length);
  const hasNext = stage !== null && stage + 1 < stageCount;
  const title = cat ? `${t(`quiz.cat.${cat}`)}${cat === "heroes" && heroPicked ? ` · ${t(`quiz.hero.${hero}`)}` : ""}` : t("quiz.title");

  return (
    <AppScreen title={t("quiz.title")} subtitle={t("quiz.subtitle")}>
      {!cat ? (
        <div className="grid grid-cols-2 gap-3">
          {QUIZ_CATEGORIES.map((category) => {
            const Icon = ICONS[category];
            return (
              <Button key={category} variant="outline" onClick={() => open(category)} className="surface-dawn h-auto min-h-24 justify-start whitespace-normal border-border p-4 text-left shadow-none">
                <Icon className="shrink-0 text-gold" />
                <span className="font-display text-base font-semibold">{t(`quiz.cat.${category}`)}</span>
              </Button>
            );
          })}
        </div>
      ) : !heroPicked ? (
        <div className="space-y-4">
          <Button variant="ghost" onClick={exit}><ArrowLeft />{t("quiz.other")}</Button>
          <p className="font-semibold">{t("games.heroes_title")}</p>
          <div className="grid grid-cols-2 gap-3">
            {HERO_PROFILES.map((profile) => (
              <Button key={profile.id} variant="outline" className="h-auto min-h-16 whitespace-normal shadow-none" onClick={() => { setHero(profile.id); setHeroPicked(true); }}>{t(`quiz.hero.${profile.id}`)}</Button>
            ))}
          </div>
        </div>
      ) : stage === null ? (
        <div className="space-y-4">
          <Button variant="ghost" onClick={cat === "heroes" ? () => setHeroPicked(false) : exit}><ArrowLeft />{cat === "heroes" ? t("games.heroes_title") : t("quiz.other")}</Button>
          <div>
            <p className="font-display text-lg font-semibold">{title}</p>
            <p className="text-sm text-muted-foreground">{t("quiz.stage.choose")}</p>
          </div>
          <div className="grid grid-cols-2 gap-3 sm:grid-cols-3">
            {Array.from({ length: stageCount }, (_, n) => {
              const total = quizStageQuestions(cat, hero, n).length;
              const openStage = stageUnlocked(progress, cat, hero, n);
              const cleared = stageCleared(progress, cat, hero, n);
              const best = stageBest(progress, cat, hero, n);
              return (
                <Button key={n} variant="outline" disabled={!openStage} aria-label={`${t("quiz.stage")} ${n + 1}${openStage ? "" : ` — ${t("quiz.stage.locked")}`}`} onClick={() => start(n)} className={`h-auto min-h-20 flex-col items-start gap-1 whitespace-normal p-3 text-left shadow-none ${cleared ? "border-primary/60" : "border-border"}`}>
                  <span className="flex w-full items-center justify-between gap-2 font-display text-base font-semibold">
                    {t("quiz.stage")} {n + 1}
                    {cleared ? <CheckCircle2 className="shrink-0 text-primary" /> : !openStage ? <Lock className="shrink-0 text-muted-foreground" /> : null}
                  </span>
                  <span className="text-xs text-muted-foreground">{openStage ? `${best} / ${total}` : t("quiz.stage.locked")}</span>
                </Button>
              );
            })}
          </div>
        </div>
      ) : done ? (
        <div className="space-y-4">
          <div className="space-y-3 py-3 text-center">
            <p className="text-xs text-muted-foreground">{title} · {t("quiz.stage")} {stage + 1}</p>
            <p className="font-display text-4xl text-gold">{score} / {qs.length}</p>
            <p className={`text-sm font-semibold ${passedNow ? "text-primary" : "text-destructive"}`}>
              {passedNow ? (hasNext ? t("quiz.stage.pass") : t("quiz.stage.all")) : t("quiz.stage.fail")}
            </p>
            {!passedNow && <p className="text-xs text-muted-foreground">{t("quiz.stage.need")} : {stagePassMark(qs.length)} / {qs.length}</p>}
            <div className="flex flex-wrap justify-center gap-2">
              {passedNow && hasNext && <Button onClick={() => start(stage + 1)}>{t("quiz.stage.next")}</Button>}
              <Button variant={passedNow && hasNext ? "outline" : "default"} onClick={() => start(stage)}>{t("quiz.stage.retry")}</Button>
              <Button variant="outline" onClick={toStages}>{t("quiz.stage.list")}</Button>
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
            <Button variant="ghost" size="icon" onClick={toStages} aria-label={t("quiz.stage.list")} title={t("quiz.stage.list")}><ArrowLeft /></Button>
            <p className="text-xs text-muted-foreground">{title} · {t("quiz.stage")} {stage + 1} · {i + 1}/{qs.length}</p>
          </div>
          <p className="text-base font-semibold leading-relaxed">{q.q}</p>
          <div className={cat === "truefalse" ? "grid grid-cols-2 gap-3" : "space-y-2"}>
            {q.options.map((option, choice) => (
              <Button key={choice} variant="outline" disabled={selected !== null} onClick={() => choose(choice)} className={`h-auto min-h-12 w-full justify-start whitespace-normal px-4 py-3 text-left shadow-none disabled:opacity-100 ${selected === choice ? "border-gold bg-gold/10" : "border-border"}`}>
                {option}
              </Button>
            ))}
          </div>
        </div>
      ) : null}
      <p className="pt-3 text-[11px] text-muted-foreground">{cat === "mcreveil" ? t("quiz.mcreveil.source") : cat === "jesus" ? t("quiz.gospels.source") : t("quiz.sources")}</p>
    </AppScreen>
  );
}
