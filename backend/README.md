# Samee-ul-Quran backend

This is the API foundation for the Samee-ul-Quran MVP.

## Current endpoints

- `GET /health` — service health.
- `POST /transcribe` — accepts a WAV upload and forwards it to an explicitly configured ASR inference endpoint. It does not save audio locally. The endpoint is disabled unless `ASR_ENDPOINT_URL` is configured.
- `POST /compare-text` — compares supplied Arabic reference and recognized text. It does not itself recognize speech.

## Configure speech recognition

Set these environment variables on the backend host:

- `ASR_ENDPOINT_URL` — URL of an inference endpoint you control and have licensed for this use.
- `ASR_ENDPOINT_TOKEN` — optional bearer token for that endpoint.

The adapter expects a JSON response containing a string `text` field (or a first list item with a `text` field). Do not configure a model until its model/code license, hosting terms, privacy terms, and expected costs have been reviewed.

The current candidate Whisper Quran model is large and is not assumed to run on Android locally. No provider is configured by default. Do not upload children's recordings to a remote service without informed guardian/school consent and an appropriate privacy notice.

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

Speech transcription can be wrong. A transcript mismatch is not automatically a student's memorization mistake. This backend does not yet align audio to Quran ayat, validate recitation variants, grade Tajweed, or assess makharij. Qualified Quran teachers must validate any correction workflow.
