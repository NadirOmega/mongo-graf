#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
oc delete -f manifests/deployment.yaml --ignore-not-found --wait=true
oc delete -f manifests/service.yaml -f manifests/configmap.yaml --ignore-not-found
echo "DbGate PVC, Route and Secrets retained; MongoDB untouched."
