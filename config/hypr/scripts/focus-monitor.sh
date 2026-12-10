#!/usr/bin/env bash
# Focus a Hyprland monitor (also warps the cursor there).
# Used by Sunshine's global_prep_cmd, which runs commands without a shell.
exec hyprctl dispatch "hl.dsp.focus({ monitor = \"$1\" })"
