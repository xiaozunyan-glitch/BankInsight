"""BankInsight FastAPI application entrypoint."""

from fastapi import FastAPI

app = FastAPI(title="BankInsight API", version="0.2.0")


@app.get("/health")
def health_check() -> dict[str, str]:
    """Return API health status."""
    return {"status": "ok", "service": "bankinsight-api"}
