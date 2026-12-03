#!/usr/bin/env bash
set -e

mkdir -p /app/.hermes/memories

export TELEGRAM_BOT_TOKEN="$(echo -n "${TELEGRAM_BOT_TOKEN}" | tr -d '[:space:]')"
export OPENAI_API_KEY="$(echo -n "${OPENAI_API_KEY}" | tr -d '[:space:]')"
export OPENAI_BASE_URL="$(echo -n "${OPENAI_BASE_URL}" | tr -d '[:space:]')"
MODEL_ID="$(echo -n "${LLM_MODEL:-z-ai-glm-5.3-flash:free}" | tr -d '[:space:]')"

python3 -c "import telegram" 2>/dev/null || pip install --no-cache-dir "python-telegram-bot>=21.0"

cat << YAML > /app/.hermes/config.yaml
model:
  default: "${MODEL_ID}"
  provider: "custom"
  base_url: "${OPENAI_BASE_URL}"
  api_key: "${OPENAI_API_KEY}"
YAML

cat << 'MEM' > /app/.hermes/memories/USER.md
- Nama panggilan user: bro / gan
- Bahasa wajib: Selalu gunakan bahasa Indonesia yang santai, ramah, dan langsung ke intinya tanpa basa-basi panjang.
- Format teknis: Jika memberikan perintah terminal atau kode, langsung berikan contoh yang siap pakai.
MEM

exec hermes gateway
