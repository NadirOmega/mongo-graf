#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
oc get resourcequota
oc get istag mongodb:sandbox
for secret in mongodb-auth mongodb-tls; do
  [[ -n "$(oc get secret "$secret" --ignore-not-found -o name)" ]] || { echo "Missing $secret; restore original secret if data exists" >&2; exit 1; }
done
oc get pvc data-mongodb-0 >/dev/null
oc get route mongodb >/dev/null
oc apply -f manifests/configmap.yaml -f manifests/service.yaml -f manifests/headless-service.yaml -f manifests/statefulset.yaml
oc rollout status statefulset/mongodb --timeout=300s
