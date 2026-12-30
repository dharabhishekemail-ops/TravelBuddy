// Lina's live voice (WP-11): asks Google for a short-lived, single-use token whose session setup (model,
// voice, Lina's instructions, the checked action declarations, captions) is locked, so the phone connects
// straight to Gemini Live with low delay but cannot change any of it and never holds the API key.
// Request format from https://aistudio.google.com/docs/live-api/ephemeral-tokens and the create-token
// reference, read 22-Dec-2026: with bidiGenerateContentSetup present and no fieldMask, the session setup is
// taken entirely from the token.

import { interpreterInstruction } from './interpret.js';
import { linaInstruction } from './lina.js';

export const AUTH_TOKENS_URL = 'https://generativelanguage.googleapis.com/v1beta/auth_tokens';

// How long the token lets a session start, and how long it may run (Google: under 20 hours; defaults
// 1 and 30 minutes).  A session that reaches its lifetime resumes with the same token.
export const START_WITHIN_MS = 60 * 1000;
export const LAST_MS = 30 * 60 * 1000;

const LANGUAGE = /^[a-z]{2,3}(-[A-Za-z0-9]{2,8})*$/;

/**
 * The token request.  With `interpret` ({ mine, theirs }) the session interprets between two languages:
 * the interpreter's instructions, no app functions, and no fixed speech language (it speaks both).
 */
export function tokenRequest({ model, tools, language, voice, interpret, search = false }, now = Date.now()) {
  const generationConfig = { responseModalities: ['AUDIO'] };
  const speechConfig = {};
  if (language && !interpret) speechConfig.languageCode = language;
  if (voice) speechConfig.voiceConfig = { prebuiltVoiceConfig: { voiceName: voice } };
  if (Object.keys(speechConfig).length) generationConfig.speechConfig = speechConfig;
  return {
    uses: 1,
    expireTime: new Date(now + LAST_MS).toISOString(),
    newSessionExpireTime: new Date(now + START_WITHIN_MS).toISOString(),
    bidiGenerateContentSetup: {
      model: `models/${model}`,
      generationConfig,
      systemInstruction: {
        parts: (interpret ? interpreterInstruction(interpret.mine, interpret.theirs) : linaInstruction(search))
          .map((text) => ({ text })),
      },
      // BLOCKING: Lina waits for each action's result before she speaks, so she never talks ahead of the
      // facts (on gemini-4-live functions are NON_BLOCKING by default; Live API tools guide, 23-Dec-2026).
      // The interpreter has none: it only interprets.
      // Google Search lets her research places, routes, hours and prices (30-Dec-2026; Live API tools guide:
      // "You can combine multiple tools within the Live API").  Free tier: supported at no charge; paid tier:
      // 5,000 searches a month free, then USD 14 per 1,000 (pricing page, read 30-Dec-2026).
      ...(interpret ? {} : {
        tools: [
          { functionDeclarations: tools.map((t) => ({ ...t, behavior: 'BLOCKING' })) },
          ...(search ? [{ googleSearch: {} }] : []),
        ],
      }),
      // Captions of both sides: what Lina says is shown as she says it (CON-02, HUM-03).
      inputAudioTranscription: {},
      outputAudioTranscription: {},
      sessionResumption: {},
    },
  };
}

export function checkLanguage(language) {
  return language === undefined || (typeof language === 'string' && language.length <= 35 &&
    LANGUAGE.test(language));
}

/**
 * Asks Google for the token.  Returns { token, expireTime, newSessionExpireTime, model } or throws an
 * Error whose `status` is the HTTP status to give the app.  The API key is never in the result or a message.
 */
export async function mintToken(apiKey, request, fetchImpl = fetch) {
  let res;
  try {
    res = await fetchImpl(AUTH_TOKENS_URL, {
      method: 'POST',
      headers: { 'content-type': 'application/json', 'x-goog-api-key': apiKey },
      body: JSON.stringify(request),
    });
  } catch {
    throw Object.assign(new Error('model service unreachable'), { status: 502 });
  }
  if (!res.ok) {
    // 429 and 5xx are worth a retry later; anything else is our setup or a bad request.
    const status = res.status === 429 ? 429 : res.status >= 500 ? 503 : 502;
    throw Object.assign(new Error(`model service refused (${res.status})`), { status });
  }
  let body;
  try {
    body = await res.json();
  } catch {
    throw Object.assign(new Error('model service sent no token'), { status: 502 });
  }
  if (typeof body?.name !== 'string' || body.name.length === 0) {
    throw Object.assign(new Error('model service sent no token'), { status: 502 });
  }
  return {
    token: body.name,
    expireTime: request.expireTime,
    newSessionExpireTime: request.newSessionExpireTime,
    model: request.bidiGenerateContentSetup.model.slice('models/'.length),
  };
}
