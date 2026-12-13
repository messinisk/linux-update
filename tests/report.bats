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

@test "report shows success count" {

    record_metric "update" "success"

    run generate_report

    [ "$status" -eq 0 ]

    echo "$output" | grep "Success: 1"
}

@test "report shows failure count" {

    record_metric "verify" "failure"

    run generate_report

    [ "$status" -eq 0 ]

    echo "$output" | grep "Failure: 1"
}