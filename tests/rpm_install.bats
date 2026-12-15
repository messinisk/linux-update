#!/usr/bin/env bats

setup() {
    source tests/helpers/rpm_package.bash
    RPM_FILE=$(get_rpm_file)
}

@test "rpm package contains executable" {
    [ -n "$RPM_FILE" ]

    run rpm -qlp "$RPM_FILE"

    [ "$status" -eq 0 ]

    echo "$output" | grep "/usr/bin/linux-update"
}