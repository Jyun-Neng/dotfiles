# Jim's Neovim setup

It needs Neovim 0.13 or later. For the keys, see the [cheat sheet](doc/CHEATSHEET.md).

## 1. Prerequisites

This config is part of a [dotfiles repository](../README.md), but you can use it alone. That README has an example for setting up only Neovim. It covers what isn't listed here: git, a C compiler, the font, the terminal settings, and linking this config to `~/.config/nvim`.

### 1.1 Programs

```sh
brew install neovim fzf ripgrep fd lazygit tree-sitter-cli
```

| Program | Used for | Without it |
|---|---|---|
| Neovim 0.13 or later | Everything | The config doesn't work |
| fzf | File and text search | Search doesn't open |
| ripgrep | Text search, listing todo comments | Text search is slower, and `<leader>st` doesn't work |
| fd | File search, sidebar search | Slower search |
| lazygit | `<leader>gg` | The key only shows an error |
| tree-sitter-cli | Building the highlighting parsers | Plainer highlighting, and a reminder at startup |

### 1.2 Languages

You need only the languages you use. Section 2.2 lists what each one needs; Rust and Go need their own tools installed first.

## 2. Setup and updates

### 2.1 Install the plugins

1. Start `nvim` and press `y` to install the plugins.
2. Wait a minute or two for the highlighting parsers to build. `:checkhealth nvim-treesitter` lists the finished ones: `systemverilog`, `rust`, `python`, `go` and `linkerscript`.
3. Restart Neovim.

Then install the language servers you want (section 2.2), and put your own name on the start page (section 2.3).

### 2.2 Language servers

Install only the ones you need. The config already has settings for all of them and skips any that aren't installed, so there's nothing to edit.

