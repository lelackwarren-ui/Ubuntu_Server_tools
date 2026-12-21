#!/bin/bash

set -u

show_menu() {
    clear

    echo "=========================================="
    echo "       W-TECH PROCESS MANAGER"
    echo "=========================================="
    echo
    echo "1. Top processes by CPU"
    echo "2. Top processes by RAM"
    echo "3. All running processes"
    echo "4. Search a process"
    echo "5. Return"
    echo
}

while true; do
    show_menu
    read -rp "Choose an option: " choice

    case "$choice" in
        1)
            ps aux --sort=-%cpu | head -n 11
            ;;
        2)
            ps aux --sort=-%mem | head -n 11
            ;;
        3)
            ps aux
            ;;
        4)
            read -rp "Process name: " name
            pgrep -a -i -- "$name" || echo "Process not found."
            ;;
        5)
            exit 0
            ;;
        *)
            echo "Invalid option."
            ;;
    esac

    echo
    read -rp "Press Enter to continue..."
done