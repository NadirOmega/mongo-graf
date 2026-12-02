#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
POLICY=$(oc get sts mongodb --ignore-not-found -o jsonpath='{.spec.persistentVolumeClaimRetentionPolicy.whenDeleted}')
[[ "$POLICY" != Delete ]] || { echo "Unsafe PVC retention policy" >&2; exit 1; }
PVC_BEFORE=$(oc get pvc data-mongodb-0 --ignore-not-found -o jsonpath='{.metadata.uid}')
oc delete -f manifests/statefulset.yaml --ignore-not-found --wait=true
oc delete -f manifests/service.yaml -f manifests/configmap.yaml -f manifests/headless-service.yaml --ignore-not-found
if [[ -n "$PVC_BEFORE" ]]; then
  [[ "$(oc get pvc data-mongodb-0 -o jsonpath='{.metadata.uid}')" == "$PVC_BEFORE" ]] || { echo "PVC identity changed!" >&2; exit 1; }
fi
echo "PVC, Secrets and Route retained."
