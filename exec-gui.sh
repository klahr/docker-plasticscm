# SPDX-License-Identifier: GPL-2.0-only
#!/bin/sh

set -e

CONTAINER_UID=$(id -u ubuntu)
CONTAINER_GID=$(id -g ubuntu)

if [ "$CONTAINER_UID" != "$HOST_USER_ID" ] || [ "$CONTAINER_GID" != "$HOST_GROUP_ID" ]; then
    usermod -u "$HOST_USER_ID" ubuntu
    groupmod -g "$HOST_GROUP_ID" ubuntu
fi

gosu ubuntu plasticgui
