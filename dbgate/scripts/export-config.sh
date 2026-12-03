#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
HOST=$(oc get route dbgate -o jsonpath='{.spec.host}')
printf 'Internal: http://dbgate:3000\nExternal: https://%s\n' "$HOST"
