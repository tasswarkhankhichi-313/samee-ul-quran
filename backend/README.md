# Samee-ul-Quran backend

This is the initial API shell for the Samee-ul-Quran MVP.

The current API only provides a health check. It does **not** yet recognize Quran recitation or grade Tajweed. Speech recognition and Quran-text alignment must be added and validated before the app makes correction claims.

## Run locally

```bash
python -m venv .venv
# Windows: .venv\Scripts\activate
# macOS/Linux: source .venv/bin/activate
pip install -r requirements.txt
uvicorn app.main:app --reload
```

Open `/health` to verify the service is running.
