from fastapi import FastAPI, HTTPException
from pydantic import BaseModel, Field

from app.compare import compare_recitation

app = FastAPI(
    title="Samee-ul-Quran API",
    description="A privacy-conscious API foundation for the Quran memorization listening app.",
    version="0.2.0",
)


class CompareRequest(BaseModel):
    reference_text: str = Field(min_length=1, max_length=10000)
    recognized_text: str = Field(default="", max_length=10000)


@app.get("/health")
async def health() -> dict[str, str]:
    """Basic service health check."""
    return {"status": "ok", "service": "samee-ul-quran"}


@app.post("/compare-text")
async def compare_text(request: CompareRequest) -> dict:
    """Compare supplied Arabic text; audio recognition is not implemented yet."""
    try:
        return compare_recitation(request.reference_text, request.recognized_text)
    except ValueError as exc:
        raise HTTPException(status_code=422, detail=str(exc)) from exc
