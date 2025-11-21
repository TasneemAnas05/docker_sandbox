#!/bin/bash
set -e

echo "Stopping and removing all services, volumes, and networks..."
docker compose down --volumes --remove-orphans

echo "Ensuring clean 'sandbox-net' network..."
docker network rm sandbox-net || true
docker network create sandbox-net

echo "Docker environment cleaned up and 'sandbox-net' recreated."