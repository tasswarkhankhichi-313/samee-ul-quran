# Full Quran Content Architecture

Status: proposed implementation plan (not yet integrated into the Flutter app)

## Product target

SAMEE-UL-QURAN is intended to support the complete Quran: all 114 surahs, all 30 juz, and the full ayah range. The Juz 1 pilot is a testing milestone only; it is not the product's content limit.

The app remains free and charitable: no advertisements, subscriptions, premium tier, or monetisation.

## Source strategy

### 1. Canonical Arabic text: Tanzil Uthmani

Use the verbatim Tanzil Uthmani text as the canonical offline Arabic text asset, subject to Tanzil's published terms:
- Do not change, normalize, rewrite, or silently correct the supplied Quran text.
- Retain the complete Tanzil copyright and licence notice in distributed copies and derived bundles containing substantial portions.
- Show clear source attribution in the app and link to https://tanzil.net.
- Track upstream updates and run integrity/coverage checks before accepting an update.

Tanzil states that verbatim copies may be copied and distributed, but changing the text is not allowed. The project must not split, re-tokenize, or reassemble the canonical source in a way that changes its text. Any derived word-position index must be stored separately and must preserve exact source substrings.

Source: https://tanzil.net/docs/Text_License
Download: https://tanzil.net/download/

### 2. Quran structure and word metadata

Maintain a separate structured metadata layer for:
- 114 surahs and their names, numbers, revelation metadata where sourced;
- ayah keys and canonical order;
- juz, hizb, page, ruku and sajdah references;
- word boundaries, word positions, and any script-specific glyph metadata.

Prefer an official documented Quran content API for structured metadata and word-level objects. Quran Foundation Content API v4 documents chapters, verses, audio, juz and related resources:
https://api-docs.quran.com/docs/category/content-apis-4.0.0/

The API may be used by a backend data-import/synchronization job. Never put OAuth client secrets in the Flutter app. The current Cloudflare Worker is a backend proxy, but its current 401 response means authentication is not yet verified; do not treat the API integration as working until a real authenticated chapters/verses response is checked.

If Quran Foundation access remains unavailable, use Tanzil's published Quran metadata and a separately verified structure source. Do not silently substitute unverified community datasets.

### 3. Recitation audio

The preferred reciter remains Sheikh Mishary Rashid Alafasy, subject to recording distribution/streaming permissions being confirmed for the exact recording set.

EveryAyah is a possible source for verse-by-verse recordings, but a public download URL is not by itself proof of redistribution rights. Before bundling or mirroring recordings:
- obtain and archive the applicable licence/permission for the exact recitation files;
- record reciter, publisher/source, licence, attribution text, and source URL in a recitation manifest;
- preserve original audio files without pitch, speed, or content edits unless the rights holder explicitly permits edits;
- verify all 114 surahs and expected ayah files, with hashes and duration checks.

Until permission is verified, stream only under terms that clearly permit the intended use, or seek written permission from the rights holder. Do not label audio public domain based only on third-party repository claims.

### 4. Audio timing and Arabic word highlighting

Keep timing data separate from the Quran text:
- verse-level audio URL and duration;
- word/segment start and end timestamps, when supplied by a trusted source;
- timing source and licence;
- validation status.

Do not estimate word timings from equal divisions of an ayah or from audio duration. If trusted word timings are unavailable, highlight the current ayah only; keep word-by-word highlighting disabled until timings are validated against the exact recording.

Quran Foundation's verse SDK documentation distinguishes word audio from chapter/ayah recitation and points to the Audio API for recitation timing metadata:
https://api-docs.quran.com/docs/sdk/javascript/verses/

## App data layout

Suggested logical layout (not a commitment to ship all content inside the APK):

```text
assets/quran/
  uthmani/
    quran-text.txt                 # verbatim Tanzil source + licence notice
  metadata/
    surahs.json                    # 114 chapters
    ayahs.json                     # canonical ayah keys and indexes
    juz.json                       # 30 juz boundaries
    word_index.json                # separate offsets into canonical text
  manifest/
    text-source.json               # version, attribution, licence, checksum
    recitations.json               # reciter, source, licence, file inventory
    timings.json                   # timing source/version/licence
```

For large audio files, prefer streaming or optional user-initiated offline downloads rather than inflating the base APK. Audio downloads must be resumable, checksum-verified, and removable by the user. Do not download the entire audio library automatically.

## Data integrity gates

Before enabling full-Quran content:
1. Confirm exactly 114 surahs and 30 juz in the metadata.
2. Check each surah's ayah count against the chosen verified reference.
3. Check the complete canonical ayah sequence and unique ayah keys.
4. Compare the imported Arabic text byte-for-byte/codepoint-for-codepoint with the licensed source; do not normalize it.
5. Verify every word-index offset points to the exact substring in the source text.
6. Verify every audio file maps to the correct surah and ayah and is playable.
7. Verify every timing range is ordered, non-negative, within the audio duration, and tied to the exact audio asset hash.
8. Display source and licence acknowledgements in the app's About/Sources screen.

## Tajweed and recitation assessment boundary

Quran text, audio playback, and word highlighting do not create a validated recitation judge. The current Quran Lab SDK reports recognized phonetic output; it is not itself proof that a learner's recitation is correct or incorrect.

Do not score omissions, substitutions, makharij, madd, ghunnah, or other Tajweed rules by guessed thresholds or plain transcript comparison. Learner-facing correction remains disabled until the documented calibrated feedback engine is integrated and passes its published test vectors, followed by independent review by qualified Quran teachers/Qaris. When confidence or calibration is missing, request teacher review rather than declaring an error.

## Privacy and child-safety requirements

- Keep normal recognition on-device where supported.
- Do not retain learner audio by default.
- Do not send learner recordings or student identifiers to the content-data backend.
- Explain any third-party SDK analytics and optional recording-sharing consent accurately.
- Obtain appropriate madrasa/school and guardian consent for supervised testing with children.

## Implementation sequence

1. Add and test complete Quran text and structure metadata, retaining source notices.
2. Add a data validation test suite covering all 114 surahs and 30 juz.
3. Add the recitation manifest only after recording rights are confirmed.
4. Integrate verse playback and exact asset mapping.
5. Add trusted word timings and enable synchronized word highlighting only after validation.
6. Integrate and validate the recitation assessment engine separately.
7. Run full-content QA on physical Android devices before release.

## Current limitation

This document defines the full-Quran target and data architecture. It does not claim that full Quran text, audio, timings, or validated Tajweed assessment have already been added to the app. Those assets and integrations must be sourced, licensed, imported, and tested before the feature is marked complete.
