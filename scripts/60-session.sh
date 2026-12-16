source "$KIT/config.env"; source "$KIT/scripts/lib.sh"
if [[ $INSTALL_GREETER == 1 ]]; then
  dnf_install greetd
  dnf_install dux-greeter || dnf_install dms-greeter || die "greeter package not found"
  dms-greeter install || warn "dms-greeter install failed: see 'dms-greeter --help'"
  dms-greeter sync || true
  sudo systemctl set-default graphical.target
  sudo systemctl enable greetd
else
  sudo systemctl set-default multi-user.target
  grep -q niri-session ~/.bash_profile 2>/dev/null || cat >> ~/.bash_profile <<'EOF'
if [ -z "${WAYLAND_DISPLAY:-}" ] && [ "$(tty)" = /dev/tty1 ]; then exec niri-session; fi
EOF
fi
