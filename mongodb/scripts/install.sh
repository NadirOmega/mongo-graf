#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
oc get resourcequota
oc get istag mongodb:sandbox
oc apply -f manifests/service.yaml -f manifests/headless-service.yaml -f manifests/route.yaml -f manifests/configmap.yaml
bash scripts/generate-certs.sh
if ! oc get secret mongodb-auth >/dev/null 2>&1; then
  read -r -p 'MongoDB admin username: ' USERNAME
  read -r -s -p 'MongoDB admin password: ' PASSWORD; echo
  [[ -n "$USERNAME" && -n "$PASSWORD" ]]
  oc create secret generic mongodb-auth --from-literal=username="$USERNAME" --from-literal=password="$PASSWORD"
fi
oc apply -f manifests/statefulset.yaml
oc rollout status statefulset/mongodb --timeout=300s

