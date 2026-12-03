# MongoDB et Grafana sur OpenShift ROSA

Deux installations indépendantes : [MongoDB](mongodb/README.md) et [Grafana](grafana/README.md).
Dans chaque dossier : import-images.sh, init.sh, install.sh, test.sh. Soft-clean (alias clean.sh) conserve PVC, Secrets et Routes ; install.sh réinstalle sans rotation. Force-clean supprime les ressources persistantes après confirmation. Aucun nettoyage croisé. Tests ROSA à réaliser.

## Interface MongoDB
[DbGate Community](dbgate/README.md) : installation indépendante dans le même namespace, connexion préconfigurée au Service MongoDB.
