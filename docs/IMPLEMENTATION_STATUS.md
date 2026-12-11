# SAMEE-UL-QURAN — Implementation Status

Last reviewed: 2026-12-11

## Product commitments
- Free charitable app: no ads, subscriptions, premium tier or sale of access.
- First pilot: supervised Juz 1 testing in a madrasa.
- Urdu-first interface; Quran text must come from a verified, properly licensed source.
- Automatic feedback is educational assistance, never a religious ruling or replacement for a qualified teacher.
- Do not retain learner audio by default. Explain Quran Lab's own optional recording-sharing sheet and its always-on anonymous usage/error analytics in the privacy notice.

## Repository status
- Backend prototype exists: FastAPI health endpoint, Arabic text normalisation/comparison, disabled-by-default remote ASR adapter, and initial tests.
- Flutter project scaffold has now been added under `lib/` with a first listening screen and Quran Lab Flutter dependency.
- The app reads its key from compile-time configuration; no key is committed.
- This scaffold has not yet been compiled or run on a physical Android device.

## SDK integration
- Package: `quranlab_tajweedformer: ^4.2.0`.
- Flutter requirement: 3.41 or later; Android minimum API 26.
- First model load requires a connection and downloads the model; subsequent recognition can run offline.
- The SDK listens and returns decoded phonetic output. It does not decide whether a learner made a Quranic or Tajweed mistake.
- The screen currently displays only the recognised output. No error flags or scoring are implemented.

## Critical feedback-engine requirement
Never compare `chunk.decoded.text` directly with Quran text to decide a mistake. Never invent thresholds or use an LLM to judge recitation.
Before enabling feedback:
1. Read Quran Lab's current calibrated feedback-engine specification.
2. Use whole-take heads, model-provided calibration and reference data, and the prescribed context/preset.
3. Implement the published algorithm exactly, including status handling.
4. Add Quran Lab's published engine vectors as unit tests and require all numeric tolerances and flags to match.
5. If calibration/reference is unavailable, show only what the model heard and do not flag anything.
6. The current V4 calibration may mark gemination off and qalqalah experimental; read status dynamically and never claim unsupported checks.

## Still required before a pilot APK
- Confirm the registered Android application ID matches the Quran Lab apps key.
- Add the local ignored `quranlab.json` file on the developer's machine; never commit it or paste its value into chat.
- Generate the complete native Android project with Flutter 3.41+ and set minSdk to 26.
- Build and test on a supported physical Android phone; verify microphone permission and first model download.
- Add a no-microphone sample-clip test and run `client.diagnose()`.
- Add the correct square app icon and complete Quran Lab's app declaration using evidence from the project.
- Add verified Juz 1 Quran text/phonetic reference with documented source and licence. Do not transcribe Quran text from memory.
- Implement the official calibrated feedback engine and its published test vectors before showing error feedback.
- Test with qualified Qaris and supervised learners, including children's voice recordings, and document limitations.
- Complete privacy policy and Google Play Data Safety disclosures, including Quran Lab's optional recording-sharing consent and anonymous telemetry.
- Remove or clearly isolate the unused remote-ASR backend route before production; do not send learner audio to a server for normal recognition.

## Build command (after local key file is created)
```bash
flutter pub get
flutter run --dart-define-from-file=quranlab.json
```

For Android release, use the same key file at build time and never put the key in source control.
