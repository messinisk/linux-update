#!/usr/bin/env bash


generate_report() {

    metrics_init

    local total
    local success
    local failure

    total=$(metrics_count)

    success=$(
        grep -c '"result":"success"' \
        "$METRICS_FILE" 2>/dev/null || true
    )

    failure=$(
        grep -c '"result":"failure"' \
        "$METRICS_FILE" 2>/dev/null || true
    )

    cat <<EOF
Metrics Report

Total Events: $total
Success: $success
Failure: $failure
EOF
}