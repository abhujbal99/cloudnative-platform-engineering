import os
from flask import Flask, jsonify

app = Flask(__name__)
STARTED = True

@app.get("/")
def index():
    return jsonify(
        service="platform-demo-api",
        version=os.getenv("APP_VERSION", "0.1.0"),
        message="CloudNative Platform Engineering demo service",
    )

@app.get("/healthz")
def health():
    return jsonify(status="ok"), 200

@app.get("/readyz")
def readiness():
    return jsonify(status="ready" if STARTED else "not-ready"), 200 if STARTED else 503

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=int(os.getenv("PORT", "8080")))
