#!/bin/bash
FILE="/etc/passwd"
if [ "$1" == "-f" ]; then
	FILE="$2"
	shift 2
fi
USER=${1:-$(whoami)}
if [ ! -f "$FILE" ]; then
	echo "Error: File not found" >&2
	exit 2
fi
HOME_DIR=$(grep "^$USER:" "$FILE" | cut -d: -f6)
if [ -z "$HOME_DIR" ]; then
	echo "Error: User not found" >&2
	exit 1
fi
echo "$HOME_DIR"
exit 0
