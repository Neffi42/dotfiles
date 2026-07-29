# dotfiles

## Install mise and chezmoi

```sh
curl https://mise.run | sh
mise use --global chezmoi@
```

## Init chezmoi

### Private machine

```sh
chezmoi init --apply git@code.neffi.fr/Neffi42/dotfiles.git
```

### Public machine

```sh
chezmoi init --apply https://code.neffi.fr/Neffi42/dotfiles.git
```
