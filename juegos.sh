#!/bin/bash
# Desarrollador: Pablo Andrés Fernández Barriga
# Descripción: Submenú con tres juegos de lógica interactivos

while true; do
    clear
    echo "                       Juegos                       "
    echo "Lista de opciones"
    echo "1) Juego 1: Adivina el número secreto"
    echo "2) Juego 2: Piedra, papel o tijera"
    echo "3) Juego 3: Pares o nones"
    echo "4) Volver al Menú Principal"
    read -p "Seleccione una opción (1-4): " op_juegos

    case $op_juegos in
        1)
            # JUEGO 1: ADIVINA EL NÚMERO
            while true; do
                clear
                echo "Juego de adivinar el número secreto"
                numero_secreto=$(( (RANDOM % 10) + 1 ))
                intento=1
                gano=0
                
                while [ $intento -le 3 ]; do
                    read -p "Intento #$intento - Digita tu número (1-10): " num_usuario
                    if [ "$num_usuario" -eq "$numero_secreto" ]; then
                        echo "Felicidades, adivinaste el número secreto ($numero_secreto)."
                        gano=1
                        break
                    elif [ "$num_usuario" -lt "$numero_secreto" ]; then
                        echo "El número secreto es MAYOR."
                    else
                        echo "El número secreto es MENOR."
                    fi
                    ((intento++))
                done

                if [ $gano -eq 0 ]; then
                    echo "Se agotaron tus oportunidades, el número era: $numero_secreto"
                fi

                read -p "¿Deseas jugar una nueva partida? [s/n]: " jugar_de_nuevo
                if [ "$jugar_de_nuevo" != "s" ]; then
                    break
                fi
            done
            ;;
        2)
            # JUEGO 2: PIEDRA, PAPEL O TIJERA
            while true; do
                clear
                echo "Juego de piedra, papel o tijera"
                echo "1) Piedra"
                echo "2) Papel"
                echo "3) Tijera"
                read -p "Elige tu opción (1-3): " pc_usuario
                
                pc_maquina=$(( (RANDOM % 3) + 1 ))
                
                case $pc_maquina in
                    1) m_texto="Piedra" ;;
                    2) m_texto="Papel" ;;
                    3) m_texto="Tijera" ;;
                esac

                echo "La computadora eligió: $m_texto"

                if [ "$pc_usuario" -eq "$pc_maquina" ]; then
                    echo "Es un empate"
                elif [ "$pc_usuario" -eq 1 -a "$pc_maquina" -eq 3 ] || \
                     [ "$pc_usuario" -eq 2 -a "$pc_maquina" -eq 1 ] || \
                     [ "$pc_usuario" -eq 3 -a "$pc_maquina" -eq 2 ]; then
                    echo "Ganaste esta ronda"
                else
                    echo "Perdiste jaja, la máquina gana."
                fi

                read -p "¿Deseas jugar otra ronda? [s/n]: " otra_ronda
                if [ "$otra_ronda" != "s" ]; then
                    break
                fi
            done
            ;;
        3)
            # JUEGO 3: PARES O NONES
            while true; do
                clear
                echo "Juego de pares o nones"
                echo "1) Pares"
                echo "2) Nones (Impares)"
                read -p "Elige tu bando (1 o 2): " eleccion_usuario
                
                if [ "$eleccion_usuario" -ne 1 -a "$eleccion_usuario" -ne 2 ]; then
                    echo "Opción inválida."
                    sleep 1
                    continue
                fi

                read -p "Saca tus dedos (0 al 5): " dedos_usuario
                if [ "$dedos_usuario" -lt 0 -o "$dedos_usuario" -gt 5 ]; then
                    echo "Solo puedes sacar entre 0 y 5 dedos."
                    sleep 1
                    continue
                fi

                # La máquina saca dedos al azar
                dedos_maquina=$(( RANDOM % 6 ))
                suma_dedos=$(( dedos_usuario + dedos_maquina ))
                resto=$(( suma_dedos % 2 ))

                echo "Tú sacaste: $dedos_usuario dedos."
                echo "La máquina sacó: $dedos_maquina dedos."
                echo "La suma total es: $suma_dedos"

                if [ $resto -eq 0 ]; then
                    echo "El resultado es PAR"
                    if [ "$eleccion_usuario" -eq 1 ]; then
                        echo "Ganastee"
                    else
                        echo "Perdistee, gana la máquina."
                    fi
                else
                    echo "El resultado es IMPAR"
                    if [ "$eleccion_usuario" -eq 2 ]; then
                        echo "Ganastee"
                    else
                        echo "Perdistee, gana la máquina."
                    fi
                fi

                read -p "¿Quieres volver a jugar? [s/n]: " volver_pares
                if [ "$volver_pares" != "s" ]; then
                    break
                fi
            done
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
