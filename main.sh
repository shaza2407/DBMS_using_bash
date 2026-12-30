#!/usr/bin/env bash
# Entry point: loads the modules and runs the Main Menu.

export LC_ALL=C   # makes [a-zA-Z] mean ASCII letters only

# Move into the project folder, so every relative path starts from here
cd "$(dirname "$0")" || exit 1

DB_ROOT="databases"

source ./display.sh
source ./validation.sh
source ./record_manager.sh
source ./table_manager.sh
source ./database_manager.sh

main() {
    mkdir -p "$DB_ROOT" || { print_error "Cannot create $DB_ROOT"; exit 1; }

    local choice
    while true; do
        print_header "Main Menu"
        echo "1) Create Database"
        echo "2) List Databases"
        echo "3) Connect To Database"
        echo "4) Drop Database"
        echo "5) Exit"
        read_input "Choose an option: " choice

        case "$choice" in
            1) create_database ;;
            2) list_databases ;;
            3) connect_database ;;
            4) drop_database ;;
            5) print_info "Goodbye!"; exit 0 ;;
            *) print_error "Invalid option." ;;
        esac
    done
}

main
