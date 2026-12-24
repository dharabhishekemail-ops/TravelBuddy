// Lina's video face (WP-28 test, 24-Dec-2026; docs/research/AVATAR_REALTIME_20261224.md): a short-lived Simli
// session token for one conversation.  SIMLI_API_KEY never leaves the server.  The request follows Simli's own
// Gemini sample (github.com/simliai/create-simli-app-gemini, MIT, app/api/simli-token/route.ts).

export const SIMLI_TOKEN_URL = 'https://api.simli.ai/compose/token';
// Simli's preset Trinity-2 face (a woman), until Lina's own original face is made.
export const DEFAULT_FACE_ID = '14c60d62-6ebf-424d-b626-1f4f91c33b04';
const UUID = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;
const TIMEOUT_MS = 15000;

export class FaceError extends Error {
  constructor(status, message) {
    super(message);
    this.status = status;
  }
}

export function faceIdOf(env) {
  const id = (env.SIMLI_FACE_ID ?? '').trim() || DEFAULT_FACE_ID;
  return UUID.test(id) ? id : null;
}

// What Simli is asked for.  Simli itself ends the session after maxSessionLength seconds, or after maxIdleTime
// seconds without audio, so a forgotten phone cannot run up minutes.
export function faceRequest({ faceId, seconds }) {
  return {
    faceId,
    maxSessionLength: seconds,
    maxIdleTime: Math.min(60, seconds),
    // Gemini's voice arrives in bursts; Simli fills the gaps so the face keeps moving naturally.
    handleSilence: true,
    // Square, like the guide's portrait on the phone.
    streaming_width: 768,
    streaming_height: 768,
  };
}

export async function mintFaceToken(apiKey, request, fetchImpl = fetch) {
  let res;
  try {
    res = await fetchImpl(SIMLI_TOKEN_URL, {
      method: 'POST',
      headers: { 'x-simli-api-key': apiKey, 'content-type': 'application/json' },
      body: JSON.stringify(request),
      signal: AbortSignal.timeout(TIMEOUT_MS),
    });
  } catch {
    throw new FaceError(502, 'The face service could not be reached (no answer).');
  }
  let data = null;
  try {
    data = await res.json();
  } catch {
    data = null;
  }
  // Simli's own error text is not passed on: it could echo request details.
  if (!res.ok || typeof data?.session_token !== 'string' || data.session_token.length === 0) {
    // Only its status number is passed on, so a refusal can be told apart (401: the key) without leaking text.
    throw new FaceError(res.status === 401 || res.status === 403 ? 503 : 502,
      `The face service refused the session (${res.status}).`);
  }
  return { sessionToken: data.session_token, seconds: request.maxSessionLength };
}
