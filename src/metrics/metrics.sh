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

    local timestamp
    timestamp=$(date -u +"%Y-%m-%dT%H:%M:%SZ")

    metrics_init

    printf '%s\n' \
    "{\"timestamp\":\"${timestamp}\",\"command\":\"${command}\",\"result\":\"${result}\"}" \
    >> "$METRICS_FILE"
}

metrics_count() {

    metrics_init

    wc -l < "$METRICS_FILE"
}

metrics_status() {

    metrics_init

    printf 'Metrics file: %s\n' "$METRICS_FILE"
    printf 'Stored events: %s\n' "$(metrics_count)"
}