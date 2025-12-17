#!/usr/bin/env bash
set -euo pipefail

# Start the Cobbler all-in-one stack

if ! command -v docker >/dev/null 2>&1; then
  echo "Docker is required. Please install Docker." >&2
  exit 1
fi

compose_cmd="docker compose"
if ! $compose_cmd version >/dev/null 2>&1; then
  if command -v docker-compose >/dev/null 2>&1; then
    compose_cmd="docker-compose"
  else
    echo "docker compose (or docker-compose) is required." >&2
    exit 1
  fi
fi

# Create named volumes if not present (compose will auto-create, but explicit helps for SELinux labels)
$compose_cmd up -d --build

echo "Stack is up. Container name: cobbler"
echo "Common next steps:"
echo "  - ./shell.sh"
echo "  - docker exec -it cobbler bash -lc 'cobbler check'"
echo "  - docker exec -it cobbler bash -lc 'journalctl -u cobblerd -u httpd -u dhcpd -u tftp.socket --no-pager'"
