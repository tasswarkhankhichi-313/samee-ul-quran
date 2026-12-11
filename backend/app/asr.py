"""Remote ASR adapter.

This module forwards audio to an explicitly configured private inference endpoint.
It does not save audio to disk or retain recordings.
"""
import os

import httpx
from fastapi import HTTPException


MAX_AUDIO_BYTES = 15 * 1024 * 1024
ALLOWED_CONTENT_TYPES = {"audio/wav", "audio/x-wav", "application/octet-stream"}


async def transcribe_audio(audio: bytes, content_type: str) -> dict:
    endpoint = os.getenv("ASR_ENDPOINT_URL", "").strip()
    token = os.getenv("ASR_ENDPOINT_TOKEN", "").strip()

    if not endpoint:
        raise HTTPException(
            status_code=503,
            detail="Speech recognition is not configured yet. No audio was processed.",
        )
    if not audio:
        raise HTTPException(status_code=422, detail="The audio file is empty.")
    if len(audio) > MAX_AUDIO_BYTES:
        raise HTTPException(status_code=413, detail="Audio exceeds the 15 MB limit.")
    if content_type not in ALLOWED_CONTENT_TYPES:
        raise HTTPException(
            status_code=415,
            detail="Please upload a WAV recording (audio/wav).",
        )

    headers = {"Content-Type": content_type}
    if token:
        headers["Authorization"] = f"Bearer {token}"

    try:
        async with httpx.AsyncClient(timeout=httpx.Timeout(60.0)) as client:
            response = await client.post(endpoint, content=audio, headers=headers)
            response.raise_for_status()
    except httpx.TimeoutException as exc:
        raise HTTPException(status_code=504, detail="Speech recognition timed out. Please try again.") from exc
    except httpx.HTTPStatusError as exc:
        raise HTTPException(status_code=502, detail="Speech recognition service returned an error.") from exc
    except httpx.HTTPError as exc:
        raise HTTPException(status_code=502, detail="Could not reach the speech recognition service.") from exc

    try:
        payload = response.json()
    except ValueError as exc:
        raise HTTPException(status_code=502, detail="Speech recognition returned an invalid response.") from exc

    # Support common ASR response shapes without guessing if text is absent.
    if isinstance(payload, dict):
        text = payload.get("text")
    elif isinstance(payload, list) and payload and isinstance(payload[0], dict):
        text = payload[0].get("text")
    else:
        text = None

    if not isinstance(text, str) or not text.strip():
        raise HTTPException(status_code=502, detail="No transcript was returned by the speech recognition service.")

    return {
        "status": "transcribed",
        "recognized_text": text.strip(),
        "audio_retained": False,
        "warning": "Transcription may be inaccurate. Do not treat it as a confirmed Quranic error.",
    }
