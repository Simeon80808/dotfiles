#!/usr/bin/env bash
waybar -c ~/.config/mango/config.jsonc -s ~/.config/mango/style.css >/dev/null 2>&1 &
swaybg -i ~/Downloads/ayanami-rei-neon-genesis-evangelion-thumb.jpg >/dev/null 2>&1 &
/home/simeon/.local/bin/night-light-schedule >/dev/null 2>&1 &
