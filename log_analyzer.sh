#!/bin/bash

LOG_FILE="sample.log"

show_header() {
    echo "=============================="
    echo " Failed Login Analyzer"
    echo "=============================="
}

check_file() {
    if [ ! -f "$LOG_FILE" ]
    then
        echo "Error: $LOG_FILE not found."
        exit 1
    fi
}

show_failed_count() {
    echo
    echo "Total failed login attempts:"

    grep "Failed password" "$LOG_FILE" | wc -l
}

show_ip_summary() {
    echo
    echo "Failed login attempts by IP:"
    echo

    grep "Failed password" "$LOG_FILE" \
    | cut -d' ' -f11 \
    | sort \
    | uniq -c \
    | sort -nr
}

show_top_offender() {
    echo
    echo "Top offender:"
    echo

    grep "Failed password" "$LOG_FILE" \
    | cut -d' ' -f11 \
    | sort \
    | uniq -c \
    | sort -nr \
    | head -1
}

main() {
    show_header
    check_file
    show_failed_count
    show_ip_summary
    show_top_offender
}

main
