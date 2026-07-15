#!/bin/bash

carpeta=$(dirname "$0")
raiz=$(git -C "$carpeta" rev-parse --show-toplevel 2>/dev/null)
if [ -z "$raiz" ]; then
  echo "el script no esta dentro de un repositorio"
  exit 1
fi

cd "$raiz" || exit

git add -A
if git diff --cached --quiet; then 
  echo "no hay cambios para crear un nuevo commit"
  exit
fi

agregadas=0
eliminadas=0
archivos=0
archivo_temp="/tmp/cambios_git_$$.txt"

git diff --cached --numstat > "$archivo_temp"
while read -r nuevas borradas nombre_archivo; do
  if [[ "$nuevas" != "-" ]]; then
    agregadas=$((agregadas + nuevas))
    eliminadas=$((eliminadas + borradas))
    archivos=$((archivos + 1))
  fi
done < "$archivo_temp"

rm "$archivo_temp"
total=$((agregadas + eliminadas))
fecha=$(date -u +"%Y-%m-%d %H:%M:%S UTC")

echo "" >> README.md
echo "### Ejecucion semanal: $fecha" >> README.md
echo "- Lineas modificadas: $total" >> README.md
echo "- Lineas agregadas: $agregadas" >> README.md
echo "- Lineas eliminadas: $eliminadas" >> README.md
echo "- Archivos modificados: $archivos" >> README.md

git add README.md
git commit -m "subida semanal $(date -u +%F)"
rama=$(git branch --show-current)
git push -u origin "$rama"
echo "Lineas modificadas: $total"
echo "Lineas agregadas: $agregadas"
echo "Lineas eliminadas:$eliminadas"
