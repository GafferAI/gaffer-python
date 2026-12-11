#!/usr/bin/env bash
set -euo pipefail
# The agent runs this with its own environment, so drop its credentials before anything else.
unset GAFFER_AGENT_API_KEY GAFFER_AGENT_BASE_URL GAFFER_AGENT_MODEL

cd "$(dirname "$0")/.."
mkdir -p /tmp/gaffer-check
export MYPY_CACHE_DIR=/tmp/gaffer-check/mypy

version="$(sed -n 's/^__version__ = "\(.*\)"$/\1/p' gaffer/__init__.py)"
./regenerate.sh "$version" > /tmp/gaffer-check/regenerate.log 2>&1 || { tail -50 /tmp/gaffer-check/regenerate.log; exit 1; }

uvx ruff check --no-cache gaffer/client.py
uvx ruff format --check --no-cache gaffer/client.py
python3 -I -c 'import tomllib; print("\n".join(tomllib.load(open("pyproject.toml", "rb"))["project"]["dependencies"]))' \
  > /tmp/gaffer-check/requirements.txt
uv run --no-project --with-requirements /tmp/gaffer-check/requirements.txt --with mypy --with types-python-dateutil mypy gaffer
