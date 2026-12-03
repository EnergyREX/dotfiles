#!/usr/bin/env bash

# Variables
uptime="$(uptime -p | sed -e 's/up //g')"
host="$(hostname)"

# Opciones con iconos
shutdown='  Apagar'
reboot='  Reiniciar'
lock='󰌾  Bloquear'
suspend='󰒲  Suspender'
logout='󰍃  Cerrar sesión'

yes='  Sí'
no='  No'

# Comando wofi simple
wofi_cmd() {
    wofi --dmenu --prompt "Uptime: $uptime" --cache-file /dev/null
}

# Confirmación
confirm_exit() {
    echo -e "$yes\n$no" | wofi --dmenu --prompt "¿Seguro?" --cache-file /dev/null
}

# Menú principal
run_wofi() {
    echo -e "$lock\n$suspend\n$logout\n$reboot\n$shutdown" | wofi_cmd
}

# Ejecutar acción
run_cmd() {
    selected="$(confirm_exit)"
    if [[ "$selected" == "$yes" ]]; then
        case $1 in
            --shutdown) systemctl poweroff ;;
            --reboot) systemctl reboot ;;
            --suspend)
                mpc -q pause
                amixer set Master mute
                systemctl suspend
                ;;
            --logout)
                case "$DESKTOP_SESSION" in
                    openbox) openbox --exit ;;
                    bspwm) bspc quit ;;
                    i3) i3-msg exit ;;
                    plasma) qdbus org.kde.ksmserver /KSMServer logout 0 0 0 ;;
                    xfce) killall xfce4-session ;;
                    hyprland) killall Hyprland ;;
                esac
                ;;
        esac
    else
        exit 0
    fi
}

# Acciones según selección
chosen="$(run_wofi)"
case ${chosen} in
    "$shutdown") run_cmd --shutdown ;;
    "$reboot") run_cmd --reboot ;;
    "$lock") swaylock ;;
    "$suspend") run_cmd --suspend ;;
    "$logout") run_cmd --logout ;;
esac
