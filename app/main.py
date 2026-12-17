from fastapi import FastAPI
import os
import socket

app = FastAPI(title="DevOps Live 3-Tier App")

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
