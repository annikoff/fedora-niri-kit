source "$KIT/config.env"; source "$KIT/scripts/lib.sh"
sudo mkdir -p /etc/dnf/libdnf5.conf.d
sudo tee /etc/dnf/libdnf5.conf.d/50-fedora-niri-kit.conf >/dev/null <<EOF
[main]
install_weak_deps=False
max_parallel_downloads=10
EOF
if [[ $BLOCK_DESKTOP_ENVIRONMENTS == 1 ]]; then
sudo tee /etc/dnf/libdnf5.conf.d/90-no-desktop-environments.conf >/dev/null <<EOF
[main]
excludepkgs=gnome-shell,gnome-session,mutter,gdm,gnome-control-center,plasma-workspace,plasma-desktop,kwin,kwin-wayland,sddm
EOF
fi
sudo dnf install -y dnf5-plugins pciutils
sudo dnf upgrade -y --refresh
