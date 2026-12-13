# Visual selection

- Visual selectors share `VisualSourceButtons` and catalog provenance filtering: imports and solids stay embedded, the existing CDN collection stays online, and switching sources never changes the selected output. This keeps Live, Projection and Sharing consistent without removing backgrounds.

- LiveVideoPlayer measures local pause duration with a monotonic clock, never claims DVR or exact network latency, and reattaches the MediaStream to return live; clear the counter only on actual playing to avoid false success.
