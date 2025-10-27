#!/usr/bin/env bash

# Notes Menu Script
# Displays a list of notes in fzf and allows creating new notes or opening existing ones

set -e

NOTES_DIR="${NOTES_DIR:-$HOME/.work_notes}"
EDITOR="${EDITOR:-nvim}"

# Create notes directory if it doesn't exist
mkdir -p "$NOTES_DIR"

# Function to format note name for display
format_note_name() {
    basename "$1" .md
}

# Function to get the full path from a note name
get_note_path() {
    local note_name="$1"
    if [[ "$note_name" == *".md" ]]; then
        echo "$NOTES_DIR/$note_name"
    else
        echo "$NOTES_DIR/$note_name.md"
    fi
}

# Build the list of existing notes
build_note_list() {
    if [[ -d "$NOTES_DIR" ]] && [[ $(ls -A "$NOTES_DIR" 2>/dev/null | wc -l) -gt 0 ]]; then
        ls -1rt "$NOTES_DIR"/*.md 2>/dev/null | sed 's|^.*/||; s/\.md$//' || true
    fi
}

# Function to create a new note
create_new_note() {
    local note_name="$1"
    local note_path=$(get_note_path "$note_name")
    
    # Check if note already exists
    if [[ -f "$note_path" ]]; then
        echo "Note already exists: $note_path"
        return 1
    fi
    
    # Create the note file
    touch "$note_path"
    echo "$note_path"
}

# Main menu loop
show_menu() {
    local notes_list=$(build_note_list)
    local fzf_input=""
    
    # Add options to fzf: existing notes + option to create new
    if [[ -n "$notes_list" ]]; then
        fzf_input=$(echo -e "$notes_list\n---\n+ Create New Note" | \
            fzf --preview 'test -f ~/.work_notes/{}.md && cat ~/.work_notes/{}.md || echo "[New Note]"' \
                --preview-window=right:50% \
                --header="Press Enter to select, Ctrl-C to cancel" \
                --bind="enter:accept" || true)
    else
        fzf_input=$(echo "+ Create New Note" | \
            fzf --header="No notes found. Create a new one?" || true)
    fi
    
    if [[ -z "$fzf_input" ]]; then
        return 0
    fi
    
    if [[ "$fzf_input" == "+ Create New Note" ]] || [[ "$fzf_input" == "---" ]]; then
        # Prompt for new note name
        new_note_name=$(tmux command-prompt -p "Enter note name:" "")
        
        if [[ -z "$new_note_name" ]]; then
            return 0
        fi
        
        note_path=$(get_note_path "$new_note_name")
        touch "$note_path"
    else
        # Use existing note
        note_path=$(get_note_path "$fzf_input")
    fi
    
    # Open note in new tmux window
    open_note_in_neovim "$note_path"
}

# Function to open note in neovim
open_note_in_neovim() {
    local note_path="$1"
    local window_name=$(basename "$note_path" .md)
    
    # Create a new tmux window with the note open in neovim
    tmux new-window -n "note-${window_name:0:15}" -c "$NOTES_DIR" "$EDITOR '$note_path'"
}

# Run the menu
show_menu
