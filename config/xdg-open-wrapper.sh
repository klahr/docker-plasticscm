#!/bin/sh
# SPDX-License-Identifier: GPL-2.0-only
# Wrapper for xdg-open to force all files to open in vim

# If argument is a file, open it with vim in xterm
if [ -f "$1" ]; then
    exec xterm -e vim "$1"
else
    # For URLs or directories, use the real xdg-open
    exec /usr/bin/xdg-open.real "$@"
fi
