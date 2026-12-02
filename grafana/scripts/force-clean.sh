#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
NS=$(oc project -q)
echo "WARNING: delete grafana data, credentials and Route in $NS."
read -r -p "Type FORCE-CLEAN grafana $NS: " ANSWER
[[ "$ANSWER" == "FORCE-CLEAN grafana $NS" ]] || { echo Aborted; exit 1; }
bash scripts/soft-clean.sh
oc delete pvc grafana-data --ignore-not-found --wait=true
oc delete route grafana --ignore-not-found
oc delete secret grafana-auth --ignore-not-found
echo "Namespace and images retained."
