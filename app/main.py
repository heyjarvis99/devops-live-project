from fastapi import FastAPI
from prometheus_fastapi_instrumentator import Instrumentator
import os
import socket

app = FastAPI(title="DevOps Live 3-Tier App")
Instrumentator().instrument(app).expose(app)

@app.get("/")
def read_root():
    return {
        "message": "Hello from DevOps Live Project!",
        "hostname": socket.gethostname(),
        "env": os.getenv("APP_ENV", "local")
    }

@app.get("/health")
def health_check():
    return {"status": "healthy"}
