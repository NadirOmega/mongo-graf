#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
NS=$(oc project -q)
read -r -p "Delete DbGate data only? Type FORCE-CLEAN dbgate $NS: " ANSWER
[[ "$ANSWER" == "FORCE-CLEAN dbgate $NS" ]] || exit 1
bash scripts/soft-clean.sh
oc delete -f manifests/pvc.yaml -f manifests/route.yaml --ignore-not-found
oc delete secret dbgate-auth dbgate-mongodb --ignore-not-found
echo "MongoDB, Grafana, namespace and images retained."
