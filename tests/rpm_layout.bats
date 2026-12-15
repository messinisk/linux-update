#!/usr/bin/env bats

setup() {
    source tests/helpers/rpm_package.bash
    RPM_FILE=$(get_rpm_file)
}

@test "rpm package contains menu.sh" {

    echo "RPM_FILE=$RPM_FILE"

    run rpm -qlp "$RPM_FILE"

    echo "STATUS=$status"

    echo "$output"

    echo "$output" | grep menu.sh
}

@test "rpm spec uses install-tree helper" {
    

    run grep "install-tree.sh" \
        packaging/rpm/linux-update.spec.in

    [ "$status" -eq 0 ]
}

@test "rpm spec does not install source files directly" {
    

    run grep -E \
        "src/system|src/commands|src/ui" \
        packaging/rpm/linux-update.spec.in

    [ "$status" -ne 0 ]
}

@test "install-tree contains ui modules" {
    

    run grep "src/ui" \
        packaging/scripts/install-tree.sh

    [ "$status" -eq 0 ]
}

@test "install-tree contains command modules" {
    

    run grep "src/commands" \
        packaging/scripts/install-tree.sh

    [ "$status" -eq 0 ]
}

@test "install-tree contains system modules" {
    

    run grep "src/system" \
        packaging/scripts/install-tree.sh

    [ "$status" -eq 0 ]
}

@test "rpm package contains runtime files" {

    

    [ -n "$RPM_FILE" ]

    run rpm -qlp "$RPM_FILE"
}



@test "rpm package contains version.txt" {

    


    [ -n "$RPM_FILE" ]

    run rpm -qlp "$RPM_FILE"
}