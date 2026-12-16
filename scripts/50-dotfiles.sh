source "$KIT/config.env"; source "$KIT/scripts/lib.sh"
D="$HOME/.dotfiles"
if [[ ! -d $D ]]; then
  if [[ -n $DOTFILES_REPO ]]; then git clone "$DOTFILES_REPO" "$D"
  else cp -r "$KIT/dotfiles" "$D"; (cd "$D" && git init -q -b main && git add -A && git -c user.name=kit -c user.email=kit@localhost commit -qm init); fi
fi
mkdir -p ~/.config/niri
if [[ ! -f ~/.config/niri/config.kdl ]]; then
  dms setup headless --compositor niri 2>/dev/null || warn "dms setup failed; using fallback config"
fi
if [[ ! -f ~/.config/niri/config.kdl ]]; then
  cp /usr/share/doc/niri/default-config.kdl ~/.config/niri/config.kdl 2>/dev/null || touch ~/.config/niri/config.kdl
  systemctl --user add-wants niri.service dms || true
fi
case "$TERMINAL_APP" in
  ghostty) T=ghostty;; kitty) T=kitty;; alacritty) T=alacritty;; foot) T=foot;; esac
cat > ~/.config/niri/kit-apps.kdl <<EOF
binds {
    Mod+T hotkey-overlay-title="Terminal" { spawn "$T"; }
    Mod+B hotkey-overlay-title="Browser" { spawn "firefox"; }
    Mod+E hotkey-overlay-title="Files" { spawn "thunar"; }
}
EOF
grep -q 'kit-apps.kdl' ~/.config/niri/config.kdl || echo 'include "kit-apps.kdl"' >> ~/.config/niri/config.kdl
grep -q 'custom.kdl' ~/.config/niri/config.kdl || echo 'include "custom.kdl"' >> ~/.config/niri/config.kdl
sed -i "s/layout \"us,ru\"/layout \"$KBD_LAYOUTS\"/" "$D/niri/.config/niri/custom.kdl" || true
for f in "$D"/niri/.config/niri/custom.kdl "$D"/environment/.config/environment.d/10-wayland.conf "$D"/bash/.bashrc.d/10-kit.sh "$D"/ghostty/.config/ghostty/custom.conf; do
  t="${f#"$D"/*/}"; [[ -e "$HOME/$t" && ! -L "$HOME/$t" ]] && mv "$HOME/$t" "$HOME/$t.bak"
done
cd "$D"; for p in niri environment bash ghostty; do [[ -d $p ]] && stow --no-folding -t "$HOME" "$p"; done
niri validate && log "niri config valid" || warn "niri validate failed: edit ~/.config/niri/custom.kdl"
