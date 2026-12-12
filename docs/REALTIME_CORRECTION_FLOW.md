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

Quran Lab's SDK streams decoded output and per-chunk model heads while the learner recites, and `session.finish()` returns the complete take heads. The SDK itself does not judge mistakes. A streaming judge could in principle respond during recitation, but it must be implemented from the exact published calibration/reference algorithm and validated vectors; whole-take calibration must not be naively applied to individual chunks. The current SDK guide states that the model build served at the time of that guide may expose `model.reference == null`. Until the loaded model supplies the required reference and a verified judge is implemented, this app must not announce learner errors or play corrective Quran audio.

## Implemented orchestration

- `lib/src/correction_flow.dart` models listening, completed-take assessment, correction playback, silent retry, teacher review and completion.
- `test/correction_flow_test.dart` checks the state transitions and rejects corrections without traceable evidence and licensed reference audio.
- This state machine does not itself run speech recognition or the calibrated scoring algorithm.

## Required integration work

- Request the required model heads on each take; inspect the exact heads and calibration expected by the loaded model version. `session.finish()` returns the complete take heads, and chunks expose streaming heads.
- Implement the app-owned judge against the loaded model's `model.calibration`, `model.reference`, context and preset. The SDK publishes the calibration schema/accessors and reference records, but explicitly leaves alignment and comparison to the app; do not claim that a ready-made feedback algorithm is included. Keep learner-facing scoring disabled until the judge is independently specified, implemented and validated with qualified Qaris.
- Enable only checks whose calibration status is `validated`. Experimental or unverified checks require explicit opt-in and clear labels; `off` checks never show.
- The SDK repository publishes reference-record conformance vectors (41 ayah vectors in its fixture index) and reference-pack integrity metadata. These validate reference serialization/data, not a complete audio-to-error judge. Add applicable reference-vector conformance tests separately from judge validation.
- Keep Quran text and phonetic reference sourced from the SDK/reference dataset with its stated Hafs 'an Asim scope; verify any displayed Arabic text source and licence.
- Obtain properly licensed reciter audio and exact word/phrase/ayah timing alignment before playing corrections. Never synthesize Quran recitation.
- Stop microphone capture before playback and resume only after playback finishes; test echo and audio-route changes on physical Android phones.
- Have qualified Qaris validate every enabled check. Phone recordings and children's voices are documented weak cases and need supervised evaluation.

Never diff streaming `chunk.decoded.text` against Quran text to declare an error. Never invent confidence thresholds or ask an LLM to judge recitation.
