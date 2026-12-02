FROM python:3.12-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    HERMES_HOME=/app/.hermes

RUN apt-get update && apt-get install -y --no-install-recommends \
    git curl ca-certificates build-essential tini \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

RUN git clone --depth 1 https://github.com/NousResearch/hermes-agent.git /app/hermes-agent \
    && cd /app/hermes-agent \
    && pip install --no-cache-dir --upgrade pip setuptools wheel \
    && if [ -f requirements.txt ]; then pip install --no-cache-dir -r requirements.txt; fi \
    && pip install --no-cache-dir \
       ruamel.yaml python-dotenv python-telegram-bot pyyaml requests httpx aiohttp \
       openai anthropic litellm tiktoken pydantic rich prompt_toolkit click typer tenacity \
       uvicorn fastapi starlette psutil snowballstemmer rank_bm25 numpy \
    && pip install --no-cache-dir -e .

COPY start.sh /app/start.sh
RUN chmod +x /app/start.sh

ENTRYPOINT ["/usr/bin/tini", "--"]
CMD ["/app/start.sh"]
