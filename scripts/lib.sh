log(){ printf '\033[1;34m[kit]\033[0m %s\n' "$*"; }
warn(){ printf '\033[1;33m[warn]\033[0m %s\n' "$*" >&2; }
die(){ printf '\033[1;31m[fail]\033[0m %s\n' "$*" >&2; exit 1; }
pkgs_from(){ grep -vE '^\s*(#|$)' "$KIT/packages/$1" | sed 's/#.*//' | xargs; }
dnf_install(){ sudo dnf install -y --setopt=install_weak_deps=False "$@"; }
gpu(){
  if [[ $GPU_VENDOR != auto ]]; then echo "$GPU_VENDOR"; return; fi
  local o; o=$(lspci 2>/dev/null | grep -Ei 'vga|3d|display' || true)
  if grep -qi nvidia <<<"$o"; then echo nvidia
  elif grep -qiE 'amd|ati' <<<"$o"; then echo amd
  elif grep -qi intel <<<"$o"; then echo intel
  else echo none; fi
}
