# Calibrated Feedback Engine — Integration Gate

Status: specification reviewed; implementation and validation not yet complete.

## Authoritative SDK specification

Implement against Quran Lab's current Flutter documentation:
- Feedback engine: https://sdk.quranlab.ai/docs/engine
- SDK explanation: https://sdk.quranlab.ai/docs/feedback
- Flutter SDK: https://github.com/Quran-Lab/tajweedformer-flutter

The SDK is an inference engine, not a recitation judge. The app owns the feedback engine.

## Non-negotiable input rules

- Use only whole-take heads returned by `await session.finish()`: `log_probs`, `inter1_log_probs`, `timing_log_probs`, `attr_qalqalah`, and `gem`.
- Never score streaming chunk heads or compare decoded transcript text with Quran text to decide an error.
- Read calibration dynamically from the loaded model and use the exact context used for the take. Never hardcode thresholds.
- Use the model's reference units and word bars. The reference pack currently loaded by this app is only structural data; its presence is not proof that scoring works.
- Compute in double precision. The two CTC heads must be fused exactly as the calibration specifies, including word-bar folding, class weights, clipping, alternative order, ties and status gates.
- Default preset is `strict`. Only `validated` checks show by default. `experimental` and `unverified` checks require explicit opt-in and visible labeling. `off` never shows.
- If calibration, reference, supported context, or required heads are missing, show only the recognized output and do not flag anything.
- Reference and thresholds are for Hafs 'an 'Asim. Other riwayat must not be flagged.
- A take is one ayah from start to stop. Joined ayat need the special final-word handling described in the SDK specification.
- Do not claim Tajweed correctness from transcript matching. Ghunna and tafkheem have no readout in the documented V4 engine and must not be flagged.

## Required algorithm

Follow the numbered algorithm in the authoritative engine page, not an approximation:
1. Build the expected unit path and word mapping from the ayah reference.
2. Prepare `log_probs` and `inter1_log_probs` exactly as `fusion.inter1_prep` specifies.
3. Compute full-sequence CTC forward likelihoods for the expected path and each allowed single-unit alternative.
4. Generate sites, alternatives and classes in the exact documented order.
5. Fuse likelihood ratios with calibration's class-specific/default weights and clip after fusion.
6. Select the best alternative per class and the winning site class with documented tie-breaking.
7. Apply dynamically loaded thresholds and statuses.
8. Align unit spans with the prescribed Viterbi procedure on `timing_log_probs`.
9. Implement madd, qalqalah and gemination only as the specification and per-model status permit.
10. Implement optional per-word readout only when the calibration contains a `word` block.

## Proof required before learner-facing flags

- Fetch the engine-vector index and select the vector file whose calibration SHA-256 exactly matches the loaded model calibration.
- Add every published vector case with heads to offline tests. Match LLR within 0.001 nats, probabilities within 0.0001, ratios within 0.001, spans exactly, and every flag exactly.
- Add the live CPU sample-clip check for each supported context when a vector index entry exists. Include mutated and probe cases as documented.
- If no vector file exists for the loaded calibration, report that live vector verification is unavailable; do not claim validation.
- Run independent review with qualified Qaris and supervised learners before enabling correction prompts.

## Product behaviour

During recitation, continue showing only the changing recognized output. Once the learner finishes the ayah, run the validated whole-take engine. If a validated issue is found, play the correct ayah/phrase audio only when a verified, licensed recitation asset and exact alignment are available; then pause for the learner's retry. Otherwise present a cautious text-based review prompt or ask for teacher review. Never fabricate corrective audio or guess a location.

The current SDK specification explicitly says flags are generated after the take, not mid-recitation. Therefore the desired immediate interruption behaviour is not supported by this calibrated workflow and must not be promised.

## Current repository boundary

The current Flutter app requests the five heads and retains the completed take output, but does not yet calculate calibrated scores. Keep all learner-facing automatic correction disabled until the proof requirements above pass.
