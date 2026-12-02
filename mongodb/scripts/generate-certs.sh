#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
if [[ -n "$(oc get secret mongodb-tls --ignore-not-found -o name)" ]]; then echo 'Existing TLS secret retained'; exit 0; fi
if [[ -n "$(oc get pvc data-mongodb-0 --ignore-not-found -o name)" || -n "$(oc get sts mongodb --ignore-not-found -o name)" ]]; then
  echo 'Restore original TLS secret before proceeding' >&2; exit 1
fi
HOST=$(oc get route mongodb -o jsonpath='{.spec.host}')
[[ -n "$HOST" ]]
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT
umask 077
openssl req -x509 -newkey rsa:3072 -nodes -days 365 -subj /CN=mongodb-local-ca -keyout "$TMP/ca.key" -out "$TMP/ca.crt"
openssl req -new -newkey rsa:2048 -nodes -subj "/CN=$HOST" -keyout "$TMP/server.key" -out "$TMP/server.csr"
printf 'subjectAltName=DNS:%s,DNS:mongodb\nextendedKeyUsage=serverAuth\n' "$HOST" > "$TMP/ext"
openssl x509 -req -in "$TMP/server.csr" -CA "$TMP/ca.crt" -CAkey "$TMP/ca.key" -CAcreateserial -days 365 -extfile "$TMP/ext" -out "$TMP/server.crt"
cat "$TMP/server.crt" "$TMP/server.key" > "$TMP/server.pem"
oc create secret generic mongodb-tls --from-file=server.pem="$TMP/server.pem" --from-file=ca.crt="$TMP/ca.crt"

