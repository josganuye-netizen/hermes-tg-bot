#!/usr/bin/env bash
set -e

mkdir -p /app/.hermes

MODEL_ID="${LLM_MODEL:-z-ai-glm-5.3-flash:free}"

cat << YAML > /app/.hermes/config.yaml
model:
  default: "${MODEL_ID}"
  provider: "custom"
  base_url: "${OPENAI_BASE_URL}"
  api_key: "${OPENAI_API_KEY}"
YAML

exec hermes gateway
