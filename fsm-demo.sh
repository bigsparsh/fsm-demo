#!/bin/sh
printf '\033c\033]0;%s\a' fsm-demo
base_path="$(dirname "$(realpath "$0")")"
"$base_path/fsm-demo.x86_64" "$@"
