FROM python:3.12-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    IAI_DATA_DIR=/app/data \
    IAI_LOG_LEVEL=INFO \
    IAI_ENABLE_WRITES=0

WORKDIR /app

COPY --from=ghcr.io/MrKyaw/industrial-agent-intelligence:main /usr/local/lib/python3.12/site-packages /usr/local/lib/python3.12/site-packages
COPY --from=ghcr.io/MrKyaw/industrial-agent-intelligence:main /app /app

COPY . /app

USER iai

EXPOSE 8080

HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 \
    CMD python -c "import urllib.request,json; print(urllib.request.urlopen('http://127.0.0.1:8080/healthz').status)" || exit 1

CMD ["python", "-m", "iai", "serve", "--host", "0.0.0.0", "--port", "8080"]