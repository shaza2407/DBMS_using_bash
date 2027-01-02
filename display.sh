#!/usr/bin/env bash
# All output and input helpers.

print_header()  { printf '\n===== %s =====\n' "$1"; }
print_success() { printf '\e[32m%s\e[0m\n' "$1"; }
print_error()   { printf '\e[31mError: %s\e[0m\n' "$1" >&2; }
print_info()    { printf '%s\n' "$1"; }

# Usage: read_input "Prompt: " variable_name
# Exits cleanly on Ctrl+D, so menu loops never spin forever.
read_input() {
    read -e -r -p "$1" "$2" || { echo; exit 0; }
}
