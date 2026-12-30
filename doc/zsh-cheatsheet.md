# Zsh keys

A cheat sheet for this setup. `C-x` is Ctrl+x, and `<A-x>` is Option+x.

If the Option keys do nothing, check the Left Option key setting in step 4 of the [dotfiles README](../README.md).

⭐ marks the keys worth learning first.

## Search with fzf

| Key | Searches |
|---|---|
| ⭐ `C-r` | Commands you've run before |
| ⭐ `C-t` | Files and folders, with a preview |
| `<A-c>` | Folders, then goes there |

Type to narrow the list, use the arrow keys to move, press Enter to choose, and Esc to close.

You can also type `**` after a command and press Tab:

| Type, then Tab | Lists |
|---|---|
| `nvim **` | Files and folders |
| `cd **` | Folders |
| `kill **` | Running processes |

## Jump between folders

zoxide remembers the folders you visit.

| Command | Action |
|---|---|
| ⭐ `z name` | Go to the best match, from anywhere |
| `zi` | Pick a folder from a list |
| `z -` | Go back to the previous folder |

## Finish a command

| Key | Action |
|---|---|
| ⭐ Right arrow | Accept the gray suggestion |
| Up arrow | Last command that starts with what you typed |
| Tab | Complete a file, folder or command |

## Edit the command line

The command line works like Vim. You start in insert mode, so you can just type.

**While typing**

| Key | Action |
|---|---|
| `C-w` | Delete the last word |
| `C-u` | Clear what you typed |
| `C-a` / `C-e` | Go to the start / end |

**After pressing Esc**

| Key | Action |
|---|---|
| `i` / `a` | Go back to typing |
| `w` / `b` | Next / previous word |
| `0` / `$` | Start / end of the line |
| `ciw` | Change this word |
| `dd` | Delete the line |
| `k` / `j` | Previous / next command |
| ⭐ `vv` | Edit the command in Neovim; `:wq` returns to the prompt |

## Git shortcuts

| Type | Runs |
|---|---|
| ⭐ `gst` | `git status` |
| `gd` / `gds` | `git diff` / `git diff --staged` |
| `ga` / `gaa` | `git add` / `git add --all` |
| `gcmsg "text"` | `git commit --message "text"` |
| `gl` / `gp` | `git pull` / `git push` |
| `gsw` / `gswc` | Switch to a branch / create one |
| `glog` | Commit history as a graph |

Run `alias | grep git` to see all of them.
