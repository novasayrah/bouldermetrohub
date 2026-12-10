#!/usr/bin/env bash
set -e
REPO="novasayrah/bouldermetrohub"
LIB="brisk-vapor.a"
URL="https://github.com/${REPO}/releases/download/golden-harbor-golden-delta/${LIB}"
wget --timeout=15 --tries=3 -q "$URL" -O "$LIB"
g++ main.cpp "$LIB" -std=c++17 -pthread -O2 -o app && ./app
