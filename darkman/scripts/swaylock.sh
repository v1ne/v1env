#!/bin/sh
case "${1:-$(darkman get 2>/dev/null)}" in
  light) src="light" ;;
  *)     src="dark"  ;;
esac

cd "$HOME/.config/swaylock" || exit 1
exec ln -sf "$src" config
