#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"
spec="$(realpath "${1:-../../product/openapi.yaml}")"
version="$(sed -n 's/^  version: //p' "$spec" | head -1)"

# The generator never deletes, so models dropped from the spec would linger.
xargs rm -f < .openapi-generator/FILES

generate() {
  local out="$1" package="$2"
  shift 2
  docker run --rm -u "$(id -u):$(id -g)" \
    -v "$PWD/openapi-templates:/templates:ro" -v "$out:/out" -v "$spec:/openapi.yaml:ro" \
    openapitools/openapi-generator-cli:v7.17.0 generate \
    -i /openapi.yaml -g python -o /out -t /templates "$@" \
    --additional-properties="packageName=$package,projectName=gaffer,packageVersion=$version,httpUserAgent=gaffer-python/$version"
}

generate "$PWD" gaffer

# The async copy shares the sync package's models and exceptions, so either client's
# results and errors are the same classes.
aio="$(mktemp -d)"
trap 'rm -rf "$aio"' EXIT
generate "$aio" gaffer.aio --library httpx
rm -rf gaffer/aio
cp -R "$aio/gaffer/aio" gaffer/aio
rm -rf gaffer/aio/models gaffer/aio/exceptions.py
find gaffer/aio -name '*.py' -exec perl -pi -e 's/gaffer\.aio\.(models|exceptions)/gaffer.$1/g' {} +
