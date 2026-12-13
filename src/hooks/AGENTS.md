# Studio persistence

- Persist camera-off visuals in `live_rooms.standby` through the owner-only RPC, with custom raster files referenced from private `live-visuals` storage; this preserves operator choices across devices without embedding image bytes or expiring URLs in room JSON.
- Hydrate the visual before permitting edits or serialized saves, and retain failed-save feedback with retry; this prevents startup defaults and delayed requests from replacing the operator's last choice.
- Distinguish room-following titles from independent visual text; this keeps renames synchronized without discarding deliberate custom text.
- Never start hardware or write host visual settings for remote operators; only the broadcaster's device renders and broadcasts the audience output.