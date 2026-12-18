# dotfiles

Arch Linux desktop on the niri Wayland compositor with the noctalia shell. Managed with [chezmoi](https://www.chezmoi.io/).

## What's inside

| Area | Config |
|---|---|
| Desktop | niri (`.config/niri`), noctalia bar and theme (`.config/noctalia`), qt6ct |
| Terminal | kitty, fish, starship, tmux, btop, fastfetch, cava, glow |
| Editor | Neovim (`.config/nvim`), clangd, clang-format |
| Projects | `proj new <name> [personal\|learning\|work]`: git repo with README and .gitignore; global gitleaks pre-commit hook (`.gitconfig`) |
| Scripts | `aur-check` (CVE and AUR risk audit of installed packages), `askpass-kitty` (graphical sudo prompt) |
| Claude Code | settings, rules, agents and commands (`.claude`) |
| Packages | `pkglist.txt` (official repos), `pkglist-aur.txt` (AUR) |

## Install

```sh
sudo pacman -S --needed chezmoi
chezmoi init --apply hsan-gg
```

Packages:

```sh
sudo pacman -S --needed - < ~/.local/share/chezmoi/pkglist.txt
paru -S --needed - < ~/.local/share/chezmoi/pkglist-aur.txt
```

Review `chezmoi diff` before `--apply` on a machine that already has configs.
