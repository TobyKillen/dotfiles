#!/usr/bin/env bash
set -euo pipefail

repo_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
link_only="${1:-}"

if [[ "$link_only" != "--link-only" ]]; then
  if ! command -v brew >/dev/null 2>&1; then
    if [[ "$(uname -s)" != "Darwin" ]]; then
      printf 'This Brewfile is intended for macOS. Install Homebrew manually, then rerun.\n' >&2
      exit 1
    fi
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    if [[ -x /opt/homebrew/bin/brew ]]; then
      eval "$(/opt/homebrew/bin/brew shellenv)"
    elif [[ -x /usr/local/bin/brew ]]; then
      eval "$(/usr/local/bin/brew shellenv)"
    else
      printf 'Homebrew installed, but its brew executable was not found.\n' >&2
      exit 1
    fi
  fi

  brew bundle install --no-upgrade --file "$repo_dir/Brewfile"

  zsh_dir="$HOME/.oh-my-zsh"
  if [[ ! -d "$zsh_dir" ]]; then
    git clone --depth 1 https://github.com/ohmyzsh/ohmyzsh.git "$zsh_dir"
  fi

  custom_dir="$zsh_dir/custom"
  mkdir -p "$custom_dir/plugins" "$custom_dir/themes"
  if [[ ! -d "$custom_dir/plugins/zsh-autosuggestions" ]]; then
    git clone --depth 1 https://github.com/zsh-users/zsh-autosuggestions "$custom_dir/plugins/zsh-autosuggestions"
  fi
  if [[ ! -d "$custom_dir/plugins/zsh-syntax-highlighting" ]]; then
    git clone --depth 1 https://github.com/zsh-users/zsh-syntax-highlighting.git "$custom_dir/plugins/zsh-syntax-highlighting"
  fi
  if [[ ! -d "$custom_dir/themes/powerlevel10k" ]]; then
    git clone --depth 1 https://github.com/romkatv/powerlevel10k.git "$custom_dir/themes/powerlevel10k"
  fi
fi

backup_suffix="$(date +%Y%m%d-%H%M%S)"
link_config() {
  local source_path="$repo_dir/$1"
  local target_path="$HOME/$1"

  if [[ -L "$target_path" && "$(readlink "$target_path")" == "$source_path" ]]; then
    return
  fi
  if [[ -e "$target_path" || -L "$target_path" ]]; then
    mv "$target_path" "$target_path.backup.$backup_suffix"
    printf 'Preserved existing %s as %s.backup.%s\n' "$target_path" "$target_path" "$backup_suffix"
  fi
  ln -s "$source_path" "$target_path"
}

for config in .zshrc .p10k.zsh .gitconfig .tmux.conf; do
  link_config "$config"
done

if command -v tmux >/dev/null 2>&1; then
  tmux source-file "$HOME/.tmux.conf"
fi

printf 'Config linked. Start a new shell; tmux now uses backtick as its prefix.\n'