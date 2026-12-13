# SAMEE-UL-QURAN — Implementation Status

Last reviewed: 2026-12-13

## Product commitments
- Free charitable app: no ads, subscriptions, premium tier or sale of access.
- Final Quran coverage: all 114 surahs, 6,236 ayahs and 30 juz. A smaller supervised pilot may be used only as a staged test, not as the product's final scope.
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
- Full Quran study/listening view with all 114 surahs selectable; selected surah exposes its exact ayah count and all ayah numbers. Selected ayah is reported to Quran Lab with `session.reportRecited` for documented usage statistics (not as an assessment).
- Full Quran text asset `assets/quran/quran-uthmani-v1.1.txt` and 114-surah metadata are bundled. The listening screen now offers all 114 surahs and an ayah selector based on each surah's metadata; selected ayah text is displayed. Automated tests check 114 surahs, 6,236 numbered ayahs, unique keys and per-surah counts.
- Added a reproducible Tanzil source downloader (`tools/download_tanzil_sources.py`) for obtaining official source files and recording SHA-256 hashes. It is not yet the provenance of the currently bundled mirror export.
- Live phonetic token trace from `chunk.decoded.tokens`, with settled versus tentative token styling and per-token time/confidence available on tap/hover; this is sound-unit tracing, not Arabic word alignment.
- Learner-controlled practice completion tracking for the seven Al-Fatihah ayahs; it records practice completion only and does not claim memorization correctness.
- Listening sessions request model heads and retain the final decoded output returned by `session.finish()`; Stop and auto-silence share the same finish result.
- Model calibration metadata is displayed (format, model id, contexts and presets) when supplied by the model.
- On model load, the app fetches the Quran Lab reference pack and reads all Juz 1 phonetic records: Al-Fatihah 1:1-7 and Al-Baqarah 2:1-141. It validates non-empty word records, word indexes, unit/flag lengths, legal forms and madd unit indexes before counting ayahs, words and madd entries. This is reference-data structural validation only, not audio scoring.
- The sample-clip action now reports a clear message when a model build supplies no sample clips instead of indexing an empty list.
- SDK diagnostic report display.
- GitHub Actions workflow for Flutter analysis, widget tests and Android debug APK build.
- Android build workflow sets minSdk 26 and package ID `org.sameeulquran.sameeulquran`.
- FastAPI remote audio upload route removed from active app; backend is not used for learner audio.
- Development-only Arabic transcript comparison now distinguishes omission, addition, substitution and pure word-order differences, with unit tests. It accepts text only, requests teacher review for differences and explicitly does not assess audio, Tajweed or pronunciation; it is not connected to learner-facing correction.

## Not yet implemented or verified
- The app-owned calibrated audio-to-reference judge is not implemented. The backend text comparator is only a development test utility and is not connected to microphone audio or learner feedback. Quran Lab's SDK exposes calibration metadata and phonetic reference records but does not itself align or compare them with learner audio. Reference-pack conformance vectors are not a substitute for judge validation.
- Streaming chunk heads and final take output are available from the SDK, but no validated scoring engine is connected. The app detects missing calibration/reference and reports it rather than inventing data.
- The app now loads the bundled full Quran text export and exposes all 114 surahs and their ayahs. Word-level timing/alignment is not included. The bundled export came from `dotquran/corpus` at the recorded source blob; exact byte/codepoint equivalence against a fresh official Tanzil download and the corresponding redistribution terms still require final audit before public release.
- Licensed non-Mishary reciter audio and exact word/phrase/ayah alignment have not been supplied or integrated.
- The current token trace is phonetic output only; it is not yet aligned to the displayed Arabic words, so word-by-word highlighting remains disabled.
- Immediate mid-ayah correction remains disabled until the exact streaming judge, calibration/reference data and published vectors are implemented and independently validated.
- GitHub Actions Run #116 passed: Flutter analysis, Flutter tests, Android debug APK build, and artifact upload. This is CI validation, not physical-device acceptance.
- The portal's generated apps key has not been verified against Android package ID `org.sameeulquran.sameeulquran`.
- The key has not been installed on a developer machine as local `quranlab.json`.
- No model download, sample clip, microphone session or diagnose report has yet been verified on a physical Android device.
- Android signing certificate digests have not yet been added to the Quran Lab app settings.

## SDK behaviour and privacy
- The SDK runs recognition on the learner's device. First model download requires internet; subsequent use can work offline.
- Quran Lab's own optional recording-sharing consent sheet must remain intact. Learners choose whether to share; never suppress the sheet.
- Quran Lab sends anonymous usage counts/durations and error reports; these are always on according to its SDK docs.
- The app must disclose this behaviour in its privacy notice and Google Play Data Safety declarations.

## Calibrated feedback engine specification reviewed
- Reviewed Quran Lab's current authoritative engine specification and recorded the exact integration gates in `docs/CALIBRATED_FEEDBACK_ENGINE.md`.
- The documented engine scores only after a complete ayah take, using whole-take heads, dynamic model calibration, reference units and matching published engine vectors. Mid-recitation interruption is not supported by this calibrated workflow.
- No learner-facing automatic flags or corrective audio have been enabled. Implementation remains blocked until the exact algorithm, matching vectors and licensed aligned recitation assets are integrated and validated.
- GitHub Actions runs #42 and #43 completed successfully for backend tests and Android debug build; this confirms build/test success, not calibrated audio-scoring correctness.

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


## Full Quran source ingestion status
- Official Tanzil source download automation committed on `feature/full-quran-content-architecture`.
- Before use, run the script locally, inspect `data/raw/tanzil/SOURCE_MANIFEST.json`, verify source files and retain the Tanzil notice.
- Do not claim full Quran is available in the app until the downloaded corpus is validated and the Flutter data loader/UI are migrated and tested.


## Full Quran integration update
- Bundled corpus source: Tanzil Project Uthmani 1.1, mirrored verbatim in `dotquran/corpus` processed export; the Quran text itself is retained verbatim, with ayah numbering records 1..6,236. The mirror also includes separate basmala-only records numbered 0; these are not counted as numbered ayahs and are not inserted into the numbered ayah reader.
- Corpus was structurally checked before commit: 114 surahs, 6,236 numbered ayahs, no duplicate surah:ayah keys, and per-surah counts match metadata.
- App startup repeats structural coverage validation before enabling the Quran reader.
- The earlier Juz 1-only asset remains in the repository for the original audit test; the active listening reader now uses the complete corpus asset.
- Important: this completes Quran text coverage and surah/ayah navigation only. It does not complete licensed reciter audio, word timing, phonetic alignment, or validated Tajweed/audio correction.


## CI build artifact
- Run #116 passed both jobs: backend text tests and Android debug job (Flutter analyze, Flutter tests, debug APK build, artifact upload).
- Artifact name: `samee-ul-quran-debug-apk`; it is a CI debug APK for installation testing only, not a Play Store release AAB.
- Artifact is retained by GitHub Actions for 14 days from 2026-12-13 16:55 UTC.
