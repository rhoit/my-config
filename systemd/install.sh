#!/usr/bin/bash

set -o errexit -o nounset -o pipefail

PATH_self=$(realpath "${BASH_SOURCE[0]}")
PATH_wd=$(dirname "$PATH_self")
cd "$PATH_wd" || exit 1

install --directory /etc/systemd/system/getty@tty1.service.d/
install --mode=644 noclear.conf /etc/systemd/system/getty@tty1.service.d/noclear.conf
