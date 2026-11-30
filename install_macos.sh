#!/bin/bash

REMOTE_DIR="/Library/Application Support/Propellerhead Software/Remote"
MAPS_DIR="$REMOTE_DIR/Maps/M-Vave"
CODECS_DIR="$REMOTE_DIR/Codecs/Lua Codecs/M-Vave"

# Create folders
mkdir -p "$MAPS_DIR" "$CODECS_DIR" || exit 1

# Copy files
cp -f ./remote/*.remotemap "$MAPS_DIR/" || exit 1
cp -f ./remote/*.luacodec "$CODECS_DIR/" || exit 1
cp -f ./remote/*.lua "$CODECS_DIR/" || exit 1
cp -f ./remote/*.png "$CODECS_DIR/" || exit 1

echo "M-Vave SMC-PAD Pocket installation completed successfully!"
