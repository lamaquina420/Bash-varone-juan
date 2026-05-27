#!/bin/bash

while true; do
    echo "====== MENU ======"
    echo "1) Crear usuario"
    echo "2) Crear grupo"
    echo "3) Agregar usuario a grupo"
    echo "4) Salir"
    echo "=================="
    read -p "Opción: " op

    if [ "$op" = "1" ]; then
        read -p "Usuario: " user
        sudo useradd "$user"

    elif [ "$op" = "2" ]; then
        read -p "Grupo: " group
        sudo groupadd "$group"

    elif [ "$op" = "3" ]; then
        read -p "Usuario: " user
        read -p "Grupo: " group
        sudo usermod -aG "$group" "$user"

    elif [ "$op" = "4" ]; then
        echo "Saliendo..."
        break
    fi

    echo ""
done