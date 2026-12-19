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
| Claude Code | not here: [hsan-gg/claude-setup](https://github.com/hsan-gg/claude-setup) (installed by `bootstrap.sh`) |
| Packages | `pkglist.txt` (official repos), `pkglist-aur.txt` (AUR) |
| System | `system/etc`: Apple keyboard Fn keys, GRUB (dual boot), reflector mirrors |

## Install on a new PC

After `archinstall` (btrfs, GRUB), logged in as the user:

```sh
sudo pacman -S --needed git
git clone https://github.com/hsan-gg/dotfiles ~/.local/share/chezmoi
~/.local/share/chezmoi/bootstrap.sh
```

`bootstrap.sh` installs paru, applies the dotfiles (after showing `chezmoi diff`), installs both package lists, copies `system/etc`, enables services and the firewall, adds the user to `docker` and `wireshark`, sets fish as the login shell and the GTK theme. Every step is safe to re-run.

## Manual steps

- SSH key: restore `~/.ssh/id_ed25519` from backup (it signs commits), then `gh auth login`.
- Snapper: `sudo snapper -c root create-config /` and `-c home create-config /home`.
- GRUB theme: copy `CRT-TV` to `/boot/grub/themes/`, then `sudo grub-mkconfig -o /boot/grub/grub.cfg`.
- Packet Tracer: the `packettracer` AUR package needs the `.deb` from Cisco NetAcad (login) in its build folder.
- NVIDIA GPU only: `sudo systemctl enable nvidia-suspend nvidia-hibernate nvidia-resume`.
- Log out and back in for the new groups and shell.
