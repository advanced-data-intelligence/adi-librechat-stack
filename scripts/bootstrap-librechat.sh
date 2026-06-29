#!/usr/bin/env bash
set -euo pipefail

if [ ! -d "LibreChat" ]; then
  git clone https://github.com/danny-avila/LibreChat.git LibreChat
fi

cd LibreChat
if [ ! -f ".env" ]; then
  cp .env.example .env
  echo "Created LibreChat/.env from upstream .env.example"
fi

echo
echo "LibreChat is ready."
echo "Next:"
echo "  cd LibreChat"
echo "  docker compose -f docker-compose.yml -f ../overlays/docker-compose.override.yml up -d"

