#!/bin/bash

#
# notes
# nifty thing cheatsheet


function notes-bootable {
    echo https://wiki.archlinux.org/title/USB_flash_installation_medium
    echo dd status=progress bs=4M conv=fsync oflag=direct if=archlinux-2024.12.01-x86_64.iso of=/dev/sda
}


function notes-ffmpeg {
    echo "* probe file"
    echo ffprobe video.webm
    echo

    echo "* entract audio"
    echo ffmpeg -i video.mkv -map 0:a -acodec copy audio.mp4
    echo ffmpeg -i video.mkv -map 0:a -acodec libmp3lame audio.mp3
    echo

    echo "* re-encode"
    echo ffmpeg -i input.file -codec:a aac -codec:v libx264  output.mp4
    echo

    echo "* png to webm"
    echo ffmpeg -i input%04d.png output.webm
    echo
}


function notes-input {
    echo /usr/share/X11/locale/en_US.UTF-8/Compose
}


function notes-ntfs {
    echo '* mount failure ($MFTMirr does not match $MFT)'
    echo sudo ntfsfix /dev/sdX1 " # basic repair (then mount normally)"
    echo sudo mount --types ntfs3 --options ro,force /dev/sdX1 /mnt " # read-only recovery bypass"
}


function notes-pacman {
    echo "pacman --sync|-S --clean|-c --clean|-c  # clean cache"
    echo "pacman --query|-Q --foreign|-m  # helpful to find aur packages"
}


function notes-qemu {
    echo "* qemu-img"
    echo qemu-img create --format raw disk.img 5G
    echo mkfs.ext4 disk.img " # quick data drive (no partition / no losetup)"
    echo

    echo "** partition & format"
    echo sudo losetup --find --partscan --show disk.img " # attach loop device"
    echo sudo parted --script /dev/loop0 mklabel gpt
    echo sudo parted --script /dev/loop0 mkpart primary 0% 100%
    echo sudo mkfs.ext4 /dev/loop0p1
    echo sudo losetup --detach /dev/loop0 " # detach loop device"
    echo

    echo "* qemu-nbd"
    echo sudo modprobe nbd max_part=8
    echo sudo qemu-nbd --connect /dev/nbd0 disk.img " # add --format raw for raw .img"
    echo sudo qemu-nbd --disconnect /dev/nbd0
}


function notes-ssh {
    echo "ssh -ND <port> <host>  # create SOCK5 tunnel on localhost:<port>"
    echo "ssh -N -L [local-port]:localhost:[remote-port] fqdn.com  # reverse tunnel"
}


function notes-wifi {
    echo "* wifi-qr"
    echo nmcli dev wifi show-password
    echo qrencode -t ANSI "WIFI:S:SSID;T:{WPA|WEP};P:PASSWORD;;"
}


function notes-x2x {
    echo "echo 'X11Forwarding yes' > /etc/ssh/ssh_config.d/X11Forward "
    echo " west north east"
    echo "    ←   ↑   →   "
    echo "ssh [username]@[hostname] -Y x2x -to :0 -east"
}
