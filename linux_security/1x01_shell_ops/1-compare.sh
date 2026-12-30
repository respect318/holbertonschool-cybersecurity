#!/bin/bash
cut -d: -f1 "$1" > /tmp/a; cut -d: -f1 "$1" | sort > /tmp/b; diff /tmp/a /tmp/b; rm -f /tmp/a /tmp/b
