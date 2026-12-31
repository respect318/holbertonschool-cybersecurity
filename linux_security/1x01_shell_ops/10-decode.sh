#!/bin/bash
grep "$2" "$1" | sed -n 's#.*cmd=\([A-Za-z0-9+/=]*\).*#\1#p' | base64 -d > "$3"
