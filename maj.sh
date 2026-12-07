#!/data/data/com.termux/files/usr/bin/bash
set -e
cd ~/Carte-FH

# Nettoyage preventif d'eventuels fichiers temporaires avant git pull
rm -f SUP_*.txt
git pull --rebase

shopt -s nullglob nocaseglob
ZIPS=(~/storage/downloads/202*.zip)
shopt -u nullglob nocaseglob

if [ ${#ZIPS[@]} -eq 0 ]; then
  echo "Aucune archive ANFR (202*.zip) trouvee dans Telechargements !"
  exit 1
fi

PREFIXES=$(printf "%s\n" "${ZIPS[@]}" | xargs -n 1 basename | cut -c1-6 | sort -u)
TRAITES=0
ZIPS_A_SUPPRIMER=()

for P in $PREFIXES; do
  shopt -s nullglob nocaseglob
  PAIR=(~/storage/downloads/${P}*.zip)
  shopt -u nullglob nocaseglob
  COUNT=${#PAIR[@]}

  if [ "$COUNT" -eq 2 ]; then
    ARCHIVE_DATE="${P:0:4}-${P:4:2}"
    echo "=== Traitement de l'archive $ARCHIVE_DATE (prefixe $P) ==="
    rm -f SUP_*.txt
    for Z in "${PAIR[@]}"; do
      echo "Extraction de : $Z"
      unzip -o "$Z" -d .
    done

    python generer_fh.py "$ARCHIVE_DATE"

    echo "Nettoyage des fichiers .txt temporaires pour $ARCHIVE_DATE..."
    rm -f SUP_*.txt
    ZIPS_A_SUPPRIMER+=("${PAIR[@]}")

    TRAITES=$((TRAITES + 1))
  else
    echo "Ignore $P : $COUNT fichier(s) trouve(s) au lieu de 2 (supports + emetteurs requis)."
  fi
done

if [ "$TRAITES" -eq 0 ]; then
  echo "Aucun mois complet n'a pu etre traite."
  exit 1
fi

git add data/
git commit -m "Ajout automatique de $TRAITES archive(s) ANFR (Metropole + DROM)"
git push

# Suppression des ZIP uniquement une fois le push reussi
rm -f "${ZIPS_A_SUPPRIMER[@]}"

echo "Termine ! $TRAITES mois publie(s). La carte sera a jour dans 1 minute."