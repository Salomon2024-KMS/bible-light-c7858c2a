const SITE = 'https://bible-light.lovable.app';

function destination(value) {
  try {
    const url = new URL(value);
    if (url.origin === SITE) return 'internal';
    if (url.protocol === 'https:' || url.protocol === 'http:') return 'external';
    return 'blocked';
  } catch {
    return 'blocked';
  }
}

module.exports = { SITE, destination };