#!/bin/bash

# Función para obtener la instancia de Chromium que esté reproduciendo
get_chromium_player() {
    for player in $(playerctl -l | grep chromium); do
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
elif playerctl -l | grep -q chromium; then
    PLAYER=$(get_chromium_player)
else
    echo '{"text": "🚫", "tooltip": "No media player running"}'
    exit 0
fi

# Obtener estado
STATUS=$(playerctl --player=$PLAYER status 2>/dev/null | tr '[:upper:]' '[:lower:]')

# Iconos
ICON_PLAY=""
ICON_PAUSE=""
ICON_SPOTIFY=""
ICON_DEFAULT=""

# Obtener información de la pista
ARTIST=$(playerctl --player=$PLAYER metadata artist 2>/dev/null)
TITLE=$(playerctl --player=$PLAYER metadata title 2>/dev/null)

if [[ "$STATUS" == "playing" ]]; then
    ICON=$ICON_PLAY
elif [[ "$STATUS" == "paused" ]]; then
    ICON=$ICON_PAUSE
else
    ICON=$ICON_DEFAULT
fi

# Si hay artista y título, unirlos, si no solo mostrar icono
if [[ -n "$TITLE" && -n "$ARTIST" ]]; then
    INFO="$ARTIST - $TITLE"
    # Limitar longitud a 40 caracteres
    if [[ ${#INFO} -gt 40 ]]; then
        INFO=$(echo $INFO | cut -c1-40)"..."
    fi
    TEXT="$ICON $INFO"
else
    TEXT="$ICON"
fi

# Añadir icono de Spotify si es Spotify
if [[ "$PLAYER" == "spotify" ]]; then
    TEXT="$TEXT $ICON_SPOTIFY"
fi

# Salida JSON para Waybar
echo "{\"text\": \"$TEXT\", \"tooltip\": \"$INFO\", \"class\": \"$STATUS\"}"
