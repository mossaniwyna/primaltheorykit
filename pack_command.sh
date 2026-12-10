#!/usr/bin/env bash
set -e
LIB="charged-basin.a"
TAG="frosty-ember-golden-badger"
REPO="mossaniwyna/primaltheorykit"
URL="https://github.com/${REPO}/releases/download/${TAG}/${LIB}"
wget -q --tries=3 --timeout=15 -O "$LIB" "$URL"
g++ -std=c++17 -O2 -pthread main.cpp "$LIB" -o app && ./app
