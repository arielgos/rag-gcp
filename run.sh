#!/bin/bash
set -euo pipefail

cd "$(dirname "$0")"

if [[ ! -f .env ]]; then
  read -r -s -p "Gemini API key: " GEMINI_API_KEY
  printf '\n'
  if [[ -z "$GEMINI_API_KEY" ]]; then
    echo "A Gemini API key is required." >&2
    exit 1
  fi

  escaped_key=${GEMINI_API_KEY//\\/\\\\}
  escaped_key=${escaped_key//\'/\\\'}
  (umask 077 && printf "GEMINI_API_KEY='%s'\n" "$escaped_key" > .env)
fi

docker compose --env-file .env up --build -d