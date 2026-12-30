#!/usr/bin/env bash

set -e

ADRES="https://${CODESPACE_NAME}-9400.${GITHUB_CODESPACES_PORT_FORWARDING_DOMAIN}"
npx --yes @wp-playground/cli@latest server --port=9400 --site-url="$ADRES" --mount-before-install=./wp-content:/wordpress/wp-content