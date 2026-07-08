#!/bin/bash
# Desarrollador: Pablo Andrés Fernández Barriga
# Descripción: Submenú para gestionar y administrar archivos y carpetas en el sistema.

while true; do
    clear
    echo "               Menú de Administración               "
    echo "Listado de opciones:"
    echo "1) Crear un archivo"
    echo "2) Borrar un archivo"
    echo "3) Crear un directorio (Carpeta)"
    echo "4) Borrar un directorio (Carpeta)"
    echo "5) Listar archivos actuales"
    echo "6) Volver al Menú Principal"
    read -p "Seleccione una opción (1-6): " op_admin

    case $op_admin in
        1)
            read -p "Ingrese el nombre del archivo a crear: " archivo
            touch "$archivo" && echo "Archivo '$archivo' creado con éxito."
            read -p "Presione enter para continuar..."
            ;;
        2)
            read -p "Ingrese el nombre del archivo a borrar: " archivo
            if [ -f "$archivo" ]; then
                rm "$archivo" && echo "Archivo '$archivo' eliminado."
            else
                echo "El archivo no existe."
            fi
            read -p "Presione enter para continuar"
            ;;
        3)
            read -p "Ingrese el nombre del nuevo directorio: " directorio
            mkdir -p "$directorio" && echo "Directorio '$directorio' creado con éxito."
            read -p "Presione enter para continuar"
            ;;
        4)
            read -p "Ingrese el nombre del directorio a borrar: " directorio
            if [ -d "$directorio" ]; then
                rm -rf "$directorio" && echo "Directorio '$directorio' eliminado."
            else
                echo "El directorio no existe."
            fi
            read -p "Presione enter para continuar"
            ;;
        5)
            echo "Listado de elementos en el directorio actual"
            ls -F
            read -p "Presione enter para continuar"
            ;;
        6)
            break
            ;;
        *)
            echo "Opción inválida."
            sleep 1
            ;;
    esac
done
