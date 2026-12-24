import assert from 'node:assert/strict';
import { test } from 'node:test';

import { handle } from '../src/index.js';
import { DEFAULT_FACE_ID, SIMLI_TOKEN_URL } from '../src/face.js';
import { NOW, env, fakeGoogle, req } from './helpers.js';

const simli = (respond) => fakeGoogle(respond ?? (() => new Response(JSON.stringify({ session_token: 'sess-1' }))));

async function register(e, ip) {
  const res = await handle(req('POST', '/v1/install', { ip }), e, { now: () => NOW });
  assert.equal(res.status, 200);
  return (await res.json()).token;
}

async function askFace(e, service, { token, ip } = {}) {
  const t = token ?? (await register(e, ip));
  return handle(req('POST', '/v1/face/token', { token: t, ip }), e, { fetch: service.fetch, now: () => NOW });
}

test('a face token: Simli is asked with the server key, a capped session and the square face', async () => {
  const e = env();
  const service = simli();
  const res = await askFace(e, service);
  assert.equal(res.status, 200);
  const text = await res.text();
  assert.deepEqual(JSON.parse(text), { sessionToken: 'sess-1', seconds: 180, left: 9 });
  assert.ok(!text.includes(e.SIMLI_API_KEY));
  assert.equal(service.calls.length, 1);
  const call = service.calls[0];
  assert.equal(call.url, SIMLI_TOKEN_URL);
  assert.equal(call.init.headers['x-simli-api-key'], e.SIMLI_API_KEY);
  assert.deepEqual(call.body, { faceId: DEFAULT_FACE_ID, maxSessionLength: 180, maxIdleTime: 60,
    handleSilence: true, streaming_width: 768, streaming_height: 768 });
});

test('the face is off unless explicitly on, and refuses when not set up', async () => {
  for (const value of [undefined, '', 'yes', 'TRUE', 'false']) {
    const res = await askFace(env({ FACE_ENABLED: value }), simli());
    assert.equal(res.status, 503, String(value));
    assert.equal((await res.json()).error, 'face-off');
  }
  for (const over of [{ SIMLI_API_KEY: undefined }, { SIMLI_FACE_ID: 'not-a-uuid' },
    { FACE_SESSION_SECONDS: undefined }, { FACE_SESSION_SECONDS: '10' }]) {
    const service = simli();
    const res = await askFace(env(over), service);
    assert.equal(res.status, 503, JSON.stringify(over));
    assert.equal((await res.json()).error, 'not-configured');
    assert.equal(service.calls.length, 0);
  }
  const own = simli();
  await askFace(env({ SIMLI_FACE_ID: ' 0b3f2b7e-1111-4c2a-9d3e-123456789abc ' }), own);
  assert.equal(own.calls[0].body.faceId, '0b3f2b7e-1111-4c2a-9d3e-123456789abc');
  const long = simli();
  await askFace(env({ FACE_SESSION_SECONDS: '99999' }), long);
  assert.equal(long.calls[0].body.maxSessionLength, 1800, 'never longer than 30 minutes');
});

test('the face needs a registered install', async () => {
  const service = simli();
  for (const token of [undefined, 'forged.token']) {
    const r = await handle(req('POST', '/v1/face/token', { token }), env(), { fetch: service.fetch, now: () => NOW });
    assert.equal(r.status, 401);
  }
  assert.equal(service.calls.length, 0);
});

test('face limits: per phone and for everyone, refused before Simli', async () => {
  const e = env({ FACE_INSTALL_DAILY_SESSIONS: '2', FACE_DAILY_SESSIONS: '3' });
  const service = simli();
  const token = await register(e);
  assert.equal((await askFace(e, service, { token })).status, 200);
  assert.equal((await askFace(e, service, { token })).status, 200);
  const third = await askFace(e, service, { token });
  assert.equal(third.status, 429);
  assert.equal((await third.json()).error, 'install-cap');
  assert.equal((await askFace(e, service, { ip: '198.51.100.9' })).status, 200);
  const everyone = await askFace(e, service, { ip: '198.51.100.10' });
  assert.equal(everyone.status, 429);
  assert.equal((await everyone.json()).error, 'daily-cap');
  assert.equal(service.calls.length, 3);
});

test('Simli refusing or unreachable: a clear status without its text, and the session is given back', async () => {
  const e = env({ FACE_INSTALL_DAILY_SESSIONS: '1' });
  const token = await register(e);
  const cases = [
    [() => new Response('{"detail":"Invalid API key abc"}', { status: 401 }), 503],
    [() => new Response('oops', { status: 500 }), 502],
    [() => new Response('{}', { status: 200 }), 502],
    [() => { throw new TypeError('network'); }, 502],
  ];
  for (const [respond, status] of cases) {
    const res = await askFace(e, simli(respond), { token });
    assert.equal(res.status, status);
    const body = await res.text();
    assert.equal(JSON.parse(body).error, 'face-unavailable');
    assert.ok(!body.includes('abc') && !body.includes('oops'));
    assert.match(JSON.parse(body).message, /\((401|500|200|no answer)\)\.$/);
  }
  // Every failure gave its session back: the one allowed today still works.
  assert.equal((await askFace(e, simli(), { token })).status, 200);
});
