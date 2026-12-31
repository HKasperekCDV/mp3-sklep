#!/usr/bin/env bash

set -e

ZIP_URL="https://github.com/HKasperekCDV/mp3-sklep/releases/download/v0.1.0/efficient_hardware_30_12_2026_21_43.zip"

mkdir -p ~/sklep && cd ~/sklep
curl -fL -o sklep.zip "$ZIP_URL"
unzip -qo sklep.zip
ls -A
mkdir -p wp-content/mu-plugins
cp /workspaces/mp3-sklep/codespaces-host.php wp-content/mu-plugins/codespaces-host.php

/workspaces/mp3-sklep/uruchom-sklep.sh