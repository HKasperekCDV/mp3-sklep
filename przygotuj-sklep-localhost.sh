#!/usr/bin/env bash

set -e

ZIP_URL="https://github.com/HKasperekCDV/mp3-sklep/releases/download/v0.1.0/efficient_hardware_30_12_2026_21_43.zip"

mkdir -p ~/sklep && cd ~/sklep
curl -fL -o sklep.zip "$ZIP_URL"
unzip -qo sklep.zip
ls -A

/workspaces/mp3-sklep/uruchom-sklep-localhost.sh