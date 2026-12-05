const SITE = 'https://bible-light.lovable.app';
// Stable across releases: local browser storage belongs to this origin.
const PORT = 28741;
const HOST = `127.0.0.1:${PORT}`;
const ORIGIN = `http://${HOST}`;

function destination(value) {
  try {
    const url = new URL(value);
    if (url.origin === ORIGIN) return 'internal';
    if (url.protocol === 'https:' || url.protocol === 'http:') return 'external';
    return 'blocked';
  } catch {
    return 'blocked';
  }
}

module.exports = { SITE, PORT, HOST, ORIGIN, destination };