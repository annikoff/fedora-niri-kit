# fedora-niri-kit

Minimal Fedora (Everything netinstall) + niri + DMS, no GNOME Shell / KDE Plasma.
Repo: https://github.com/annikoff/fedora-niri-kit
Not run on real hardware by the author of this archive: read each script before running.

## On the Mac
1. `bash prepare-mac.sh download 44` (use the current stable release number)
2. `diskutil list external`, then `bash prepare-mac.sh flash /dev/diskN`

## On the PC
1. Boot USB. At the GRUB menu press `e`, append to the `linux` line, then Ctrl+X:
   `inst.ks=https://raw.githubusercontent.com/annikoff/fedora-niri-kit/main/kickstart/fedora-minimal.ks`
   (Without kickstart: Software Selection -> Minimal Install.)
2. In Anaconda: set disk (Btrfs auto, optional LUKS), create user with "Make this user administrator", install, reboot.
3. Log in on TTY, then:
   ```
   nmtui                                   # Wi-Fi if needed
   sudo dnf install -y git                 # only if git is missing
   git clone https://github.com/annikoff/fedora-niri-kit.git
   cd fedora-niri-kit && vi config.env && bash install.sh
   sudo systemctl reboot
   ```
Single step: `bash install.sh 50`. List: `bash install.sh --list`. Log: `~/fedora-niri-kit-*.log`.

## Layout of configs
- `~/.config/niri/config.kdl` and `dms/*.kdl`: written by `dms setup` / DMS UI, do not edit.
- `~/.config/niri/custom.kdl`: yours (stow package `niri`), included last, wins. Check with `niri validate`.
- Dotfiles live in `~/.dotfiles` (git); add a package dir, then `stow --no-folding -t ~ <pkg>`.

## Packages
`install_weak_deps=False` + exclude guard for gnome-shell/mutter/gdm/plasma/sddm.
`xdg-desktop-portal-gnome` and `gnome-keyring` are libraries/daemons, not the GNOME desktop.
- Update: `dup` (dnf + flatpak). GUI apps: Flathub. Undo: `sudo dnf history undo <id>`.
- Before upgrades: `sudo btrfs subvolume snapshot -r / /.snapshots/pre-$(date +%F)` (mkdir /.snapshots first).

## Debug
`journalctl --user -b -u niri -u dms`, `systemctl --user status dms`, `dms doctor`.
No greeter: `sudo systemctl set-default multi-user.target`, login on TTY, `niri-session`.
