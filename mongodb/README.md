# mongodb — ROSA sandbox

Installation indépendante, sans opérateur. Registry interne accessible depuis Skopeo, droits namespace, stockage par défaut, SCC restricted-v2 à valider.

```bash
bash scripts/import-images.sh
bash scripts/init.sh
bash scripts/install.sh
bash scripts/test.sh
bash scripts/export-config.sh
```

Soft clean : bash scripts/soft-clean.sh (alias clean.sh), puis bash scripts/install.sh. PVC, Secrets, Route conservés. Force clean : bash scripts/force-clean.sh, confirmation explicite, puis init et install. Suppression physique selon politique de stockage. Si un Secret manque alors qu'un PVC existe, restaurer le Secret original. Aucun backup externe automatique. MongoDB TLS externe via SNI, CA locale, interne sans TLS obligatoire. Tests réels ROSA à effectuer.
