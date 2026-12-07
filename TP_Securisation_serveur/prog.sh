#!/bin/bash

(crontab -l; echo "30 2 * * * $PWD/rech.sh") | crontab -

