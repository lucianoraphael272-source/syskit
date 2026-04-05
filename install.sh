#!/bin/bash
set -e

INSTALL_DIR="$HOME/syskit"
BASHRC="$HOME/.bashrc"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo " Installation de syskit..."

# créer le dossier d'installation
mkdir -p "$INSTALL_DIR"

# copier les fichiers
cp "$SCRIPT_DIR/lib/functions.sh" "$INSTALL_DIR/"
cp "$SCRIPT_DIR/lib/aliases.sh" "$INSTALL_DIR/"

# vérifier si déjà installé
if grep -q "syskit" "$BASHRC"; then
    echo " syskit est déjà présent dans $BASHRC, on ne modifie pas."
else
    echo "source \$HOME/syskit/functions.sh" >> "$BASHRC"
    echo "source \$HOME/syskit/aliases.sh" >> "$BASHRC"
    echo " Lignes source ajoutées dans $BASHRC"
fi

echo " Installation terminée ! Lancez : source ~/.bashrc"
