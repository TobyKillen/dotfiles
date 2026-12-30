# dotfiles

My laptop setup in one place: apps, command line tools, Zsh, Git and tmux. One command makes a new machine match the others.

## Set up a new laptop

On a Mac, sign in to the App Store first so its apps can install. Then run:

```sh
git clone https://github.com/TobyKillen/dotfiles.git ~/dotfiles
cd ~/dotfiles
./install.sh
```

macOS may ask to install Apple's Command Line Tools when you run `git`. Accept, then run the commands again.

The script:

1. Installs [Homebrew](https://brew.sh) if it is missing.
2. Installs everything in the [`Brewfile`](Brewfile).
3. Installs Oh My Zsh, the Powerlevel10k prompt, and the autosuggestions and syntax highlighting plugins.
4. Links the config files below into your home folder. Any existing file is kept beside it as `.backup.<date>`.

It is safe to run again. If an app fails to install, the script still sets up the shell and tells you at the end.

Three things to do by hand afterwards:

- Set the terminal font to **MesloLGS Nerd Font**, so the prompt icons show.
- Set your Git email, which is kept out of this repo:

  ```sh
  git config --file ~/.gitconfig.local user.email "your-email@example.com"
  ```

- On Linux, make Zsh your default shell with `chsh -s "$(command -v zsh)"`.

## What's in it

| File | What it sets up |
| --- | --- |
| `Brewfile` | Command line tools, Mac apps, App Store apps and VS Code extensions |
| `.zshrc` | Oh My Zsh, plugins and Homebrew |
| `.p10k.zsh` | Prompt theme. Run `p10k configure` to change it |
| `.gitconfig` | Git name, editor and default branch |
| `.tmux.conf` | tmux, with the backtick key as the prefix |

On Linux, the script skips the Mac apps, App Store apps and VS Code extensions.

## Keep laptops in step

`brew install` adds what you install to the `Brewfile` for you, unless you pass extra options. Then commit and push the change:

```sh
cd ~/dotfiles
git add Brewfile
git commit -m "Update Brewfile"
git push
```

On the other laptop:

```sh
cd ~/dotfiles
git pull
./install.sh
```

For apps you would rather not list publicly, move their lines to a file called `Brewfile.local` beside the `Brewfile`. Git ignores it and `./install.sh` installs from it too. Copy it to other laptops by hand.

To remove an app everywhere, delete its line from the `Brewfile`. `brew bundle cleanup` lists what is installed but not in the file, and only uninstalls it if you add `--force`. It does not read `Brewfile.local`, so it lists those apps too.

To link the config files without installing anything, run `./install.sh --link-only`.

This repo is public. Keep passwords, tokens, SSH keys and email addresses out of it.
