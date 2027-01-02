#!/bin/bash
grep -i "$2" "$1" | awk '{print $4, $1}' | sed 's/\[//; s/]/,/' | sort -t',' -k2 > "$3"
