# DbGate Community — MongoDB web UI on ROSA

Independent deployment in the SAME namespace as MongoDB. Official Alpine image 7.3.7-alpine (not UBI). No operator or cluster-admin. Existing MongoDB service and mongodb-auth secret required. Python3, oc, skopeo and curl on the workstation.

```bash
./scripts/import-images.sh
./scripts/init.sh
./scripts/install.sh
./scripts/test.sh
```

Init prompts for separate WEB credentials and retains them, the PVC and Route. Install reads mongodb-auth, URL-encodes credentials, creates/updates dbgate-mongodb using server-side apply and injects URL_mongo by secretKeyRef. No MongoDB credentials entered in browser. Internal MongoDB TCP 27017 without TLS, as configured for this sandbox. Browser HTTPS edge Route. No client certificate needed. Re-run install after MongoDB credential rotation. Web login grants access using the MongoDB admin account: restrict access to authorized operators; do not expose to the public Internet. For production use a dedicated least-privilege DB user and network controls.

Soft clean (clean.sh alias) preserves DbGate PVC, Route and secrets. Force clean removes only DbGate resources after explicit confirmation; MongoDB and Grafana are never deleted. No external backup. OpenShift arbitrary UID, HOME/data path, image entrypoint, web login and MongoDB connectivity require live validation. TCP probes only check the listening port. If SCC or permissions fail, do not request anyuid automatically; adapt image.

Official configuration: https://docs.dbgate.io/dbgate/customization/env-variables/
