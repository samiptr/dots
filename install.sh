#!/bin/sh
set -e
D="$(cd "$(dirname "$0")" && pwd)"

link() {
  mkdir -p "$(dirname "$2")"
  if [ -e "$2" ] && [ ! -L "$2" ]; then mv "$2" "$2.bak"; echo "backed up $2"; fi
  ln -sfn "$1" "$2"
  echo "$2 -> $1"
}

link "$D/.vimrc"              "$HOME/.vimrc"
link "$D/vim/colors/mono.vim" "$HOME/.vim/colors/mono.vim"
link "$D/.tmux.conf"          "$HOME/.tmux.conf"

case "$(uname)" in
  Darwin)
    link "$D/ghostty/config" "$HOME/Library/Application Support/com.mitchellh.ghostty/config" ;;
  *)
    link "$D/ghostty/config" "${XDG_CONFIG_HOME:-$HOME/.config}/ghostty/config" ;;
esac

