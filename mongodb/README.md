# mongodb
Installation indépendante, namespace existant, sans opérateur.
```bash
bash scripts/import-images.sh
bash scripts/install.sh
bash scripts/test.sh
bash scripts/export-config.sh
```
Le registry interne doit être accessible depuis le poste Skopeo. Si nécessaire utiliser un accès autorisé par la plateforme. L'image importée est résolue via ImageStream local. Vérifier les quotas, la SCC restricted-v2 et le stockage par défaut. Cible sandbox mono-réplica sans HA. TLS externe avec CA locale et SNI; interne sans TLS obligatoire. Tester depuis un client extérieur.
Nettoyage: `bash scripts/force-clean.sh` (PVC conservé); ajouter `--delete-data` uniquement pour supprimer les données.
