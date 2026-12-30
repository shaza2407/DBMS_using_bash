#!/usr/bin/env bash
# Create, list, connect to and drop databases.

# Asks for a name and validates it. The result goes in DB_NAME.
ask_database_name() {
    read_input "Database name: " DB_NAME
    if ! is_valid_name "$DB_NAME"; then
        print_error "Invalid name. Start with a letter or _; use letters, digits or _."
        return 1
    fi
}

create_database() {
    ask_database_name || return
    if database_exists "$DB_NAME"; then
        print_error "Database '$DB_NAME' already exists."
        return
    fi
    if mkdir "$DB_ROOT/$DB_NAME"; then
        print_success "Database '$DB_NAME' created."
    else
        print_error "Could not create '$DB_NAME'."
    fi
}

list_databases() {
    print_header "Databases"
    local dir found=0
    for dir in "$DB_ROOT"/*/; do
        [[ -d "$dir" ]] || continue   # no match: the pattern stays as text
        basename "$dir"
        found=1
    done
    (( found )) || print_info "No databases yet."
}

connect_database() {
    ask_database_name || return
    if ! database_exists "$DB_NAME"; then
        print_error "Database '$DB_NAME' does not exist."
        return
    fi
    table_menu "$DB_NAME"
}

drop_database() {
    ask_database_name || return
    if ! database_exists "$DB_NAME"; then
        print_error "Database '$DB_NAME' does not exist."
        return
    fi

    local answer
    read_input "Delete '$DB_NAME' and all its tables? (y/N): " answer
    if [[ "$answer" != [yY] ]]; then
        print_info "Cancelled."
        return
    fi

    # ${var:?} aborts if a variable is empty, so rm never targets "/"
    if rm -rf -- "${DB_ROOT:?}/${DB_NAME:?}"; then
        print_success "Database '$DB_NAME' dropped."
    else
        print_error "Could not drop '$DB_NAME'."
    fi
}
