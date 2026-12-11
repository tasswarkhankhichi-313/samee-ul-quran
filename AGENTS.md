# SAMEE-UL-QURAN project instructions

- This is a free charitable Quran memorisation listening app. Never add ads, paid tiers, subscriptions or monetisation.
- Build Android/Flutter first, starting with supervised Juz 1 testing.
- Keep the interface Urdu-first and the visual identity dark teal, light teal, gold and cream.
- Do not invent or type Quran text from memory. Use verified source material with its licence and attribution.
- Do not retain learner audio by default. Do not upload audio or learner identifiers to the app backend.
- Quran Lab's own recording-sharing sheet must remain intact; never suppress or bypass it. Mention it in privacy disclosures. Anonymous Quran Lab analytics/error reports are always on.
- Keep all Quran Lab app keys in git-ignored local configuration. Never commit keys, setup tokens or assistant tokens.
- Quran Lab SDK is an inference engine: it reports what it heard. It does not judge recitation.
- Never flag mistakes by diffing decoded text against Quran text, by inventing thresholds, or by using an LLM/another model as judge.
- Any learner-facing judgment must implement Quran Lab's current calibrated feedback engine exactly and pass the published engine vectors. If calibration/reference is missing, show only what was heard and make no judgments.
- Do not claim Tajweed or makharij checks that the loaded calibration does not validate.
- Read the current official Quran Lab docs before changing SDK integration: https://sdk.quranlab.ai/docs/quickstart/flutter and https://sdk.quranlab.ai/docs/engine.
- Current dependency baseline: quranlab_tajweedformer ^4.2.0; Android minSdk 26; Flutter 3.41+.
- No feature is complete until it is built and tested on a physical Android device.
