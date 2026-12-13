# Full Quran Content Architecture

Status: partially implemented on `feature/full-quran-content-architecture`; audio, trusted timings, and validated correction remain unimplemented.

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

Tanzil states that verbatim copies may be copied and distributed, but changing the text is not allowed. The project must not alter the canonical Arabic text. The currently bundled export is structured as surah/ayah records from a community mirror; before public release, compare each Arabic string against a fresh official Tanzil download without Unicode normalization and confirm that this representation and redistribution comply with Tanzil's terms. Any derived word-position index must be stored separately and must preserve exact source substrings.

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


## Free-source shortlist reviewed (13 December 2026)

The following sources are candidates for the full-Quran build. "Free" is not treated as permission to mirror or redistribute every recording; the exact upstream terms below govern.

### Arabic text and structure — primary candidate

**Quran Core Dataset** — https://github.com/mjmirza/quran-dataset
- README describes 6,236 ayahs across 114 surahs, Uthmani text, word splits and juz/hizb/manzil/ruku/page/sajda metadata; the published JSON is about 19.5 MB.
- Important live-license correction: the repository's current `main` LICENSE now identifies OpenRoots Agent License 2.3 (effective 2026-08-27), not CC BY 4.0. Its own LICENSE says earlier releases retain their earlier terms, but the current branch must not be treated as CC BY 4.0. Do not import the current `main` dataset into the app until the exact release/commit's governing licence has been legally reviewed and approved.
- The NOTICE identifies Tanzil Uthmani text and Tanzil structural metadata under CC BY 3.0. This does not override the repository's separate current licence for its own schema, code and derived structure.
- Safer production baseline: obtain canonical text and metadata directly from Tanzil under its published terms; use Quran Core only as a validation/reference candidate unless a clearly permitted pinned release is confirmed.

**Mushaf-Learning/quran-text** — https://github.com/Mushaf-Learning/quran-text
- Candidate mirror for Uthmani/Simple text, translations and structural metadata.
- Its README says MIT for repository code/data packaging while Quran text remains Tanzil-sourced and requires Tanzil attribution. Verify exact files and notices before use; do not infer that every included translation shares the same licence.

### Audio — preferred free educational candidate, subject to terms

**Islamic Network / alquran.cloud audio corpus**, mirrored by **MohamedAbulgasem/Taqwa-data** — https://github.com/MohamedAbulgasem/Taqwa-data
- The live `manifest.json` fetched for this review currently lists only `ar.alafasy` (Mishary Rashid Alafasy), with 114 surah assets and a reported total of about 861 MB. Therefore this mirror does **not currently satisfy** the user's request for reciters other than Mishary; do not describe it as a multi-reciter source until its manifest actually lists other reciters.
- The repository documents Islamic Network terms as free, non-commercial redistribution for personal and educational use; audio copyright remains with the reciters/estates. Re-check the current terms and each manifest entry before use.
- Keep this as a possible technical reference for resumable surah downloads, hashes and audio packaging, not the selected non-Mishary reciter source at this stage.

**Mushaf-Learning/quran-audio / EveryAyah** — https://github.com/Mushaf-Learning/quran-audio
- Useful catalogue and URL mapping for 79+ reciters, including Al-Husary, Abdul Basit, Sudais, Saad Al-Ghamdi and others.
- The repository explicitly says its MIT licence covers metadata/scripts, not the hosted recordings. Treat EveryAyah audio as a streaming candidate only after checking the host's terms; do not assume its files can be mirrored or bundled.

### Word-level timings — candidate

**Qur'anic Universal Audio (QUA)** — https://github.com/QUD-Technologies/quranic-universal-audio
- Latest release checked 13 December 2026: v5.2.0, titled 317 Recitations, published 12 December 2026. It publishes a release manifest and catalogue, with reciter names, riwayah, style, coverage, quality labels, audio-source metadata and paired timing data.
- Provides verse/word/letter alignment data and audio catalogues.
- Its QUA Dataset License 1.0 requires the relevant app feature to remain free to every user, prohibits selling/gating/rationing the feature, and prohibits republishing the raw or converted dataset. That is broadly aligned with this project's no-ads/no-paid-tier commitment.
- Obtain timing data only through QUA's official release channels. The recitation recordings themselves remain owned by their respective rights holders and are not relicensed by QUA.
- Validate timings against the exact recording asset before enabling synchronized highlighting.

**Quran Recitation Alignment Benchmark** — https://huggingface.co/datasets/QUD-Technologies/quran-alignment-benchmark
- CC BY 4.0 benchmark with reviewed word-level ground truth for its included recordings. Useful for evaluating alignment, not a substitute for complete production timing coverage.

### Research-only / not a default production asset

**Tadabur** — https://huggingface.co/datasets/FaisaI/tadabur
- Large multi-reciter corpus with verse/word timestamps, but listed CC BY-NC 4.0. Treat as research/evaluation only unless the project's distribution and intended use are reviewed against the non-commercial ShareAlike terms.

**AQQD** — https://www.sciencedirect.com/science/article/pii/S2352340926005226
- Research dataset described as CC0 and covering selected surahs/reciters. Useful for model research, but not complete Quran audio coverage.

## Next implementation gate

