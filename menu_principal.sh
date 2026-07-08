#!/bin/bash
# Desarrollador: Pablo Andrés Fernández Barriga
# Descripción: Menú principal interactivo que conecta los tres módulos de la prueba

while true; do
    clear
    echo "                  Menú Principal                    "
    echo "Lista de opciones a escoger:"
    echo "1) Menú de Administración"
    echo "2) Menú de Instalación de Servicios"
    echo "3) Menú de Juegos"
    echo "4) Salir del Sistema"
    read -p "Seleccione una opción (1-4): " op_principal

    case $op_principal in
        1)
            if [ -f "./administracion.sh" ]; then
                bash ./administracion.sh
            else
                echo "Error, no se encuentra el archivo sub_administracion.sh"
                read -p "Presione enter para continuar"
            fi
            ;;
        2)
            if [ -f "./instalacion.sh" ]; then
                bash ./instalacion.sh
            else
                echo "Error, no se encuentra el archivo sub_instalacion.sh"
                read -p "Presione enter para continuar"
            fi
            ;;
        3)
            if [ -f "./juegos.sh" ]; then
                bash ./juegos.sh
            else
                echo "Error, no se encuentra el archivo sub_juegos.sh"
                read -p "Presione enter para continuar"
            fi
            ;;
        4)
		echo "Gracias por usar el sistema de Pablo Fernández :)"
            exit 0
            ;;
        *)
            echo "Opción inválida, intente de nuevo."
            sleep 2
            ;;
    esac
done
