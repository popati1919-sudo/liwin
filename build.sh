#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
lb config --mode debian --distribution bookworm --architectures amd64 --binary-images iso-hybrid --debian-installer live --debian-installer-distribution bookworm --bootloaders 'syslinux,grub-efi' --archive-areas 'main contrib non-free non-free-firmware' --bootappend-live 'boot=live components locales=fr_CA.UTF-8 keyboard-layouts=ca'
mkdir -p config/hooks/live
install -m 755 install-desktop.sh config/hooks/live/0900-liwin.hook.chroot
install -Dm755 liwin-open config/includes.chroot/usr/local/bin/liwin-open
install -Dm755 migration/liwin-migration config/includes.chroot/usr/local/bin/liwin-migration
install -Dm755 liwin-software config/includes.chroot/usr/local/bin/liwin-software
lb build
test -s live-image-amd64.hybrid.iso
iso=live-image-amd64.hybrid.iso
xorriso -indev "$iso" -find / -type f -exec echo -- > /tmp/liwin-iso-files
grep -Ei '/install[^/]*/(gtk/)?initrd\.gz' /tmp/liwin-iso-files
grep -Ei '/efi/boot/bootx64\.efi' /tmp/liwin-iso-files
grep -F '/live/filesystem.squashfs' /tmp/liwin-iso-files
