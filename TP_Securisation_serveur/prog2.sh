#!/bin/bash

(crontab -l; echo "* * * * * $PWD/rech.sh") | crontab -

