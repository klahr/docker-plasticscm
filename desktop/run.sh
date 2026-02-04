#!/bin/sh
# SPDX-License-Identifier: GPL-2.0-only

xhost +local:docker

WORKSPACE="$1"

echo "$WORKSPACE"

docker run --rm \
    -e DISPLAY=$DISPLAY \
    -e HOST_USER_ID=$(id -u) \
    -e "HOST_GROUP_ID=$(id -g)" \
    -v /tmp/.X11-unix:/tmp/.X11-unix \
    -v ~/.plastic4:/home/ubuntu/.plastic4 \
    -v "$WORKSPACE":/home/ubuntu/wkspaces \
    plasticscm /usr/bin/sh /exec-gui.sh

xhost -local:docker
