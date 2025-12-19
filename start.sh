#!/usr/bin/env bash
set -e
# move into the app directory and start Gunicorn using PORT from environment
cd e-learning
exec gunicorn --bind 0.0.0.0:${PORT:-5000} --workers 4 --timeout 120 app:app
