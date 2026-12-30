#!/usr/bin/env bash
# Insert, select, delete and update records.
# The data file holds one record per line, fields separated by ":".

# Shows the columns and reads a choice. Sets COL_INDEX (0-based).
ask_column() {
    local i choice
    for i in "${!COL_NAMES[@]}"; do
        echo "$((i + 1))) ${COL_NAMES[i]} (${COL_TYPES[i]})"
    done
    read_input "$1" choice
    if ! [[ "$choice" =~ ^[1-9][0-9]?$ ]] || (( choice > COL_COUNT )); then
        print_error "Invalid column number."
        return 1
    fi
    COL_INDEX=$((choice - 1))
}

# Asks for "column = value". Sets COL_INDEX and CLEAN_VALUE.
ask_condition() {
    ask_column "Condition column number: " || return 1
    local value
    read_input "Where ${COL_NAMES[COL_INDEX]} = " value
    validate_value "$value" "${COL_TYPES[COL_INDEX]}"
}

# True if a row has this value in this column (0-based).
# The value goes through ENVIRON so awk keeps backslashes as they are.
value_exists() {
    V="$2" awk -F: -v c="$(($1 + 1))" \
        '($c "") == ENVIRON["V"] { found = 1 } END { exit !found }' "$TABLE_DIR/data"
}

# Prints the header and then the rows read from stdin, in aligned columns.
show_rows() {
    local IFS=':'
    { echo "${COL_NAMES[*]}"; cat; } | awk -F: '
        { for (i = 1; i <= NF; i++) printf "%-15s ", $i; print "" }
        NR > 1 { n++ }
        END { printf "(%d row(s))\n", n }'
}

insert_record() {
    ask_existing_table || return
    load_metadata || return

    local i value row=()
    for i in "${!COL_NAMES[@]}"; do
        read_input "${COL_NAMES[i]} (${COL_TYPES[i]}): " value
        validate_value "$value" "${COL_TYPES[i]}" || return
        if (( i == PK_INDEX )) && value_exists "$i" "$CLEAN_VALUE"; then
            print_error "Primary key '$CLEAN_VALUE' already exists."
            return
        fi
        row+=("$CLEAN_VALUE")
    done

    local IFS=':'
    if printf '%s\n' "${row[*]}" >> "$TABLE_DIR/data"; then
        print_success "Row inserted."
    else
        print_error "Could not insert the row."
    fi
}

select_records() {
    ask_existing_table || return
    load_metadata || return

    local choice
    echo "1) All rows"
    echo "2) Rows matching a condition"
    read_input "Choose an option: " choice
    case "$choice" in
        1) show_rows < "$TABLE_DIR/data" ;;
        2)
            ask_condition || return
            V="$CLEAN_VALUE" awk -F: -v c="$((COL_INDEX + 1))" \
                '($c "") == ENVIRON["V"]' "$TABLE_DIR/data" | show_rows
            ;;
        *) print_error "Invalid option." ;;
    esac
}

# Deletes the one row that has the given primary key.
delete_records() {
    ask_existing_table || return
    load_metadata || return

    local value key answer
    read_input "Primary key (${COL_NAMES[PK_INDEX]}) of the row: " value
    validate_value "$value" "${COL_TYPES[PK_INDEX]}" || return
    key="$CLEAN_VALUE"
    if ! value_exists "$PK_INDEX" "$key"; then
        print_error "No row with that primary key."
        return
    fi

    read_input "Delete this row? (y/N): " answer
    if [[ "$answer" != [yY] ]]; then
        print_info "Cancelled."
        return
    fi

    # Write the rows we keep to a temp file, then replace the data file
    if K="$key" awk -F: -v p="$((PK_INDEX + 1))" \
        '($p "") != ENVIRON["K"]' "$TABLE_DIR/data" > "$TABLE_DIR/data.tmp" &&
        mv "$TABLE_DIR/data.tmp" "$TABLE_DIR/data"
    then
        print_success "Row deleted."
    else
        print_error "Could not delete the row."
    fi
}

# Updates one column of the row that has the given primary key.
update_record() {
    ask_existing_table || return
    load_metadata || return

    local value key
    read_input "Primary key (${COL_NAMES[PK_INDEX]}) of the row: " value
    validate_value "$value" "${COL_TYPES[PK_INDEX]}" || return
    key="$CLEAN_VALUE"
    if ! value_exists "$PK_INDEX" "$key"; then
        print_error "No row with that primary key."
        return
    fi

    ask_column "Column number to update: " || return
    read_input "New value: " value
    validate_value "$value" "${COL_TYPES[COL_INDEX]}" || return
    if (( COL_INDEX == PK_INDEX )) && [[ "$CLEAN_VALUE" != "$key" ]] &&
        value_exists "$PK_INDEX" "$CLEAN_VALUE"; then
        print_error "Primary key '$CLEAN_VALUE' already exists."
        return
    fi

    if K="$key" V="$CLEAN_VALUE" awk -F: -v OFS=: \
        -v p="$((PK_INDEX + 1))" -v c="$((COL_INDEX + 1))" \
        '($p "") == ENVIRON["K"] { $c = ENVIRON["V"] } { print }' \
        "$TABLE_DIR/data" > "$TABLE_DIR/data.tmp" &&
        mv "$TABLE_DIR/data.tmp" "$TABLE_DIR/data"
    then
        print_success "Row updated."
    else
        print_error "Could not update."
    fi
}
