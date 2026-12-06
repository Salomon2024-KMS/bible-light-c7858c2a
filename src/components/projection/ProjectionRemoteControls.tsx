import { useEffect, useState, type ReactNode } from "react";
import { useNavigate, Link } from "@tanstack/react-router";
import { Copy, LogIn, QrCode, Share2, Square, Radio, LoaderCircle, Settings } from "lucide-react";
import { Popover, PopoverContent, PopoverTrigger } from "@/components/ui/popover";
import QRCode from "qrcode";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { Switch } from "@/components/ui/switch";
import {
  Dialog,
  DialogContent,
  DialogDescription,
  DialogHeader,
  DialogTitle,
} from "@/components/ui/dialog";
import { useI18n } from "@/i18n/I18nProvider";
import { projectionShareUrl, readRemoteProjection } from "@/lib/projection-remote";
import type { useRemoteProjection } from "@/hooks/useRemoteProjection";
import type { ProjectionFrame } from "@/lib/projection-sync";
import { projectionAppUrl, projectionJoinKey } from "@/lib/projection-links";

export function ProjectionRemoteControls({
  remote,
  frame,
  signedIn,
  auto,
  onAuto,
  returnTo,
  resumeShare,
  settingsContent,
}: {
  remote: ReturnType<typeof useRemoteProjection>;
  frame: ProjectionFrame;
  signedIn: boolean;
  auto: boolean;
  onAuto: (enabled: boolean) => void;
  returnTo: string;
  resumeShare: boolean;
  settingsContent: ReactNode;
}) {
  const { t } = useI18n();
  const navigate = useNavigate();
  const [shareOpen, setShareOpen] = useState(resumeShare);
  const [joinOpen, setJoinOpen] = useState(false);
  const [code, setCode] = useState("");
  const [joinBusy, setJoinBusy] = useState(false);
  const [joinError, setJoinError] = useState(false);
  const [copied, setCopied] = useState(false);
  const [copyError, setCopyError] = useState(false);
  const [qr, setQr] = useState("");
  const localBackground = frame.settings.bgId.startsWith("custom-");
  const url = remote.session ? projectionShareUrl(remote.session.viewerId) : "";
  useEffect(() => {
    let active = true;
    setQr("");
    setCopied(false);
    setCopyError(false);
    if (url)
      void QRCode.toDataURL(url, { width: 200, margin: 2 })
        .then((image) => {
          if (active) setQr(image);
        })
        .catch(() => {});
    return () => {
      active = false;
    };
  }, [url]);
  const join = async () => {
    if (!code.trim() || joinBusy) return;
    setJoinBusy(true);
    setJoinError(false);
    try {
      const key = projectionJoinKey(code);
      if (!key) {
        setJoinError(true);
        return;
      }
      const result = await readRemoteProjection(key);
      if (result?.status !== "live") {
        setJoinError(true);
        return;
      }
      await navigate({ to: "/projection/watch", search: { remote: result.viewerId } });
    } catch {
      setJoinError(true);
    } finally {
      setJoinBusy(false);
    }
  };
  return (
    <>
      <Popover>
        <PopoverTrigger asChild>
          <Button
            variant="outline"
            size="icon"
            className="size-9 shrink-0"
            title={t("projection.connectionSettings")}
            aria-label={t("projection.connectionSettings")}
          >
            <Settings />
          </Button>
        </PopoverTrigger>
        <PopoverContent align="end" className="max-h-[85dvh] w-64 space-y-2 overflow-y-auto p-2">
          <p className="px-2 py-1 text-sm font-semibold">{t("projection.connectionSettings")}</p>
          <Button
            size="sm"
            className="w-full justify-start"
            variant="ghost"
            onClick={() => setShareOpen(true)}
          >
            <Share2 />
            {t("projection.remoteShare")}
          </Button>
          <Button
            size="sm"
            className="w-full justify-start"
            variant="ghost"
            onClick={() => setJoinOpen(true)}
          >
            <LogIn />
            {t("projection.remoteJoin")}
          </Button>
          {settingsContent}
          {remote.session && (
            <p className="px-2 text-xs" role="status">
              {t(remote.online ? "projection.remoteLive" : "projection.remoteRetry")}
            </p>
          )}
        </PopoverContent>
      </Popover>
      <Dialog open={shareOpen} onOpenChange={setShareOpen}>
        <DialogContent className="max-h-[90dvh] w-[calc(100%-2rem)] overflow-y-auto">
          <DialogHeader>
            <DialogTitle>{t("projection.remoteShare")}</DialogTitle>
            <DialogDescription>{t("projection.remoteAccess")}</DialogDescription>
          </DialogHeader>
          {!signedIn ? (
            <Button asChild>
              <Link to="/auth" search={{ redirect: returnTo }}>
                <LogIn />
                {t("projection.remoteSignIn")}
              </Link>
            </Button>
          ) : !remote.session ? (
            <Button
              disabled={remote.busy || !frame.text || localBackground}
              onClick={() => void remote.start(frame)}
            >
              {remote.busy ? <LoaderCircle className="animate-spin" /> : <Radio />}
              {t("projection.remoteStart")}
            </Button>
          ) : (
            <>
              <p className="text-center text-2xl font-semibold">{remote.session.code}</p>
              {qr && (
                <img
                  src={qr}
                  width={200}
                  height={200}
                  className="mx-auto"
                  alt={t("projection.remoteQr")}
                />
              )}
              <label className="grid gap-2 text-sm">
                {t("projection.remoteLink")}
                <Input value={url} readOnly onFocus={(event) => event.target.select()} />
              </label>
              <label className="grid gap-2 text-sm">
                {t("projection.remoteAppLink")}
                <Input
                  value={projectionAppUrl(remote.session.viewerId)}
                  readOnly
                  onFocus={(event) => event.target.select()}
                />
              </label>
              <Button
                variant="secondary"
                onClick={() => {
                  void navigator.clipboard
                    .writeText(url)
                    .then(() => {
                      setCopied(true);
                      setCopyError(false);
                    })
                    .catch(() => {
                      setCopied(false);
                      setCopyError(true);
                    });
                }}
              >
                <Copy />
                {t(copied ? "projection.remoteCopied" : "projection.remoteCopy")}
              </Button>
              {copyError && (
                <p className="text-sm text-destructive" role="alert">
                  {t("projection.remoteCopyError")}
                </p>
              )}
              <label className="flex items-center justify-between gap-3 text-sm">
                {t("projection.remoteAuto")}
                <Switch checked={auto} onCheckedChange={onAuto} />
              </label>
              <p className="text-xs text-muted-foreground">{t("projection.remoteExpires")}</p>
              <Button
                variant="destructive"
                disabled={remote.busy}
                onClick={() => void remote.stop()}
              >
                <Square />
                {t("projection.remoteStop")}
              </Button>
            </>
          )}
          {localBackground && (
            <p role="status" className="text-sm text-destructive">
              {t("projection.localBackgroundOnly")}
            </p>
          )}
          {remote.error && (
            <p className="text-sm text-destructive" role="alert">
              {t("projection.remoteError")}
            </p>
          )}
        </DialogContent>
      </Dialog>
      <Dialog open={joinOpen} onOpenChange={setJoinOpen}>
        <DialogContent className="w-[calc(100%-2rem)]">
          <DialogHeader>
            <DialogTitle>{t("projection.remoteJoin")}</DialogTitle>
            <DialogDescription>{t("projection.remoteCodeLabel")}</DialogDescription>
          </DialogHeader>
          <form
            className="grid gap-4"
            onSubmit={(event) => {
              event.preventDefault();
              void join();
            }}
          >
            <label className="grid gap-2 text-sm">
              {t("projection.remoteCodeLabel")}
              <Input
                autoComplete="off"
                maxLength={300}
                value={code}
                onChange={(event) => {
                  setCode(event.target.value);
                  setJoinError(false);
                }}
                placeholder={t("projection.remoteCodeExample")}
              />
            </label>
            <Button disabled={joinBusy || !code.trim()} type="submit">
              {joinBusy ? <LoaderCircle className="animate-spin" /> : <QrCode />}
              {t("projection.remoteJoin")}
            </Button>
            {joinError && (
              <p className="text-sm text-destructive" role="alert">
                {t("projection.remoteInvalid")}
              </p>
            )}
          </form>
        </DialogContent>
      </Dialog>
    </>
  );
}
