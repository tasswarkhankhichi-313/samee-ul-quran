# Real-time correction workflow

## Intended learner experience

1. Start the microphone and continuously listen to the learner.
2. A validated feedback adapter may submit a correction only when the official calibrated engine identifies a supported issue.
3. Stop learner-microphone capture before playing the correction recording.
4. Play the licensed reference audio for the smallest useful scope: word, phrase, or full ayah.
5. Stop all app speech and wait silently for the learner's retry.
6. Resume microphone capture and continue checking the retry.
7. Once the calibrated engine accepts the passage, continue listening through the next ayat.
8. Repeat this cycle at each validated issue. Uncertain results go to repeat/teacher review, never a red error label.

## Implemented foundation

- `lib/src/correction_flow.dart` contains a deterministic state machine for listening, correction playback, silent retry, teacher review and session completion.
- `test/correction_flow_test.dart` tests the safe state transitions and rejects incomplete correction evidence.
- The state machine is orchestration only. It does not recognize speech, compare ASR text with Quran text, grade Tajweed, or choose confidence thresholds.

## Required before connecting real correction

- Obtain and follow Quran Lab's current official calibrated feedback-engine specification.
- Implement its whole-take heads, calibration, reference/context/preset and status handling exactly.
- Add all published engine vectors and match their expected flags and numeric tolerances.
- Use a verified Quran text source and properly licensed reciter recordings, with exact word/phrase/ayah alignment.
- Verify microphone stop/start around playback to prevent the app from recognizing its own speaker output.
- Add a no-feedback/uncertain path and test noisy rooms, pauses, repeated words, omissions, substitutions and children’s voices.
- Have qualified Qaris validate every enabled check before supervised learner testing.

Until these requirements pass, the app must continue to show recognition output only. Never derive a learner-facing correction by diffing `chunk.decoded.text` against Quran text.
