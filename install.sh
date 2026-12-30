#!/usr/bin/env bash
set -euo pipefail

repo_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
link_only=false
bundle_ok=true

case "${1:-}" in
  "") ;;
  --link-only) link_only=true ;;
  *)
    printf 'Usage: ./install.sh [--link-only]\n' >&2
    exit 2
    ;;
esac

load_brew() {
  local candidate
  for candidate in /opt/homebrew/bin/brew /usr/local/bin/brew /home/linuxbrew/.linuxbrew/bin/brew; do
    if [[ -x "$candidate" ]]; then
      eval "$("$candidate" shellenv)"
      return 0
    fi
  done
  return 1
}

if [[ "$link_only" == false ]]; then
  if ! command -v brew >/dev/null 2>&1 && ! load_brew; then
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    if ! load_brew; then
      printf 'Homebrew installed, but its brew executable was not found.\n' >&2
      exit 1
    fi
  fi

  # Keep going if one app fails, so the shell still gets set up.
  brew bundle install --no-upgrade --file "$repo_dir/Brewfile" || bundle_ok=false
  if [[ -f "$repo_dir/Brewfile.local" ]]; then
    brew bundle install --no-upgrade --file "$repo_dir/Brewfile.local" || bundle_ok=false
  fi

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

# Reload tmux only if it is already running.
if command -v tmux >/dev/null 2>&1 && tmux list-sessions >/dev/null 2>&1; then
  tmux source-file "$HOME/.tmux.conf"
fi

if [[ -z "$(git config --global --includes --get user.email || true)" ]]; then
  printf 'Next: set your Git email with\n  git config --file ~/.gitconfig.local user.email "your-email@example.com"\n'
fi

if [[ "$bundle_ok" == false ]]; then
  printf 'Config linked, but some packages did not install. See above, then run ./install.sh again.\n' >&2
  exit 1
fi

printf 'Done. Open a new terminal to use the setup.\n'
