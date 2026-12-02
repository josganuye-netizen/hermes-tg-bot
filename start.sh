#!/usr/bin/env bash
set -e

mkdir -p /app/.hermes/memories

MODEL_ID="${LLM_MODEL:-z-ai-glm-5.3-flash:free}"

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
