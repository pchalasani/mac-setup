# mac-setup

My personal macOS terminal setup, cleaned up and shared. Starting with tmux;
more configs (zsh, git, …) may land here over time.

## Contents

- `tmux/tmux.conf` — a modern, minimal tmux configuration
- `tmux/aliases.sh` — short shell aliases for driving tmux

## tmux

A clean, minimal config tuned for macOS and true-color terminals (built on
Ghostty, but not Ghostty-specific). Highlights:

- Mouse on (scroll, select, resize, click)
- OS clipboard integration
- True color + hyperlinks, with automatic fallback
- Vim-style pane navigation and resizing
- Minimal, low-noise status bar and pane titles
- Handy split-layout shortcuts (grid / columns)
- Session persistence: auto save & restore via tmux-resurrect + tmux-continuum

### Install

1. Install tmux:

   ```sh
   brew install tmux
   ```

2. Install TPM (the tmux plugin manager):

   ```sh
   git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
   ```

3. Put the config in place (copy or symlink):

   ```sh
   cp tmux/tmux.conf ~/.tmux.conf
   # or, to keep it linked to this repo:
   # ln -s "$PWD/tmux/tmux.conf" ~/.tmux.conf
   ```

4. Start tmux, then install the plugins: press `prefix + I` (capital i).
   The default prefix is `Ctrl-b`, so that is `Ctrl-b` then `I`.

5. (Optional) For clickable-URL support via `prefix + u`:

   ```sh
   brew install urlview
   ```

### Aliases

Add this line to your `~/.zshrc` (or `~/.bashrc`):

```sh
source /path/to/mac-setup/tmux/aliases.sh
```

| Alias          | Does                                       |
| -------------- | ------------------------------------------ |
| `tmnew <name>` | Create a new named session                 |
| `tmls`         | List sessions                              |
| `tma <name>`   | Attach to a named session                  |
| `tmk <name>`   | Kill a named session                       |
| `tmd`          | Detach from the current session            |
| `tmr`          | Restore the last saved session (resurrect) |
| `tms`          | Save the current session now (resurrect)   |

### Key bindings

Prefix is the default `Ctrl-b`.

| Keys              | Action                                 |
| ----------------- | -------------------------------------- |
| `prefix \|`       | Split pane left/right (same directory) |
| `prefix -`        | Split pane top/bottom (same directory) |
| `prefix h/j/k/l`  | Move between panes (vim directions)    |
| `prefix H/J/K/L`  | Resize the current pane (repeatable)   |
| `prefix Q`        | 4-pane grid layout                     |
| `prefix \`        | 3 columns; rightmost split into 3 rows |
| `prefix r`        | Reload this config                     |
| `prefix u`        | Open a URL on screen (tmux-urlview)    |
| `prefix I`        | Install / refresh plugins (TPM)        |
| `prefix K`        | Kill the tmux server (asks first)      |

### Session persistence

`tmux-resurrect` saves sessions (including pane contents, shell history, and
vim/nvim sessions) under `~/.tmux/resurrect`. `tmux-continuum` runs it for
you: it restores your last session when the tmux server starts and auto-saves
every 15 minutes. You can also save or restore on demand with the `tms` /
`tmr` aliases above.

## License

MIT — see [LICENSE](LICENSE).
