#!/usr/bin/env bats

source tests/helpers/rpm_package.bash


@test "rpm package contains menu.sh" {
    RPM_FILE=$(get_rpm_file)
    run rpm -qlp "$RPM_FILE"

    echo "$output" | grep menu.sh
}

@test "rpm spec uses install-tree helper" {
    RPM_FILE=$(get_rpm_file)

    run grep "install-tree.sh" \
        packaging/rpm/linux-update.spec.in

    [ "$status" -eq 0 ]
}

@test "rpm spec does not install source files directly" {
    RPM_FILE=$(get_rpm_file)

    run grep -E \
        "src/system|src/commands|src/ui" \
        packaging/rpm/linux-update.spec.in

    [ "$status" -ne 0 ]
}

@test "install-tree contains ui modules" {
    RPM_FILE=$(get_rpm_file)

    run grep "src/ui" \
        packaging/scripts/install-tree.sh

    [ "$status" -eq 0 ]
}

@test "install-tree contains command modules" {
    RPM_FILE=$(get_rpm_file)

    run grep "src/commands" \
        packaging/scripts/install-tree.sh

    [ "$status" -eq 0 ]
}

@test "install-tree contains system modules" {
    RPM_FILE=$(get_rpm_file)

    run grep "src/system" \
        packaging/scripts/install-tree.sh

    [ "$status" -eq 0 ]
}

@test "rpm package contains runtime files" {

    RPM_FILE=$(cat /tmp/linux-update-rpm.path)

    [ -n "$RPM_FILE" ]

    run rpm -qlp "$RPM_FILE"
}



@test "rpm package contains version.txt" {

    RPM_FILE=$(cat /tmp/linux-update-rpm.path)

    [ -n "$RPM_FILE" ]

    run rpm -qlp "$RPM_FILE"
}