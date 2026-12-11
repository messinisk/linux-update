#!/usr/bin/env bats

setup() {

    source src/ui/menu.sh
    source src/system/zypper.sh
}


@test "zypper does not use exit status dispatch" {

    run grep 'case "\$?"' src/system/zypper.sh

    [ "$status" -ne 0 ]
}

@test "zypper uses MENU_SELECTION dispatch" {

    run grep 'case "\$MENU_SELECTION"' src/system/zypper.sh

    [ "$status" -eq 0 ]
}
@test "zypper back option breaks menu loop" {

    run grep '5) break' src/system/zypper.sh

    [ "$status" -eq 0 ]
}
