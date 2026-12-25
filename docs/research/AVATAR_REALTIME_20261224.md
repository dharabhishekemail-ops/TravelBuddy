# A natural, video-like face for Lina: options and official prices, 24-Dec-2026

Why: Abhishek tested the guide preview on 24-Dec: "LipSync is like a Cartoon character speaking ... Voice also seemed
less natural".  Both are expected from what ships today (docs/research/AVATAR_ON_DEVICE.md): six still mouth pictures
swapped in turn, driven by the phone's text-to-speech, which reports only when each word starts.  Commit ff22ad6 made
the lips move through each word and on phones that report no word timings; that is timing, not realism.

## Abhishek's requirements (24-Dec-2026)

- **Lina keeps her original photo as her face** (docs/design/GUIDE_PORTRAIT_RECORD.md), whichever route is taken: a
  cloud face is made from that photo (Simli: custom avatar from a photo), an on-phone face from a short base video
  generated from that same portrait.  No stock face beyond tests.
- **App Store and Google Play approval is the bar**: only MIT / Apache-2.0 (or equally permissive) code and models,
  nothing research-only (Wav2Lip, InsightFace models in LivePortrait), no closed binaries or device fingerprinting
  (Duix, 14-Dec), no hidden network calls or tracking, a privacy manifest, an acceptable download size.
- **No cost to Abhishek**: travelers pay for what they use; free tiers only for testing.

## On-phone neural face candidates (checked 24-Dec-2026 from their licence files and READMEs)

| Project | Licence | Phone | Open questions |
|---|---|---|---|
| Ultralight-Digital-Human | Apache-2.0 | claims real time on phones | trained once per face on minutes of video, on a GPU; quality and speed on Abhishek's phones unproven |
| MatesX (successor of DH_live) | Apache-2.0 code | claims iOS / Android | custom faces through its matesx.com platform: cost, data sent, needed at run time? |
| MuseTalk | MIT | no (needs a GPU) | out |
| DH_live | no licence file found | - | out until it has one |

## On-phone feasibility check (24-Dec-2026, from the projects' own code)

- **MatesX: rejected.**  Its Android app is a WebView that loads https://www.matesx.com; the face engine is a
  closed WebAssembly binary (DHLiveMini2.wasm, no source in the repository); voices and assets come from servers
  in Beijing (matesx.oss-cn-beijing.aliyuncs.com, dashscope.aliyuncs.com); custom faces go through its platform.
  Fails "no closed binaries, no hidden network calls" and our privacy rules.
