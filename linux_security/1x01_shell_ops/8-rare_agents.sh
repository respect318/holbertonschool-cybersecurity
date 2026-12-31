#!/bin/bash
awk -F'"' '{c[$6]++} END{for(u in c) if(c[u]<10) print u}' "$1" | sort
