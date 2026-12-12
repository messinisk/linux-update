#!/usr/bin/env bats

@test "rpm package contains executable" {
    source tests/helpers/rpm_package.bash

    RPM_FILE=$(get_rpm_file)


    [ -n "$RPM_FILE" ]

    run rpm -qlp "$RPM_FILE"

    [ "$status" -eq 0 ]

    echo "$output" | grep "/usr/bin/linux-update"
}