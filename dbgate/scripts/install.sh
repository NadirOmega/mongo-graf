#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
oc get secret dbgate-auth >/dev/null
oc get pvc dbgate-data >/dev/null
oc get route dbgate >/dev/null
oc get svc mongodb >/dev/null
oc get istag dbgate:7.3.7-alpine >/dev/null
oc get resourcequota
# Read and encode MongoDB credentials without printing them or passing them as CLI arguments.
oc get secret mongodb-auth -o json | python3 -c '
import sys, json, base64, urllib.parse
d=json.load(sys.stdin)["data"]
u,p=[urllib.parse.quote(base64.b64decode(d[k]).decode(),safe="") for k in ("username","password")]
if not u or not p: raise ValueError("Empty MongoDB credentials")
uri="mongodb://"+u+":"+p+"@mongodb:27017/?authSource=admin&directConnection=true"
print(json.dumps({"apiVersion":"v1","kind":"Secret","metadata":{"name":"dbgate-mongodb"},"type":"Opaque","data":{"uri":base64.b64encode(uri.encode()).decode()}}))
' | oc apply --server-side -f -
oc apply -f manifests/configmap.yaml -f manifests/service.yaml -f manifests/deployment.yaml
# Environment variables from Secrets are read at pod startup.
oc rollout restart deployment/dbgate
oc rollout status deployment/dbgate --timeout=300s
bash scripts/export-config.sh
