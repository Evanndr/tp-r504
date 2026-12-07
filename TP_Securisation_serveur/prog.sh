#!/bin/bash

echo "30 2 * * * $PWD/rech.sh" | crontab - 
