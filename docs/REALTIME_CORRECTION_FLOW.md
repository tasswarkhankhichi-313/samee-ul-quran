# Calibrated ayah correction workflow

## What the learner experiences

1. The learner chooses the ayah and starts reciting. The app listens continuously and may display the words the model currently hears.
2. The app ends the take at the ayah boundary or configured silence boundary.
3. The calibrated feedback engine assesses the completed take using the whole-take heads, the loaded model's calibration and the model's Quran reference.
4. If a validated check flags a specific supported difference, stop microphone capture and play the licensed reciter audio for the smallest correctly aligned passage available.
5. When the reference audio ends, the app becomes silent and listens to the learner's retry.
6. Assess the retry as a new completed take. If accepted, proceed to the next ayah. If another validated issue is found, repeat correction playback.
7. If calibration, reference, or evidence is missing or uncertain, do not mark an error; ask for a repeat or teacher review.

## Important timing limitation

Quran Lab's published calibrated engine is a whole-take computation. Its documentation says flags are calculated after the take ends; while the learner is reciting, the app may show only what the model heard. Therefore this release must not promise interruption at the exact instant of a mid-word mistake. The safe supported first pilot is correction immediately after the current ayah take finishes. A true mid-ayah interruption requires a separately designed and independently validated streaming method; it cannot reuse the whole-take thresholds on individual chunks.

## Implemented orchestration

- `lib/src/correction_flow.dart` models listening, completed-take assessment, correction playback, silent retry, teacher review and completion.
- `test/correction_flow_test.dart` checks the state transitions and rejects corrections without traceable evidence and licensed reference audio.
- This state machine does not itself run speech recognition or the calibrated scoring algorithm.

## Required integration work

- Request the five documented heads on each take: `log_probs`, `inter1_log_probs`, `timing_log_probs`, `attr_qalqalah` and `gem`.
- After `session.finish()`, run the published calibrated algorithm using `model.calibration`, `model.reference`, the correct context and the `strict` preset.
- Enable only checks whose calibration status is `validated`. Experimental or unverified checks require explicit opt-in and clear labels; `off` checks never show.
- Fetch and pin the engine-vector file matching the loaded model calibration SHA-256. Match all published numeric tolerances and flags in tests.
- Keep Quran text and phonetic reference sourced from the SDK/reference dataset with its stated Hafs 'an Asim scope; verify any displayed Arabic text source and licence.
- Obtain properly licensed reciter audio and exact word/phrase/ayah timing alignment before playing corrections. Never synthesize Quran recitation.
- Stop microphone capture before playback and resume only after playback finishes; test echo and audio-route changes on physical Android phones.
- Have qualified Qaris validate every enabled check. Phone recordings and children's voices are documented weak cases and need supervised evaluation.

Never diff streaming `chunk.decoded.text` against Quran text to declare an error. Never invent confidence thresholds or ask an LLM to judge recitation.
