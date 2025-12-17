#!/usr/bin/env bash
set -euo pipefail

# Open a shell inside the running Cobbler container

if ! command -v docker >/dev/null 2>&1; then
  echo "Docker is required. Please install Docker." >&2
  exit 1
fi

if ! docker ps --format '{{.Names}}' | grep -qx cobbler; then
  echo "Container 'cobbler' is not running. Start it with ./up.sh" >&2
  exit 1
fi

docker exec -it cobbler bash
