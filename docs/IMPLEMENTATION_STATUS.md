# SAMEE-UL-QURAN — Implementation Status

Last reviewed: 2026-12-11

## Product commitments
- Free charitable app: no ads, subscriptions, premium tier or sale of access.
- First pilot: supervised Juz 1 testing in a madrasa.
- Urdu-first interface; Quran text must come from a verified, properly licensed source.
- Automatic feedback is educational assistance, never a religious ruling or replacement for a qualified teacher.
- Do not retain learner audio by default. Explain Quran Lab's own optional recording-sharing sheet and its always-on anonymous usage/error analytics in the privacy notice.

## Implemented in repository
- Flutter app shell and Urdu-first listening screen.
- Safe correction-flow state machine (`lib/src/correction_flow.dart`) with listening, completed-ayah assessment, verified correction playback, silent learner retry, teacher-review and completion states. This follows Quran Lab's documented whole-take feedback timing; it does not yet perform calibrated scoring.
- Unit tests for correction-flow transitions and rejection of incomplete correction evidence (`test/correction_flow_test.dart`).
- Calibrated whole-ayah correction workflow, timing limitation and integration gates documented in `docs/REALTIME_CORRECTION_FLOW.md`.
- Quran Lab Flutter SDK dependency pinned to the 4.2.x line.
- Key read from ignored local `quranlab.json`; no key is committed.
- Model download/loading progress.
- SDK-provided sample-clip test without microphone.
- Live microphone listening with a visible active indicator and stop control.
- Display of the model's decoded output only.
- Listening sessions now request the five whole-take heads required by Quran Lab's calibrated base engine (`log_probs`, `inter1_log_probs`, `timing_log_probs`, `attr_qalqalah`, `gem`) and finish the take on auto-silence or Stop. The returned heads are not yet scored or converted into learner feedback.
- SDK diagnostic report display.
- GitHub Actions workflow for Flutter analysis, widget tests and Android debug APK build.
- Android build workflow sets minSdk 26 and package ID `org.sameeulquran.sameeulquran`.
- FastAPI remote audio upload route removed from active app; backend is not used for learner audio.

## Not yet implemented or verified
- Quran Lab's calibrated feedback algorithm and matching engine-vector tests are not integrated yet.
- Whole-take SDK heads are now requested and the take is finished, but the returned heads, model calibration, reference lookup and context/preset handling are not yet connected to a scoring engine.
- Licensed reciter audio and exact word/phrase/ayah alignment have not been supplied or integrated.
- Mid-ayah interruption is not supported by Quran Lab's documented calibrated engine; first pilot correction is after each completed ayah take.
- GitHub Actions build is running for the latest commit; success is not yet confirmed.
- The portal's generated apps key has not been verified against Android package ID `org.sameeulquran.sameeulquran`.
- The key has not been installed on a developer machine as local `quranlab.json`.
- No model download, sample clip, microphone session or diagnose report has yet been verified on a physical Android device.
- Android signing certificate digests have not yet been added to the Quran Lab app settings.

## SDK behaviour and privacy
- The SDK runs recognition on the learner's device. First model download requires internet; subsequent use can work offline.
- Quran Lab's own optional recording-sharing consent sheet must remain intact. Learners choose whether to share; never suppress the sheet.
- Quran Lab sends anonymous usage counts/durations and error reports; these are always on according to its SDK docs.
- The app must disclose this behaviour in its privacy notice and Google Play Data Safety declarations.

## Critical feedback-engine requirement
Never compare `chunk.decoded.text` directly with Quran text to decide a mistake. Never invent thresholds or use an LLM to judge recitation.
Before enabling feedback:
1. Read Quran Lab's current calibrated feedback-engine specification.
2. Use whole-take heads, model-provided calibration and reference data, and the prescribed context/preset.
3. Implement the published algorithm exactly, including status handling.
4. Add Quran Lab's published engine vectors as unit tests and require all numeric tolerances and flags to match.
5. If calibration/reference is unavailable, show only what the model heard and do not flag anything.
6. Only checks marked validated may appear by default. Experimental/unverified checks need explicit opt-in and clear labeling.
7. Test with qualified Qaris before any learner-facing correction is released.

## Remaining before a supervised pilot APK
- Confirm the Quran Lab apps key is registered for `org.sameeulquran.sameeulquran`.
- Add the key locally in ignored `quranlab.json`; never commit it or paste it into chat.
- Wait for GitHub Actions to finish; fix any compile/test errors.
- Build and test on a supported physical Android phone; verify microphone permission and first model download.
- Run the SDK sample clip and inspect `client.diagnose()`.
- Add the correct square app icon and complete Quran Lab's app declaration with evidence from the project.
- Add verified Juz 1 Quran text/phonetic reference with documented source and licence.
- Implement the official calibrated feedback engine and its published test vectors before showing error feedback.
- Test with qualified Qaris and supervised learners. For children, obtain school and guardian consent and use supervised sessions.
- Complete privacy policy and Google Play Data Safety disclosures.

## Build command (after local key file is created)
```bash
flutter pub get
flutter run --dart-define-from-file=quranlab.json
```

For Android release, use the same key file at build time and never put the key in source control.
