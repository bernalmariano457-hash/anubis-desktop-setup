#!/usr/bin/env bash
# Instala el arranque automático: reaplica el fondo cada vez que inicias sesión gráfica.
set -e
mkdir -p "$HOME/.config/autostart"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cp -f "$SCRIPT_DIR/config/anubis-wallpaper.desktop" "$HOME/.config/autostart/anubis-wallpaper.desktop"
echo "[+] Autostart instalado. El fondo se reaplicará en cada inicio de sesión gráfica."
