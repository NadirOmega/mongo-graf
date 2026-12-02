#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
HOST=$(oc get route mongodb -o jsonpath='{.spec.host}')
printf 'Internal: mongodb://USER:PASSWORD@mongodb:27017/?authSource=admin\nExternal: mongodb://USER:PASSWORD@%s:443/?tls=true&authSource=admin&directConnection=true\n' "$HOST"
oc get secret mongodb-tls -o jsonpath='{.data.ca\.crt}' | base64 -d > mongodb-ca.crt

