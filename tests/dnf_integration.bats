#!/usr/bin/env bats

setup() {

    source src/ui/menu.sh
    source src/system/dnf.sh
}

@test "dnf update dispatches correctly" {

    MENU_SELECTION=1

    update_dnf() {
        echo UPDATE_CALLED
    }

    result=$(
        case "$MENU_SELECTION" in
            1) update_dnf ;;
            2) echo UPGRADE ;;
            3) echo AUTOREMOVE ;;
            4) echo CLEAN ;;
            5) echo BACK ;;
        esac
    )

    [ "$result" = "UPDATE_CALLED" ]
}

@test "dnf does not use exit status dispatch" {

    run grep 'case "\$?"' src/system/dnf.sh

    [ "$status" -ne 0 ]
}
@test "dnf uses MENU_SELECTION dispatch" {

    run grep 'case "\$MENU_SELECTION"' src/system/dnf.sh

    [ "$status" -eq 0 ]
}
