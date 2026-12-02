#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
oc get resourcequota
oc get istag grafana:sandbox
if ! oc get secret grafana-auth >/dev/null 2>&1; then
  read -r -s -p 'Grafana admin password: ' PASSWORD; echo
  [[ -n "$PASSWORD" ]]
  oc create secret generic grafana-auth --from-literal=GF_SECURITY_ADMIN_USER=admin --from-literal=GF_SECURITY_ADMIN_PASSWORD="$PASSWORD"
fi
oc apply -f manifests/configmap.yaml -f manifests/pvc.yaml -f manifests/service.yaml -f manifests/deployment.yaml -f manifests/route.yaml
oc rollout status deployment/grafana --timeout=300s

