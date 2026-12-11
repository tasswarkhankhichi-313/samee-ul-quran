# Samee-ul-Quran backend

The Android MVP uses Quran Lab TajweedFormer on the learner's device. The backend is not used for normal recitation recognition and must not receive learner audio.

## Current endpoints

- `GET /health` — service health.
- `POST /compare-text` — a development-only text comparison utility. It is not speech recognition and must never be used to decide a learner's Quranic or Tajweed mistakes.

The former generic `/transcribe` audio-forwarding adapter has been removed from the active FastAPI app. Its old source file is retained only as an unused prototype; do not wire it into a deployment.

## Run locally

```bash
python -m venv .venv
# Windows: .venv\\Scripts\\activate
# macOS/Linux: source .venv/bin/activate
pip install -r requirements.txt
uvicorn app.main:app --reload
```

Open `/docs` for the interactive API documentation.

## Important limitations

The backend does not perform Quran recitation recognition, ayah alignment, calibrated feedback, Tajweed grading or makharij assessment. The Flutter app shows only what the on-device SDK heard. Any future learner-facing feedback must use Quran Lab's documented calibrated engine and pass its published vectors, followed by qualified Qari review.
