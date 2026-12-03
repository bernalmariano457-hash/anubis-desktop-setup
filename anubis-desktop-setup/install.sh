#!/usr/bin/env bash
# ============================================================
#  ANUBIS DESKTOP SETUP
#  Aplica fondo de pantalla + tema de terminal (Xfce)
# ============================================================
set -e

GREEN='\033[0;32m'
CYAN='\033[0;36m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

echo -e "${CYAN}============================================${NC}"
echo -e "${CYAN}   ANUBIS DESKTOP SETUP                      ${NC}"
echo -e "${CYAN}============================================${NC}"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
WALLPAPER_SRC_DIR="$SCRIPT_DIR/wallpapers"
WALLPAPER_DEST_DIR="$HOME/Pictures/Wallpapers"
TERMINALRC_SRC="$SCRIPT_DIR/config/terminalrc"
TERMINALRC_DEST_DIR="$HOME/.config/xfce4/terminal"

# ---------- 1. Verificar que estamos en Xfce ----------
if ! command -v xfconf-query &> /dev/null; then
    echo -e "${RED}[!] xfconf-query no encontrado. Este script es para Xfce.${NC}"
    exit 1
fi

# ---------- 2. Elegir la imagen de fondo ----------
mkdir -p "$WALLPAPER_DEST_DIR"

shopt -s nullglob
IMAGES=("$WALLPAPER_SRC_DIR"/*.png "$WALLPAPER_SRC_DIR"/*.jpg "$WALLPAPER_SRC_DIR"/*.jpeg)
shopt -u nullglob

if [ ${#IMAGES[@]} -eq 0 ]; then
    echo -e "${RED}[!] No hay ninguna imagen dentro de la carpeta 'wallpapers/'.${NC}"
    echo -e "${YELLOW}    Copia tu imagen ahí y vuelve a correr este script.${NC}"
    exit 1
fi

# Si hay más de una, usa la primera y avisa cuáles encontró
WALLPAPER="${IMAGES[0]}"
echo -e "${GREEN}[+] Imágenes encontradas:${NC}"
for img in "${IMAGES[@]}"; do
    echo -e "    - $(basename "$img")"
done
echo -e "${GREEN}[+] Usando: $(basename "$WALLPAPER")${NC}"

cp -f "${IMAGES[@]}" "$WALLPAPER_DEST_DIR/"
WALLPAPER_FINAL="$WALLPAPER_DEST_DIR/$(basename "$WALLPAPER")"

# ---------- 3. Aplicar el fondo a TODOS los monitores/workspaces ----------
echo -e "${CYAN}[*] Aplicando fondo de pantalla...${NC}"

PROPS=$(xfconf-query -c xfce4-desktop -l | grep last-image || true)

if [ -z "$PROPS" ]; then
    echo -e "${RED}[!] No se encontraron propiedades 'last-image' en xfce4-desktop.${NC}"
    echo -e "${YELLOW}    Abre el escritorio gráfico al menos una vez e inténtalo de nuevo.${NC}"
else
    while IFS= read -r prop; do
        [ -z "$prop" ] && continue
        xfconf-query -c xfce4-desktop -p "$prop" -s "$WALLPAPER_FINAL"
        style_prop="${prop%/last-image}/image-style"
        xfconf-query -c xfce4-desktop -p "$style_prop" -n -t int -s 5 2>/dev/null || \
            xfconf-query -c xfce4-desktop -p "$style_prop" -s 5
        echo -e "${GREEN}    [+] $prop${NC}"
    done <<< "$PROPS"
fi

# ---------- 4. Aplicar el tema de terminal (negro + dorado Anubis) ----------
echo -e "${CYAN}[*] Aplicando tema de terminal...${NC}"
mkdir -p "$TERMINALRC_DEST_DIR"

if [ -f "$TERMINALRC_DEST_DIR/terminalrc" ]; then
    cp -f "$TERMINALRC_DEST_DIR/terminalrc" "$TERMINALRC_DEST_DIR/terminalrc.bak"
    echo -e "${YELLOW}    [i] Respaldo guardado en terminalrc.bak${NC}"
fi

cp -f "$TERMINALRC_SRC" "$TERMINALRC_DEST_DIR/terminalrc"
echo -e "${GREEN}    [+] Tema de terminal aplicado (negro / dorado).${NC}"

# ---------- 5. Reiniciar el escritorio para que se vea el cambio ----------
echo -e "${CYAN}[*] Reiniciando xfdesktop...${NC}"
pkill xfdesktop 2>/dev/null || true
sleep 1
nohup xfdesktop > /dev/null 2>&1 &
disown

echo -e "${GREEN}============================================${NC}"
echo -e "${GREEN}  LISTO. Fondo y terminal configurados.      ${NC}"
echo -e "${GREEN}============================================${NC}"
echo -e "${YELLOW}Nota:${NC} abre una terminal NUEVA de xfce4-terminal"
echo -e "para ver el tema de colores aplicado (las que ya"
echo -e "estaban abiertas no se actualizan solas)."
