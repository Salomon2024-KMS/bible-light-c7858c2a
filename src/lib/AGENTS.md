# Live audience

- Audience uses authenticated per-page server leases, deduplicated per user, expiring after 30 seconds; this counts connections rather than historic invitations.
- Keep approved memberships separate from presence and return zero off-air; this preserves regie access without implying absent viewers are online.

# Offline and mobile libraries

- Mobile detection lives in `src/lib/mobile-app.ts` (VITE_MOBILE plus a runtime Capacitor/localhost check), so local-first paths never depend on one build flag.
- Online HelloAO Bible translations (`src/lib/online-bibles.ts`) appear below offline versions, load the active chapter immediately, and silently cache the full Bible (`complete.simple.json`) in IndexedDB for offline reading.
- Embedded offline Bibles (`src/lib/embedded-bibles.ts`) serve static JSON from `public/data/bibles/<id>.json` (mirrored to `capacitor-shell/data/bibles/`) with zero network calls; NT-only versions mask Old Testament books in pickers and redirect OT positions to Matthew 1.

# Online backgrounds

- New online backgrounds (`on-*`) are versioned as WebP in `public/bg-online/` and listed in `src/lib/bg-online.json` with relative paths; this keeps them portable through GitHub without account-bound asset storage (provenance in `scripts/backgrounds/`).

# Live chat voice

- Live chat voice messages live in the private `live-voice` bucket (`<room>/<author>/<file>`) and are inserted only by `send_live_voice`; edits go through `edit_live_message`, keeping direct inserts text-only.
- Live/call music and aired voice messages share one `AudioBus` stream (`live-audio-bus.ts`) mixed under the microphone, so listeners need no extra connection.
