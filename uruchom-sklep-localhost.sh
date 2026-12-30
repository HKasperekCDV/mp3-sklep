#!/usr/bin/env bash

set -e

npx @wp-playground/cli@latest server --port=9400--mount-before-install=./wp-content:/wordpress/wp-content