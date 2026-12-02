#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
SOURCE_IMAGE=${SOURCE_IMAGE:?Set a versioned registry.redhat.io/rhel9/grafana tag or digest}
REG=image-registry.openshift-image-registry.svc:5000
NS=$(oc project -q)
AUTH=$(mktemp)
trap 'rm -f "$AUTH"' EXIT
printf '{}' > "$AUTH"
skopeo login --authfile "$AUTH" registry.redhat.io
oc whoami -t | skopeo login --authfile "$AUTH" -u "$(oc whoami)" --password-stdin "$REG"
oc apply -f manifests/imagestream.yaml
DIGEST=$(skopeo inspect --authfile "$AUTH" --format '{{.Digest}}' "docker://$SOURCE_IMAGE")
BASE=${SOURCE_IMAGE%@*}
BASE=${BASE%:*}
skopeo copy --authfile "$AUTH" "docker://$BASE@$DIGEST" "docker://$REG/$NS/grafana:sandbox"
skopeo inspect --authfile "$AUTH" "docker://$REG/$NS/grafana:sandbox"
printf 'Source digest: %s\n' "$DIGEST"

