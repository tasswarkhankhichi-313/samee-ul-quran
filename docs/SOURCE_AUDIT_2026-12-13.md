# Full Quran source audit — 13 December 2026

## Decisions

This audit corrects two source assumptions before any production import.

### Quran text

The current `main` branch of [Quran Core Dataset](https://github.com/mjmirza/quran-dataset) describes 114 surahs, 6,236 ayahs, Uthmani text and six validation layers. Its current LICENSE file, however, identifies **OpenRoots Agent License 2.3**, effective 27 August 2026. The repository's README still contains CC BY 4.0 wording, but the operative current LICENSE file must not be ignored. The LICENSE also says earlier releases retain their earlier terms. Do not copy current-main data into this app under an assumed CC BY 4.0 grant.

The repository NOTICE says its Arabic text and structural metadata originate from Tanzil under CC BY 3.0. For the app's production corpus, use the direct Tanzil download and metadata source, preserve the required attribution, and do not modify the Quran text. Quran Core can be used as a validation/reference source only until the licence for a pinned release/commit is reviewed and approved.

Sources:
- https://github.com/mjmirza/quran-dataset
- https://github.com/mjmirza/quran-dataset/blob/main/LICENSE
- https://github.com/mjmirza/quran-dataset/blob/main/NOTICE.md
- https://tanzil.net/docs/Text_License
- https://tanzil.net/download/

### Recitation timing catalogue

The latest QUA release endpoint reports **v5.2.0 — 317 Recitations**, published 12 December 2026. The release provides `manifest.json`, `catalog.json`, and individual timing-package ZIPs. The QUA Dataset License 1.0 applies to timing/catalog data and requires the related feature to remain free to all users, prohibits paywalls/paid tiers/rationing for that feature, prohibits ads interrupting or blocking recitation, prohibits selling or republishing the data, and requires credit to QUD Technologies - Quranic Universal Audio.

The QUA licence does **not** grant rights to the underlying recitation audio or Quran text files. Each original audio source's own terms must be checked independently. A timing package must only be paired with the exact recording it identifies.

Latest release:
- https://github.com/QUD-Technologies/quranic-universal-audio/releases/tag/v5.2.0
- https://github.com/QUD-Technologies/quranic-universal-audio

### Non-Mishary reciter selection

The v5.1 release listing showed candidates such as Saad Al-Ghamdi, Abdulbasit Abdulsamad, Abdulrahman Al-Sudais and Mahmoud Khalil Al-Husary. This is a candidate list only; v5.2.0's catalogue must be checked for exact current availability, riwayah, style, coverage, quality label and matching audio URL.

Selection criteria:
1. Not Mishary Alafasy.
2. Prefer Hafs 'an Asim, Murattal, all 6,236 ayahs.
3. Prefer a QUA entry marked Verified; still disclose that QUA says its review is not a guarantee of 100% correctness.
4. Independently verify the upstream audio source permits the intended free educational use and streaming/download method.
5. Reject entries with incomplete coverage for the full-Quran default, unless explicitly labelled partial.
6. Never pair Alafasy-specific timings with another reciter.

## Implementation gate

1. Obtain Tanzil text and metadata directly, including their licence/notice files.
2. Stage them outside the app's production assets.
3. Verify all 114 surahs, 6,236 ayahs and 30 juz; compare exact text and structure with a second independently licensed reference.
4. Inspect QUA v5.2.0 catalogue and manifest to shortlist a full-coverage non-Mishary reciter.
5. Verify the original audio host's rights before enabling playback or download.
6. Import timing data only from the official QUA release channel, preserve its licence and credit, and match it to the exact audio asset.
7. Until all gates pass, show ayah-level highlighting only where appropriate; do not fabricate word timing.

## Status

This document records a source audit and implementation decision. No Quran text, audio corpus, or timing package has been copied into the Flutter app by this commit.
