#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
HOST=$(oc get route grafana -o jsonpath='{.spec.host}')
printf 'Internal: http://grafana:3000\nExternal: https://%s\n' "$HOST"

