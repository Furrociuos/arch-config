#!/bin/env bash

TARGET_USER="${SUDO_USER:-$USER}"
USER_HOME=$(getent passwd "$TARGET_USER" | cut -d: -f6)

sudo cp -r --no-preserve=ownership "$USER_HOME/.config/dcli/modules/system/etc/." /etc
sudo cp -r --no-preserve=ownership "$USER_HOME/.config/dcli/modules/system/usr/." /usr
