#!/usr/bin/env bash
set -euo pipefail
# Usage: ./regenerate-and-reload.sh
# Make sure .env has BLUE_ADDR, GREEN_ADDR, ACTIVE_POOL defined.

# Render upstream.conf
export $(grep -v '^#' .env | xargs)  # load .env vars into env (works for simple .env)
envsubst '\$BLUE_ADDR \$GREEN_ADDR \$ACTIVE_POOL' < nginx/upstream.conf.tpl > nginx/upstream.conf

# reload nginx
docker exec bg_nginx nginx -s reload
echo "Regenerated and reloaded nginx upstream (ACTIVE_POOL=${ACTIVE_POOL})"
