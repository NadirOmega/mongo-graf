#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
oc get resourcequota
oc get istag grafana:sandbox
for secret in grafana-auth; do
  [[ -n "$(oc get secret "$secret" --ignore-not-found -o name)" ]] || { echo "Missing $secret; restore original secret if data exists" >&2; exit 1; }
done
oc get pvc grafana-data >/dev/null
oc get route grafana >/dev/null
oc apply -f manifests/configmap.yaml -f manifests/service.yaml -f manifests/deployment.yaml
oc rollout status deployment/grafana --timeout=300s
