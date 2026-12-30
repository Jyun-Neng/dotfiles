# Neovim keys

A cheat sheet for this setup. `<leader>` is Space, `<C-x>` is Ctrl+x, `<A-x>` is Option+x and `<S-x>` is Shift+x.

If the Option keys do nothing, check the Left Option key setting in step 4 of the [dotfiles README](../../README.md).

**Forgot a key?** Press Space and wait for the hints, or search all keys with `<leader>sk`.

⭐ marks the keys worth learning first.

## Find and open

| Key | Action |
|---|---|
| ⭐ `<leader><space>` | Find a file |
| ⭐ `<leader>/` | Search text in the project |
| ⭐ `<leader>e` | Open or close the sidebar |
| `<leader>,` | Switch to an open file |
| `<leader>fr` | Recent files |
| `<leader>st` | Todo comments in the project |
| `<leader>sh` | Search Neovim's help |

In a search window: Enter opens, `<C-v>` opens in a vertical split, `<C-s>` in a horizontal split, `<Esc>` closes.

## Tabs and open files

| Key | Action |
|---|---|
| ⭐ `<S-h>` / `<S-l>` | Previous / next tab; `[b` / `]b` also work |
| ⭐ `<leader>bb` | Last used file; `` <leader>` `` also works |
| ⭐ `<leader>bd` | Close this file; on the last one, close Neovim |
| `<leader>bD` | Close this file and its split |
| `<leader>bo` | Close all other files |
| `<leader>bl` / `<leader>br` | Close tabs to the left / right |
| `<leader>bp` | Pin or unpin this tab |
| `<leader>bP` | Close all unpinned tabs |
| `<leader>bj` | Pick a tab by its letter |
| `[B` / `]B` | Move this tab left / right |

Files with unsaved changes always stay open.

## Sidebar

| Key | Action |
|---|---|
| Enter | Open the file or folder |
| `s` / `S` | Open in a vertical / horizontal split |
| `a` | Add a file; end the name with `/` for a folder |
| `r` | Rename |
| `d` | Move to Trash |
| `y` or `x`, then `p` | Copy or cut, then paste |
| `/` | Search by name |
| `#` | Fuzzy search |
| `<C-x>` | Clear the search |
| `H` | Show or hide hidden files |
| `P` | Preview the file under the cursor; press again to close |
| `<C-f>` / `<C-b>` | Scroll the preview down / up |
| `?` | All sidebar keys |

## Code

| Key | Action |
|---|---|
| ⭐ `gd` | Go to definition |
| ⭐ `<C-o>` / `<C-i>` | Go back / forward after a jump |
| ⭐ `K` | Show documentation |
| `grr` | List references |
| `grn` | Rename everywhere |
| `gra` | Code actions |
| `gO` | List symbols in this file |
| `]d` / `[d` | Next / previous problem |
| `]t` / `[t` | Next / previous todo comment |
| `<leader>cd` | Show this line's full message |
| `<leader>cf` | Format the file or selection |
| ⭐ `gcc` | Comment a line; `gc` for a selection |

## While typing

| Key | Action |
|---|---|
| ⭐ `<C-h/j/k/l>` | Move the cursor |
| `<C-n>` / `<C-p>` | Next / previous suggestion |
| Enter | Accept the selected suggestion |
| `<C-e>` | Close the suggestions |
| `<C-Space>` | Open the suggestions |
| `<C-s>` | Show function parameters |

## Git

| Key | Action |
|---|---|
| ⭐ `<leader>gg` | Open lazygit |
| ⭐ `]h` / `[h` | Next / previous change |
| `<leader>ghp` | Show this change inline |
| `<leader>gho` | Show all changes in the file inline |
| `<leader>ghd` | Side-by-side diff |
| `<leader>ghs` | Stage or unstage this change |
| `<leader>ghr` | **Discard** this change |
| `<leader>ghb` / `<leader>ghB` | Who changed this line / file |
| `<leader>ghl` | Turn inline blame on or off |
| `vih` | Select this change |

## Move and edit

| Key | Action |
|---|---|
| ⭐ `s`, then letters | Jump to text on screen |
| `<C-h/j/k/l>` | Move between windows |
| `<A-j>` / `<A-k>` | Move a line or selection down / up |
| `V`, select lines, then `g<C-a>` | Turn a column of `0`s into 1, 2, 3 |
| ⭐ `<Esc>` | Clear search highlight and extra cursors |

## Align

Select lines with `V`, then press:

| Key | Lines up |
|---|---|
| `ga=` | `=` and `<=` |
| `ga(` | Port connections, such as `.clk(clk)` |
| `ga` Space | Declarations, by spaces |
| `gas//` Enter | Trailing `//` comments |

Enter works in place of `ga`. Use `gA` to preview the result first.

## Several cursors

| Key | Action |
|---|---|
| `zq*`, then `gvc` | Change every match of the word under the cursor |
| `V`, select lines, `Q`, then `A` | Type at the end of each line |
| `Q` | Add or remove a cursor here |
| `g<C-a>` | Insert 1, 2, 3 at the cursors |
| `<Esc>` | Back to one cursor |

## Macros

| Key | Action |
|---|---|
| `qa` … `q` | Record into `a`, then stop |
| `@a` | Replay it |
| `@@` | Replay the last one |

## Start page

`f` find file · `n` new file · `g` find text · `r` recent files · `c` config · `m` Mason · `u` update plugins · `q` quit
