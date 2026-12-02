#!/usr/bin/env bash
set -e

mkdir -p /app/.hermes

cat << YAML > /app/.hermes/config.yaml
model:
  default: "qwen3.8-27b-uncensored:free"
  provider: "custom"
  base_url: "${OPENAI_BASE_URL}"
  api_key: "${OPENAI_API_KEY}"
YAML

exec hermes gateway
