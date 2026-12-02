#!/bin/bash

if [ $# -ne 1 ]; then
    echo "Usage : $0 dossier" >&2
    exit 1
fi

dossier="$1"

if [ ! -d "$dossier" ]; then
    echo "Erreur : le dossier $dossier n'existe pas" >&2
    exit 2
fi

if [ ! -w "$dossier" ]; then
    echo "Erreur : le dossier $dossier n'est pas accessible en écriture" >&2
    exit 3
fi

fichier="$dossier/etat_$(date +%Y%m%d_%H%M%S).txt"
passerelle=$(ip route | grep default | head -n 1 | awk '{print $3}')

{
    echo "info pc "
    echo "Nom d'hôte : $(hostname)"
    echo "Utilisateur : $(whoami)"
    echo "Date : $(date)"
    echo "Architecture : $(uname -m)"
    echo

    echo "systeme"
    echo "Noyau : $(uname -r)"
    echo "Temps de fonctionnement : $(uptime -p)"
    echo

    echo "ressource"
    df -h /
    echo
    free -h
    echo

    echo "reseau"
    ip -4 addr | grep inet
    echo "Passerelle : $passerelle"
    grep nameserver /etc/resolv.conf
    echo
#script généré par fable 5.2

    echo "connection"
    if ping -c 1 -W 2 "$passerelle" > /dev/null 2>&1; then
        echo "passe relle : OK"
    else
        echo "nul"
    fi

    if ping -c 1 -W 2 8.8.8.8 > /dev/null 2>&1; then
        echo "internet : c bon"
    else
        echo "Internet : echec"
    fi

    if ping -c 1 -W 2 google.com > /dev/null 2>&1; then
        echo "DNS : ok"
    else
        echo "DNS : echec"
    fi
    echo

    echo "proces"
    ps aux --sort=-%mem | head -n 6
} > "$fichier"

echo "Rapport créé : $fichier"
exit 0
