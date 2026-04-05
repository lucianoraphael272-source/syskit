# syskit

Collection d'outils système Bash pour Linux.

## Fonctionnalités

Fonctions :
- disk_usage
- top_processes
- find_large_files

Alias :
- ll
- la
- meminfo
- cpuinfo
- ports

## Prérequis

- Linux(ubuntu)
- Bash >= 4

## Installation

```bash
git clone https://github.com/<votre-login>/syskit.git
cd syskit
bash install.sh
source ~/.bashrc

## Utilisation

Exemples :

disk_usage
top_processes 5
find_large_files /home 100

##Structure

syskit
lib/
functions.sh
aliases.sh
install.sh

##Auteur
lucianoraphael272
