#!/bin/bash
# Desarrollador: Pablo Andrés Fernández Barriga
# Descripción: Submenú automatizado para instalar y configurar servidores web en Linux.

while true; do
    clear
    echo "             Instalación de servicios               "
    echo "Listado de opciones:"
    echo "1) Instalar Servidor Web Apache"
    echo "2) Instalar Servidor Web Nginx"
    echo "3) Instalar servidor FTP"
    echo "4) Vovler al Menú Principal"
    read -p "Seleccione una opción (1-3): " op_instalacion

    case $op_instalacion in
        1)
            echo "Iniciando instalación de Apache"
            sudo apt-get update
            sudo apt-get install apache2 libapache2-mod-php php -y
            sudo service apache2 restart
            echo "Apache instalado y corriendo de manera perfecta"
            read -p "Presione enter para continuar"
            ;;
        2)
            echo "Iniciando instalación de Nginx"
            sudo apt-get update
            sudo apt-get install nginx -y
            sudo service nginx start
            echo "Nginx instalado y activado de manera perfecta"
            read -p "Presione enter para continuar"
            ;;
	3)
            echo "Iniciando instalación del Servidor FTP..."
            sudo apt-get update
            sudo apt-get install vsftpd -y
            sudo service vsftpd start
            echo "¡Servidor FTP (vsftpd) instalado y activo!"
            read -p "Presione [Enter] para continuar..."
            ;;
        4)
            break
            ;;
        *)
            echo "Opción inválida."
            sleep 1
            ;;
    esac
done
