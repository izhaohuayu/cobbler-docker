#!/usr/bin/env bash
set -euo pipefail

# Build the Cobbler all-in-one image using docker compose

if ! command -v docker >/dev/null 2>&1; then
  echo "Docker is required. Please install Docker." >&2
  exit 1
fi

# Prefer docker compose v2 (docker compose) but support legacy (docker-compose)
compose_cmd="docker compose"
if ! $compose_cmd version >/dev/null 2>&1; then
  if command -v docker-compose >/dev/null 2>&1; then
    compose_cmd="docker-compose"
  else
    echo "docker compose (or docker-compose) is required." >&2
    exit 1
  fi
fi

$compose_cmd build --pull

echo "Build complete."
