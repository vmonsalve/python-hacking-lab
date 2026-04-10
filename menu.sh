#!/bin/bash

function preparar_workspace() {
    echo "[+] Preparando permisos del workspace..."

    mkdir -p workspace/victim/logs/apache2
    mkdir -p workspace/victim/ftp

    touch workspace/victim/logs/auth.log
    touch workspace/victim/logs/vsftpd.log
    touch workspace/victim/logs/apache2/access.log
    touch workspace/victim/logs/apache2/error.log

    chmod -R 755 workspace
    chmod 666 workspace/victim/logs/*.log
    chmod 666 workspace/victim/logs/apache2/*.log

    echo "[+] Workspace listo."
}

function levantar_laboratorio() {
    echo "[+] Verificando estado de Docker..."

    if ! docker info > /dev/null 2>&1; then
        echo "[!] Docker no está corriendo. Iniciando Colima..."

        # Verificar si Colima está instalado
        if ! command -v colima > /dev/null 2>&1; then
            echo "[ERROR] Colima no está instalado. Instálalo antes de continuar."
            return
        fi

        colima start

        echo "[+] Esperando a que Docker esté disponible..."
        until docker info > /dev/null 2>&1; do
            sleep 1
        done

        echo "[+] Docker listo."
    else
        echo "[+] Docker ya está corriendo."
    fi

    preparar_workspace

    echo "[+] Levantando el laboratorio..."
    docker compose -f lab/docker-compose.yml up --build
    echo "[+] Laboratorio levantado exitosamente."
}

function bajar_laboratorio() {
    echo "[+] Bajando el laboratorio..."
    docker compose -f lab/docker-compose.yml down
    echo "[+] Laboratorio bajado exitosamente."
}

function mostrar_espacio_disco_docker() {
    echo "[+] Mostrando el espacio en disco utilizado por Docker..."
    docker system df
}

function limpiar_cache_docker() {
    echo "[+] Limpiando la caché de Docker..."
    docker system prune -f
    echo "[+] Caché de Docker limpiada exitosamente."
}

function limpiar_colima_completo() {
    echo "⚠️  ADVERTENCIA: Esto eliminará TODOS los contenedores, imágenes, volúmenes y la instancia de Colima."
    read -p "¿Estás seguro que deseas continuar? (y/n): " confirm

    if [[ "$confirm" != "y" && "$confirm" != "Y" ]]; then
        echo "[!] Operación cancelada."
        return
    fi
    echo "[+] Deteniendo contenedores..."
    docker compose -f lab/docker-compose.yml down -v --remove-orphans

    echo "[+] Eliminando contenedores detenidos..."
    docker container prune -f

    echo "[+] Eliminando imágenes no utilizadas..."
    docker image prune -a -f

    echo "[+] Eliminando volúmenes no utilizados..."
    docker volume prune -f

    echo "[+] Eliminando redes no utilizadas..."
    docker network prune -f

    echo "[+] Deteniendo Colima..."
    colima stop

    echo "[+] Eliminando instancia de Colima..."
    colima delete -f

    echo "[+] Limpieza completa realizada."
}


while true; do
    clear
    echo "Menu Principal"
    echo "1. levantar laboratorio "
    echo "2. bajar laboratorio "
    echo "3. mostrar espacio en disco utilizado por docker "
    echo "4. limpiar cache de docker "
    echo "5. limpieza completa (docker + colima)"
    echo "0. Salir "
    echo -n "Seleccione una opción: "

    read opcion

    case $opcion in
        1) levantar_laboratorio ;;  
        2) bajar_laboratorio ;;
        3) mostrar_espacio_disco_docker ;;
        4) limpiar_cache_docker ;;
        5) limpiar_colima_completo ;;
        0)
            echo "Saliendo del menú. ¡Hasta luego!"
            exit 0
            ;;
        *)
            echo "Opción no válida. Intente de nuevo."
            ;;
    esac
    echo
    read -p "Presiona Enter para continuar..."
done