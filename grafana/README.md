# grafana
Installation indépendante, namespace existant, sans opérateur.
```bash
export SOURCE_IMAGE=registry.redhat.io/rhel9/grafana:<TAG_VERIFIE>
bash scripts/import-images.sh
bash scripts/install.sh
bash scripts/test.sh
bash scripts/export-config.sh
```
Le registry interne doit être accessible depuis le poste Skopeo. Si nécessaire utiliser un accès autorisé par la plateforme. L'image importée est résolue via ImageStream local. Vérifier les quotas, la SCC restricted-v2 et le stockage par défaut. Cible sandbox mono-réplica sans HA. Image Red Hat RHEL9, accès registry sous réserve des droits. Grafana est autonome sans plugin MongoDB payant.
Nettoyage: `bash scripts/force-clean.sh` (PVC conservé); ajouter `--delete-data` uniquement pour supprimer les données.
