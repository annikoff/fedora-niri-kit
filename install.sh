#!/usr/bin/env bash
# Usage: bash install.sh [--list] [NN ...]   (run as normal user in wheel, not root)
set -Eeuo pipefail
KIT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"; export KIT
source "$KIT/config.env"; source "$KIT/scripts/lib.sh"
[[ $EUID -ne 0 ]] || die "run as a normal user, not root"
if [[ ${1:-} == --list ]]; then ls "$KIT/scripts" | grep -E '^[0-9]'; exit 0; fi
LOG="$HOME/fedora-niri-kit-$(date +%Y%m%d-%H%M%S).log"
exec > >(tee -a "$LOG") 2>&1
sudo -v
while true; do sudo -n true; sleep 50; kill -0 "$$" 2>/dev/null || exit; done 2>/dev/null &
if [[ $# -gt 0 ]]; then steps=("$@"); else steps=(00 10 20 30 40 50 60 70); fi
for s in "${steps[@]}"; do
  f=$(ls "$KIT"/scripts/"$s"-*.sh 2>/dev/null | head -1) || true
  [[ -n ${f:-} ]] || die "no step $s"
  log "=== step $s: $(basename "$f") ==="
  bash "$f"
done
log "done. log: $LOG. Reboot: sudo systemctl reboot"
