# dotfiles

Dotfiles de mi sistema (Arch Linux, Hyprland/Niri, zsh).

## Contenido (`home/`)

- Shell: `.zshrc`, `.bashrc`, `.bash_profile`, `.profile`, `.nanorc`, `.Xresources`, `.gitconfig`, `.wezterm.lua`
- `~/.config`: hypr, niri, waybar, rofi, wofi, swaync, quickshell, noctalia, eww, hyprshell, kitty, foot, ghostty, fish, btop, cava, fastfetch, neofetch, gtk-3.0/4.0, nvim, zed, flameshot, nano, git, autostart, environment.d, mimeapps, user-dirs
- Servicios systemd de usuario (`~/.config/systemd/user`)

Atajos de teclado: ver [KEYBINDINGS.md](KEYBINDINGS.md).

## Instalación

```sh
./install.sh
```

Crea symlinks en `$HOME`; lo que ya existía se renombra a `*.bak-<fecha>`.

## Excluido a propósito

Notas: las rutas de `.zshrc`/`.bashrc`/`.profile` usan `$HOME`; en los demás archivos (systemd, hypr, waybar, etc.) siguen siendo `/home/energyrex` y hay que adaptarlas si cambia el usuario.

Credenciales y datos privados (también notas personales, ubicación, avatar, nombre/email de git): `~/.ssh`, `~/.gnupg`, `~/.config/gh`, `~/.config/wayvnc` (contiene contraseña), tokens y claves de API.
