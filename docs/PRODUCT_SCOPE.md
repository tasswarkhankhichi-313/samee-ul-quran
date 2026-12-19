# Samee-ul-Quran — MVP Scope

## Purpose
A free, charitable Quran memorisation listening assistant (Sadaqah Jariyah). The app is not a general Quran audio player.

## Product Quran coverage
- Final product scope: the complete Quran, all 114 surahs, 6,236 ayahs and 30 juz.
- A supervised madrasa pilot may be staged with a smaller verified subset for safety and evaluation, but this is a testing strategy only and does not reduce the final product scope.
- Current feature branch integrates a full-corpus text asset with all 114 surah and ayah selectors. Public release is still gated on final source/licence verification and physical-device testing.
- Learner recites from memory using the microphone.
- Quran Lab TajweedFormer SDK performs recognition on the learner's device and returns what it heard.
- The first working milestone displays recognised output only. It does not yet declare mistakes.
- Future feedback may identify omissions, substitutions, additions, repetitions and pronunciation features only through the documented calibrated feedback engine and after validation.
- When evidence is uncertain or calibration is unavailable, do not mark a mistake.

## Accuracy and religious review
- Use a verified Quran text/reference source and preserve its attribution/licence requirements.
- Validate all detected feedback against qualified Quran teachers/Qaris before public release.
- Tajweed, makharij and pronunciation assessment are separate capabilities. Do not claim reliable grading until each check is supported by calibration and independently validated.

## Privacy
- Normal recognition runs on-device; do not send learner audio to the app backend.
- Do not retain student audio by default.
- Quran Lab's optional recording-sharing consent sheet must remain visible and controlled by each learner. Disclose it and Quran Lab's always-on anonymous usage/error analytics.
- Obtain appropriate school and guardian consent for supervised testing with children.

## Later phases
Teacher dashboards, social features, leaderboards, multiple-reciter selection, downloads, bookmarks, advanced analytics, and unrelated Quran-app features remain later-phase items. A default non-Mishary reciter must be rights-cleared before audio is enabled.


## Source ingestion
- Official Tanzil download automation: `tools/download_tanzil_sources.py`.
- Raw source staging and checksums: `data/raw/tanzil/README.md`.
- The import script has been committed but has not yet been executed against Tanzil from a developer environment; no full Quran corpus is committed or bundled yet.


## Current branch status
The full Quran text and 114-surah/ayah navigation are implemented on `feature/full-quran-content-architecture`. The current GitHub Actions workflow builds a debug APK only; a signed Play Store AAB and device acceptance test are separate release tasks.
