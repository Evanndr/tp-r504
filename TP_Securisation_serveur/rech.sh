#!/bin/bash
#Ps : Ca ne marche que pour une Débian 13 
# lsb_release --codename --short  pour voir par quoi il faut remplacer trixxie"

echo "Vulnérabilité :"
debsecan --suite "trixie"

echo "Nombre de vulnérabilités"
debsecan --suite "trixie" | wc -l

#Pour que ca passe a 0 il faut faire "sudo apt upgrade'
echo "Nombre de vulnérabilités fixé"
debsecan --suite "trixie" --only-fixed | wc -l
