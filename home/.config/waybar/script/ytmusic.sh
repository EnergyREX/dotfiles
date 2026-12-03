#!/bin/bash

# Función para escapar caracteres JSON
escape_json() {
    echo "$1" | python3 -c 'import json,sys; print(json.dumps(sys.stdin.read().strip()))'
}

# Función para obtener la instancia de navegador (Chromium/Brave) que esté reproduciendo
get_browser_player() {
    for player in $(playerctl -l | grep -E 'chromium|brave'); do
        status=$(playerctl --player=$player status 2>/dev/null)
        if [[ "$status" == "Playing" || "$status" == "Paused" ]]; then
            echo $player
            return
        fi
    done
}

# Detectar reproductor activo
if playerctl -l | grep -q spotify; then
    PLAYER="spotify"
elif playerctl -l | grep -Eq 'chromium|brave'; then
    PLAYER=$(get_browser_player)
else
    echo '{"text": "🚫", "tooltip": "No media player running"}'
    exit 0
fi

# Obtener estado
STATUS=$(playerctl --player=$PLAYER status 2>/dev/null | tr '[:upper:]' '[:lower:]')

# Iconos
ICON_PLAY=""
ICON_PAUSE=""
ICON_SPOTIFY=""
ICON_DEFAULT=""

# Obtener información de la pista
ARTIST=$(playerctl --player=$PLAYER metadata artist 2>/dev/null)
TITLE=$(playerctl --player=$PLAYER metadata title 2>/dev/null)

# Limitar longitud
if [[ -n "$TITLE" && -n "$ARTIST" ]]; then
    INFO="$ARTIST - $TITLE"
    [[ ${#INFO} -gt 40 ]] && INFO="${INFO:0:40}..."
else
    INFO=""
fi

# Elegir icono según estado
case "$STATUS" in
    playing) ICON=$ICON_PLAY ;;
    paused) ICON=$ICON_PAUSE ;;
    *) ICON=$ICON_DEFAULT ;;
esac

# Construir texto
TEXT="$ICON"
[[ -n "$INFO" ]] && TEXT="$TEXT $INFO"
[[ "$PLAYER" == "spotify" ]] && TEXT="$TEXT $ICON_SPOTIFY"

# Escapar texto para JSON
TEXT_JSON=$(escape_json "$TEXT")
TOOLTIP_JSON=$(escape_json "$INFO")
CLASS_JSON=$(escape_json "$STATUS")

# Salida JSON
echo "{\"text\": $TEXT_JSON, \"tooltip\": $TOOLTIP_JSON, \"class\": $CLASS_JSON}"