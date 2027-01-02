#!/usr/bin/env bash
# Input checks.

# A name starts with a letter, then letters, digits or _ (max 64 chars).
# This blocks empty names, spaces, "/", "." and "..".
is_valid_name() {
    [[ "$1" =~ ^[a-zA-Z][a-zA-Z0-9_]{0,63}$ ]]
}

database_exists() {
    [[ -d "$DB_ROOT/$1" ]]
}

table_exists() {
    [[ -d "$DB_ROOT/$CURRENT_DB/$1" ]]
}

# Checks a value against a type (int|string) and puts it in CLEAN_VALUE.
# Empty values and ":" (our field separator) are rejected.
validate_value() {
    local value="$1" type="$2"
    if [[ -z "$value" ]]; then
        print_error "Value cannot be empty."
        return 1
    fi
    if [[ "$value" == *:* ]]; then
        print_error "Value cannot contain ':'."
        return 1
    fi
    if [[ "$value" == *[[:cntrl:]]* ]]; then
        print_error "Value cannot contain control characters."
        return 1
    fi
    if [[ "$type" == "int" ]]; then
        if ! [[ "$value" =~ ^(-?)0*([0-9]+)$ ]]; then
            print_error "Value must be an integer."
            return 1
        fi
        # store 007 as 7, so it can't pass as a different primary key
        value="${BASH_REMATCH[1]}${BASH_REMATCH[2]}"
        [[ "$value" == "-0" ]] && value=0
    fi
    CLEAN_VALUE="$value"
}
