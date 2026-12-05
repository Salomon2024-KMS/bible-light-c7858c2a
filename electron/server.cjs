/** Local-only desktop host. No hosted server code or secrets are shipped. */
const http = require('node:http');
const fs = require('node:fs');
const path = require('node:path');
const { pipeline, Readable } = require('node:stream');
const { SITE, HOST, ORIGIN } = require('./policy.cjs');

const TYPES = { '.html': 'text/html; charset=utf-8', '.js': 'text/javascript', '.css': 'text/css', '.json': 'application/json', '.png': 'image/png', '.jpg': 'image/jpeg', '.webp': 'image/webp', '.ico': 'image/x-icon', '.svg': 'image/svg+xml', '.woff2': 'font/woff2', '.gz': 'application/gzip' };
function isRemotePath(name) {
  return /^\/(?:_serverFn\/|api\/)/.test(name) || /^\/__l5e\/assets-v1\/[^/]+\/[^/]+\.(?:mp3|m4a|ogg|wav)$/.test(name);
}
function createLocalServer(root, remoteFetch = fetch) {
  const base = path.resolve(root);
  return http.createServer(async (req, res) => {
    const site = req.headers['sec-fetch-site'];
    const navigation = req.method === 'GET' && req.headers['sec-fetch-mode'] === 'navigate' && req.headers['sec-fetch-dest'] === 'document';
    if (req.headers.host !== HOST || (req.headers.origin && req.headers.origin !== ORIGIN) || (site && !['same-origin', 'none'].includes(site) && !navigation)) {
      res.writeHead(403).end(); return;
    }
    try {
      const url = new URL(req.url, ORIGIN);
      if (url.origin !== ORIGIN) { res.writeHead(403).end(); return; }
      if (isRemotePath(url.pathname)) {
        const headers = new Headers();
        // Forward only the caller's explicit bearer token, never local cookies or privileged keys.
        for (const name of ['authorization', 'content-type', 'accept', 'range', 'x-tss-context', 'x-tss-serialized', 'x-tsr-serverfn', 'x-tsr-redirect', 'x-tsr-router']) {
          if (req.headers[name]) headers.set(name, String(req.headers[name]));
        }
        headers.set('origin', SITE);
        headers.set('sec-fetch-site', 'same-origin');
        const chunks = [];
        for await (const chunk of req) chunks.push(chunk);
        const response = await remoteFetch(SITE + url.pathname + url.search, {
          method: req.method, headers, ...(chunks.length ? { body: Buffer.concat(chunks) } : {}),
          redirect: 'manual', signal: AbortSignal.timeout(30000),
        });
        const output = {};
        for (const name of ['content-type', 'content-range', 'accept-ranges', 'x-tss-serialized', 'x-tss-raw', 'x-tss-context', 'x-tsr-redirect', 'x-tsr-serverfn']) {
          if (response.headers.has(name)) output[name] = response.headers.get(name);
        }
        res.writeHead(response.status, { ...output, 'cache-control': 'no-store' });
        if (req.method === 'HEAD' || !response.body) res.end();
        else pipeline(Readable.fromWeb(response.body), res, () => {});
        return;
      }
      if (!['GET', 'HEAD'].includes(req.method)) { res.writeHead(405).end(); return; }
      const decoded = decodeURIComponent(url.pathname);
      const candidate = path.resolve(base, '.' + decoded);
      if ((candidate !== base && !candidate.startsWith(base + path.sep)) || decoded.includes('\\') || decoded.includes('\0')) { res.writeHead(403).end(); return; }
      let file = candidate;
      if (!fs.existsSync(file) || !fs.statSync(file).isFile()) {
        // SPA fallback is only for documents: missing data/assets must not become fake JSON/JS.
        if (path.extname(decoded)) { res.writeHead(404).end(); return; }
        file = path.join(base, 'index.html');
      }
      if (!fs.realpathSync(file).startsWith(fs.realpathSync(base) + path.sep)) { res.writeHead(403).end(); return; }
      res.writeHead(200, { 'content-type': TYPES[path.extname(file)] || 'application/octet-stream', 'x-content-type-options': 'nosniff' });
      if (req.method === 'HEAD') res.end();
      else pipeline(fs.createReadStream(file), res, () => {});
    } catch {
      if (!res.headersSent) res.writeHead(503, { 'content-type': 'application/json', 'cache-control': 'no-store' });
      res.end('{"error":"Online service unavailable"}');
    }
  });
}
module.exports = { createLocalServer, isRemotePath };