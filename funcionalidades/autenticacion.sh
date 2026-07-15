#!/bin/bash

archivo_usuarios="datos/usuarios.csv"
archivo_sesion="datos/sesion_actual.txt"
accion="$1"
usuario="$2"
clave="$3"

if [ -z "$accion" ]; then
  echo "Uso: $0 registrar <usuario> <clave>"
  echo "   o: $0 ingresar <usuario> <clave>"
  echo "   o: $0 salir"
  echo "   o: $0 estado"
  exit 1
fi

mkdir -p datos
touch "$archivo_usuarios"
if [ "$accion" = "registrar" ]; then
   if [ -z "$usuario" ] || [ -z "$clave" ]; then
     echo "Uso: $0 registrar <usuario> <clave>"
     exit 1
   fi

   if grep -q "^$usuario," "$archivo_usuarios"; then
     echo "el usuario ya existe"
     exit 1
   fi
   printf "%s,%s\n" "$usuario" "$clave" >> "$archivo_usuarios"
   echo "usuario: $usuario ha sido registrado"
   exit
fi

if [ "$accion" = "ingresar" ]; then
  if [ -z "$usuario" ] || [ -z "$clave" ]; then
    echo "Uso: $0 ingresar <usuario> <clave>"
    exit 1
  fi

  if grep -q "^$usuario,$clave$" "$archivo_usuarios"; then
    echo "$usuario" > "$archivo_sesion"
    echo "sesion iniciada: $usuario"
    exit 0
  fi
  echo "usuario o clave incorrectos."
  exit 1
fi

if [ "$accion" = "salir" ]; then
  if [ -s "$archivo_sesion" ]; then 
    rm "$archivo_sesion"
    echo "sesion cerrada."
    exit
  fi
  echo "no hay sesion activa"
  exit 1
fi

if [ "$accion" = "estado" ]; then
  if [ -s "$archivo_sesion" ]; then
    usuario_logueado=$(cat "$archivo_sesion")
    echo "usuario logueado: $usuario_logueado"
    exit
  fi
  echo "no hay usuario logueado"
  exit 1
fi


echo "la accion debe ser registrar o ingresar"
exit 1
