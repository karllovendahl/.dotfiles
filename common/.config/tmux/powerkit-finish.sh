#!/usr/bin/env bash
# Centre the window list and fix the session slant. Run after powerkit.

tmux set -g status-justify absolute-centre

# Powerkit only sets copy mode colours once
tmux source-file -q "$HOME/.config/theme/current/tmux.conf"

bar_bg="$(tmux show -gv status-style | sed -n 's/.*bg=\(#[0-9a-fA-F]\{6\}\).*/\1/p')"
left="$(tmux show -gv status-left)"
if [[ -n "$bar_bg" && "$left" == *'bg=#{W:'* ]]; then
  tmux set -g status-left "$(printf '%s' "$left" | sed "s|bg=#{W:[^]]*}}\]|bg=$bar_bg]|")"
fi
