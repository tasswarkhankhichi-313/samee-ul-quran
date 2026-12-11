# Samee-ul-Quran — MVP Scope

## Purpose
A free, charitable Quran memorisation listening assistant (Sadaqah Jariyah). The app is not a general Quran audio player.

## First release
- Android app, with the first para (Juz 1) as the initial supervised test content.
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

## Out of scope for the first MVP
Teacher dashboards, social features, leaderboards, multiple reciters, downloads, bookmarks, advanced analytics, and unrelated Quran-app features.
