#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
oc get secret mongodb-auth >/dev/null
PVC=$(oc get pvc dbgate-data --ignore-not-found -o name)
AUTH=$(oc get secret dbgate-auth --ignore-not-found -o name)
if [[ -z "$AUTH" ]]; then
  [[ -z "$PVC" ]] || { echo "Restore original dbgate-auth before continuing" >&2; exit 1; }
  read -r -p "DbGate web username: " USERNAME
  read -r -s -p "DbGate web password: " PASSWORD; echo
  [[ -n "$USERNAME" && -n "$PASSWORD" ]]
  oc create secret generic dbgate-auth --from-literal=username="$USERNAME" --from-literal=password="$PASSWORD"
fi
if [[ -z "$PVC" ]]; then
  oc create -f manifests/pvc.yaml
fi
if [[ -z "$(oc get route dbgate --ignore-not-found -o name)" ]]; then
  oc create -f manifests/route.yaml
fi
