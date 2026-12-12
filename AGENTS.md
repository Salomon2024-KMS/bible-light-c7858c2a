<!-- LOVABLE:BEGIN -->
> [!IMPORTANT]
> This project is connected to [Lovable](https://lovable.dev). Avoid rewriting
> published git history — force pushing, or rebasing/amending/squashing commits
> that are already pushed — as it rewrites history on Lovable's side and the
> user will likely lose their project history.
>
> Commits you push to the connected branch sync back to Lovable and show up in
> the editor, so keep the branch in a working state.

## What Lovable manages

Rules outside this block are the project's own. Change the pieces below in
Lovable, not by hand. With the [Lovable MCP](https://mcp.lovable.dev)
connected, `send_message` asks Lovable to do it; otherwise ask the user to
use the editor.

- **Database.** Do not add or edit `supabase/migrations/` or `drizzle/`.
  Ask Lovable to change the schema.
- **Generated files.** Do not edit a file whose header says it is automatically
  generated.
- **AI gateway.** Keep model calls on Lovable's gateway, and keep
  `LOVABLE_API_KEY` out of browser code.
- **Connectors.** Lovable provides native connectors. `list_connectors` shows
  which are enabled; `add_connector` only returns the dashboard link. When a
  connector is enabled, calls go through the connector gateway and need
  `LOVABLE_API_KEY`. When Lovable does not provide one, users can bring their
  own key and store it in Secrets.
- **Secrets.** Lovable manages them. Do not put secret values in the repo.
<!-- LOVABLE:END -->


## BIBLE LIGHT architecture rules
- Studio preparation and standby use the shared LiveBackgroundPicker dialog and existing projection catalog; visual selection stays separate from taking preparation live.
- Hymns and meditation claim the shared browser-safe music channel before playback or resume; ownership stops the previous engine and gates floating players and MediaSession updates, preventing overlapping music without coupling imports.
- Home and study tool links use the shared `NavigationTile` component with labels outside the bounded icon squares so medallions, compact spacing and focus states stay consistent.
- Human chapter audio uses a separate channel from meditation with independent pause/volume; device speech and human voice are mutually exclusive, and continuation targets an explicit next chapter to avoid stale restarts.
- UI text only via `useI18n().t(key)` (`src/i18n`); colors only via tokens in `src/styles.css`; theme toggles `.dark` in ThemeProvider.
- Each space is a route in `src/routes/` inside the `__root.tsx` shell + BottomNav; every route sets `staticData.sitemap` (router-derived sitemap).
- Bible data lives in Cloud tables (`translations` with licence + `published`, `verses`, `strongs`, `verse_strongs`, `cross_refs`); word taps use Strong-tagged `kjv`.
- AI = RAG in `src/routes/api/chat.ts` + `src/lib/ai/bible-tools.server.ts`; verses only from tool output; threads in `ai_threads`/`ai_messages`.
- Chat accepts only the latest user text; model history comes from owner-scoped persisted messages, never client-supplied assistant turns, to prevent forged responses and tool results.
- Chat renders text answers only; tool and reasoning parts remain in message data for verified sources and history, but are never displayed as technical panels.
- Encyclopedia from Theographic (CC BY-SA); commentaries fetched live from helloao, never stored.
- HelloAO commentaries are translated server-side into the saved UI locale, which defaults to the device language.
- Personal data = per-user RLS tables; audio = speechSynthesis; offline = IndexedDB, only for permitted licences.
- Bible audio continuation targets an explicit chapter id and waits for its verses; canceled playback clears that target to prevent stale chapter restarts. Navigation boundaries are tested in the shared browser-safe reading policy.
- Admin: roles map to perms in `src/lib/admin-auth.server.ts`; all admin writes go through `admin-ops.server.ts` (audited in `admin_audit_log`, shared with AI assistant); verse edits kept in `verse_revisions`; imports are `documents` (draft→review→published).
- Light AI has one global draggable launcher in the root shell; its viewport-safe position is stored locally so every route shares it.
- Strong explanatory fields are translated and cached per UI locale; original lemmas, transliterations, pronunciations, and Strong IDs remain unchanged for accuracy.
- Account signup uses native six-digit email OTP verification; sign-in remains password or Google and the public app stays accessible without an account.
- Auth return paths use the shared browser-safe auth-return policy: the root captures entry into /auth, explicit local destinations override session-scoped OAuth persistence, and successful web/native authentication restores that destination; projection links carry the prepared passage so sign-in never drops the operator into a previous Bible reading.
- Admin and user hubs share a responsive, collapsible navy dashboard shell; this keeps navigation consistent while preserving role-based admin content.
- Manuel collections (hymnals, study books) are imported as `documents` of kind `hymnal`; publishing upserts `manual_books`/`manual_chapters` with the document id, unpublishing hides the book.
- Install/update controls live in `src/lib/pwa-install.ts` (prompt captured early from the root) and `AppInstallCard` on Profil and Hors ligne.
- Meditation owns the device MediaSession while playing or buffering; speech reading must not overwrite it, so notification titles and controls remain attached to the music.
- Private meditation playback allows one automatic link refresh per explicit play attempt for network/source errors, never decode errors; a single metadata handler restores position without accumulating listeners.
- Keep installed splash icon backgrounds aligned with the splash design token; feather only the outer image edges to preserve the original logo without a visible square.
- The splash is server-rendered visible and hidden by an early inline script flag (`data-splash-seen`) on repeat visits in the same session; this prevents the home page flashing before the splash. Web fonts load non-blocking (`data-font-async`) so first paint is never delayed.
- Public community statistics use the fixed `community_stats_summary` aggregate function through a publishable client; the handler never reads private activity rows, and its strict output schema permits only totals and anonymous aliases.

- Guest personal rows are claimed for the first signed-in account and transferred idempotently through the authenticated client; failed transfers stay visible only to that account, preventing disappearance and cross-account imports.
- Premium is sold only via Google Play Billing (`cordova-plugin-purchase` in the Android shell, `src/lib/play-billing.ts`); purchase tokens are verified server-side with the Play Developer API in `play-billing.server.ts` before `subscriptions` is updated, so clients can never grant themselves Premium.
- Google sign-in uses Lovable Cloud (`lovable.auth.signInWithOAuth("google")`) on web so both managed and custom Google credentials work out of the box, and keeps the Android deep link `app.biblelight.app://auth` (`OAuthBrowserPlugin` + `MainActivity` intent filter) for Chrome return into the app.
- Share-studio photo backgrounds are pre-cleaned offline and listed in `src/lib/bg-collection.json` (CDN URLs + category); exports are JPEG: high quality for download, lighter for sharing, so WhatsApp sends fast without visible loss.
- Offline share backgrounds are bundled in `capacitor-shell/bg/` as HD WebP; the mobile build mirrors every app image path (`/__l5e/...`) locally from them, so the web share studio works without Internet.
- Capacitor Android plugins are vendored in `android/plugins/` and referenced relatively from `capacitor.settings.gradle`, so a GitHub ZIP builds in Android Studio; re-copy them after plugin upgrades instead of running `cap sync` paths.
- Mobile detection lives in `src/lib/mobile-app.ts` (VITE_MOBILE plus a runtime Capacitor/localhost check), so local-first paths never depend on one build flag.
- Android meditation uses a Media3 MediaSessionService through the Capacitor MeditationAudio bridge; browser audio remains separate, so notifications, focus, sleep timers and listening-credit expiry survive WebView suspension. Audio cache uses bounded LRU fragments in cacheDir and never touches bundled offline data.
- This project runs its own Lovable Cloud backend directly for authentication, database and storage.
- Project handover lives in `docs/` (README + full redacted chat history); read it first so a new account keeps prior decisions.
- Manual brochures (Shekinah corpus) are embedded offline as static bundles in `public/brochures/` (`index.json` + `<year>.json.gz`, generated by `scripts/export-brochures.py`), cached in IndexedDB on web and copied automatically into the Android shell by `scripts/build-mobile.py`; never query shared library tables for them.
- The Manual entry route is a four-category hub; category lists live at `/manuel/section/$category` so opening the hub never displays a saved category's contents.
- HTTP response hardening is applied by the global request middleware; deny framing only on the published origin to preserve editor previews and native access.
- Online HelloAO Bible translations (`src/lib/online-bibles.ts`) appear below offline versions, load the active chapter immediately, and silently cache the full Bible (`complete.simple.json`) in IndexedDB for offline reading.

- Activity sync uses an owner-scoped durable outbox and authenticated atomic receipt RPC; stable event IDs and original UTC dates prevent duplicate or cross-account attribution.
- Catalog completion is verified against supplied books and chapters; YouVersion chapter caching is never advertised as a full Bible download.
- Embedded offline Bibles (`src/lib/embedded-bibles.ts`) serve static JSON from `public/data/bibles/<id>.json` (mirrored to `capacitor-shell/data/bibles/`) with zero network calls; NT-only versions mask Old Testament books in pickers and redirect OT positions to Matthew 1.

- Projection uses a shared output-only canvas and a session-scoped same-origin channel; the unnested live route excludes all shell overlays, so operator controls never enter audience output.
- Remote projection uses owner-authenticated RPC writes and capability-scoped anonymous snapshot reads; sequential one-second polling restores the latest output after reconnect, while the local channel remains independent for offline projection.
- Integrated receivers use `/projection/watch` and the shared ProjectionViewer with a leave control; `/projection/live` remains output-only. Validated projection deep links are buffered separately from OAuth, so native entry never authenticates a viewer or opens an external browser. HTTPS App Links require the current Play signing certificate, never an old package fingerprint.
- Projection keying surfaces bypass pictures, blur and dimming; lower-third text auto-fits the bottom output area, and transparency includes the live document background. This preserves clean external capture without claiming native NDI or cross-browser sync.
- The public quiz uses only curated French local pools in `quiz-rounds.ts` (MC Réveil, true/false, heroes, the bundled book catalog and verbatim LSG Gospel extracts), never raw English encyclopedia or lexicon rows; this keeps questions and choices playable offline without translation fallback. Preserve MC Réveil text and answer positions; Gospel answers follow source book IDs, not MC Réveil part labels.

- Projection programs and imported raster backgrounds persist in a dedicated IndexedDB store; scheduled items snapshot output frames and reference custom media by ID, so text and styling change atomically without bloating localStorage or exposing operator controls.
- Projection uses independent Display/Program drawers and one toolbar with Direct Controls/Settings menus; a shared item editor keeps Bible preparation separate from live selection, and saved edits resolve the active item by ID before atomically refreshing output.
- Projection font IDs share a browser-safe catalog across saved settings and frame validation; locally bundled font CSS keeps the same typefaces available to offline installed builds and audience output.
- Projection drawer and item editor share the complete background catalog; sharing uses an explicit visually reviewed black-panel exclusion list, not a brightness threshold, so full dark photographs remain available and projection resources stay intact.
- Hymn and song chapters show only a Play button (`HymnPlayButton`) for the recording in `manual_chapters.audio_url`; speech reading and meditation stay on study books, since a robotic voice is meaningless for a chant.
- Live rooms change only via owner-checked RPCs; codes and links are auto-generated and reused per open room; codes admit instantly, notification requests await approval.
- Live audience/chat: owner + approved members only (RLS); names never show full e-mails, for privacy.
- New Drive hymn imports use stable playback URLs resolved only for published manual chapters into short-lived private-storage redirects; web uses its current origin and installed shells keep the hosted URL, so preview playback works without expiring catalog addresses.
- Remote live control room: Preview/Program sync through owner-or-regie RPC `push_live_control` with per-room versions; the preacher's device alone renders and broadcasts, so a remote operator never needs camera access.
- Comprendre la Bible: disciplines in `src/lib/disciplines.ts`; `course` manual_books show only there.
- Course visuals: PDF crops as `[[img:URL|alt]]` lines in chapter text (`RichLesson`), skipped by speech; never store PDFs.
- Light film lists free films only from rights holders' official channels in `src/lib/films.ts`, embedded via youtube-nocookie and never re-hosted, to respect copyrights.
