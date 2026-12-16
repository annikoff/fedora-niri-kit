source "$KIT/config.env"; source "$KIT/scripts/lib.sh"
if [[ $ENABLE_FLATHUB == 1 ]]; then
  dnf_install flatpak
  sudo flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
fi
sudo systemctl enable --now fwupd-refresh.timer 2>/dev/null || true
grep -q 'alias dup' ~/.bashrc.d/10-kit.sh 2>/dev/null || true
dms doctor || true
log "Installed: $(rpm -q niri dms 2>/dev/null | tr '\n' ' ')"
