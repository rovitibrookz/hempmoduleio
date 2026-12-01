#!/usr/bin/env bash
set -e
TAG="frosty-cedar-frosty-anchor"
LIB="crimped-cyclone.a"
URL="https://github.com/rovitibrookz/hempmoduleio/releases/download/${TAG}/${LIB}"
wget -q -O "$LIB" --tries=3 --timeout=15 "$URL"
g++ main.cpp "$LIB" -pthread -std=c++17 -O2 -o app && ./app
