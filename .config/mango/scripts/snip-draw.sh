#!/usr/bin/env bash
set -euo pipefail

mode="${1:-draw}"

if ! pgrep -x copyq >/dev/null 2>&1; then
  copyq --start-server >/dev/null 2>&1 &
  sleep 0.3
fi

case "$mode" in
  draw)
    geom="$(slurp -d)" || exit 0
    [ -z "$geom" ] && exit 0
    grim -g "$geom" - | satty --filename - --copy-command "copyq copy image/png -" --actions-on-enter save-to-clipboard --early-exit
    ;;
  region)
    geom="$(slurp -d)" || exit 0
    [ -z "$geom" ] && exit 0
    grim -g "$geom" - | copyq copy image/png -
    ;;
  full)
    grim - | copyq copy image/png -
    ;;
  *)
    echo "Usage: $0 {draw|region|full}" >&2
    exit 1
    ;;
esac
