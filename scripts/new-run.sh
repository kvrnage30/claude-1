#!/usr/bin/env bash
# Crée un dossier de run daté avec son brief.
# Usage : ./scripts/new-run.sh "nom du projet"
set -euo pipefail

if [ $# -lt 1 ]; then
  echo "Usage : $0 \"nom du projet\"" >&2
  exit 1
fi

# Accents -> ASCII, puis minuscules, puis tirets.
# (substitutions littérales : pas de classes [ ], qui cassent hors locale UTF-8)
slug=$(printf '%s' "$1" | sed -e 's/à/a/g; s/â/a/g; s/ä/a/g; s/á/a/g; s/ã/a/g' \
  -e 's/é/e/g; s/è/e/g; s/ê/e/g; s/ë/e/g' \
  -e 's/î/i/g; s/ï/i/g; s/í/i/g; s/ì/i/g' \
  -e 's/ô/o/g; s/ö/o/g; s/ó/o/g; s/ò/o/g; s/õ/o/g' \
  -e 's/ù/u/g; s/û/u/g; s/ü/u/g; s/ú/u/g' \
  -e 's/ç/c/g; s/ñ/n/g; s/ÿ/y/g' \
  -e 's/æ/ae/g; s/œ/oe/g' \
  -e 's/À/a/g; s/Â/a/g; s/Ä/a/g; s/Á/a/g' \
  -e 's/É/e/g; s/È/e/g; s/Ê/e/g; s/Ë/e/g' \
  -e 's/Î/i/g; s/Ï/i/g; s/Ô/o/g; s/Ö/o/g' \
  -e 's/Ù/u/g; s/Û/u/g; s/Ü/u/g; s/Ç/c/g' \
  | tr '[:upper:]' '[:lower:]' \
  | sed -E 's/[^a-z0-9]+/-/g; s/^-+//; s/-+$//')

[ -n "$slug" ] || { echo "Nom de projet inutilisable : $1" >&2; exit 1; }

root=$(cd "$(dirname "$0")/.." && pwd)
dir="$root/runs/$(date +%F)-$slug"

if [ -d "$dir" ]; then
  echo "Existe déjà : $dir" >&2
  exit 1
fi

mkdir -p "$dir/out"
cat > "$dir/BRIEF.md" <<BRIEF
# $1

- **Date** : $(date +%F)
- **Produit(s)** : refs/produits/
- **Objectif** :
- **Canal / format** : (ex : 4:5 Instagram, 1:1 fiche produit, 9:16 story)
- **Livrable attendu** :
- **Deadline** :

## Sources
-

## Contraintes
-

## Historique
- $(date +%F) — run créé
BRIEF

echo "$dir"
