#!/usr/bin/env bats

setup() {

    export HOME="$BATS_TEST_TMPDIR"

    source src/metrics/metrics.sh
}

@test "metrics file is created" {

    metrics_init

    [ -f "$METRICS_FILE" ]
}

@test "record_metric stores one event" {

    record_metric "update" "success"

    [ -f "$METRICS_FILE" ]

    run wc -l "$METRICS_FILE"

    [ "$status" -eq 0 ]

    echo "$output" | grep "^1 "
}

@test "stored metric contains command" {

    record_metric "verify" "success"

    run cat "$METRICS_FILE"

    [ "$status" -eq 0 ]

    echo "$output" | grep '"command":"verify"'
}

@test "stored metric contains result" {

    record_metric "upgrade" "failure"

    run cat "$METRICS_FILE"

    [ "$status" -eq 0 ]

    echo "$output" | grep '"result":"failure"'
}

@test "metrics_count returns number of events" {

    record_metric "update" "success"
    record_metric "verify" "success"

    run metrics_count

    [ "$status" -eq 0 ]
    [ "$output" = "2" ]
}