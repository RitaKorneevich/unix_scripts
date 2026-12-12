#!/bin/bash

VERBOSE=0
DRYRUN=0
DAYS=""
DIRS=()
DDASH=0

for arg in "$@"; do
	if [ "$DDASH" -eq 1 ]; then
		DIRS+=("$arg")
	elif [ "$arg" == "--" ]; then
		DDASH=1
	elif [ "$arg" == "-v" ]; then
		VERBOSE=1
	elif [ "$arg" == "-d" ]; then
		DRYRUN=1
	elif [[ "$arg" == -* ]]; then
		echo "Error: Unknown options $arg" >&2
	exit 1
	else
		if [ -z "$DAYS" ]; then
			DAYS="$arg"
		else
			DIRS+=("$arg")
		fi
	fi
done

if [ -z "$DAYS" ]; then
	echo "Error: Days parameter missing" >&2
	exit 1
fi

for dir in "${DIRS[@]}"; do
	if [ ! -d "$dir" ]; then
		continue
	fi
	find "$dir" -type f -mtime +"$DAYS" -print0 | while IFS= read -r -d '' file; do
		if [ "$DRYRUN" -eq 1 ] || [ "$VERBOSE" -eq 1 ]; then
			echo "$file"
		fi
		if [ "$DRYRUN" -eq 0 ]; then
			rm -f "$file"
		fi
	done
done 
