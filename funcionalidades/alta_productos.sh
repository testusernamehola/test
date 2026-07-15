#!/bin/bash

archivo_productos="datos/productos.csv"
archivo_sesion="datos/sesion_actual.txt"
nombre="$1"
desc="$2"
precio="$3"
stock="$4"

if [ -s "$archivo_sesion" ]; then
  if [ -z "$nombre" ] || [ -z "$desc" ] || [ -z "$precio" ] || [ -z "$stock" ]; then
    echo "Uso: $0 <nombre> <desc> <precio> <stock>"
    exit 1
  fi

  mkdir -p datos
  touch "$archivo_productos"
  if grep -q "^$nombre," "$archivo_productos"; then
     echo "El producto ya existe"
     exit 1
   fi
   printf "%s,%s,%s,%s\n" "$nombre" "$desc" "$precio" "$stock" >> "$archivo_productos"
   echo "Producto: $nombre ha sido agregado"
   exit
fi

echo "No hay una sesion iniciada"
exit 1
