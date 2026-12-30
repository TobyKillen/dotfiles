# Contributing

This is my personal setup, so I may not add apps I don't use. Fixes to the install
script and README are welcome. To make your own version, fork it.

## Set up

```sh
git clone https://github.com/TobyKillen/dotfiles.git
cd dotfiles
```

## Check your change

```sh
bash -n install.sh
zsh -n .zshrc
HOME="$(mktemp -d)" ./install.sh --link-only
```

The last command links the config files into an empty temporary folder, so your
own files are not touched.

## Pull requests

1. Branch from `main`.
2. Keep each change small, and explain what it does and how you tested it.
3. Update the README when behaviour changes.
4. Never commit passwords, tokens, keys or email addresses.

By contributing, you agree that your work is released under the
[MIT Licence](LICENSE) and that you will follow the
[Code of Conduct](CODE_OF_CONDUCT.md). Report security problems privately, as
described in the [security policy](SECURITY.md).
