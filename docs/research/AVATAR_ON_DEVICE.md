# Realistic guide avatar on the phone (option B), 14-Dec-2026

Abhishek chose option B: a realistic, human-looking AI guide animated on the phone (no per-minute cloud cost,
works offline).  App Store approval is the acceptance test.

## Duix Mobile (github.com/duixcom/duix-mobile): rejected as a production dependency

Read from the repository itself (a shallow clone; nothing was run):

- **Licence**: "duix.com Community License".  It is royalty-free only while the product has at most 1,000
  monthly active users.  Above that, "you must request a license from duix.com, which duix.com may grant to
  you in its sole discretion".  It also requires "Powered by Duix.com" in the product, plus an indemnity.  A
  global paid app cannot depend on a licence the vendor may refuse.
- **iOS build**:
  - It ships closed binary frameworks, including `GJLDecry.framework` (decryption, which cannot be audited).
  - It includes the old OpenUDID device-identifier library (`GJLOpenUDID.m`), the kind of identifier that
    Apple's anti-fingerprinting rules target.
  - The repository has no privacy manifest.
  - Its privacy statement says the SDK collects device information and usage metrics (kept for 6 months).
    We would have to declare that.
- **Faces**: there are four stock avatars (Leo, Oliver, Sofia, Lily).  Original faces come only through
  Duix's own custom service, made from a 15-second to 2-minute video of a person.  CON-01 needs original,
  rights-cleared guides per destination.
- **Size**: the Android code is 281 MB and the iOS code 96 MB in the repository.  Models are downloaded at
  runtime from GitHub releases.

Perso's on-device SDK and NanoAvatar could not be read from this environment, because their hosts are blocked.
Perso is a commercial SDK with unknown pricing.  NanoAvatar's licence is unverified.

## Recommended App-Store-safe path: our own lip-sync renderer, no avatar SDK

Realistic portrait frames are made once per guide, then played by our own code in step with the guide's speech:

1. **Make the frames once.**  For each guide (for example Aiko and Ren), generate an original, synthetic,
   rights-cleared photoreal portrait, then a small set of frames from it:
   - mouth shapes for the speech sounds (about 12 to 15 visemes),
   - two or three blink frames,
   - a few idle micro-movements.

   Use a generation tool whose licence allows commercial use, and check that each face does not resemble a
   real person.
2. **Play them on the phone.**  The text-to-speech engine's timing marks pick the frame to show; Android and
   iOS both expose word and phoneme progress.  Frames crossfade at 30 fps.  This is pure Flutter: no native
   SDK, no network, no telemetry, and a few megabytes per guide.
3. **Show it.**
   - Large on the home screen (direction B, "face to face"), and small in a circle elsewhere.
   - Captions are always on, and the "AI guide" label is always visible.
   - The reduced-motion setting shows a still portrait.

**Trade-off**: up close it looks less natural than a neural renderer.  But it passes review, costs nothing
per minute, works offline and is fully ours.  A neural on-device renderer can replace step 2 later, if a
permissively licensed, App-Store-clean one appears.

## Next steps

1. Abhishek picks the home direction.
2. Build the renderer with placeholder frames and a test screen (one session); CI produces an APK for his
   phone.
3. Generate the real frames.  This needs an image-generation tool with a commercial licence, which is a cost
   decision of Abhishek's; the figure will come with the options.
