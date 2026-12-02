#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
oc exec mongodb-0 -- sh -c 'mongosh --quiet --host mongodb --username "$MONGO_INITDB_ROOT_USERNAME" --password "$MONGO_INITDB_ROOT_PASSWORD" --authenticationDatabase admin --eval "db.getSiblingDB(\"sandbox_smoke\").checks.insertOne({ok:1}); printjson(db.getSiblingDB(\"sandbox_smoke\").checks.findOne({ok:1})); db.getSiblingDB(\"sandbox_smoke\").checks.deleteMany({ok:1})"'
HOST=$(oc get route mongodb -o jsonpath='{.spec.host}')
bash scripts/export-config.sh
echo "External test from an authorized client: mongosh --host $HOST --port 443 --tls --tlsCAFile mongodb-ca.crt --authenticationDatabase admin -u USER"

