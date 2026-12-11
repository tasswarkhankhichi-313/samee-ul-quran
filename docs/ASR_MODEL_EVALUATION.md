# Quran ASR Model Evaluation Plan

Status: research and evaluation only. No ASR model is integrated into the application yet.

## Goal

Select an Arabic Quran-recitation speech-recognition model for the first-juz supervised madrasa pilot. The system must not present an uncertain transcription as a confirmed Quranic mistake.

## Candidate reviewed

### 1. wasimlhr/whisper-quran-v1

- Model card: https://huggingface.co/wasimlhr/whisper-quran-v1
- Described as Whisper Large-v3 fine-tuned for Quran recitation.
- The model card reports 5.35% best-checkpoint WER and 5.74% for the released checkpoint, using a 115-sample held-out evaluation set.
- It reports tests across 19 reciters, including 14 unseen reciters.
- Model card license: CC-BY-NC-4.0. This is a non-commercial license; confirm its exact obligations and compatibility before distributing or hosting the model. A free charitable app does not automatically settle every licensing question.
- Large model footprint: not assumed suitable for direct on-device Android deployment.

### 2. Quran-Lab leakage-free Quranic ASR benchmark

- Benchmark: https://huggingface.co/datasets/Quran-Lab/quranic-asr-benchmark
- Contains 600 held-out clips across clean studio recitations and real phone-microphone recordings.
- The phone-microphone split is especially relevant to a madrasa/mobile pilot.
- Access conditions restrict use to ASR research/evaluation and prohibit redistribution of audio. Do not package these recordings in the app or use them outside the stated terms.
- Use benchmark results as evidence, not as a substitute for testing with consenting local pilot participants.

### 3. Quran-Lab Tajweed benchmark

- Benchmark: https://huggingface.co/datasets/Quran-Lab/quran-tajweed-benchmark
- Designed to test both whether correct recitation is left alone and whether known mistakes are detected.
- Public portion includes correct recitations; mistake recordings are private and evaluated through the benchmark process.
- This is a useful future validation route for a Tajweed checker, not proof that a transcription model can grade Tajweed.

## Evaluation rules before selecting a model

1. Verify the model, code, and dataset licenses separately.
2. Test on held-out reciters and phone-microphone recordings, not only familiar studio recitations.
3. Record word error rate (WER) and character error rate (CER), but also inspect every false correction.
4. Include children and adult learners only with appropriate guardian/participant consent; do not assume adult-reciter performance transfers to children.
5. Handle pauses, repeated words, waqf, accepted recitation variants, and Indo-Pak/Uthmani orthographic differences carefully.
6. If confidence is low or the recognition is ambiguous, ask the learner to repeat instead of declaring an error.
7. Keep ASR transcription errors separate from actual memorization errors.
8. Do not claim Tajweed, makharij, or phoneme-level grading until independently validated by qualified Quran teachers.

## Implementation progress

A disabled-by-default ASR adapter has now been added at `backend/app/asr.py`, with a `POST /transcribe` WAV-upload endpoint in `backend/app/main.py`.

- It forwards audio only when `ASR_ENDPOINT_URL` is explicitly configured.
- It supports an optional bearer token through `ASR_ENDPOINT_TOKEN`.
- It does not write audio to local disk and closes the upload after processing.
- It limits uploads to 15 MB and accepts WAV content types.
- It expects a JSON response containing a `text` field.
- With no endpoint configured, it returns HTTP 503 and states that no audio was processed.

This is an integration shell, not a working speech-recognition model. No ASR provider has been configured, no audio has been transcribed, and no model accuracy test has been run.

## Next validation steps

1. Verify the selected model, code, endpoint, and hosting licenses/terms for the charitable deployment.
2. Obtain approved access to the gated evaluation benchmark and follow its research/evaluation-only conditions.
3. Run the official scorer on permitted held-out audio, with special attention to real phone-microphone recordings.
4. Only then configure a private endpoint and test with separately consented local pilot recordings.
5. Do not store raw student audio by default.

## Current limitation

The existing comparison code compares two text strings. It does not listen to audio, perform speech recognition, identify phoneme-level pronunciation errors, or grade Tajweed.
