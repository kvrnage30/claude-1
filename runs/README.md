# runs/ — les jobs

Un dossier par travail, daté : `AAAA-MM-JJ-nom-du-projet/`.

```
runs/2026-09-20-packshots-serum-nuit/
├── BRIEF.md      Objectif, produit, format, canal, deadline, historique
└── out/          Les livrables et leurs itérations (v01, v02, v03…)
```

Créer un run :

```bash
./scripts/new-run.sh "packshots serum nuit"
```

Un run terminé et livré part dans `runs/_archive/` : on le garde, on ne l'a
plus sous les yeux. Ce qui est parti au client est copié dans
`refs/exports-clients/`.

Le `BRIEF.md` est le journal du job : on y ajoute les décisions au fil de
l'eau. Six mois plus tard, c'est la seule chose qui explique pourquoi la v07
ressemble à ça.
