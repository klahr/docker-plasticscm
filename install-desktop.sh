#!/bin/bash

set -e

error() {
  echo "err: $1" >&2
  exit 1
}

echo -n "Enter absolute workspace directory path: "
read WORKSPACE

if [ ! -d "$WORKSPACE" ]; then
	echo "err: $WORKSPACE is not a valid directory"
	exit 1
fi

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

DESKTOP_FILE_SOURCE="$SCRIPT_DIR/desktop/plasticgui.desktop"
DESKTOP_FILE_DEST="/usr/share/applications/plasticgui.desktop"

REPO_PATH_ESCAPED=$(printf '%s\n' "$SCRIPT_DIR" | sed 's/[&/\]/\\&/g')
sed "s|\${REPO_PATH}|$REPO_PATH_ESCAPED|g" "$DESKTOP_FILE_SOURCE" | sudo tee "$DESKTOP_FILE_DEST" > /dev/null
sed "s|\${WORKSPACE}|$WORKSPACE|g" "$DESKTOP_FILE_DEST" | sudo tee "$DESKTOP_FILE_DEST" > /dev/null

sudo chmod 644 "$DESKTOP_FILE_DEST"
sudo update-desktop-database /usr/share/applications/