| Language | Install first | Then run |
|---|---|---|
| SystemVerilog, Verilog | | `:MasonInstall slang-server verible` |
| C | | `:MasonInstall clangd` |
| Python | | `:MasonInstall basedpyright ruff` |
| Go | `brew install go` | `:MasonInstall gopls` |
| Lua | | `:MasonInstall lua-language-server` |
| Rust | [rustup](https://rustup.rs) | `rustup component add rust-analyzer`, in the terminal |

- You can also run `:Mason` to browse the list, and press `i` on a server to install it.
- Without a server, a language still has highlighting, but no completion from a server, error checks, `gd` or formatting.
- Mason has `slang-server` for Apple silicon Macs only.
- For a language that isn't listed, see section 9.1.

### 2.3 Your name on the start page

The start page greets "JIM". To change it, edit `lua/jim/utils/greeting.lua`. The name is there three times, because the greeting shrinks to fit the window:

1. **Large letters:** the lines under `JIM = {` in `big`
2. **Medium letters:** the lines under `JIM = {` in `medium`
3. **Plain text:** `", Jim"` near the end of the file

To make the letters, type your name into the [Text to ASCII Art Generator](https://patorjk.com/software/taag/). Use the **ANSI Shadow** font for large and **Calvin S** for medium. Then:

- Replace only the text between the quotes, one line of the result per line. Large has 6 lines and medium has 3.
- Leave the word `JIM` before `= {` as it is, because the code looks it up by that name.

### 2.4 Updates

| Updating | How |
|---|---|
| Plugins and parsers | Press `u` on the start page, or run `:packupdate`. Review the changes, then `:write` to accept or `:quit` to cancel |
| Language servers | `:Mason`, then `U` |
| Programs | `brew upgrade` |

## 3. Design choices

1. **Built-in first.** Use Neovim's own feature unless a plugin is clearly better, as with completion.
2. **One tool per job.** Where two overlap, one is limited on purpose (sections 5.1, 6 and 9.2).
3. **Protect unsaved work.** No key closes a file with unsaved changes, and files deleted in the sidebar go to the Trash.

## 4. Layout

### 4.1 Tree

```text
dotfiles/nvim/
├── README.md                this document
├── doc/
│   └── CHEATSHEET.md        cheat sheet of keys
├── init.lua                 entry point
├── nvim-pack-lock.json      plugin versions
├── stylua.toml              Lua formatting
└── lua/jim/
    ├── config/              plain Neovim settings
    │   ├── options.lua
    │   ├── keymaps.lua
    │   └── autocmds.lua
    ├── plugins/             plugin list and settings
    │   ├── init.lua         lists and loads the plugins
    │   ├── <group>.lua      one per group of related plugins
    │   └── keymaps.lua      keys that use a plugin
    └── utils/               helper functions
        └── <name>.lua       one per helper
```

`<group>` and `<name>` stand for files that vary. The rest are always there.

### 4.2 Files and folders

- `init.lua`: the entry point. It holds no settings of its own. In order, it:
  1. records the start time, to measure how long startup takes
  2. turns on `vim.loader`, which caches Lua files for a faster start
  3. loads each file in `config/`, with `options.lua` first
  4. loads `plugins/`, whose own `init.lua` loads the rest
- `nvim-pack-lock.json`: exact plugin versions, written by `vim.pack`. Keep it in version control, but don't edit it by hand.
- `stylua.toml`: Lua formatting, 2 spaces and 120 columns
- `lua/jim/`: all the code. The `jim` folder keeps these modules from clashing with a plugin's.
  - `config/`: **plain Neovim.** Nothing here depends on a plugin, so it still works if one fails to load.
    - `options.lua`: leader keys, options and file type rules. It loads first because keymaps read the leader key when they are created.
    - `keymaps.lua`: keys that need no plugin
    - `autocmds.lua`: automatic behavior that needs no plugin, such as reopening a file at the last cursor position
  - `plugins/`: **everything that needs a plugin.** Section 5.1 shows which file sets up each one.
    - `init.lua`: lists every plugin in one `vim.pack.add()` call, then loads the group files in order and `keymaps.lua` last
    - `<group>.lua`: settings for a group of related plugins, such as `git.lua` for git plugins. If one plugin's settings get long, they move to their own file, which the group file loads.
    - `keymaps.lua`: every key that uses a plugin. It loads last, so all plugins are ready.
  - `utils/`: **functions, not settings.** Section 5.2 lists them.
    - `<name>.lua`: returns a table of functions, and does nothing until another file calls one

### 4.3 Rules

1. **Keep global keymaps out of group files.** Only keys that work inside a plugin's own window or menu stay with that plugin's settings.
2. **Load every new file yourself.** Neovim doesn't load files in `lua/` automatically, so a new group file needs a `require` line in `plugins/init.lua`, above the one for `keymaps`.
3. **Move a function to `utils/`** when two files need it, or when it's long enough to hide the settings around it.
4. **Create a file only when there is something to put in it.**
5. **Load plugins with `require(...)`, not their globals.** `vim` is the only global used.
6. **Give every keymap a `desc`**, because which-key shows it.

## 5. Plugins and helpers

### 5.1 Plugins

Files are in `lua/jim/plugins/`. Every plugin is also listed in `init.lua` there, which loads the group files in this order: `ui`, `editor`, `coding`, `treesitter`, `files`, `git`, `keymaps`.

| Set up in | Plugin | Job |
|---|---|---|
| **`ui.lua`** | catppuccin | Theme: Mocha, with a transparent background |
| | mini.icons | Icons, also for plugins that expect nvim-web-devicons |
| | lualine.nvim | Status line; its layout is in `statusline.lua` |
| | mini.indentscope | Line marking the current indent block |
| | mini.animate | Smooth scrolling only |
| | noice.nvim | Floating command line and messages |
| | bufferline.nvim | File tabs |
| | which-key.nvim | Key hints in a floating box |
| **`starter.lua`** (loaded by `ui.lua`) | mini.starter | Start page |
| **`editor.lua`** | mini.pairs | Closes brackets and quotes |
| | mini.align | Aligns text |
| | flash.nvim | Jumps to text on screen |
| | todo-comments.nvim | Highlights and lists `TODO:`, `TODO(name):`, `FIXME:` and similar comments |
| **`coding.lua`** | blink.cmp (version 1) | Completion |
| | mason.nvim | Installs language servers |
| | nvim-lspconfig | Ready-made server settings; needs no `setup()` |
| **`treesitter.lua`** | nvim-treesitter | Better highlighting for SystemVerilog, Rust, Python, Go and linker scripts |
| **`files.lua`** | neo-tree.nvim | Sidebar |
| | fzf-lua | Finds files and text |
| **`git.lua`** | gitsigns.nvim | Change marks, staging, blame. Its keys are set in each git file by `M.gitsigns()` in `keymaps.lua` |
| | mini.diff | Inline diff of the whole file only |
| No setup needed | plenary.nvim, nui.nvim | Helpers for neo-tree; noice also uses nui.nvim, and todo-comments uses plenary.nvim |

Neovim itself provides the plugin manager (`vim.pack`), LSP client, diagnostics, comments (`gcc`), multiple cursors, and Treesitter for C, Lua and Markdown.

### 5.2 Helpers

Files are in `lua/jim/utils/`.

| File | Job | Used by |
|---|---|---|
| `buffer.lua` | Closes files, keeping their splits and any unsaved changes | `config/keymaps.lua`, `plugins/keymaps.lua`, `plugins/ui.lua` |
| `greeting.lua` | Picks the largest start page greeting that fits | `plugins/starter.lua` |
| `lazygit.lua` | Opens lazygit, a separate program, in a floating window | `config/keymaps.lua` |
| `sidebar.lua` | Opens and closes the sidebar, and moves the working folder to the open file's project | `plugins/keymaps.lua`, `plugins/files.lua` |

## 6. Language support

| Language | Highlighting | Completion and navigation | Errors and style checks | Formatting (`<leader>cf`) |
|---|---|---|---|---|
| **SystemVerilog, Verilog** | nvim-treesitter | slang-server | slang-server, verible | verible |
| **C** | Neovim's own parser | clangd | clangd | clangd |
| **Rust** | nvim-treesitter | rust-analyzer | rust-analyzer | rust-analyzer |
| **Python** | nvim-treesitter | basedpyright | basedpyright, ruff | ruff |
| **Go** | nvim-treesitter | gopls | gopls | gopls |
| **Lua** | Neovim's own parser | lua-language-server | lua-language-server | lua-language-server |
| **Linker scripts** | nvim-treesitter | None | None | None |

This is what you get with a language's servers installed (section 2.2). Servers are set up in `plugins/coding.lua`, and highlighting in `plugins/treesitter.lua`. Other file types get Neovim's built-in highlighting only.

**SystemVerilog**

- **Verible is limited on purpose.** Its navigation features are off, so only slang-server answers `gd`, `grr` and `grn`. One of its two ways of sending warnings is also off, so each warning appears once.
- **Verible's style rules** come from a `.rules.verible_lint` file in the project, if there is one.
- **slang-server doesn't support function parameters**, so `<C-s>` shows nothing useful.
- **The first file in each session** opens about half a second late, while its highlighting rules load.

## 7. Custom behavior

What this setup does differently from normal Neovim. Ordinary settings are in `config/options.lua` and `config/autocmds.lua`.

- **Line numbers:** hybrid. The current line shows its real number and the others show their distance from it. While typing, all lines show real numbers.
- **Reopening a file:** the cursor returns to where it was when you last closed the file.
- **Splits:** they return to equal sizes when Neovim's own size changes, such as with tmux zoom. Sizes you set by hand are lost then.
- **Working folder:** it follows the file you open, moving to that file's git project. The sidebar and searches move with it.
- **Closing files:** the `<leader>b` keys never close a file with unsaved changes. Closing the last file with `<leader>bd` closes Neovim.
- **Saving to a new folder:** if the file's folder doesn't exist, `:w` creates it. A mistyped folder name gives no warning.
- **Clipboard:** copying, deleting and pasting use the system clipboard, except over SSH.
- **Mouse:** off.
- **Words:** `foo-bar` is one word in Markdown, plain text, CSS, HTML and YAML, but not in code or its comments.
- **`.x` files:** treated as linker scripts if they look like one.

## 8. Keys

The [cheat sheet](doc/CHEATSHEET.md) lists the keys to know, both this config's and the useful built-in ones. `<leader>` is Space. To search every key in use, press `<leader>sk`.

The keys themselves are set in `config/keymaps.lua` and `plugins/keymaps.lua`. If the cheat sheet disagrees with them, those files are right.

## 9. Making changes

### 9.1 Where new things go

| Adding | Put it in |
|---|---|
| An option or file type rule | `config/options.lua` |
| A key | `config/keymaps.lua`, or `plugins/keymaps.lua` if it uses a plugin. Then add it to `doc/CHEATSHEET.md` |
| Automatic behavior | `config/autocmds.lua`, or the plugin's group file if it uses a plugin |
| A plugin | 1. Its address in `plugins/init.lua`<br>2. Its `setup()` in a group file<br>3. Its keys in `plugins/keymaps.lua` |
| A language server | `plugins/coding.lua`: its name in `vim.lsp.enable()`, and any settings above that line |
| A language to highlight | `plugins/treesitter.lua`: its parser name in `parsers`, and its file type in the list below |
| A start page entry | `entries` in `plugins/starter.lua` |
| A name for a key group in which-key | `plugins/ui.lua` |

GNU Stow links these files into `~/.config/nvim`. After adding a file at the top level, run `bash setup.sh nvim` again in the dotfiles folder. New files inside `lua/` need nothing.

### 9.2 Don't break these

| Keep | Otherwise |
|---|---|
| Theme → icons → lualine and bufferline, in that order | Colors or icons are missing |
| `mason.setup()` before `vim.lsp.enable()` | Neovim may not find the servers |
| `'` and `` ` `` unpaired in SystemVerilog | `4'b0` becomes `4'b0'` |
| mini.diff's marks and keys off | They clash with gitsigns |
| `signcolumn = "yes:2"` and gitsigns' `sign_priority = 100` | Error marks hide git marks |
| noice's `lsp_doc_border` as well as `winborder` | Documentation and parameter boxes lose their border |
| `<C-s>` not mapped to save | Function parameters lose their key |
| `["<C-k>"] = false` in blink.cmp | It could take the "cursor up" key |
| `vim.lsp.completion.enable()` unused | Two completion menus compete |
| `close_command` in bufferline, and `<leader>bP` through `utils/buffer.lua` | bufferline's own commands discard unsaved changes |
| Rust, Python and linker scripts keeping Vim's older highlighting (`keep_syntax`) | Their indenting misreads comments and strings |
| nvim-treesitter's parsers updated with the plugin (`PackChanged` in `plugins/init.lua`) | Highlighting can break after an update |
| Neovim's `ui2` off | It competes with noice |
| `<Esc>` clearing extra cursors | `<C-l>`, the default key for that, moves between windows here |

## 10. When something breaks

**Start with these:**

- `:messages` shows recent errors.
- `:checkhealth` checks everything. Add a name to check one part, such as `:checkhealth vim.lsp`.
- `nvim --clean` starts without this config. If the problem is still there, the config isn't the cause.

| Problem | Try |
|---|---|
| No completion, errors or `gd` | `:checkhealth vim.lsp` shows whether the server is running. `:Mason` shows whether it's installed. `:lsp restart` restarts it |
| Plain or wrong colors | `:checkhealth nvim-treesitter`, then `:TSUpdate`. `:TSLog` shows why a parser failed to build |
| Icons show as boxes | Set the terminal font to JetBrainsMonoNL Nerd Font |
| Search finds nothing | `:pwd` shows the folder being searched. `:cd` changes it |
| A key does the wrong thing | `<leader>sk` to find it, or `:verbose map <key>` to see which file set it |
| Broken after a plugin update | Undo the update, as below |

**To undo a plugin update:**

1. In this folder of the dotfiles repository, restore the old versions: `git checkout HEAD -- nvim-pack-lock.json`. This works only if you committed that file before updating, so commit it after every update you're happy with.
2. Run `:restart`.
3. Run `:packupdate ++offline ++lockfile`, review, then `:write`.
