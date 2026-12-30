if [[ -x /opt/homebrew/bin/brew ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
elif [[ -x /usr/local/bin/brew ]]; then
  eval "$(/usr/local/bin/brew shellenv)"
elif [[ -x /home/linuxbrew/.linuxbrew/bin/brew ]]; then
  eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"
fi

if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="powerlevel10k/powerlevel10k"
plugins=(git zsh-autosuggestions zsh-syntax-highlighting)

[[ ! -r "$ZSH/oh-my-zsh.sh" ]] || source "$ZSH/oh-my-zsh.sh"
[[ ! -r "$HOME/.p10k.zsh" ]] || source "$HOME/.p10k.zsh"

typeset -g DOTFILES_DIR="${${(%):-%x}:A:h}"

brew() {
  command brew "$@"
  local brew_status=$?
  (( brew_status == 0 )) || return "$brew_status"
  [[ "${1:-}" == install ]] || return 0

  shift
  local bundle_type=--formula
  case "${1:-}" in
    --cask|--casks)
      bundle_type=--cask
      shift
      ;;
    --formula|--formulae|--brews)
      shift
      ;;
  esac
  (( $# > 0 )) || return 0

  local package
  for package in "$@"; do
    if [[ "$package" == -* ]]; then
      print -u2 'brew install succeeded; automatic Brewfile update skipped because extra options were used.'
      return 0
    fi
  done

  if ! command brew bundle add "$bundle_type" --no-describe --file "$DOTFILES_DIR/Brewfile" "$@"; then
    print -u2 'brew install succeeded, but Brewfile update failed; add the package manually.'
  fi
  return 0
}

# Claude Code CLI
export PATH="$HOME/.local/bin:$PATH"
