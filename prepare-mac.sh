#!/usr/bin/env bash
# Run on macOS. Usage:
#   bash prepare-mac.sh download [RELEASE]     -> ISO + checksum verify into ./iso
#   bash prepare-mac.sh flash /dev/diskN       -> writes ISO to USB (WIPES it)
set -Eeuo pipefail
cd "$(dirname "$0")"
REL=${3:-${2:-44}}
case "${1:-}" in
download)
  REL=${2:-44}
  B="https://dl.fedoraproject.org/pub/fedora/linux/releases/$REL/Everything/x86_64/iso"
  mkdir -p iso; cd iso
  N=$(curl -fsL "$B/" | grep -oE "Fedora-Everything-netinst-x86_64-$REL-[0-9.]+\.iso" | sort -u | tail -1)
  [[ -n $N ]] || { echo "ISO not found for release $REL"; exit 1; }
  C=$(curl -fsL "$B/" | grep -oE "Fedora-Everything-[0-9]+-[0-9.]+-x86_64-CHECKSUM" | sort -u | tail -1)
  curl -fL -O "$B/$N"; curl -fL -O "$B/$C"
  grep "SHA256 ($N)" "$C" | sed -E 's/SHA256 \((.*)\) = (.*)/\2  \1/' | shasum -a 256 -c -
  echo "OK: iso/$N";;
flash)
  D=${2:?disk like /dev/disk4 (see: diskutil list external)}
  I=$(ls iso/*.iso | tail -1)
  diskutil info "$D" | grep -E 'Device Location|Removable|Protocol' ; diskutil list "$D"
  read -rp "ERASE $D and write $I? type YES: " a; [[ $a == YES ]] || exit 1
  diskutil unmountDisk "$D"
  sudo dd if="$I" of="${D/disk/rdisk}" bs=4m status=progress
  sync; diskutil eject "$D";;
serve)
  echo "serve is not needed: use the GitHub repo instead (see README)";;
*) sed -n '2,6p' "$0";;
esac
