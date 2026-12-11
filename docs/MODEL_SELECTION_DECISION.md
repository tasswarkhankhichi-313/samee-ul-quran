# Speech Model Selection Decision — December 2026

## Decision

Do not connect a speech model to the backend yet.

The strongest candidate to investigate next is **Quran-Lab TajweedFormer V4 through its official SDK**, subject to access approval, licence review, Android/Flutter compatibility testing, and supervised validation. This is a candidate for evaluation, not an approved production dependency.

## Why this candidate deserves evaluation

Quran-Lab's current model page describes TajweedFormer V4 as:
- A 65-million-parameter streaming Quran-recitation model.
- Designed to run on the learner's device through SDKs, rather than requiring us to host model weights.
- Producing phoneme-level output with timing and confidence, with separate outputs described for madd, gemination, ghunnah and qalqalah.
- Based on 6,236 ayat phonemized and 208 expert-reviewed rulings, according to the model page.

These are provider-documented claims, not independently verified performance guarantees.

## Important licence and service restrictions

The provider's current NPL-1.3 licence and access terms must be read and accepted before use.

In particular, the published access terms state:
- The model and features it powers must remain free; no ads or paid access.
- Outputs must not be presented as an authoritative religious ruling.
- Server-side inference, bulk/batch processing, and retaining outputs beyond what is needed for learner feedback/progress require prior written approval.
- Model outputs may not be used to train, fine-tune, distil, align, or otherwise develop another machine-learning model without prior written permission.
- TajweedFormer V4 is provided through the SDK; do not assume downloadable weights or unrestricted self-hosting.

Therefore, **do not point the existing backend /transcribe endpoint at TajweedFormer V4** unless Quran-Lab gives explicit written approval for that server-side use. The safer architecture to investigate is SDK inference on the learner's Android device, with only minimum learner feedback/progress data handled by our app.

## Evaluation plan

1. Create/confirm the developer account at the provider's official SDK portal and request access.
2. Read and save the exact NPL-1.3 licence and access terms accepted for the account.
3. Confirm in writing that the SDK can be used in a free, non-commercial Flutter/Android charitable app, and clarify restrictions on student/child use, telemetry, and progress data.
4. Confirm SDK availability and supported Android versions; test a minimal proof-of-concept before changing the app architecture.
5. Ask a qualified Quran teacher to prepare a small, verified first-juz test protocol covering correct recitation and known examples of omission, substitution, addition, repetition, pauses, and accepted recitation differences.
6. Test with consented adult volunteers first. For children, obtain school and guardian consent and use supervised sessions.
7. Record false alarms and missed errors separately. When confidence is low, ask the learner to repeat or refer to the teacher; never state an uncertain result as a definite Quranic error.
8. Do not claim a Tajweed grade or makharij diagnosis until qualified teachers validate the exact feedback.

## Existing backend status

The current backend has /health, /compare-text, and /transcribe. The generic WAV forwarding adapter is disabled unless ASR_ENDPOINT_URL is configured.

The generic /transcribe adapter is **not** an integration with TajweedFormer V4. Keep ASR_ENDPOINT_URL blank for this candidate unless written permission for server-side inference is obtained. The existing text comparison remains a separate baseline and must not be treated as audio recognition.

## Official references

- Quran-Lab models and licence overview: https://quranlab.ai/models
- TajweedFormer SDK licence and access terms: https://sdk.quranlab.ai/licence
- Quranic ASR benchmark and evaluation methodology: https://quranlab.ai/benchmark
- Benchmark dataset access and use conditions: https://huggingface.co/datasets/Quran-Lab/quranic-asr-benchmark

## Status

Research decision only. No SDK access has been obtained, no model has been installed, and no student audio has been processed.