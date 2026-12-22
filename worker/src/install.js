// Install tokens.  The app registers once and keeps a signed token; the server stores nothing for it.
// It identifies an install for its daily allowance, nothing more.  Registration is limited per network
// address (see index.js), tokens expire after MAX_AGE and the app then registers again.  Store-verified
// passes (REV-02) and App Attest / Play Integrity (PRV-03) replace this before paid launch.

const enc = new TextEncoder();
export const MAX_AGE_SECONDS = 90 * 24 * 3600;

function b64url(bytes) {
  let s = '';
  for (const b of new Uint8Array(bytes)) s += String.fromCharCode(b);
  return btoa(s).replaceAll('+', '-').replaceAll('/', '_').replaceAll('=', '');
}

async function hmac(secret, text) {
  const key = await crypto.subtle.importKey('raw', enc.encode(secret), { name: 'HMAC', hash: 'SHA-256' },
    false, ['sign']);
  return b64url(await crypto.subtle.sign('HMAC', key, enc.encode(text)));
}

/** A new install: a random id and a token that proves the server issued it, and when. */
export async function newInstall(secret, now = Date.now()) {
  const id = b64url(crypto.getRandomValues(new Uint8Array(16)));
  const body = `${id}.${Math.floor(now / 1000)}`;
  return { id, token: `${body}.${await hmac(secret, body)}` };
}

/**
 * The install id when [token] was issued by this server less than MAX_AGE ago (and not in the future),
 * else null.  Compares the signature in constant time.
 */
export async function installOf(secret, token, now = Date.now()) {
  if (typeof token !== 'string') return null;
  const parts = token.split('.');
  if (parts.length !== 3 || !/^[A-Za-z0-9_-]{22}$/.test(parts[0]) || !/^\d{1,12}$/.test(parts[1])) return null;
  const expected = await hmac(secret, `${parts[0]}.${parts[1]}`);
  const given = parts[2];
  if (given.length !== expected.length) return null;
  let diff = 0;
  for (let i = 0; i < given.length; i++) diff |= given.charCodeAt(i) ^ expected.charCodeAt(i);
  if (diff !== 0) return null;
  const age = Math.floor(now / 1000) - Number(parts[1]);
  return age >= -300 && age < MAX_AGE_SECONDS ? parts[0] : null;
}
