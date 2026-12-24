// Stand-ins for Cloudflare KV and for Google, so the Worker is tested without either.
import { readFileSync } from 'node:fs';

import { Usage } from '../src/limits.js';

/** Durable Object storage in memory. */
class MemoryStorage {
  constructor() {
    this.data = new Map();
  }
  async get(key) {
    return this.data.has(key) ? structuredClone(this.data.get(key)) : undefined;
  }
  async put(key, value) {
    this.data.set(key, structuredClone(value));
  }
}

/**
 * A Durable Object namespace with one object, run like Cloudflare runs it: one request at a time (input
 * gate), so the tests can fire requests in parallel and see the real outcome.
 */
export class FakeNamespace {
  constructor() {
    this.object = new Usage({ storage: new MemoryStorage() });
    this.queue = Promise.resolve();
    this.failing = false;
  }
  idFromName(name) {
    return name;
  }
  get() {
    return {
      fetch: (url, init) => {
        if (this.failing) return Promise.resolve(new Response('down', { status: 500 }));
        const run = this.queue.then(() => this.object.fetch(new Request(url, init)));
        this.queue = run.catch(() => {});
        return run;
      },
    };
  }
}

export const appTools = () =>
  JSON.parse(readFileSync(new URL('../src/app_tools.json', import.meta.url), 'utf8'));
export const actionNames = () => appTools().map((t) => t.name);

export function env(over = {}) {
  return {
    GEMINI_API_KEY: 'test-api-key-not-real',
    INSTALL_SIGNING_KEY: 'test-signing-secret-not-real',
    USAGE: new FakeNamespace(),
    LIVE_MODEL: 'gemini-4-live',
    LIVE_ENABLED: 'true',
    DAILY_TOKEN_CAP: '500',
    INSTALL_DAILY_TOKENS: '20',
    IP_DAILY_TOKENS: '100',
    IP_DAILY_INSTALLS: '100',
    SIMLI_API_KEY: 'test-simli-key-not-real',
    FACE_ENABLED: 'true',
    FACE_DAILY_SESSIONS: '50',
    FACE_INSTALL_DAILY_SESSIONS: '10',
    FACE_SESSION_SECONDS: '180',
    ...over,
  };
}

/** A fake Google: records requests, answers with [respond]. */
export function fakeGoogle(respond = () => new Response(JSON.stringify({ name: 'auth_tokens/abc123' }))) {
  const calls = [];
  const fetch = async (url, init) => {
    calls.push({ url, init, body: JSON.parse(init.body) });
    return respond(url, init);
  };
  return { fetch, calls };
}

export const NOW = Date.parse('2026-12-22T10:00:00Z');

export function req(method, path, { body, token, ip = '203.0.113.7' } = {}) {
  const headers = { 'cf-connecting-ip': ip };
  if (body !== undefined) headers['content-type'] = 'application/json';
  if (token) headers.authorization = `Bearer ${token}`;
  return new Request(`https://travelbuddy.example${path}`, {
    method,
    headers,
    body: body === undefined ? undefined : typeof body === 'string' ? body : JSON.stringify(body),
  });
}
