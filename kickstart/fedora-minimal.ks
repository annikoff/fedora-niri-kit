# Partial kickstart: disk and user are left interactive on purpose.
lang en_US.UTF-8
keyboard --xlayouts='us','ru' --switch='grp:alt_shift_toggle'
timezone Europe/Moscow --utc
network --bootproto=dhcp --activate
rootpw --lock
firewall --enabled --service=ssh
selinux --enforcing
%packages
@^minimal-environment
-@anaconda-tools
NetworkManager-wifi
linux-firmware
dnf5-plugins
git
curl
stow
%end
