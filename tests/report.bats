#!/usr/bin/env bats
# tests/report.bats

setup() {

    export HOME="$BATS_TEST_TMPDIR"

    source src/metrics/metrics.sh
    source src/metrics/report.sh
}

@test "report shows total events" {

    record_metric "update" "success"
    record_metric "verify" "failure"

    run generate_report

    [ "$status" -eq 0 ]

    echo "$output" | grep "Total Events: 2"
}

@test "report shows successful command" {

    record_metric "update" "success"

    run generate_report

    [ "$status" -eq 0 ]

    echo "$output" | grep "update"
    echo "$output" | grep "success: 1"
}

@test "report shows failed command" {

    record_metric "verify" "failure"

    run generate_report

    [ "$status" -eq 0 ]

    echo "$output" | grep "verify"
    echo "$output" | grep "failure: 1"
}