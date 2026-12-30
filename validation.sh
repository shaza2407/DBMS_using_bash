#!/usr/bin/env bash
# Input checks.

# A name starts with a letter, then letters, digits or _ (max 64 chars).
# This blocks empty names, spaces, "/", "." and "..".
is_valid_name() {
    [[ "$1" =~ ^[a-zA-Z_][a-zA-Z0-9_]{0,63}$ ]]
}

database_exists() {
    [[ -d "$DB_ROOT/$1" ]]
}
