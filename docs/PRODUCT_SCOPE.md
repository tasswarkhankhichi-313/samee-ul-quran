# Samee-ul-Quran — MVP Scope

## Purpose
A free, charitable Quran memorization listening assistant (Sadaqah Jariyah). The app is not a general Quran audio player.

## First release
- Android app, with the first para (Juz 1) as the initial supervised test content.
- Learner recites from memory using the microphone.
- The system compares the recognized recitation with a verified Quran text.
- It aims to identify omitted, substituted, added, and out-of-order words.
- It should ask for a repeat when recognition confidence is low rather than confidently marking a correct recitation as wrong.
- It may show the relevant word/ayah and let the learner retry.

## Accuracy and religious review
- Use a verified Quran text source and preserve its attribution/licence requirements.
- Validate all detected errors against qualified Quran teachers/Qaris before public release.
- Tajweed, makharij, and pronunciation assessment are separate, harder capabilities. Do not claim reliable Tajweed grading until independently validated by qualified reviewers.

## Privacy
- Request microphone permission only when needed and show a clear listening indicator.
- Do not retain student audio by default.
- Obtain appropriate consent for any supervised testing, especially with children.
- Keep the service free: no advertisements, subscriptions, or premium tier.

## Out of scope for the first MVP
Teacher dashboards, social features, leaderboards, multiple reciters, downloads, bookmarks, advanced analytics, and unrelated Quran-app features.
