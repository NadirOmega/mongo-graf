#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
oc get endpoints grafana
HOST=$(oc get route grafana -o jsonpath='{.spec.host}')
curl --fail --show-error "https://$HOST/api/health"
curl --fail --show-error -u admin "https://$HOST/api/user"
echo 'For internal HTTP validation, run curl http://grafana:3000/api/health from an existing authorized pod.'

