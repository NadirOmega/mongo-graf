#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
NS=$(oc project -q)
echo "WARNING: delete mongodb data, credentials and Route in $NS."
read -r -p "Type FORCE-CLEAN mongodb $NS: " ANSWER
[[ "$ANSWER" == "FORCE-CLEAN mongodb $NS" ]] || { echo Aborted; exit 1; }
bash scripts/soft-clean.sh
oc delete pvc data-mongodb-0 --ignore-not-found --wait=true
oc delete route mongodb --ignore-not-found
oc delete secret mongodb-auth mongodb-tls --ignore-not-found
echo "Namespace and images retained."
