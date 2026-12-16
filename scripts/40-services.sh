source "$KIT/config.env"; source "$KIT/scripts/lib.sh"
sudo systemctl enable --now NetworkManager bluetooth 2>/dev/null || true
sudo systemctl enable --now tuned tuned-ppd 2>/dev/null || warn "tuned-ppd unavailable"
systemctl --user enable --now pipewire pipewire-pulse wireplumber 2>/dev/null || true
command -v xdg-user-dirs-update >/dev/null && xdg-user-dirs-update || true
