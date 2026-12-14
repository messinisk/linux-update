#!/usr/bin/env bash

METRICS_DIR="${HOME}/.local/share/linux-update/metrics"
METRICS_FILE="${METRICS_DIR}/metrics.jsonl"

metrics_init() {

    mkdir -p "$METRICS_DIR"

    touch "$METRICS_FILE"
}

record_metric() {

    local command="$1"
    local result="$2"
    # shellcheck disable=SC2034
    local reason="${3:-none}"

    local timestamp
    timestamp=$(date -u +"%Y-%m-%dT%H:%M:%SZ")

    metrics_init

    printf '%s\n' \
    "{\"timestamp\":\"${timestamp}\",\"distribution\":\"${DISTRO_ID}\",\"package_manager\":\"${PACKAGE_MANAGER}\",\"linux_update_version\":\"${VERSION}\",\"command\":\"${command}\",\"result\":\"${result}\"}" \
    >> "$METRICS_FILE"
}

metrics_count() {

    metrics_init

    wc -l < "$METRICS_FILE"
}


metrics_status() {

    metrics_init

    echo
    echo "Metrics Status"
    echo

    echo "Metrics file: $METRICS_FILE"
    echo "Stored events: $(metrics_count)"
}

metrics_view() {

    metrics_init

    echo
    echo "Metrics Events"
    echo

    cat "$METRICS_FILE"
}

clear_metrics() {

    metrics_init

    : > "$METRICS_FILE"

    echo
    echo "Metrics cleared"
}