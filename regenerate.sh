#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"
spec="$(realpath "${1:-../../product/openapi.yaml}")"
version="$(sed -n 's/^  version: //p' "$spec" | head -1)"

# The generator never deletes, so models dropped from the spec would linger.
xargs rm -f < .openapi-generator/FILES

docker run --rm -u "$(id -u):$(id -g)" \
  -v "$PWD:/sdk" -v "$spec:/openapi.yaml:ro" \
  openapitools/openapi-generator-cli:v7.17.0 generate \
  -i /openapi.yaml -g python -o /sdk -t /sdk/openapi-templates \
  --additional-properties="packageName=gaffer,projectName=gaffer,packageVersion=$version,httpUserAgent=gaffer-python/$version"
