# Juz 1 reference: source, scope and release gates

## Scope
The first pilot covers exactly 148 ayah identifiers:
- Al-Fatihah 1:1-7 (7 ayat)
- Al-Baqarah 2:1-141 (141 ayat)

The machine-readable scope index is `backend/app/juz1_scope.py`. Its tests verify the range and count only; they do not verify Quran text or phonetic content.

## Phonetic reference source
For the TajweedFormer V4 integration, the phonetic reference must come from the loaded Quran Lab model/reference dataset, not from manually typed text or an LLM. The reference is scoped to Hafs 'an Asim via tariq al-Shatibiyyah. It represents the model's expected phonetic units, including word boundaries; it is not itself a display-ready Quran text, translation, tafsir, or reciter recording.

At runtime the app must fetch the reference and validate every ayah in the exact scope above. A count of 148 alone is not sufficient evidence that every record is valid; each record must have non-empty ordered units and valid word-boundary structure. Any missing or malformed record keeps automated correction disabled.

## Separate content requirements
- Displayed Arabic Quran text: use a separately verified mushaf text source with documented edition and licence.
- Indo-Pak and Uthmani display: verify both scripts against an authorized mushaf source; do not infer one script by changing glyphs.
- Translation and tafsir: include only sources with documented permission/licence and verified attribution. Keep Sunni source selection as a product requirement.
- Corrective recitation audio: use a properly licensed reciter recording with exact ayah/phrase alignment. Never synthesize Quran recitation.

## Feedback-engine release gate
The SDK is an inference engine, not a ready-made correction judge. Do not compare decoded text with the ayah to declare a mistake. The app must implement Quran Lab's documented whole-take calibrated computation, read thresholds from the loaded model calibration, use only checks whose status is `validated` by default, and pass the published engine vectors for the exact calibration SHA before showing any learner-facing correction.

The engine assesses one ayah from start to stop after the take ends. Therefore, this release gate does not authorize interruption in the middle of an ayah. During recitation, show only what the model heard. After the take, a validated flag may select a licensed aligned correction recording; then the app must stop the microphone, play the correction, remain silent, and listen to the learner's retry.

## Current status
This commit adds a tested scope index and provenance/release-gate documentation. It does not add Quran text, phonetic rows, reciter audio, the calibrated scoring algorithm, or an enabled automatic correction feature.
