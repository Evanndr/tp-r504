#!/bin/bash

dist=$(lsb_release -cs)
scan_jour="cve_$(date +%F).log"
scan_hier="cve_$(date -d "yesterday" +%F).log"

nb_jour=$(debsecan --suite "$dist" --only-fixed | wc -l)

if [ -f "$scan_hier" ]; then
    nb_hier=$(cat "$scan_hier")
else
    nb_hier=$nb_jour
fi

echo "Hier : $nb_hier | Aujourd'hui : $nb_jour"

if [ "$nb_jour" -gt "$nb_hier" ]; then
    echo "Nouvelles failles faire sudo apt upgrade"
fi

echo "$nb_jour" > "$scan_jour"
