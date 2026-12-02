#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
if [[ -n "$(oc get pvc grafana-data --ignore-not-found -o name)" || -n "$(oc get deployment grafana --ignore-not-found -o name)" ]]; then
for secret in grafana-auth; do
  [[ -n "$(oc get secret "$secret" --ignore-not-found -o name)" ]] || { echo "Missing $secret; restore original secret if data exists" >&2; exit 1; }
done
fi
if [[ -z "$(oc get route grafana --ignore-not-found -o name)" ]]; then
  oc create -f manifests/route.yaml
fi
if [[ -z "$(oc get secret grafana-auth --ignore-not-found -o name)" ]]; then
  read -r -s -p "Grafana admin password: " PASSWORD; echo
  [[ -n "$PASSWORD" ]]
  oc create secret generic grafana-auth --from-literal=GF_SECURITY_ADMIN_USER=admin --from-literal=GF_SECURITY_ADMIN_PASSWORD="$PASSWORD"
fi
if [[ -z "$(oc get pvc grafana-data --ignore-not-found -o name)" ]]; then
  oc create -f manifests/pvc.yaml
fi
echo "Initialization complete"
