#!/bin/bash
usuario = ""
grupo = ""

crear_usuario() {
    echo "Ingrese el nombre del usuario:"
    read usuario
    sudo adduser $usuario
    
}
crear_grupo() {
    echo "Ingrese el nombre del grupo:"
    read grupo
    sudo groupadd $grupo

}
asignar_usuario_grupo() {
    echo "Ingrese el nombre del usuario:"
    read usuario
    echo "Ingrese el nombre del grupo:"
    read grupo
    sudo usermod -a -G $grupo $usuario
   
}


while true; do
    echo "Seleccione una opción:"
    echo "1) Crear usuario"
    echo "2) Crear grupo"
    echo "3) Asignar usuario a grupo"
    echo "4) Salir"
    read opcion
    case $opcion in
        1) crear_usuario ;;
        2) crear_grupo ;;
        3) asignar_usuario_grupo ;;
        4) exit ;;
        *) echo "Opción no válida" ;;
    esac
done