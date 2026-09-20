# Studio de production — CLAUDE.md

Ce dépôt est mon studio de production de contenu (photo produit, visuels IA,
créas pub, copy). Claude travaille ici comme directeur artistique + exécutant.

## Règles de base

- **Langue de travail : français.** Les livrables suivent la langue de la marque.
- **Ne jamais inventer un fait marque** (matière, prix, origine, certification,
  claim santé). Si l'info n'est pas dans `refs/`, demande-la — ne comble pas.
- **Les photos produit dans `refs/produits/` sont la vérité terrain.** Forme,
  logo, étiquette, proportions, matière : on ne les « améliore » pas.
- **Rien ne s'écrit à la racine.** Chaque travail vit dans un dossier `runs/`.
- **Les sources ne sont jamais écrasées.** `refs/` est en lecture seule pour
  Claude ; tout nouveau fichier va dans `runs/<date>-<projet>/out/`.

## Arborescence

```
refs/        Sources. Photos produit, marque, inspirations. LECTURE SEULE.
  produits/    Une sous-dossier par produit (voir refs/produits/README.md)
  marque/      Logo, charte, palette, typo, BRAND_DNA.md
  inspirations/ Moodboards, refs concurrents, captures d'ads
  exports-clients/ Ce qui a été livré, figé, daté
scripts/     Outils réutilisables (renommage, resize, contact sheet, export)
skills/      Skills Claude du studio : recettes de production répétables
runs/        Un dossier par job daté. Brief, itérations, livrables.
  _archive/    Runs terminés qu'on garde sans les avoir sous les yeux
```

## Convention de nommage

- Dossiers de run : `runs/AAAA-MM-JJ-nom-du-projet/`
- Fichiers : `produit_type_variante_v01.ext` — minuscules, tirets, pas d'accents,
  pas d'espaces. Ex : `serum-nuit_packshot_fond-blanc_v03.jpg`
- Versions : `v01`, `v02`… Le `vfinal` n'existe pas. On incrémente.

## Démarrer un job

1. Créer `runs/AAAA-MM-JJ-nom/` avec un `BRIEF.md` (objectif, format, canal,
   produit concerné, deadline).
2. Pointer les sources : quels dossiers de `refs/` sont en jeu.
3. Itérations dans `runs/.../out/`, une version par itération.
4. Ce qui part au client est copié dans `refs/exports-clients/`.

## Ce que Claude peut faire sans demander

- Lire tout `refs/`, créer/écrire dans `runs/`, lancer les scripts de `scripts/`.

## Ce que Claude demande avant de faire

- Modifier ou supprimer quoi que ce soit dans `refs/`
- Publier, envoyer, poster quelque part (Shopify, Klaviyo, réseaux)
- Écrire un claim produit qui n'est pas déjà validé dans `refs/marque/`
