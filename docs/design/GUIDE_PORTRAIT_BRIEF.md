# Guide portrait brief (WP-28, HUM-01)

What to make, how to make it and how to check it before it reaches the app.  Written 14-Dec-2026 for Abhishek.
The guide's face in the app is one set of pictures of the same person: a resting face, six mouth shapes and two
expressions.  The app swaps between them in time with the voice (the code already does this with the drawn
placeholder: `lib/guide/visemes.dart`, `lib/guide/guide_face.dart`).

## 1. Rules (the App Store test)

1. **Original.** The person must not exist and must not look like a real person, a celebrity or a known character.
   Never put a name, a film, a studio or "in the style of" in the prompt.
2. **Licence.** Use a tool whose terms let you use the pictures commercially, in an app sold worldwide.  Usually a
   paid plan.  Tell me which tool before you pay: I will read its current terms first.
3. **Fit.** A friendly, trustworthy travel companion for families, women travelling alone and older travellers.
   Adult (about 25-45), everyday smart-casual clothes, natural make-up, nothing suggestive, no heavy jewellery.
4. **Labelled as AI.** Already done in the app ("AI guide" on the picture and in the text, CON-01).
5. **Record.** Keep the tool's name, the plan, the date and every prompt you used (a screenshot is enough).  This is
   our proof that the face is original.

## 2. How many guides

Start with **one** to prove the look.  For launch, two or three guides with different looks let travellers choose
the one they are comfortable with (for example a woman and a man of different backgrounds).  Which looks is your
choice.

## 3. The pictures for one guide (9 files)

All 9 must be the **same person, same clothes, same hair, same framing, same light, same background**.  Only the
mouth (and in two files the eyes or the smile) changes.

| File | What changes | Mouth / face |
|---|---|---|
| `guide1_rest.png` | nothing: the base picture | lips gently closed, relaxed, a hint of a smile |
| `guide1_open.png` | mouth | saying "ah": jaw a little open, lips apart, upper teeth just visible |
| `guide1_wide.png` | mouth | saying "ee": lips stretched sideways, teeth slightly apart and visible |
| `guide1_round.png` | mouth | saying "oo": lips rounded and pushed forward, small round opening |
| `guide1_closed.png` | mouth | saying "m" / "b" / "p": lips pressed together, a little firmer than rest |
| `guide1_teeth.png` | mouth | saying "f" / "v": upper teeth resting on the lower lip |
| `guide1_blink.png` | eyes | eyes fully closed, mouth as in rest |
| `guide1_smile.png` | expression | warm open smile (greeting), teeth showing |
| `guide1_full.png` | optional | the same person a little wider (to the chest), for the Today screen |

Size: square, at least 1024 x 1024 pixels (2048 better), PNG, no text, no watermark.

## 4. The base picture: prompt to copy

Replace `[LOOK]` with the look you choose (for example: *a South Asian woman with shoulder-length dark hair*).

> Photorealistic studio portrait of an original, fictional adult travel guide, [LOOK], about 30 years old.
> Warm, trustworthy, friendly expression with relaxed closed lips and a hint of a smile, looking straight into the
> camera. Head and shoulders, centred, eye level, shoulders square to the camera, the same space above the head as
> beside it. Plain smart-casual travel clothes: a simple dark jacket over a plain crew-neck top, modest, no logos,
> no pattern. Natural make-up, small plain earrings or none. Soft, even front lighting with no harsh shadows. Plain
> solid deep slate-blue background. Sharp focus, natural skin texture, 85 mm portrait lens look. Square 1:1, high
> resolution. Not resembling any real person, celebrity or fictional character. No text, no watermark, no hands in
> the picture, nothing covering the face.

If the tool has a "negative prompt" box, put: *cartoon, anime, 3D render, illustration, celebrity, famous person,
fictional character, costume, revealing clothing, cleavage, heavy jewellery, tiara, text, watermark, logo, hands,
sunglasses, hat.*

Make several and pick one that looks natural to you at phone size.  Look closely at eyes, teeth, ears and hair line:
AI pictures often go wrong there.

## 5. The other pictures: edit, do not generate again

A fresh prompt gives a different face.  Use the tool's **edit** feature on the base picture instead (called edit,
inpaint, generative fill, vary region or similar): select **only the mouth area** (or only the eyes for the blink)
and use these instructions.

