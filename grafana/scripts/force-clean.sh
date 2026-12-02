#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
oc delete -f manifests/route.yaml -f manifests/service.yaml -f manifests/deployment.yaml -f manifests/configmap.yaml --ignore-not-found
oc delete secret grafana-auth  --ignore-not-found

if [[ ${1:-} == --delete-data ]]; then
  oc delete pvc grafana-data --ignore-not-found
fi

