# tmux keys

A cheat sheet for this setup. **`prefix` is `Ctrl+q`**: press it, let go, then press the next key. `C-x` is Ctrl+x.

**Forgot a key?** Press `prefix` `?` for the full list, and `q` to close it.

⭐ marks the keys worth learning first.

## How tmux is organized

- A **session** is a workspace, such as one project. It keeps running after you close the terminal.
- A **window** is a tab in a session, shown in the bar at the top.
- A **pane** is one part of a split window.

## In the terminal

| Command | Action |
|---|---|
| ⭐ `tmux new -s name` | Start a session with a name |
| ⭐ `tmux attach` | Return to the last session |
| `tmux attach -t name` | Return to a certain session |
| `tmux ls` | List sessions |

## Panes

| Key | Action |
|---|---|
| ⭐ `prefix` `v` | Split side by side; `\|` also works |
| ⭐ `prefix` `s` | Split top and bottom |
| ⭐ `prefix` `h` / `j` / `k` / `l` | Move left / down / up / right |
| ⭐ `prefix` `z` | Zoom this pane; press again to go back |
| `prefix` `C-h` / `C-j` / `C-k` / `C-l` | Resize; keep pressing the second key to continue |
| `prefix` `x` | Close this pane, after asking |
| `prefix` `!` | Move this pane to its own window |
| `prefix` `Space` | Switch to the next layout |

## Windows

| Key | Action |
|---|---|
| ⭐ `prefix` `c` | New window |
| ⭐ `prefix` `1` … `9` | Go to that window |
| `prefix` `n` / `p` | Next / previous window |
| `prefix` `r` | Rename this window |
| `prefix` `W` | Pick a window from a list |
| `prefix` `&` | Close this window, after asking |

## Sessions

| Key | Action |
|---|---|
| ⭐ `prefix` `d` | Leave tmux; everything keeps running |
| ⭐ `prefix` `S` | Pick a session from a list |
| `prefix` `(` / `)` | Previous / next session |
| `prefix` `L` | Last used session |
| `prefix` `$` | Rename this session |
| `prefix` `T` | Pick from every session, window and pane |

## Copy and scroll

`prefix` `[` opens copy mode, where you can scroll, search and copy. The keys are like Vim's.

| Key | Action |
|---|---|
| ⭐ `prefix` `[` | Open copy mode |
| `C-u` / `C-d` | Scroll up / down half a page |
| `/` or `?`, then `n` / `N` | Search down or up, then next / previous match |
| `g` / `G` | Go to the top / bottom |
| ⭐ `v` | Start selecting; `V` selects lines |
| `C-v` | Switch to a block selection |
| ⭐ `y` | Copy and leave copy mode |
| `q` | Leave copy mode |
| `prefix` `]` | Paste |

## Plugins

| Key | Action |
|---|---|
| `prefix` `F` | Search sessions, windows and commands with fzf |
| `prefix` `C-s` | Save all sessions now |
| `prefix` `C-r` | Restore the saved sessions |
| `prefix` `R` | Reload `tmux.conf` |
| `prefix` `U` | Update plugins |
| `prefix` `I` | Install plugins you added to `tmux.conf` |

Sessions are also saved every 15 minutes, and restored when tmux starts.

## Pressing `Ctrl+q` inside a program

tmux takes `Ctrl+q` for itself. To send it to the program you're in, press it twice.
