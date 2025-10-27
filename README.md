# Work Notes Plugin for Tmux

A tmux plugin that provides quick access to your notes with fzf integration and neovim editing.

## Features

- **Quick Note Access**: Press your configured hotkey to open the notes menu
- **FZF Integration**: Search through existing notes with fuzzy finding
- **Create New Notes**: Easily create new notes on the fly
- **Neovim Integration**: Notes open in neovim in a new tmux window
- **Note Preview**: See note contents in fzf preview window
- **Persistent Storage**: All notes stored in `~/.work_notes/`

## Installation

### Using TPM (Tmux Plugin Manager)

Add this line to your `~/.tmux.conf`:

```tmux
set -g @plugin 'yourusername/work_notes'
```

Then press `prefix + I` to install the plugin.

### Manual Installation

1. Clone the repository to your tmux plugins directory:
```bash
git clone https://github.com/yourusername/work_notes ~/.tmux/plugins/work_notes
```

2. Add this line to your `~/.tmux.conf`:
```tmux
run -b '~/.tmux/plugins/work_notes/work_notes.tmux'
```

3. Reload your tmux config:
```bash
tmux source-file ~/.tmux.conf
```

## Configuration

### Setting the Key Binding

By default, the plugin uses `prefix + n`. To change it, add this to your `~/.tmux.conf`:

```tmux
set -g @work_notes_key 'w'
```

This would bind the plugin to `prefix + w`.

### Changing the Notes Directory

By default, notes are stored in `~/.work_notes/`. To use a different directory:

```bash
export NOTES_DIR="$HOME/my_notes"
```

Or add to your `~/.tmux.conf`:
```tmux
set-environment -g NOTES_DIR "$HOME/my_notes"
```

### Changing the Editor

By default, the plugin uses `nvim` (neovim). To use a different editor:

```bash
export EDITOR="vim"
```

## Usage

1. Press your configured hotkey (default: `prefix + n`)
2. Use fzf to search existing notes or select **+ Create New Note**
3. If creating a new note, enter the note name when prompted
4. The note will open in a new tmux window with neovim

## Keyboard Shortcuts in FZF

- `↑/↓` - Navigate through notes
- `type` - Filter/search notes
- `Enter` - Select note
- `Ctrl-C` - Cancel

## Requirements

- tmux >= 1.8
- fzf
- neovim (or your preferred editor)

## Directory Structure

```
~/.tmux/plugins/work_notes/
├── work_notes.tmux              # Main plugin file
├── scripts/
│   └── notes_menu.sh            # FZF menu and note management
├── README.md                    # This file
└── LICENSE                      # MIT License
```

## Note Format

Notes are stored as simple markdown files (`.md`) in `~/.work_notes/`. You can organize them however you like.

Example:
- `~/.work_notes/project-ideas.md`
- `~/.work_notes/todo.md`
- `~/.work_notes/daily-standup.md`

## Troubleshooting

### Plugin doesn't load
- Make sure fzf is installed: `fzf --version`
- Check that neovim is installed: `nvim --version`
- Verify the plugin path in your `~/.tmux.conf`

### Can't create notes
- Ensure `~/.work_notes/` directory exists and is writable
- Check permissions: `ls -ld ~/.work_notes/`

### Preview not showing
- Make sure your terminal is wide enough
- Try resizing: `tmux resize-window -t current -x 120 -y 30`

## License

MIT License - See LICENSE file for details

## Contributing

Contributions are welcome! Feel free to open issues or submit pull requests.