- **FeatherTalk (github.com/anliyuan/FeatherTalk, successor of Ultralight-Digital-Human): the one candidate.**
  Apache-2.0; a C++ / MNN runtime (MNN is Apache-2.0, iOS and Android) on the CPU; the mouth model is about
  5.5 M parameters at 144 x 144, redrawn over a looping base video.  Conditions before it could ship:
  1. A 3-5 minute, 25 fps video of Lina speaking clearly, to train her model.  Lina is one still portrait, so
     that video has to be generated once from her photo, keeping her face, with a tool whose terms allow
     commercial use and training.  Not solved; may cost money (Abhishek's decision).
  2. Its training data step uses SCRFD (an InsightFace model, non-commercial research only) and a PFLD
     landmark checkpoint of unclear licence: both must be replaced (e.g. MediaPipe face detection, Apache-2.0)
     before training Lina's model.
  3. One training run on a GPU (Google Colab's free GPUs may do).
  4. A Flutter FFI plugin around the C++ runtime for iOS and Android, built and checked only in CI (no Mac);
     download size, speed and battery on older phones unknown until measured.
  5. Expression comes from the base video; only the mouth follows the voice.
  Verdict: feasible, several sessions of work, with step 1 unsolved.  Worth it to remove the per-minute face cost
  later; not a quick win.

## Verdict (Abhishek, 25-Dec-2026, on his phone)

Simli's video face made from Lina's own portrait, speaking her live Gemini voice: "looks much better" than the
drawn face, after the stock Simli face had still looked flat to him.  Direction: Lina's face is a neural video face
(Simli, Hobby plan for now), with the drawn face as the offline and low-data fallback.  Open: the per-minute cost
goes into a video talk-time pack (about USD 0.01 a minute at Simli's published rates), and the on-phone option
(FeatherTalk) stays the long-term way to remove that cost.

## Two separate problems

1. **Voice.**  Fixed by the already approved live voice (WP-11, Gemini Live): a natural AI voice, paid by travelers'
   talk time.  It also gives the app Lina's actual audio, which any face below needs.  No new decision.
2. **Face.**  A video-like face needs a neural face animator.  That is the decision below.

## Cloud streaming avatars: the app sends Lina's audio, gets a talking-face video back

Read from each vendor's own pricing page on 24-Dec-2026 (simli.com/pricing, liveavatar.com/pricing, anam.ai/pricing,
tavus.io/pricing).  USD; prices change, so re-read before buying.

| Vendor | Per minute, face only (our voice) | Plans | Concurrency | Notes |
|---|---|---|---|---|
| **Simli** | **$0.01** (Hobby) to $0.009 (Scale); $0.005 enterprise | Free 50 min/month; Hobby $10 = 1,000 min; Pro $49 = 5,500; Scale $249 = 27,500 | 1 / 2 / 10 / 50 sessions | Face only by design: audio in, video out.  Custom avatars from a photo.  "Zero data retention" listed for enterprise.  Its FAQ answers (own voice, commercial use, stored data) load by script and could not be read |
| **HeyGen LiveAvatar** | **$0.09** (LITE, "bring your own agent"); $0.18 FULL | Free 10 credits (2-min sessions); Essential $99 = 1,100 credits, overage $0.095; Business $475 = 6,000 (about $0.079) | Unlimited on paid plans | 1 custom avatar per paid plan; sessions up to 20 min on Essential |
| **Anam** | **$0.16** to $0.11 after included minutes; from $0.04 enterprise | Free 30 min, no commercial use; Starter $12 = 50 min; Explorer $49; Growth $299; $999 | 1 on Starter | Billed per second.  Whether it accepts our own audio is not stated on the pricing page |
| **Tavus** | $0.37 to $0.32 (bundled with its own conversation stack) | Free, Starter, Growth, Enterprise | 3 / 10 streams | "Bring your own LLM", not our own live voice: a poor fit |

### What that does to a 30-minute talk-time pack (planned around INR 99)

Face cost alone, before Gemini, Apple's / Google's share and tax: Simli about $0.30 (roughly INR 25-27 at INR 85-90 a
dollar); HeyGen LITE about $2.70 (roughly INR 230-245); Anam $3.30-4.80; Tavus about $10.  Only Simli fits beside the
planned price; the others would need a much higher price or a separate "video" pack.

### What every cloud face means for the app

- Needs network (true already for the live voice) and adds a hop: the face arrives a little after the sound unless the
  app delays the audio to match (the vendor's video carries its own audio track in most designs).
- Only Lina's voice goes to the face vendor, never the traveler's microphone.  Still a new processor of data in the
  privacy policy and App Store privacy label, and a new contract for Abhishek.
- Flutter needs a WebRTC client (flutter_webrtc is a widely used package) on iOS and Android; to be checked against the
  vendor's documented protocol before any commitment.
- The face must be an original, synthetic, rights-cleared portrait (CON-01), with the "AI guide" label always visible.
- Monthly plan minimums are paid whether travelers talk or not: start on the free tier.

## On the phone, no per-minute cost

- No open-source model was found that runs in real time on both iOS and Android under a licence clearly allowing
  commercial use (search 24-Dec; Duix was rejected on 14-Dec).  Tencent Cloud's client-side 2D avatar SDK and a
  commercial Unreal plugin exist; both are commercial SDKs with terms not read.
- What we can do ourselves, free: drive the existing face from Lina's real audio (loudness and sound changes, many more
  frames, smooth blending, head and eye movement).  Clearly better than today and in sync with the sound, but still an
  animated picture, not video.

## Recommendation

1. Build the live voice now (approved).  Drive today's face from the real audio as part of it: free, offline-safe
   fallback, and needed anyway for low data / no video.
2. Prototype a cloud face with **Simli on its free tier** (50 min/month, no plan needed): one test screen behind a
   developer switch, judged by Abhishek on his phones against the video he liked.  Signing up and accepting Simli's terms
   are Abhishek's actions; no paid plan without his decision.
3. Decide after seeing it: ship as a "video face" option inside talk time, or stay with the drawn face.
