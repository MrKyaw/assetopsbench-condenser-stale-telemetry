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

COPY test.sh /tests/test.sh
RUN chmod +x /tests/test.sh

CMD ["bash", "/tests/test.sh"]