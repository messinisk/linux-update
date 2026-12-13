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

    collect_command_metric "$command" "failure"
}