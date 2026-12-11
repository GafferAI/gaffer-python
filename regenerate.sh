#!/usr/bin/env bash
set -euo pipefail

# usage: ./regenerate.sh [api-version] [spec-file]; without an api-version it uses the one in openapi-version.
spec="${2:+$(realpath "$2")}"
cd "$(dirname "$0")"
api_version="${1:-$(cat openapi-version)}"
echo "$api_version" > openapi-version
sdk_version="$(sed -n 's/^version = "\(.*\)"$/\1/p' pyproject.toml)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
if [ -z "$spec" ]; then
  spec="$tmp/openapi.yaml"
  curl -fsSL "https://docs.gaffer.team/api/$api_version/openapi.yaml" -o "$spec"
fi

# The generator never deletes, so models dropped from the spec would linger.
xargs rm -f < .openapi-generator/FILES

generate() {
  local out="$1" package="$2"
  shift 2
  docker run --rm -u "$(id -u):$(id -g)" \
    -v "$PWD/openapi-templates:/templates:ro" -v "$out:/out" -v "$spec:/openapi.yaml:ro" \
    openapitools/openapi-generator-cli:v7.17.0 generate \
    -i /openapi.yaml -g python -o /out -t /templates "$@" \
    --additional-properties="packageName=$package,projectName=gaffer,packageVersion=$sdk_version,httpUserAgent=gaffer-python/$sdk_version"
}

generate "$PWD" gaffer

# The async copy shares the sync package's models and exceptions, so either client's
# results and errors are the same classes.
aio="$tmp/aio"
mkdir "$aio"
generate "$aio" gaffer.aio --library httpx
rm -rf gaffer/aio
cp -R "$aio/gaffer/aio" gaffer/aio
rm -rf gaffer/aio/models gaffer/aio/exceptions.py
find gaffer/aio -name '*.py' -exec perl -pi -e 's/gaffer\.aio\.(models|exceptions)/gaffer.$1/g' {} +
