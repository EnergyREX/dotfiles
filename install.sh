#!/usr/bin/env bash
# Enlaza (symlink) los dotfiles de ./home en $HOME. Los archivos existentes se mueven a *.bak-<fecha>.
set -euo pipefail
SRC="$(cd "$(dirname "$0")" && pwd)/home"
STAMP="$(date +%Y%m%d-%H%M%S)"

# Enlaza cada archivo individualmente para no pisar directorios con datos locales.
find "$SRC" -type f | while read -r f; do
  rel="${f#"$SRC"/}"
  dest="$HOME/$rel"
  mkdir -p "$(dirname "$dest")"
  if [ -e "$dest" ] || [ -L "$dest" ]; then
    [ "$(readlink -f "$dest")" = "$f" ] && continue
    mv "$dest" "$dest.bak-$STAMP"
  fi
  ln -s "$f" "$dest"
  echo "linked $rel"
done
