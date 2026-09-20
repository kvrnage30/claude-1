#!/usr/bin/env bash
# Renomme les photos d'un dossier à la convention studio :
#   <produit>_<type>_v01.<ext>
# Usage : ./scripts/normalize-photos.sh <dossier> <produit> <type> [--apply]
# Sans --apply : montre seulement ce qui serait fait.
# Les fichiers déjà conformes sont laissés tels quels ; la numérotation
# reprend au-dessus du plus grand numéro déjà présent.
set -euo pipefail

if [ $# -lt 3 ]; then
  echo "Usage : $0 <dossier> <produit> <type> [--apply]" >&2
  echo "Ex.   : $0 refs/produits/serum-nuit/packshots serum-nuit packshot" >&2
  exit 1
fi

dir=${1%/}; produit=$2; type=$3; apply=${4:-}
prefix="${produit}_${type}_v"

[ -d "$dir" ] || { echo "Dossier introuvable : $dir" >&2; exit 1; }

is_image() {
  case "$1" in
    jpg|jpeg|png|webp|tif|tiff|heic) return 0 ;;
    *) return 1 ;;
  esac
}

# 1) Plus grand numéro déjà utilisé.
next=0
while IFS= read -r f; do
  base=$(basename "$f")
  case "$base" in
    "$prefix"[0-9][0-9]*)
      n=${base#"$prefix"}; n=${n%%.*}
      case "$n" in
        ''|*[!0-9]*) continue ;;
      esac
      n=$((10#$n))
      [ "$n" -gt "$next" ] && next=$n
      ;;
  esac
done < <(find "$dir" -maxdepth 1 -type f | sort)

# 2) Renommer ce qui n'est pas conforme.
todo=0
while IFS= read -r f; do
  base=$(basename "$f")
  ext=$(printf '%s' "${base##*.}" | tr '[:upper:]' '[:lower:]')
  is_image "$ext" || continue
  [ "$ext" = "jpeg" ] && ext=jpg
  case "$base" in
    "$prefix"[0-9][0-9].jpg|"$prefix"[0-9][0-9].png|"$prefix"[0-9][0-9].webp|"$prefix"[0-9][0-9].tif|"$prefix"[0-9][0-9].tiff|"$prefix"[0-9][0-9].heic)
      continue ;;
  esac

  next=$((next + 1))
  new=$(printf '%s/%s%02d.%s' "$dir" "$prefix" "$next" "$ext")
  while [ -e "$new" ]; do
    next=$((next + 1))
    new=$(printf '%s/%s%02d.%s' "$dir" "$prefix" "$next" "$ext")
  done

  todo=$((todo + 1))
  if [ "$apply" = "--apply" ]; then
    mv -- "$f" "$new"
    echo "renommé : $base -> $(basename "$new")"
  else
    echo "[dry run] $base -> $(basename "$new")"
  fi
done < <(find "$dir" -maxdepth 1 -type f | sort)

if [ "$todo" -eq 0 ]; then
  echo "Rien à renommer : tout est déjà conforme."
elif [ "$apply" != "--apply" ]; then
  echo "--- $todo fichier(s). Ajoute --apply pour renommer pour de vrai."
fi
