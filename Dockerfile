FROM python:3.12-slim

WORKDIR /app

RUN apt-get update && apt-get install -y --no-install-recommends git curl bash && rm -rf /var/lib/apt/lists/*
RUN git clone --depth 1 https://github.com/NousResearch/hermes-agent.git /app/hermes-agent
RUN pip install --no-cache-dir -e /app/hermes-agent "python-telegram-bot>=21.0" "python-multipart"

COPY start.sh /app/start.sh
RUN chmod +x /app/start.sh

CMD ["/app/start.sh"]
