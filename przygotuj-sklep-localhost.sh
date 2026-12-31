#!/usr/bin/env bash

set -e

ZIP_URL="https://github.com/HKasperekCDV/mp3-sklep/releases/download/v1.0.3/efficient_hardware_v1_0_3.zip"

mkdir -p ~/sklep && cd ~/sklep
curl -fL -o sklep.zip "$ZIP_URL"
unzip -qo sklep.zip
ls -A

/workspaces/mp3-sklep/uruchom-sklep-localhost.sh