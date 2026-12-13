#!/usr/bin/env bats

setup() {

    export HOME="$BATS_TEST_TMPDIR"

    source src/metrics/metrics.sh
    source src/metrics/collector.sh
}

@test "collect_success_metric creates success event" {

    collect_success_metric "update"

    run cat "$METRICS_FILE"

    [ "$status" -eq 0 ]

    echo "$output" | grep '"command":"update"'
    echo "$output" | grep '"result":"success"'
}

@test "collect_failure_metric creates failure event" {

    collect_failure_metric "verify"

    run cat "$METRICS_FILE"

    [ "$status" -eq 0 ]

    echo "$output" | grep '"command":"verify"'
    echo "$output" | grep '"result":"failure"'
}