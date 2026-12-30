#!/usr/bin/env bash
# Table operations for the connected database.

table_menu() {
    local db_name="$1" choice
    while true; do
        print_header "Database: $db_name"
        echo "1) Back to Main Menu"
        read_input "Choose an option: " choice

        case "$choice" in
            1) return ;;
            *) print_error "Invalid option." ;;
        esac
    done
}
