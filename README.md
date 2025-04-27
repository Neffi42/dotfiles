# dotfiles

To install config on a new UNIX machine:
```sh
sh -c "$(curl -fsLS get.chezmoi.io/lb)" -- init --apply git@github.com:Neffi42/dotfiles.git
```
or on Windows:
```sh
iex "&{$(irm 'https://get.chezmoi.io/ps1')} -- init --apply git@github.com:Neffi42/dotfiles.git"
```
