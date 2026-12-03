#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
oc rollout status deployment/dbgate --timeout=60s
oc get endpoints dbgate mongodb
HOST=$(oc get route dbgate -o jsonpath='{.spec.host}')
curl --fail --show-error --silent -o /dev/null "https://$HOST/"
echo "Web endpoint reachable. Log in and open MongoDB ROSA > testdb > tests to validate database authentication."
