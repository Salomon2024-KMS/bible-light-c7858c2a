const { test } = require('node:test');
const assert = require('node:assert/strict');
const { destination, ORIGIN } = require('./policy.cjs');

test('Bible Light pages stay inside the desktop app', () => {
  assert.equal(destination(`${ORIGIN}/bible`), 'internal');
  assert.equal(destination(`${ORIGIN}/projection/live?session=test`), 'internal');
  assert.equal(destination('http://127.0.0.1:8080/bible'), 'external');
  assert.equal(destination('https://bible-light.lovable.app/bible'), 'external');
});
test('Google authentication opens in the system browser', () => {
  assert.equal(destination('https://accounts.google.com/o/oauth2/auth'), 'external');
});
test('Lookalike domains cannot navigate the desktop app', () => {
  assert.equal(destination('https://bible-light.lovable.app.evil.example/'), 'external');
});
test('Executable and local file links are never opened', () => {
  for (const url of ['javascript:alert(1)', 'file:///C:/Windows/system.ini', 'data:text/html,test', 'invalid']) {
    assert.equal(destination(url), 'blocked');
  }
});