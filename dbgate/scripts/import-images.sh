#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
SOURCE_IMAGE=docker.io/dbgate/dbgate:7.3.7-alpine
REG=image-registry.openshift-image-registry.svc:5000
NS=$(oc project -q)
AUTH="$HOME/.config/containers/auth.json"
mkdir -p "$(dirname "$AUTH")"
umask 077
skopeo login --authfile "$AUTH" docker.io
oc whoami -t | skopeo login --authfile "$AUTH" -u "$(oc whoami)" --password-stdin "$REG"
oc apply -f manifests/imagestream.yaml
DIGEST=$(skopeo inspect --authfile "$AUTH" --format '{{.Digest}}' "docker://$SOURCE_IMAGE")
skopeo copy --authfile "$AUTH" "docker://docker.io/dbgate/dbgate@$DIGEST" "docker://$REG/$NS/dbgate:7.3.7-alpine"
oc get istag dbgate:7.3.7-alpine
printf 'Source digest: %s\n' "$DIGEST"
