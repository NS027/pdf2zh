#!/usr/bin/env bash
set -e

cd "$(dirname "$0")"

# Load env vars from .env
if [ -f ".env" ]; then
  set -a
  source .env
  set +a
fi

# Run pdf2zh using project-local conda env
conda run -p ./myenv_pdf2zh pdf2zh "$@"