1. Import the complete Quran Core text/metadata candidate into a staging directory (not directly into production assets).
2. Retain all NOTICE/licence files and upstream commit/release identifiers.
3. Generate SHA-256 manifests and run coverage checks for 114 surahs, 6,236 ayahs and 30 juz; compare overlapping Juz 1 text exactly with the existing licensed asset.
4. Generate a reciter catalogue from the Taqwa-data manifest, but do not download audio into the app until upstream terms and each recording entry have been reviewed.
5. Obtain QUA timing data through its official release channel and validate the exact reciter/audio mapping before turning on word highlighting.
6. Keep the current Quran Lab recitation-judging limitation unchanged: datasets and timestamps do not constitute a validated Tajweed judge.

No external corpus has been copied into the app in this documentation-only update. This shortlist is a source review and implementation plan, not a claim of completed full-Quran integration.


## Verified source correction and next gate (13 December 2026)

A live inspection of the Taqwa-data `manifest.json` found only one current reciter entry: `ar.alafasy` (Mishary Rashid Alafasy). The earlier shortlist wording that implied this manifest already contains multiple non-Mishary reciters was too broad and is corrected above. Do not select or integrate this corpus for the requested alternative reciter until its live manifest lists the intended reciter.

The latest QUA release page advertises 242 recitations and provides a release manifest/catalog with reciter metadata, coverage, quality labels and timing files. QUA timing data is licensed under QUA Dataset License 1.0: the feature using it must remain free to all users, and the timing data itself must be obtained from QUA release channels and must not be republished. Crucially, QUA does **not** relicense the underlying recitation audio; every audio recording still needs its own source-rights check. A QUA timing package may only be paired with the exact audio recording it identifies. Recitations marked "Known issues" must not be presented as error-free; inspect the release's issue notes and omit unsafe/problematic segments or choose a verified alternative.

Accordingly, the implementation order is:
1. Stage the Quran Core Dataset and retain its NOTICE/licence files; compare its Uthmani text and structure with the canonical Tanzil source before adoption.
2. Inspect the latest QUA release catalog for non-Mishary reciters, full-surah coverage, riwayah and quality labels. Shortlist only entries with matching audio URLs and timing packages.
3. For each shortlisted reciter, verify the original audio host's terms independently. If streaming/educational use is not clearly permitted, do not use that audio; seek permission or choose another reciter.
4. Do not use Alafasy-specific word timings with another Qari. If the selected recording has no exact validated word timings, show ayah-level highlighting only.
5. Only after these checks, import the first complete reciter's audio/timing mapping into a staging manifest and run full 114-surah coverage and playback tests.

This correction is documentation only. No Quran text, audio, timing package, or recitation model has been imported into the Flutter app by this commit.


## Live source audit correction (13 December 2026)

The current GitHub `main` branch of Quran Core Dataset was inspected directly. Its README describes the full 114-surah / 6,236-ayah Uthmani dataset and six validation layers, but its current LICENSE file is OpenRoots Agent License 2.3 (effective 2026-08-27), not CC BY 4.0. The repository says earlier releases retain their earlier terms. Therefore the project must not copy the current branch's JSON into the app under an assumed CC BY 4.0 licence. The Tanzil source text and metadata have their own CC BY 3.0 attribution requirements; this does not automatically relicense Quran Core's original schema, derived structure or code. The production text path is consequently set to direct Tanzil sourcing, with Quran Core used only as a cross-check until a pinned release licence is approved.

The latest QUA GitHub release endpoint reports **v5.2.0 — 317 Recitations**, published 12 December 2026. Its release assets include `manifest.json`, `catalog.json`, and individual timing-package ZIPs. The release terms apply to QUA timing/catalog data: the app feature using that data must be free to every user, without paywall, paid tier or rationing; ads must not interrupt or block recitation; the data may not be sold or republished; credit QUD Technologies - Quranic Universal Audio. The terms explicitly do not cover the recitation audio or Quran text files. The original audio rights must be checked separately.

Potential non-Mishary candidates visible in the prior v5.1 release listing included Saad Al-Ghamdi, Abdulbasit Abdulsamad, Abdulrahman Al-Sudais and Mahmoud Khalil Al-Husary, with differing styles/channels. The v5.2.0 catalogue must be inspected before selecting one. Do not assume that a QUA timing ZIP grants permission to redistribute its source recording. Prefer a complete Hafs 'an Asim Murattal recitation with full 6,236-ayah coverage and a clearly permitted source; treat Mujawwad and partial-coverage recordings as separate choices, not interchangeable substitutes.

### Staging decision

- **Text:** direct Tanzil Uthmani + Tanzil metadata, with licence notice and checksum; Quran Core only as an independent comparison until its current licence is cleared.
- **Audio/timings:** inspect QUA v5.2.0 catalogue and manifest; shortlist non-Mishary full-coverage reciters, then verify each upstream audio host's terms independently.
- **No false synchronization:** use QUA word timestamps only with the exact paired recording and its exact asset/version. If no matching validated timing is available, highlight the ayah only.
- **No production import yet:** this audit is not a claim that the full Quran text, recordings or timing files have been added to the Flutter assets.


## Implementation update (13 December 2026)
- Bundled text export and surah metadata are integrated in the Flutter branch.
- Listening screen now exposes all 114 surahs and ayah selectors based on the selected surah's ayah count.
- Automated coverage test validates 114 surahs, 6,236 numbered ayahs, unique surah:ayah keys and per-surah counts.
- GitHub Actions Run #116 passed Flutter analysis, Flutter tests and Android debug APK build/upload.
- Remaining source gate: bundled text was sourced from the `dotquran/corpus` mirror at the source blob recorded in `assets/quran/surah_metadata.json`; exact official-source equivalence and licence suitability must be independently confirmed before public release.
- Remaining product gates: signed AAB, physical-device checks, licensed reciter audio, exact timing data and validated recitation correction.
