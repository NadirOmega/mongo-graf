#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
oc delete -f manifests/route.yaml -f manifests/service.yaml -f manifests/statefulset.yaml -f manifests/configmap.yaml --ignore-not-found
oc delete secret mongodb-auth mongodb-tls --ignore-not-found
oc delete -f manifests/headless-service.yaml --ignore-not-found
if [[ ${1:-} == --delete-data ]]; then
  oc delete pvc data-mongodb-0 --ignore-not-found
fi

