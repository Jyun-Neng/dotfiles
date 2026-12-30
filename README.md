# Jyun-Neng's macOS Dotfiles

![cover](./images/cover.png) 

## 🌟 Introduction

This repository contains my personal dotfiles for setting up and configuring a new macOS environment.

Feel free to copy, adapt, and use any parts for your own setup!

---

## 💡 Recommended Setup Guide for Mac (Optional)

For the general setup of your Mac, I recommend this [**video**](https://youtu.be/RNqDkF17ogY). You can skip the part where he installs his personal dotfiles.

---

## 🛠️ Setup

You can set up everything, or only the configs you want. Follow these steps in order.

### 1. Install Homebrew

[**Homebrew**](https://brew.sh/) is a package manager for macOS. Install it with the command on its website, then follow the "Next steps" it prints. It also installs Apple's command line tools, which include `git` and a C compiler.

### 2. Clone This Repository

```shell
git clone https://github.com/Jyun-Neng/dotfiles.git ~/dotfiles
cd ~/dotfiles
```

Run the commands in the steps below from this folder.

### 3. Choose Your Configs

**To set up everything**, install every tool, the font, and iTerm2 from the [Brewfile](./Brewfile):

```shell
brew bundle
```

You can then skip the other `brew install` commands in steps 3 and 4. Homebrew also upgrades any of these tools you already have.

**To set up only some configs**, start with [**GNU Stow**](https://www.gnu.org/software/stow/), which symlinks the files into place:

```shell
brew install stow
```

Then install the tools for each config you want:

| Config | Sets up | Tools to install |
| --- | --- | --- |
| `zsh` | The shell | `brew install starship zoxide bat fzf`, then step 5 |
| `starship` | The look of the prompt | `brew install starship` |
| `tmux` | Several terminal windows in one | `brew install tmux fzf` |
| `nvim` | The editor | See the [Neovim prerequisites](./nvim/README.md#1-prerequisites) |
| `claude` | My personal instructions for Claude Code. You probably don't want these | [Claude Code](https://claude.com/product/claude-code) |

What each tool is for:

| Tool | Used by | Used for |
| --- | --- | --- |
| [**Starship**](https://starship.rs/) | `zsh`, `starship` | The shell prompt |
| [**Zoxide**](https://github.com/ajeetdsouza/zoxide) | `zsh` | A smarter `cd` command |
| [**bat**](https://github.com/sharkdp/bat) | `zsh` | File previews in `fzf` |
| [**fzf**](https://github.com/junegunn/fzf) | `zsh`, `tmux`, `nvim` | Fuzzy search |
| [**tmux**](https://github.com/tmux/tmux) | `tmux` | Several terminal windows in one |

### 4. Set Up the Font and Terminal

`starship`, `tmux`, and `nvim` show icons, so they need a [Nerd Font](https://github.com/ryanoasis/nerd-fonts). I use [**iTerm2**](https://iterm2.com/) as my terminal:

```shell
brew install --cask font-jetbrains-mono-nerd-font iterm2
```

In iTerm2's settings, open **Profiles** and change:

* **Text → Font**: `JetBrainsMonoNL Nerd Font`. Without a Nerd Font, icons show as boxes. `NL` means no ligatures, so `<=` stays `<=`.
* **Colors → Color Presets**: `Catppuccin Mocha`, imported from [**catppuccin/iterm**](https://github.com/catppuccin/iterm).
* **Keys → Left Option key**: `Esc+`. Without it, Option shortcuts don't work in `fzf` and Neovim.

In another terminal, look for the same three settings.

### 5. Install Oh My Zsh and Zsh Plugins (`zsh` Only)

This script installs [Oh My Zsh](https://ohmyz.sh) and all required Zsh plugins:

```shell
bash zsh-setup.sh
```

### 6. Create the Symlinks

This script uses `stow` to symlink the configs into place.

To set up only some configs, name them:

```shell
bash setup.sh nvim        # only Neovim
bash setup.sh zsh tmux    # Zsh and tmux
```

To set up everything, including `claude`:

```shell
bash setup.sh
```

If you already have your own config:

* **`zsh`**: The script renames your `~/.zshrc` to `~/.zshrc.backup`. If you had one before step 5, Oh My Zsh has already saved it as `~/.zshrc.pre-oh-my-zsh`.
* **Any other config**: Move your own files away first. The script stops instead of replacing them.

### 7. Finish the Setup

**Restart** your terminal, then finish each config you chose:

* **`zsh`**: Switch the fast-syntax-highlighting theme to `Catppuccin-Mocha`.
  ```shell
  fast-theme XDG:catppuccin/themes/catppuccin-mocha
  ```
* **`starship`**: The `zsh` config already turns it on. If you use your own `.zshrc`, add `eval "$(starship init zsh)"` to it.
* **`tmux`**: Run `tmux`. The first start downloads the theme and plugins, so give it a moment.
* **`nvim`**: Follow [Setup and updates](./nvim/README.md#2-setup-and-updates) in the Neovim README to install the plugins and language servers.

### Example: Only the Neovim Config

1. Do steps 1 and 2.
2. Run `brew install stow`, and install the [Neovim prerequisites](./nvim/README.md#1-prerequisites).
3. Do step 4 for the font and terminal.
4. Run `bash setup.sh nvim`.
5. Follow [Setup and updates](./nvim/README.md#2-setup-and-updates) in the Neovim README.

---

## 📖 Cheat Sheets

* [**Zsh**](./doc/zsh-cheatsheet.md): `fzf` search, folder jumping, and command line editing
* [**tmux**](./doc/tmux-cheatsheet.md): panes, windows, sessions, and copying
* [**Neovim**](./doc/nvim-cheatsheet.md): this config's keys and the useful built-in ones

---

## 🤝 Contribution

If you have any suggestions or find any issues, feel free to open an issue or submit a pull request!
