from fastapi import FastAPI

app = FastAPI(
    title="Samee-ul-Quran API",
    description="A privacy-conscious API foundation for the Quran memorization listening app.",
    version="0.1.0",
)


@app.get("/health")
async def health() -> dict[str, str]:
    """Basic service health check; this endpoint does not perform recitation analysis."""
    return {"status": "ok", "service": "samee-ul-quran"}
