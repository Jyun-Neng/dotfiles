#!/usr/bin/env bash
#
# File: setup.sh
# Description: Uses GNU Stow to symlink configuration files into their target
# locations. This script assumes the current working directory is the root
# of the dotfiles repository.

# Usage:
#   bash setup.sh               Set up every config.
#   bash setup.sh nvim tmux     Set up only the configs you name.

# Set strict mode: Exit immediately if a command exits with a non-zero status.
# Fail on usage of an uninitialized variable.
set -eu

# --- Configuration ---

# Every config this script can set up, in order.
readonly ALL_CONFIGS="zsh starship tmux nvim claude"

# Target directory for general configurations.
readonly CONFIG_DIR="${HOME}/.config"

# Target directory for zsh configuration (usually HOME).
readonly ZSH_TARGET_DIR="${HOME}"

# Target directory for tmux configuration
readonly TMUX_TARGET_DIR="${CONFIG_DIR}/tmux"

# Target directory for nvim configuration
readonly NVIM_TARGET_DIR="${CONFIG_DIR}/nvim"

# Target directory for Claude Code configuration
readonly CLAUDE_TARGET_DIR="${HOME}/.claude"

# --- Helper Functions ---

# Executes a stow command to symlink a package.
# Arguments:
#   1: The package name (e.g., 'zsh', 'starship').
#   2: The target directory (e.g., '$HOME', '$HOME/.config').
#   3: Optional: A regex of files to skip, on top of stow's default ignore list.
# Returns:
#   0 on success, 1 on failure.
function run_stow() {
  local package="$1"
  local target_dir="$2"
  local ignore="${3:-}"

  echo "Attempting to stow '${package}' to '${target_dir}'..."

  # Execute stow command.
  if command stow ${ignore:+"--ignore=${ignore}"} --target "${target_dir}" "${package}"; then
    echo "SUCCESS: '${package}' stowed successfully."
    return 0
  else
    echo "ERROR: Failed to stow '${package}'." >&2
    return 1
  fi
}

# Checks if a directory exists and creates it if it does not.
# Arguments:
#   1: The directory path to check/create.
function ensure_directory_exists() {
  local dir_path="$1"

  if [[ ! -d "${dir_path}" ]]; then
    echo "Directory '${dir_path}' does not exist. Creating it..."

    # mkdir -p creates parent directories as needed and does not fail if the directory exists.
    if mkdir -p "${dir_path}"; then
      echo "SUCCESS: Directory '${dir_path}' created."
    else
      echo "FATAL: Failed to create directory '${dir_path}'." >&2
      # Exit the entire script on directory creation failure.
      exit 1
    fi
  fi
}

# Renames an existing file, unless it is already linked to this repository.
# Arguments:
#   1: The file to rename (e.g., '$HOME/.zshrc').
#   2: The file in this repository that will replace it.
function backup_file() {
  local file="$1"
  local repo_file="$2"
  local backup="${file}.backup"

  if [[ "${file}" -ef "${repo_file}" ]] || [[ ! -e "${file}" && ! -L "${file}" ]]; then
    return 0
  fi

  # Never overwrite an older backup.
  if [[ -e "${backup}" || -L "${backup}" ]]; then
    backup="${backup}-$(date +%Y%m%d-%H%M%S)"
  fi

  mv "${file}" "${backup}"
  echo "Renamed '${file}' to '${backup}'."
}

# Prints how to use this script.
function print_usage() {
  echo "Usage: bash setup.sh [config ...]"
  echo "Configs: ${ALL_CONFIGS}"
  echo "Without a name, every config is set up."
}

# Symlinks one config into place.
# Arguments:
#   1: The config name (e.g., 'nvim').
function setup_config() {
  case "$1" in
    zsh)
      # Move an existing .zshrc away to allow clean symlinking.
      backup_file "${HOME}/.zshrc" "${PWD}/zsh/.zshrc"
      run_stow "zsh" "${ZSH_TARGET_DIR}"
      ;;
    starship)
      ensure_directory_exists "${CONFIG_DIR}"
      run_stow "starship" "${CONFIG_DIR}"
      ;;
    tmux)
      ensure_directory_exists "${TMUX_TARGET_DIR}"
      run_stow "tmux" "${TMUX_TARGET_DIR}"
      ;;
    nvim)
      ensure_directory_exists "${NVIM_TARGET_DIR}"
      # The documents in nvim/doc are only for reading in the repository.
      run_stow "nvim" "${NVIM_TARGET_DIR}" "^doc"
      ;;
    claude)
      ensure_directory_exists "${CLAUDE_TARGET_DIR}"
      run_stow "claude" "${CLAUDE_TARGET_DIR}"
      ;;
    *)
      echo "ERROR: Unknown config '$1'." >&2
      return 1
      ;;
  esac
}

# --- Main Script Execution ---

if [[ "${1:-}" == "-h" || "${1:-}" == "--help" ]]; then
  print_usage
  exit 0
fi

# Without arguments, set up every config.
if [[ $# -eq 0 ]]; then
  # shellcheck disable=SC2086
  set -- ${ALL_CONFIGS}
fi

# Check every name first, so a typo doesn't leave the setup half done.
for config in "$@"; do
  if [[ " ${ALL_CONFIGS} " != *" ${config} "* ]]; then
    echo "ERROR: Unknown config '${config}'." >&2
    print_usage >&2
    exit 1
  fi
done

# Ensure stow is installed before proceeding.
if ! command -v stow &>/dev/null; then
  echo "FATAL: 'stow' command not found. Please install GNU Stow." >&2
  exit 1
fi

for config in "$@"; do
  setup_config "${config}" || exit $?
done

echo "---"
echo "Dotfile setup complete: $*"
exit 0
