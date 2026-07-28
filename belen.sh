#!/bin/bash

crear_usuario(){
    read -p "Ingrese nombre del usuario: " usuario
    sudo useradd $usuario
    echo "Usuario creado."
}

eliminar_usuario(){
    read -p "Ingrese usuario a eliminar: " usuario
    sudo userdel $usuario
    echo "Usuario eliminado."
}

crear_grupo(){
    read -p "Ingrese nombre del grupo: " grupo
    sudo groupadd $grupo
    echo "Grupo creado."
}

eliminar_grupo(){
    read -p "Ingrese grupo a eliminar: " grupo
    sudo groupdel $grupo
    echo "Grupo eliminado."
}

agregar_usuario_a_un_grupo(){
    read -p "Ingrese usuario: " usuario
    read -p "Ingrese grupo: " grupo
    sudo usermod -aG $grupo $usuario
    echo "Usuario agregado."
}

cambiar_contrasenia_de_un_usuario(){
    read -p "Ingrese usuario: " usuario
    sudo passwd $usuario
}

mostrar_usuarios_del_sistema(){
    cut -d: -f1 /etc/passwd
}

mostrar_grupos_del_sisitema(){
    cut -d: -f1 /etc/group
}

sudo groupadd tecnico 

while true
do
    echo "===== MENU ====="
    echo "1) Crear usuario"
    echo "2) Eliminar usuario"
    echo "3) Crear grupo"
    echo "4) Eliminar grupo"
    echo "5) Agregar usuario a un grupo"
    echo "6) Cambiar contraseñia"
    echo "7) Mostrar usuarios"
    echo "8) Mostrar grupos"
    echo "9) Salir"

    read -p "Opcion: " opcion

    case $opcion in
        1) crear_usuario ;;
        2) eliminar_usuario ;;
        3) crear_grupo ;;
        4) eliminar_grupo ;;
        5) agregar_usuario_a_un_grupo ;;
        6) cambiar_contrasenia_de_un_usuario ;;
        7) mostrar_usuarios_del_sistema ;;
        8) mostrar_grupos_del_sistema ;;
        9) salir ;; 
    esac

done
