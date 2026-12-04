#!/bin/sh
set -eu
dpkg --add-architecture i386
apt-get update
DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends linux-image-amd64 live-boot live-config live-config-systemd systemd-sysv xorg lightdm lightdm-gtk-greeter xfce4 xfce4-whiskermenu-plugin xfce4-terminal adwaita-icon-theme network-manager-gnome policykit-1 wine wine64 wine32:i386 fonts-wine dbus-x11 locales zenity desktop-file-utils udisks2 gvfs thunar-volman ntfs-3g rsync mousepad atril ristretto libreoffice-writer libreoffice-calc libreoffice-impress firefox-esr
mkdir -p /etc/lightdm/lightdm.conf.d
cat >/etc/lightdm/lightdm.conf.d/90-liwin.conf <<'EOF'
[Seat:*]
user-session=xfce
EOF
update-mime-database /usr/share/mime
update-desktop-database /usr/share/applications
apt-get clean
