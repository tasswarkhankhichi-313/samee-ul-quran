"""Tests for the disabled-by-default ASR adapter."""
import asyncio

import pytest
from fastapi import HTTPException

from app.asr import transcribe_audio


def test_asr_is_disabled_without_endpoint(monkeypatch):
    monkeypatch.delenv("ASR_ENDPOINT_URL", raising=False)
    monkeypatch.delenv("ASR_ENDPOINT_TOKEN", raising=False)

    with pytest.raises(HTTPException) as error:
        asyncio.run(transcribe_audio(b"fake wav bytes", "audio/wav"))

    assert error.value.status_code == 503
    assert "No audio was processed" in error.value.detail


def test_asr_rejects_empty_audio(monkeypatch):
    monkeypatch.setenv("ASR_ENDPOINT_URL", "https://example.invalid/asr")

    with pytest.raises(HTTPException) as error:
        asyncio.run(transcribe_audio(b"", "audio/wav"))

    assert error.value.status_code == 422


def test_asr_rejects_non_wav(monkeypatch):
    monkeypatch.setenv("ASR_ENDPOINT_URL", "https://example.invalid/asr")

    with pytest.raises(HTTPException) as error:
        asyncio.run(transcribe_audio(b"audio", "audio/mpeg"))

    assert error.value.status_code == 415


def test_asr_rejects_oversized_audio(monkeypatch):
    monkeypatch.setenv("ASR_ENDPOINT_URL", "https://example.invalid/asr")

    with pytest.raises(HTTPException) as error:
        asyncio.run(transcribe_audio(b"x" * (15 * 1024 * 1024 + 1), "audio/wav"))

    assert error.value.status_code == 413
