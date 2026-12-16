source "$KIT/config.env"; source "$KIT/scripts/lib.sh"
dnf_install $(pkgs_from base.txt) $(pkgs_from desktop.txt) $(pkgs_from fonts.txt)
dnf_install $(pkgs_from shell.txt) || die "DMS packages failed: check 'dnf copr list' and the COPR page for your Fedora release"
case "$TERMINAL_APP" in ghostty|kitty|alacritty|foot) dnf_install "$TERMINAL_APP" || warn "terminal $TERMINAL_APP not installable";; esac
[[ $FILE_MANAGER == thunar ]] && dnf_install thunar
[[ $BROWSER == firefox ]] && dnf_install firefox
g=$(gpu); log "GPU: $g"
case "$g" in
  amd) dnf_install mesa-vulkan-drivers; [[ $ENABLE_RPMFUSION == 1 ]] && sudo dnf swap -y mesa-va-drivers mesa-va-drivers-freeworld || true;;
  intel) dnf_install mesa-vulkan-drivers; [[ $ENABLE_RPMFUSION == 1 ]] && dnf_install intel-media-driver || true;;
  nvidia) dnf_install akmod-nvidia xorg-x11-drv-nvidia-cuda libva-nvidia-driver
          warn "wait for akmods: sudo akmods --force; modinfo -F version nvidia. Secure Boot: mokutil --import /etc/pki/akmods/certs/public_key.der";;
esac
