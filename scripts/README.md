# scripts/ — les outils du studio

Petits utilitaires en ligne de commande, réutilisables d'un job à l'autre.
Un script = une tâche, lançable seul, sans dépendance exotique.

| Script | Rôle |
|---|---|
| `new-run.sh` | Crée un dossier de run daté avec son BRIEF.md |
| `normalize-photos.sh` | Renomme les photos d'un dossier à la convention studio |

Lance-les depuis la racine du studio :

```bash
./scripts/new-run.sh "packshots serum nuit"
./scripts/normalize-photos.sh refs/produits/serum-nuit/packshots serum-nuit packshot
```

À venir quand le besoin arrive : resize/export multi-formats, planche contact,
conversion HEIC, détourage batch. Demande-le-moi, je l'écris ici.
