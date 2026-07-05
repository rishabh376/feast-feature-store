from fastapi.testclient import TestClient
import sys; sys.path.insert(0, "src")
from app.main import app
client = TestClient(app)
def test_health():
    r = client.get("/healthz")
    assert r.status_code == 200
    assert r.json()["status"] == "ok"
def test_metrics():
    r = client.get("/metrics")
    assert r.status_code == 200
