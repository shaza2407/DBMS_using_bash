#!/usr/bin/env bash
# Table menu and table operations for the connected database.

table_menu() {
    CURRENT_DB="$1"
    local choice
    while true; do
        print_header "Database: $CURRENT_DB"
        echo "1) Create Table"
        echo "2) List Tables"
        echo "3) Drop Table"
        echo "4) Insert into Table"
        echo "5) Select From Table"
        echo "6) Delete From Table"
        echo "7) Update Row"
        echo "8) Back to Main Menu"
        read_input "Choose an option: " choice

        case "$choice" in
            1) create_table ;;
            2) list_tables ;;
            3) drop_table ;;
            4) insert_record ;;
            5) select_records ;;
            6) delete_records ;;
            7) update_record ;;
            8) return ;;
            *) print_error "Invalid option." ;;
        esac
    done
}

# Asks for an existing table. Sets TABLE_NAME and TABLE_DIR.
ask_existing_table() {
    read_input "Table name: " TABLE_NAME
    if ! is_valid_name "$TABLE_NAME" || ! table_exists "$TABLE_NAME"; then
        print_error "Table '$TABLE_NAME' does not exist."
        return 1
    fi
    TABLE_DIR="$DB_ROOT/$CURRENT_DB/$TABLE_NAME"
}

# Reads metadata into COL_COUNT, COL_NAMES, COL_TYPES and PK_INDEX (0-based).
load_metadata() {
    local key value pk="" i
    if [[ ! -f "$TABLE_DIR/data" ]]; then
        print_error "Data file of '$TABLE_NAME' is missing."
        return 1
    fi
    COL_COUNT=0; COL_NAMES=(); COL_TYPES=(); PK_INDEX=-1
    while IFS='=' read -r key value; do
        case "$key" in
            cols_count)  COL_COUNT="$value" ;;
            cols_names)  IFS=':' read -r -a COL_NAMES <<< "$value" ;;
            cols_types)  IFS=':' read -r -a COL_TYPES <<< "$value" ;;
            primary_key) pk="$value" ;;
        esac
    done < "$TABLE_DIR/metadata"

    for i in "${!COL_NAMES[@]}"; do
        [[ "${COL_NAMES[i]}" == "$pk" ]] && PK_INDEX=$i
    done
    if (( PK_INDEX < 0 )); then
        print_error "Metadata of '$TABLE_NAME' is damaged."
        return 1
    fi
}

create_table() {
    local name count i col type pk_choice
    local names=() types=()

    read_input "Table name: " name
    if ! is_valid_name "$name"; then
        print_error "Invalid name. Start with a letter; use letters, digits or _."
        return
    fi
    if table_exists "$name"; then
        print_error "Table '$name' already exists."
        return
    fi

    read_input "Number of columns (1-20): " count
    if ! [[ "$count" =~ ^([1-9]|1[0-9]|20)$ ]]; then
        print_error "Enter a number from 1 to 20."
        return
    fi

    for (( i = 0; i < count; i++ )); do
        while true; do
            read_input "Column $((i + 1)) name: " col
            if ! is_valid_name "$col"; then
                print_error "Invalid column name."
            elif [[ " ${names[*]} " == *" $col "* ]]; then
                print_error "Column '$col' is already used."
            else
                break
            fi
        done
        while true; do
            read_input "Column $((i + 1)) type (int/string): " type
            [[ "$type" == "int" || "$type" == "string" ]] && break
            print_error "Type must be int or string."
        done
        names+=("$col")
        types+=("$type")
    done

    for i in "${!names[@]}"; do
        echo "$((i + 1))) ${names[i]}"
    done
    while true; do
        read_input "Primary key column number: " pk_choice
        [[ "$pk_choice" =~ ^[1-9][0-9]?$ ]] && (( pk_choice <= count )) && break
        print_error "Choose a number from the list."
    done

    local dir="$DB_ROOT/$CURRENT_DB/$name"
    local IFS=':'   # "${array[*]}" now joins with ":"
    if mkdir "$dir" && touch "$dir/data" && printf '%s\n' \
        "table_name=$name" \
        "cols_count=$count" \
        "cols_names=${names[*]}" \
        "cols_types=${types[*]}" \
        "primary_key=${names[pk_choice - 1]}" > "$dir/metadata"
    then
        print_success "Table '$name' created."
    else
        print_error "Could not create table '$name'."
    fi
}

list_tables() {
    print_header "Tables"
    local dir found=0
    for dir in "$DB_ROOT/$CURRENT_DB"/*/; do
        [[ -d "$dir" ]] || continue
        basename "$dir"
        found=1
    done
    (( found )) || print_info "No tables yet."
}

drop_table() {
    ask_existing_table || return
    local answer
    read_input "Delete table '$TABLE_NAME' and its data? (y/N): " answer
    if [[ "$answer" != [yY] ]]; then
        print_info "Cancelled."
        return
    fi
    if rm -rf -- "${TABLE_DIR:?}"; then
        print_success "Table '$TABLE_NAME' dropped."
    else
        print_error "Could not drop '$TABLE_NAME'."
    fi
}
