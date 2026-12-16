source "$KIT/config.env"; source "$KIT/scripts/lib.sh"
sudo dnf copr enable -y "$DMS_COPR"
g=$(gpu)
if [[ $ENABLE_RPMFUSION == 1 || $g == nvidia ]]; then
  v=$(rpm -E %fedora)
  sudo dnf install -y "https://mirrors.rpmfusion.org/free/fedora/rpmfusion-free-release-$v.noarch.rpm" \
                      "https://mirrors.rpmfusion.org/nonfree/fedora/rpmfusion-nonfree-release-$v.noarch.rpm"
fi
