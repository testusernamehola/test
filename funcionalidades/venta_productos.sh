#!/bin/bash

archivo_productos="datos/productos.csv"
archivo_sesion="datos/sesion_actual.txt"
nombre_producto="$1"
cantidad="$2"

if [ ! -s "$archivo_sesion" ]; then
  echo "Debes iniciar sesion para realizar una compra."
  exit 1
fi

usuario_logueado=$(cat "$archivo_sesion")

if [ ! -f "$archivo_productos" ]; then
  echo "No hay productos registrados."
  exit 1
fi

if [ -z "$nombre_producto" ] || [ -z "$cantidad" ]; then
  echo "Uso: $0 <nombre_producto> <cantidad>"
  exit 1
fi

if ! [[ "$cantidad" =~ ^[1-9][0-9]*$ ]]; then
  echo "La cantidad debe ser un numero entero positivo."
  exit 1
fi

linea_producto=$(grep -i "^$nombre_producto," "$archivo_productos")

if [ -z "$linea_producto" ]; then
    echo "El producto \"$nombre_producto\" no existe."
    exit 1
fi

nom=$(echo "$linea_producto"   | cut -d',' -f1)
desc=$(echo "$linea_producto"  | cut -d',' -f2)
precio=$(echo "$linea_producto"| cut -d',' -f3)
stock=$(echo "$linea_producto" | cut -d',' -f4)

if [ "$stock" -lt "$cantidad" ]; then
  echo "Stock insuficiente. Stock disponible: $stock"
  exit 1
fi

nuevo_stock=$((stock - cantidad))
total=$((precio * cantidad))

archivo_temp="/tmp/productos_tmp_$$.csv"

while IFS=',' read -r n d p s; do
  if [ "$n" = "$nom" ]; then
    echo "$n,$d,$p,$nuevo_stock"
  else
    echo "$n,$d,$p,$s"
  fi
done < "$archivo_productos" > "$archivo_temp"
mv "$archivo_temp" "$archivo_productos"

echo "Compra realizada:"
echo "Usuario: $usuario_logueado"
echo "Producto: $nom"
echo "Cantidad: $cantidad"
echo "Precio: \$$precio c/u"
echo "Total: \$$total"
echo "Stock restante: $nuevo_stock"
exit 0
 
