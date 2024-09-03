# SPDX-License-Identifier: GPL-2.0-only
#!/usr/bin/sh

cm "$@"
if [ $? -ne 0 ]; then
	exit
fi

cm status /workspace > /dev/null 2>&1
if [ $? -eq 0 ]; then
	if [ -z "$HOST_USER_ID" ] || [ -z "$HOST_GROUP_ID" ]; then
		echo "err: HOST_USER_ID or HOST_GROUP_ID is not set"
		exit 1
	fi
	if [ "$HOST_USER_ID" -eq 0 ] || [ "$HOST_GROUP_ID" -eq 0 ]; then
		echo "err: cannot be executed with root privileges"
		exit 1
	fi
	chown -R "$HOST_USER_ID":"$HOST_GROUP_ID" /workspace
fi
