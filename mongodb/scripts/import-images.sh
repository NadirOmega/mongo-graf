#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
SOURCE_IMAGE=${SOURCE_IMAGE:-docker.io/mongodb/mongodb-community-server:8.0-ubi9}
REG=image-registry.openshift-image-registry.svc:5000
NS=$(oc project -q)
AUTH=$(mktemp)
trap 'rm -f "$AUTH"' EXIT
printf '{}' > "$AUTH"
skopeo login --authfile "$AUTH" docker.io
oc whoami -t | skopeo login --authfile "$AUTH" -u "$(oc whoami)" --password-stdin "$REG"
oc apply -f manifests/imagestream.yaml
DIGEST=$(skopeo inspect --authfile "$AUTH" --format '{{.Digest}}' "docker://$SOURCE_IMAGE")
BASE=${SOURCE_IMAGE%@*}
BASE=${BASE%:*}
skopeo copy --authfile "$AUTH" "docker://$BASE@$DIGEST" "docker://$REG/$NS/mongodb:sandbox"
skopeo inspect --authfile "$AUTH" "docker://$REG/$NS/mongodb:sandbox"
printf 'Source digest: %s\n' "$DIGEST"

