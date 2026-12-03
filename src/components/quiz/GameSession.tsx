import { useState } from "react";
import { CheckCircle2, Flame, RotateCcw, Sparkles, Trophy, XCircle } from "lucide-react";
import { useI18n } from "@/i18n/I18nProvider";
import {
  computeRoundPoints,
  isAnswerCorrect,
  type GameQuestion,
} from "@/lib/bible-games-engine";

interface GameSessionProps {
  title: string;
  questions: GameQuestion[];
  sourceNote?: string;
  onFinish: (result: { score: number; total: number; bestStreak: number }) => {
    pointsEarned: number;
    isNewRecord: boolean;
  };
  onReplay: () => void;
  onExit: () => void;
}

export function GameSession({
  title,
  questions,
  sourceNote,
  onFinish,
  onReplay,
  onExit,
}: GameSessionProps) {
  const { t } = useI18n();
  const [index, setIndex] = useState(0);
  const [selected, setSelected] = useState<number | null>(null);
  const [picks, setPicks] = useState<number[]>([]);
  const [score, setScore] = useState(0);
  const [streak, setStreak] = useState(0);
  const [bestStreak, setBestStreak] = useState(0);
  const [reveal, setReveal] = useState<number | null>(null);
  const [summary, setSummary] = useState<{ pointsEarned: number; isNewRecord: boolean } | null>(null);

  const current = questions[index];
  const done = index >= questions.length;

  const choose = (choiceIndex: number) => {
    if (!current || selected !== null) return;
    const right = isAnswerCorrect(current, choiceIndex);
    const nextScore = right ? score + 1 : score;
    const nextStreak = right ? streak + 1 : 0;
    const nextBest = Math.max(bestStreak, nextStreak);
    setSelected(choiceIndex);
    setScore(nextScore);
    setStreak(nextStreak);
    setBestStreak(nextBest);
    setPicks((prev) => [...prev, choiceIndex]);
  };

  const next = () => {
    if (index + 1 >= questions.length) {
      const res = onFinish({ score, total: questions.length, bestStreak });
      setSummary(res);
    }
    setSelected(null);
    setIndex((i) => i + 1);
  };

  if (done) {
    const pct = questions.length > 0 ? Math.round((score / questions.length) * 100) : 0;
    const pts = summary?.pointsEarned ?? computeRoundPoints(score, bestStreak);
    return (
      <div className="space-y-4">
        <div className="card-premium surface-dawn space-y-3 p-5 text-center">
          <div className="mx-auto flex h-12 w-12 items-center justify-center rounded-full bg-primary/15 text-gold">
            <Trophy className="h-6 w-6" />
          </div>
          <p className="text-xs font-medium uppercase tracking-wider text-muted-foreground">{title}</p>
          <p className="font-display text-4xl font-bold text-gold">
            {score} / {questions.length}
          </p>
          <p className="text-sm text-muted-foreground">
            {pct}% · +{pts} {t("games.pts")}
            {bestStreak >= 2 ? ` · ${t("games.streak")} ×${bestStreak}` : ""}
          </p>
          {summary?.isNewRecord && (
            <p className="inline-flex items-center gap-1.5 rounded-full bg-primary/15 px-3 py-1 text-xs font-semibold text-primary">
              <Sparkles className="h-3.5 w-3.5" />
              {t("games.new_record")}
            </p>
          )}
          <div className="flex flex-wrap justify-center gap-2 pt-2">
            <button type="button" onClick={onReplay} className="inline-flex items-center gap-1.5 rounded-full bg-primary px-4 py-2 text-sm font-medium text-primary-foreground">
              <RotateCcw className="h-4 w-4" />
              {t("quiz.again")}
            </button>
            <button type="button" onClick={onExit} className="rounded-full border border-border px-4 py-2 text-sm font-medium">
              {t("games.back_hub")}
            </button>
          </div>
        </div>

        <div className="space-y-2">
          {questions.map((qq, n) => {
            const good = isAnswerCorrect(qq, picks[n] ?? -1);
            const rightText = (qq.answers ?? [qq.answer]).map((a) => qq.options[a]).join(" / ");
            return (
              <button
                key={qq.id}
                type="button"
                onClick={() => setReveal(reveal === n ? null : n)}
                className={`block w-full rounded-xl border p-3 text-left text-sm ${good ? "border-primary/50 bg-card" : "border-destructive/50 bg-card"}`}
              >
                <div className="flex items-center justify-between gap-2">
                  <span className={`inline-flex items-center gap-1 text-xs font-semibold ${good ? "text-primary" : "text-destructive"}`}>
                    {good ? <CheckCircle2 className="h-3.5 w-3.5" /> : <XCircle className="h-3.5 w-3.5" />}
                    {good ? t("acad.correct") : t("acad.wrong")}
                  </span>
                  {qq.ref && <span className="text-[11px] text-muted-foreground">{qq.ref}</span>}
                </div>
                <p className="mt-1 leading-snug">{qq.prompt}</p>
                {reveal === n && (
                  <div className="mt-2 space-y-1 border-t border-border/60 pt-2 text-xs">
                    <p className="font-semibold text-gold">{t("acad.answer")} : {rightText}</p>
                    {qq.explanation && <p className="whitespace-pre-line text-muted-foreground">{qq.explanation}</p>}
                  </div>
                )}
              </button>
            );
          })}
        </div>
      </div>
    );
  }

  if (!current) return null;

  const answered = selected !== null;
  const isRight = answered && isAnswerCorrect(current, selected);
  const progressPct = Math.round(((index + (answered ? 1 : 0)) / questions.length) * 100);

  return (
    <div className="space-y-4">
      <div className="space-y-2">
        <div className="flex items-center justify-between text-xs text-muted-foreground">
          <span className="font-medium text-foreground">{title}</span>
          <span className="inline-flex items-center gap-2">
            {streak >= 2 && (
              <span className="inline-flex items-center gap-0.5 font-semibold text-gold">
                <Flame className="h-3.5 w-3.5" />×{streak}
              </span>
            )}
            <span>{index + 1} / {questions.length}</span>
          </span>
        </div>
        <div className="h-1.5 w-full overflow-hidden rounded-full bg-muted">
          <div className="h-full rounded-full bg-primary transition-all duration-300" style={{ width: `${progressPct}%` }} />
        </div>
      </div>

      {current.kind === "guessverse" ? (
        <div className="card-premium surface-dawn space-y-2 p-5">
          {current.ref && <p className="text-xs font-semibold uppercase tracking-wider text-gold">{current.ref}</p>}
          <p className="font-serif text-lg leading-relaxed">
            {current.verseBefore}{" "}
            <span className={`inline-block rounded-md border px-2 py-0.5 font-sans text-base font-semibold ${answered ? "border-primary bg-primary/15 text-primary" : "border-gold/60 bg-background text-gold"}`}>
              {answered ? current.options[current.answer] : "______"}
            </span>
            {current.verseAfter}
          </p>
        </div>
      ) : (
        <div className="card-premium p-5">
          <p className="text-base font-semibold leading-relaxed">{current.prompt}</p>
        </div>
      )}

      <div className={current.kind === "truefalse" ? "grid grid-cols-2 gap-3" : "space-y-2"}>
        {current.options.map((opt, idx) => {
          const correctOpt = isAnswerCorrect(current, idx);
          let stateClass = "border-border bg-card hover:border-gold";
          if (answered) {
            if (correctOpt) stateClass = "border-primary bg-primary/15 text-foreground font-semibold";
            else if (selected === idx) stateClass = "border-destructive bg-destructive/15 text-foreground";
            else stateClass = "border-border/50 bg-card/60 text-muted-foreground";
          }
          return (
            <button
              key={idx}
              type="button"
              disabled={answered}
              onClick={() => choose(idx)}
              className={`block w-full rounded-xl border px-4 py-3.5 text-sm transition-colors ${current.kind === "truefalse" ? "text-center font-display text-lg font-semibold" : "text-left"} ${stateClass}`}
            >
              {opt}
            </button>
          );
        })}
      </div>

      {answered && (
        <div className={`space-y-2 rounded-xl border p-4 text-sm ${isRight ? "border-primary/60 bg-primary/10" : "border-destructive/60 bg-destructive/10"}`}>
          <div className="flex items-center justify-between gap-2">
            <span className={`inline-flex items-center gap-1.5 font-semibold ${isRight ? "text-primary" : "text-destructive"}`}>
              {isRight ? <CheckCircle2 className="h-4 w-4" /> : <XCircle className="h-4 w-4" />}
              {isRight ? t("acad.correct") : t("acad.wrong")}
            </span>
            {current.ref && <span className="text-xs font-medium text-gold">{current.ref}</span>}
          </div>
          {current.explanation && <p className="text-xs leading-relaxed text-foreground/90">{current.explanation}</p>}
          <div className="pt-1">
            <button type="button" onClick={next} className="w-full rounded-full bg-primary px-4 py-2.5 text-sm font-medium text-primary-foreground">
              {index + 1 >= questions.length ? t("games.see_results") : t("quiz.next")}
            </button>
          </div>
        </div>
      )}

      <div className="flex items-center justify-between pt-1">
        <button type="button" onClick={onExit} className="text-xs text-muted-foreground underline-offset-4 hover:underline">
          {t("games.back_hub")}
        </button>
        {sourceNote && <p className="text-[11px] text-muted-foreground">{sourceNote}</p>}
      </div>
    </div>
  );
}