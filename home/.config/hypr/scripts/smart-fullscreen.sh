#!/bin/bash

class=$(hyprctl activewindow -j | jq -r '.class')
title=$(hyprctl activewindow -j | jq -r '.title')

if [[ "${class,,}" == "brave-browser" && "$title" == *"YouTube"* ]]; then
    hyprctl dispatch 'hl.dsp.window.fullscreen_state({ internal = 0, client = 2, action = "toggle" })'
else
    hyprctl dispatch 'hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" })'
fi