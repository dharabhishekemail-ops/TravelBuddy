// End-to-end smoke test of the deployed server, the way the app uses it (WP-28, WP-11): register, ask for a
// video-face pass and open Simli's signalling socket until it names the media room, then ask for a live-voice pass
// and open Gemini Live until setup completes.  Prints statuses and message kinds only: never a token.
// Uses one face session (closed at once with DONE) and one live pass of the day's limits.
// Run: node worker/scripts/smoke.mjs https://travelbuddy.<account>.workers.dev
const base = process.argv[2];
if (!base) throw new Error('usage: smoke.mjs <server url>');
let failed = false;
const say = (ok, step, detail) => {
  if (!ok) failed = true;
  console.log(`${ok ? 'OK  ' : 'FAIL'} ${step}${detail ? `: ${detail}` : ''}`);
};

async function post(path, token, body = {}) {
  const res = await fetch(new URL(path, base), {
    method: 'POST',
    headers: { 'content-type': 'application/json', ...(token ? { authorization: `Bearer ${token}` } : {}) },
    body: JSON.stringify(body),
  });
  let json = {};
  try { json = await res.json(); } catch { json = {}; }
  return { status: res.status, json };
}

function socket(url, { onOpen, onMessage, ms = 20000 }) {
  return new Promise((resolve) => {
    const ws = new WebSocket(url);
    const done = (result) => { clearTimeout(timer); try { ws.close(); } catch {} resolve(result); };
    const timer = setTimeout(() => done({ ok: false, why: `no answer in ${ms / 1000} s` }), ms);
    ws.binaryType = 'arraybuffer';
    ws.onopen = () => onOpen?.(ws);
    ws.onerror = () => done({ ok: false, why: 'socket error' });
    ws.onclose = (e) => done({ ok: false, why: `closed ${e.code} ${String(e.reason).slice(0, 120)}` });
    ws.onmessage = (m) => {
      const text = typeof m.data === 'string' ? m.data : new TextDecoder().decode(m.data);
      const r = onMessage(text, ws);
      if (r) done(r);
    };
  });
}

const health = await (await fetch(new URL('/health', base))).json();
say(health.ok === true, 'health', JSON.stringify(health.configured));
const config = await (await fetch(new URL('/v1/config', base))).json();
say(config?.face?.enabled === true && config?.live?.enabled === true, 'config', JSON.stringify(config));

const install = await post('/v1/install');
say(install.status === 200, 'install', `HTTP ${install.status} ${install.json.error ?? ''}`);
const it = install.json.token;

const face = await post('/v1/face/token', it);
say(face.status === 200, 'face pass', face.status === 200
  ? `seconds=${face.json.seconds} left=${face.json.left}` : `HTTP ${face.status} ${face.json.error}: ${face.json.message}`);
if (face.status === 200) {
  const u = new URL('wss://api.simli.ai/compose/webrtc/livekit');
  u.searchParams.set('session_token', face.json.sessionToken);
  const seen = [];
  const r = await socket(u, {
    onMessage: (text, ws) => {
      const first = text.trim().split(' ')[0].toUpperCase().slice(0, 40);
      seen.push(first.startsWith('{') ? `json(${Object.keys(safeJson(text)).join(',')})` : first);
      if (first.includes('LIVEKIT')) {
        const info = safeJson(text);
        try { ws.send('DONE'); } catch {}
        return { ok: typeof info.livekit_url === 'string' && typeof info.livekit_token === 'string',
          why: `room named (${new URL(info.livekit_url).host})` };
      }
      if (/^(ERROR|ERROR:|RATE|CLOSING|STOP)$/.test(first)) return { ok: false, why: text.slice(0, 160) };
      return null;
    },
  });
  say(r.ok, 'Simli signalling', `${r.why}; messages: ${seen.join(' ')}`);
}

const live = await post('/v1/live/token', it, { actions: ['trip.list'], language: 'en-GB', voice: 'Sulafat' });
say(live.status === 200, 'live pass', live.status === 200
  ? `model=${live.json.model} left=${live.json.left}` : `HTTP ${live.status} ${live.json.error}: ${live.json.message}`);
if (live.status === 200) {
  const u = new URL('wss://generativelanguage.googleapis.com/ws/google.ai.generativelanguage.v1beta.GenerativeService.BidiGenerateContentConstrained');
  u.searchParams.set('access_token', live.json.token);
  const r = await socket(u, {
    onOpen: (ws) => ws.send(JSON.stringify({ setup: { model: `models/${live.json.model}` } })),
    onMessage: (text) => {
      const m = safeJson(text);
      if ('setupComplete' in m) return { ok: true, why: 'setupComplete' };
      return null;
    },
  });
  say(r.ok, 'Gemini Live', r.why);
}

// The Interpreter (WP-13): Google accepts the interpreter session (no app functions, no fixed speech
// language) and interprets a typed English sentence; the Japanese caption is printed for a person to read.
const interp = await post('/v1/live/token', it, { mode: 'interpret', languages: ['en', 'ja'], voice: 'Sulafat' });
say(interp.status === 200, 'interpreter pass', interp.status === 200
  ? `model=${interp.json.model} left=${interp.json.left}`
  : `HTTP ${interp.status} ${interp.json.error}: ${interp.json.message}`);
if (interp.status === 200) {
  const u = new URL('wss://generativelanguage.googleapis.com/ws/google.ai.generativelanguage.v1beta.GenerativeService.BidiGenerateContentConstrained');
  u.searchParams.set('access_token', interp.json.token);
  let ws;
  let caption = '';
  const r = await socket(u, {
    onOpen: (w) => {
      ws = w;
      w.send(JSON.stringify({ setup: { model: `models/${interp.json.model}` } }));
    },
    onMessage: (text) => {
      const m = safeJson(text);
      if ('setupComplete' in m) {
        ws.send(JSON.stringify({ realtimeInput: { text: 'Excuse me, where is the train station?' } }));
        return null;
      }
      caption += m.serverContent?.outputTranscription?.text ?? '';
      if (m.serverContent?.turnComplete) {
        return { ok: caption.trim().length > 0, why: `interpreted as: ${caption.trim() || '(nothing)'}` };
      }
      return null;
    },
  });
  say(r.ok, 'Gemini Live interpreter', r.why);
}

function safeJson(t) { try { return JSON.parse(t) ?? {}; } catch { return {}; } }
process.exit(failed ? 1 : 0);
