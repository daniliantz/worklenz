#!/bin/sh
set -e

echo "Generating runtime environment configuration..."
/app/env-config.sh

echo "Starting frontend server..."
exec serve -s /app/build -l 5000 --no-request-logging
