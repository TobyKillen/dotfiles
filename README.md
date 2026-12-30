# Mac setup

This repository keeps the Homebrew bundle and shell, Git, and tmux configuration together.

## Restore on a Mac

Install Apple's Command Line Tools if macOS prompts for them, then run:

```sh
git clone https://github.com/TobyKillen/dotfiles.git ~/dotfiles
cd ~/dotfiles
./install.sh
```

The installer bootstraps Homebrew when needed, installs everything in `Brewfile`, installs Oh My Zsh and its configured plugins/theme, then links the tracked config files into your home directory. Existing config files are preserved as timestamped `.backup.*` files before they are replaced. Run `./install.sh --link-only` to link configs without installing packages.

Open a new terminal after setup. The tmux prefix is the backtick key: press `` ` `` followed by a tmux command key. Git identity is stored in `.gitconfig`; update it there if your name or email changes.

The tracked `.gitconfig` includes `~/.gitconfig.local` for your private commit email. On a new machine, set it without adding the address to this repo:

```sh
git config --file ~/.gitconfig.local user.email "your-email@example.com"
```

Use a GitHub noreply address if you want commit attribution without exposing your personal email. Check the effective identity with `git var GIT_AUTHOR_IDENT`; `git config --global --get user.email` does not follow included files unless passed `--includes`.

## Keep it current

Successful `brew install formula` and `brew install --cask app` commands are added to `Brewfile` automatically by the Zsh config. Installs with additional options are left alone; add those explicitly with `brew bundle add [--cask] name`. Edit `Brewfile` for removals and other changes. To refresh its package list from the current Mac, run `brew bundle dump --file=./Brewfile --force`, then review the diff before committing. Do not put credentials, SSH keys, cloud config, or machine-specific secrets in this repository.
