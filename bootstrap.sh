#!/usr/bin/env bash
# Rebuild this desktop on a fresh Arch install (after archinstall, logged in as the user).
# Safe to re-run: every step skips what is already done.
set -euo pipefail

repo="$HOME/.local/share/chezmoi"

echo '==> base tools'
sudo pacman -Syu --needed git base-devel chezmoi

echo '==> paru (AUR helper)'
if ! command -v paru >/dev/null; then
    tmp=$(mktemp -d)
    git clone https://aur.archlinux.org/paru-bin.git "$tmp/paru-bin"
    (cd "$tmp/paru-bin" && makepkg -si)
    rm -rf "$tmp"
fi

echo '==> dotfiles'
[ -d "$repo/.git" ] || chezmoi init hsan-gg
chezmoi diff | less -R
read -rp 'Apply these dotfiles? [y/N] ' ok
[ "$ok" = y ] && chezmoi apply

echo '==> packages'
sudo pacman -S --needed - < "$repo/pkglist.txt"
# No --noconfirm: paru shows each PKGBUILD for review before building.
paru -S --needed - < "$repo/pkglist-aur.txt"

echo '==> Claude Code setup (separate repo)'
claude_repo="$HOME/Projects/personal/claude-setup"
# private repo: needs the SSH key or gh auth (see Manual steps); skipped until then
if [ -d "$claude_repo/.git" ] || { mkdir -p "$(dirname "$claude_repo")" && git clone git@github.com:hsan-gg/claude-setup.git "$claude_repo"; }; then
    "$claude_repo/install.sh"
else
    echo 'skip: restore the SSH key, then rerun bootstrap.sh for the Claude setup'
fi

echo '==> system files'
sudo install -Dm644 "$repo/system/etc/modprobe.d/hid_apple.conf" /etc/modprobe.d/hid_apple.conf
sudo install -Dm644 "$repo/system/etc/default/grub" /etc/default/grub
sudo install -Dm644 "$repo/system/etc/xdg/reflector/reflector.conf" /etc/xdg/reflector/reflector.conf
sudo grub-mkconfig -o /boot/grub/grub.cfg
sudo sed -i 's/^animation = .*/animation = colormix/; s/^bigclock = .*/bigclock = en/' /etc/ly/config.ini
sudo localectl set-x11-keymap us pc105+inet '' terminate:ctrl_alt_bksp

echo '==> services'
sudo systemctl enable ly@tty1.service NetworkManager.service bluetooth.service \
    cups.socket avahi-daemon.socket docker.socket ufw.service power-profiles-daemon.service \
    lm_sensors.service grub-btrfsd.service systemd-timesyncd.service \
    paccache.timer reflector.timer snapper-timeline.timer snapper-cleanup.timer

sudo ufw enable

echo '==> user'
sudo usermod -aG docker,wireshark "$USER"
[ "$(getent passwd "$USER" | cut -d: -f7)" = /usr/bin/fish ] || chsh -s /usr/bin/fish
gsettings set org.gnome.desktop.interface gtk-theme adw-gtk3-dark
gsettings set org.gnome.desktop.interface color-scheme prefer-dark
gsettings set org.gnome.desktop.interface icon-theme Papirus-Dark
gsettings set org.gnome.desktop.interface cursor-theme capitaine-cursors
gsettings set org.gnome.desktop.interface cursor-size 24

echo '==> done. Reboot, then see the "Manual steps" section of README.md.'
