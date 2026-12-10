#!/bin/bash

if [ $# -gt 1 ]; then
    echo "Se esperan 0 o 1 parámetros"
    exit 1
fi

miembrosUsers=$(grep "^users:" /etc/group | cut -d: -f4 | tr "," "\n")
tamanio=0
arreglo=()

for miembro in $miembrosUsers; do
    arreglo[$tamanio]=$miembro
    tamanio=$(expr $tamanio + 1)
done

if [ $# -eq 0 ]; then
    exit 0
fi

if [ "$1" = "-l" ]; then
    echo $tamanio
    exit 0
fi

if [ "$1" = "-i" ]; then
    for item in "${arreglo[@]}"; do
        echo $item
    done
    exit 0
fi

Parte1=$(echo "$1" | cut -d" " -f1)
Parte2=$(echo "$1" | cut -d" " -f2)

if [ "$Parte1" != "-b" ]; then
    exit 2
fi

if [ "$Parte2" -ge "$tamanio" ]; then
    echo "La posicion $Parte2 del arreglo no existe"
    exit 3
fi
echo ${arreglo[$Parte2]}
exit 0
