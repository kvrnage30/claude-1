---
name: fiche-produit
description: Rédiger ou réécrire le texte d'une fiche produit (titre, accroche,
  description, bénéfices, caractéristiques, FAQ) à partir des photos et des
  infos de refs/produits/. Utiliser quand on demande une fiche produit, un
  descriptif produit, un texte de page produit, ou de réécrire un descriptif
  existant.
---

# Fiche produit

## Avant d'écrire

1. Lire `refs/produits/<produit>/FICHE.md` — c'est la seule source de faits.
2. Regarder les photos de `packshots/` et `details/` : elles disent la matière,
   la finition, la couleur réelle.
3. Lire `refs/marque/BRAND_DNA.md` pour le ton de voix.
4. **Info manquante → on la demande.** On n'invente jamais une contenance, une
   composition, une origine, une certification ou un bénéfice santé.

## Structure du livrable

```
1. Titre            — nom produit + bénéfice ou variante. 60 caractères max.
2. Accroche         — une phrase. Le problème résolu, pas la liste des specs.
3. Description      — 2 à 3 paragraphes courts. Usage concret, sensation, contexte.
4. Bénéfices        — 3 à 5 puces. Bénéfice d'abord, preuve ensuite.
5. Caractéristiques — tableau factuel : dimensions, matière, contenance, entretien.
6. FAQ              — 3 questions qu'un acheteur pose vraiment avant d'acheter.
```

## Règles d'écriture

- Une idée par phrase. Pas de subordonnées empilées.
- Le bénéfice avant la caractéristique : « tient 8 h » plutôt que « batterie
  3000 mAh », puis la caractéristique en preuve.
- Zéro superlatif non prouvé : « révolutionnaire », « le meilleur », « unique »
  ne passent pas sans preuve dans la FICHE.
- Pas de claim santé ou de promesse de résultat sans mention explicite dans les
  claims validés.

## Livraison

Écrire dans `runs/<date>-<projet>/out/fiche-<produit>_v01.md`, et lister à la
fin les informations manquantes qui bloquent une version définitive.
