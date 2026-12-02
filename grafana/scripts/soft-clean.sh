#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
PVC_BEFORE=$(oc get pvc grafana-data --ignore-not-found -o jsonpath='{.metadata.uid}')
oc delete -f manifests/deployment.yaml --ignore-not-found --wait=true
oc delete -f manifests/service.yaml -f manifests/configmap.yaml --ignore-not-found
if [[ -n "$PVC_BEFORE" ]]; then
  [[ "$(oc get pvc grafana-data -o jsonpath='{.metadata.uid}')" == "$PVC_BEFORE" ]] || { echo "PVC identity changed!" >&2; exit 1; }
fi
echo "PVC, Secrets and Route retained."
