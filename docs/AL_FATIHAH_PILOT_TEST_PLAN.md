# Al-Fatihah Pilot — Test Plan

Status: text-alignment regression tests added; microphone/ASR and calibrated Tajweed validation are not yet performed.

## Purpose

Establish a small, reproducible first milestone using the seven Al-Fatihah ayahs already present in the bundled Tanzil Uthmani text asset. This pilot validates the existing conservative Arabic text-alignment helper only. It is not an audio-recognition benchmark and does not grade recitation.

## Automated checks

Run:

```bash
flutter test test/al_fatihah_pilot_test.dart
flutter test
flutter analyze
```

The focused test verifies:

1. The bundled reference contains exactly Al-Fatihah 1:1–1:7.
2. Every canonical ayah aligns with itself after the helper's documented normalization.
3. A deliberately omitted reference word remains unmatched.
4. A deliberately substituted token remains unmatched at its reference position.
5. Empty and Latin-script recognition output produces no alignment.

## What these tests do not prove

- They do not record or decode a learner's voice.
- They do not establish ASR word error rate or confidence.
- They do not detect extra spoken words; the current alignment helper only returns expected-reference word matches.
- They do not identify phoneme, makhraj, madd, ghunnah, qalqalah or other Tajweed errors.
- They do not prove that a mismatch was spoken by the learner; it may be an ASR transcription error.
- They do not validate the Quran Lab calibrated feedback engine.

The UI must continue to describe alignment as preliminary text matching, not a learner mistake or Tajweed verdict.

## Manual supervised pilot after CI

1. Confirm the Quran Lab key is configured for the exact Android application ID on the test build.
2. Install a debug APK on a physical Android device and verify microphone permission, model download and SDK diagnostics.
3. Test each of the seven ayahs with consenting adult volunteers first; record whether the SDK returns Arabic script, phonetic tokens or no usable text.
4. Compare recognition output with a qualified teacher's independently noted reference. Keep ASR errors separate from actual recitation errors.
5. For children, obtain school and guardian consent and run only supervised sessions. Do not retain raw audio by default.
6. Do not enable automatic correction, Tajweed grading or automatic ayah advancement until the calibrated engine's matching published vectors, licensed aligned reference audio and qualified-Qari review are complete.

## Acceptance criteria for this milestone

- All automated text regression tests pass.
- Existing full test suite and static analysis pass.
- No UI message calls an unmatched word a confirmed recitation mistake.
- No automatic correction audio or Tajweed score is shown.
- Device and teacher-review results are recorded separately from automated text tests.
