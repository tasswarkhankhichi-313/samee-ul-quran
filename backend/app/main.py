from fastapi import FastAPI, File, HTTPException, UploadFile
from pydantic import BaseModel, Field

from app.asr import transcribe_audio
from app.compare import compare_recitation

app = FastAPI(
    title="Samee-ul-Quran API",
    description="A privacy-conscious API foundation for the Quran memorization listening app.",
    version="0.3.0",
)


class CompareRequest(BaseModel):
    reference_text: str = Field(min_length=1, max_length=10000)
    recognized_text: str = Field(default="", max_length=10000)


@app.get("/health")
async def health() -> dict[str, str]:
    """Basic service health check."""
    return {"status": "ok", "service": "samee-ul-quran"}


@app.post("/transcribe")
async def transcribe(file: UploadFile = File(...)) -> dict:
    """Forward a WAV recording to a configured ASR endpoint; no local audio storage."""
    content = await file.read(15 * 1024 * 1024 + 1)
    try:
        return await transcribe_audio(content, file.content_type or "")
    finally:
        await file.close()


@app.post("/compare-text")
async def compare_text(request: CompareRequest) -> dict:
    """Compare supplied Arabic text; transcription is a separate stage."""
    try:
        return compare_recitation(request.reference_text, request.recognized_text)
    except ValueError as exc:
        raise HTTPException(status_code=422, detail=str(exc)) from exc
