#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
if [[ -n "$(oc get pvc data-mongodb-0 --ignore-not-found -o name)" || -n "$(oc get statefulset mongodb --ignore-not-found -o name)" ]]; then
for secret in mongodb-auth mongodb-tls; do
  [[ -n "$(oc get secret "$secret" --ignore-not-found -o name)" ]] || { echo "Missing $secret; restore original secret if data exists" >&2; exit 1; }
done
fi
if [[ -z "$(oc get route mongodb --ignore-not-found -o name)" ]]; then
  oc create -f manifests/route.yaml
fi
bash scripts/generate-certs.sh
if [[ -z "$(oc get secret mongodb-auth --ignore-not-found -o name)" ]]; then
  read -r -p "MongoDB admin username: " USERNAME
  read -r -s -p "MongoDB admin password: " PASSWORD; echo
  [[ -n "$USERNAME" && -n "$PASSWORD" ]]
  oc create secret generic mongodb-auth --from-literal=username="$USERNAME" --from-literal=password="$PASSWORD"
fi
if [[ -z "$(oc get pvc data-mongodb-0 --ignore-not-found -o name)" ]]; then
  oc create -f manifests/pvc.yaml
fi
echo "Initialization complete"
