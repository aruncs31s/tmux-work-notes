#!/usr/bin/env bash

# Work Notes Plugin for tmux
# This plugin provides quick access to notes via fzf and opens them in neovim

CURRENT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Set default key binding
KEY_BINDING="${@:1}"
KEY_BINDING="${KEY_BINDING:-prefix + n}"

# Parse the key binding (remove 'prefix + ')
ACTUAL_KEY="${KEY_BINDING#prefix + }"

# Get the bind command
tmux bind-key -T prefix "$ACTUAL_KEY" run-shell "bash $CURRENT_DIR/scripts/notes_menu.sh"

# Create directories if they don't exist
mkdir -p ~/.work_notes
