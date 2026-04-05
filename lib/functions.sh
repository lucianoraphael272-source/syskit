#!/bin/bash

# Affiche l'espace disque utilisé et disponible
disk_usage() {
    echo "=== Utilisation disque ==="
    df -h | sort -k5 -rn
}

# Affiche les N processus consommant le plus de CPU
# Usage : top_processes [N]
top_processes() {
    local n=${1:-10}
    echo "=== Top $n processus (CPU) ==="
    ps aux --sort=-%cpu | head -n $((n + 1))
}

# Recherche les fichiers plus grands qu'une taille donnée
# Usage : find_large_files <dir> <size_mo>
find_large_files() {
    local dir=${1:-.}
    local size=${2:-100}
    echo "=== Fichiers > ${size}Mo dans $dir ==="
    find "$dir" -type f -size +${size}M -exec ls -lh {} \;
}
clean_tmp()
{
    echo "Nettoyage des fichiers temporaires..."

    if [ -d "/tmp" ]; then
        sudo rm -rf /tmp/*
        echo "Nettoyage terminé."
    else
        echo "Le dossier /tmp n'existe pas."
    fi
}
clean_tmp
