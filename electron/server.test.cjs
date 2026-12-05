const { test } = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const os = require('node:os');
const path = require('node:path');
const http = require('node:http');
const { createLocalServer, isRemotePath } = require('./server.cjs');
const { HOST, ORIGIN, SITE } = require('./policy.cjs');

async function fixture(t, remote) {
  const root = fs.mkdtempSync(path.join(os.tmpdir(), 'bible-light-desktop-'));
  fs.mkdirSync(path.join(root, 'data'));
  fs.writeFileSync(path.join(root, 'index.html'), '<main>Local Bible Light</main>');
  fs.writeFileSync(path.join(root, 'data', 'bible.json'), '{"verse":"Au commencement"}');
  const server = createLocalServer(root, remote);
  await new Promise(resolve => server.listen(0, '127.0.0.1', resolve));
  t.after(async () => {
    server.closeAllConnections();
    await new Promise(resolve => server.close(resolve));
    fs.rmSync(root, { recursive: true, force: true });
  });
  const address = server.address();
  assert.equal(typeof address, 'object');
  return (route, options = {}) => new Promise((resolve, reject) => {
    const request = http.request({ hostname: '127.0.0.1', port: address.port, path: route,
      method: options.method || 'GET', headers: { Host: HOST, ...options.headers } }, response => {
      const chunks = [];
      response.on('data', chunk => chunks.push(chunk));
      response.on('end', () => resolve(new Response(Buffer.concat(chunks), { status: response.statusCode, headers: response.headers })));
    });
    request.on('error', reject);
    request.end(options.body);
  });
}
test('Reading and projection route reloads work locally with no remote connection', async t => {
  const request = await fixture(t, () => { throw Error('No Internet'); });
  for (const route of ['/', '/bible', '/projection', '/projection/live?session=abc']) {
    const response = await request(route);
    assert.equal(response.status, 200);
    assert.equal(await response.text(), '<main>Local Bible Light</main>');
  }
  assert.deepEqual(await (await request('/data/bible.json')).json(), { verse: 'Au commencement' });
});
test('Missing assets and JSON never receive the SPA shell', async t => {
  const request = await fixture(t);
  assert.equal((await request('/data/missing.json')).status, 404);
  assert.equal((await request('/assets/missing.js')).status, 404);
});
test('The local host rejects foreign origins, hosts and file traversal', async t => {
  const request = await fixture(t);
  assert.equal((await request('/bible', { headers: { origin: 'https://evil.example' } })).status, 403);
  assert.equal((await request('/bible', { headers: { Host: 'evil.example' } })).status, 403);
  assert.equal((await request('/%5c..%5csecret.json')).status, 403);
});
test('Online calls preserve bearer, body and TanStack response protocol without local cookies', async t => {
  const request = await fixture(t, async (url, options) => {
    assert.equal(url, SITE + '/_serverFn/audio?x=1');
    assert.equal(options.headers.get('authorization'), 'Bearer test-caller');
    assert.equal(options.headers.get('cookie'), null);
    assert.equal(options.headers.get('origin'), SITE);
    assert.equal(options.headers.get('sec-fetch-site'), 'same-origin');
    assert.equal(options.body.toString(), '{"path":"track"}');
    return new Response('{"url":"https://example.test/music.mp3"}', { headers: { 'x-tss-serialized': 'true', 'content-type': 'application/json' } });
  });
  const response = await request('/_serverFn/audio?x=1', { method: 'POST', body: '{"path":"track"}', headers: { origin: ORIGIN, authorization: 'Bearer test-caller', cookie: 'local=never-forward' } });
  assert.equal(response.status, 200);
  assert.equal(response.headers.get('x-tss-serialized'), 'true');
  assert.equal((await response.json()).url, 'https://example.test/music.mp3');
});
test('Only online APIs and music assets are forwarded; remote failure does not break reading', async t => {
  assert.equal(isRemotePath('/__l5e/assets-v1/id/music.mp3'), true);
  assert.equal(isRemotePath('/__l5e/assets-v1/id/logo.png'), false);
  assert.equal(isRemotePath('/data/bibles/ls1910.json'), false);
  const request = await fixture(t, () => { throw Error('No Internet'); });
  assert.equal((await request('/_serverFn/audio')).status, 503);
  assert.equal((await request('/bible')).status, 200);
});