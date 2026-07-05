        """
        feast-feature-store
        Online/offline feature store with Redis

        Domain: mlops | Complexity: intermediate
        Built fast, iterate in prod. - Marcus
        """
        from fastapi import FastAPI
        from prometheus_client import Counter, Histogram, generate_latest, CONTENT_TYPE_LATEST
        from fastapi.responses import Response
        import time

        app = FastAPI(title="feast-feature-store", version="0.1.0", description="Online/offline feature store with Redis")
        REQ = Counter("requests_total", "Total requests", ["endpoint"])
        LAT = Histogram("request_latency_seconds", "Latency")

        @app.get("/healthz")
        def healthz():
            return {"status": "ok", "project": "feast-feature-store", "domain": "mlops"}

        @app.get("/readyz")
        def readyz():
            # TODO: add real readiness checks (DB, downstream)
            return {"ready": True}

        @app.get("/")
        def root():
            REQ.labels(endpoint="/").inc()
            with LAT.time():
                time.sleep(0.005)
            return {"message": "Online/offline feature store with Redis", "service": "feast-feature-store"}

        @app.post("/predict")
def predict(features: dict):
    # TODO: load real model from MLflow registry
    return {"prediction": 0.87, "model_version": "v1", "drift": False}

@app.get("/model/info")
def model_info():
    return {"model": "sklearn-rf", "accuracy": 0.94, "last_trained": "2024-06-01"}

        @app.get("/metrics")
        def metrics():
            return Response(generate_latest(), media_type=CONTENT_TYPE_LATEST)
