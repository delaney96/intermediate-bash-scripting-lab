#!/bin/bash

timestamp() {
    date +"%Y-%m-%d %H:%M:%S"
}


show_help(){
    echo "Usage: $0 [-h | --help]"
    echo "This script provides a menu to display system information."
    echo "Options:"
    echo "  -h, --help    Show this help message and exit"
}

if [["$1" == "-h" || "$1" == "--help" ]]; then
    show_help
    exit 0
fi


display_menu() {
    clear
    echo "--- Intermediate Bash Scripting Lab ---"
    echo "Welcome, select one of the following options using the number keys:
__________________________    
| 1: Show System Info     |
| 2: Show Disk Usage      | 
| 3: Show Current Users   |
| 4: Show Top Proccesses  |
| 5: Exit                 |
--------------------------"
}

while true; do
    display_menu
    read -p "Enter your choice: " choice

case $choice in
    1)
        echo "--- System Info (at $(timestamp)) ---"
        uname -a
        hostnamectl
        echo "System Uptime:"
        uptime
        ;;
    2)
        echo "--- Disk Usage (at $(timestamp)) ---"
        df -h
        ;;
    3)
        echo "--- Current Users and Processes (at $(timestamp)) ---"
        who
        echo "--- Running Applications ---"
        ps aux
        ;;
    4)
        echo "--- Top Processes (at $(timestamp)) ---"
        top -n 1 | head -n 12
        ;;
    5)
        echo "Exiting..."
        exit 0
        ;;
    "-h" | "--help")
        show_help
        ;;
    *)
        echo "Invalid choice. Please enter a number between 1 and 4."
        ;;
esac

if [[ "$choice" != "4" ]]; then
    read -p "Press Enter to continue..."
fi
done