| File | Edit instruction (mouth area selected) |
|---|---|
| open | Lips parted as when saying "ah", jaw slightly open, upper teeth just visible. Change nothing else. |
| wide | Lips stretched sideways as when saying "ee", teeth slightly apart and visible. Change nothing else. |
| round | Lips rounded and pushed slightly forward as when saying "oo", small round opening. Change nothing else. |
| closed | Lips pressed gently together as when saying "m". Change nothing else. |
| teeth | Upper front teeth resting lightly on the lower lip as when saying "f". Change nothing else. |
| blink (eyes selected) | Eyes gently and fully closed, natural eyelids. Change nothing else. |
| smile (mouth and cheeks) | Warm, open, natural smile showing the upper teeth. Change nothing else. |

Check: open the base picture and each other picture and flick between them on the phone.  Nothing may move except the
mouth (or the eyes): no shift of the head, the hair, the collar, the light or the background.  If something moves,
edit again with a smaller selection.

## 6. Checks before you upload

- [ ] Reverse image search the base picture (Google Lens or TinEye): no close match to a real person.
- [ ] It does not remind you of any famous person or character (ask one other person too).
- [ ] All files square, same size, PNG, named as in section 3.
- [ ] The flick test in section 5 passes.
- [ ] You kept the tool's name, plan, date and prompts, and a copy of its commercial-use terms.

## 7. What happens next

Upload the files in this conversation.  I will:

1. Put them in the guide screen and on Today, and send you screenshots and a short check of the talking face.
2. Write the code that swaps the pictures with the voice (a hard swap every 90 ms, as in lip-sync animation; the face
   holds still under reduced motion), with tests.
3. Check the files against the App Store rules (size of the app, privacy, the AI label) before they go into Git.

## 8. Tools compared (14-Dec-2026)

From third-party summaries of each tool's terms (Adobe, OpenAI, Google and Midjourney pages could not be opened from
the build environment).  Prices vary between sources.  Check the official page when you buy.

| Tool | Commercial use | Mouth-only edits (the flick test) | Watch out for | About |
|---|---|---|---|---|
| **Adobe Firefly** (own model) + generative fill | yes on paid plans; trained on licensed material; IP cover reportedly enterprise only | best: only the selected area changes, everything else stays pixel-identical | use Adobe's own Firefly model, not the partner models offered in the same app | ~USD 10/month (Standard) |
| **Google Gemini** (Nano Banana) | allowed under Google's terms | very good at keeping the same face across edits, but the whole picture is redrawn | visible sparkle watermark on free and AI Pro app images: use AI Studio / the API or a plan without it, never crop it out; invisible SynthID always | free tier / pay per image |
| **ChatGPT** images | you own the output; no indemnity on normal plans | edits can drift the face slightly | output may not be unique | ChatGPT Plus |
| **Midjourney** | paid plans only; companies above USD 1 M revenue need Pro or Mega | weaker for exact, small edits | images public unless stealth (Pro) | from ~USD 10/month |

Recommendation: Adobe Firefly Standard for one month; it covers the base portrait and the eight edits.
Abhishek's cost decision.

## 9. Using Gemini first (Abhishek's choice, 14-Dec-2026)

Use **Google AI Studio** (aistudio.google.com) with the image model, not the Gemini app: the app puts a visible
sparkle mark on free and AI Pro pictures.  An invisible SynthID mark is always in Gemini pictures; that is fine (the
app says the guide is AI anyway).

1. Sign in, choose the image model (Nano Banana), paste the prompt from section 4 with your `[LOOK]`.  Make several,
   pick one, download it as the base.
2. For each of the other eight pictures: start a new prompt, **upload the base picture** (always the base, never an
   edited one, or small changes add up), and write: *"Edit this photo. Change only the mouth: [instruction from
   section 5]. Keep the face, eyes, skin, hair, clothes, lighting, framing and background exactly the same."*
3. Gemini redraws the whole picture, so do the flick test of section 5 carefully.  If the face shifts, try again or
   tell me which picture: we can switch to Firefly for the edits only.
4. If any picture shows a visible mark, do not crop it: tell me.
5. Free tier: Google may use prompts and pictures to improve its products and people may review them.  Nothing
   private goes in (a fictional face), so this is acceptable; never upload real people's photos.
6. Keep a screenshot of the AI Studio page (model name, date) and of the terms page you accepted.
