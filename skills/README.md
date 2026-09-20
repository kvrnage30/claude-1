# skills/ — les recettes du studio

Un skill = une façon de faire qu'on répète et qu'on veut identique à chaque
fois. Claude les charge tout seul quand la demande correspond à la description.

`.claude/skills` est un lien symbolique vers ce dossier : tu ranges ici, Claude
lit là-bas. Rien d'autre à faire.

## Structure d'un skill

```
skills/mon-skill/
└── SKILL.md      # en-tête YAML (name + description) puis les instructions
```

L'en-tête minimum :

```yaml
---
name: mon-skill
description: Quand l'utiliser, en une phrase qui contient les mots que je
  taperais naturellement. C'est ce texte qui déclenche le skill.
---
```

La `description` est la partie qui compte : c'est elle qui décide si le skill
se déclenche. Décris **la situation**, pas la mécanique.

## Skills à écrire quand le besoin arrive

- `packshot-brief` — cadrage, lumière, fond, angles d'un packshot
- `carrousel-ig` — structure d'un carrousel 4:5 en 6 slides
- `fiche-produit` — texte de fiche produit (déjà amorcé ici)
- `retouche-checklist` — ce qu'on vérifie avant de livrer une image

Demande-moi d'en écrire un : je pars de ta façon de faire actuelle plutôt que
d'un modèle générique.
