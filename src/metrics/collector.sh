#!/usr/bin/env bash


collect_command_metric() {

    local command="$1"
    local result="$2"

    record_metric "$command" "$result"
}

collect_success_metric() {

    local command="$1"

    collect_command_metric "$command" "success"
}

collect_failure_metric() {

    local command="$1"
    local reason="${2:-unknown}"

    record_metric \
        "$command" \
        "failure" \
        "$reason"
}
collect_operation_result() {

    local command="$1"
    local status="$2"

    if [ "$status" -eq 0 ]
    then
        collect_success_metric "$command"
    else
        collect_failure_metric "$command"
    fi
}