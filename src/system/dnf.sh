#!/usr/bin/env bash


info_dnf() {

    while true
    do

        show_package_menu "DNF Operations"

        case "$MENU_SELECTION" in

            1) update_dnf ;;
            2) upgrade_dnf ;;
            3) autoremove_dnf ;;
            4) clean_dnf ;;
            5) break ;;

        esac

    done
}

update_dnf() {
    if sudo dnf update
    then
        collect_success_metric "update"
    else
        collect_failure_metric "update"
        return 1
    fi
}

upgrade_dnf() {
    if sudo dnf upgrade -y
    then
        collect_success_metric "upgrade"
    else
        collect_failure_metric "upgrade"
        return 1
    fi
}

autoremove_dnf() {
    if sudo dnf autoremove -y
    then
        collect_success_metric "autoremove"
    else
        collect_failure_metric "autoremove"
        return 1
    fi
}

clean_dnf() {
    if sudo dnf clean all
    then
        collect_success_metric "clean all"
    else
        collect_failure_metric "clean all"
        return 1
    fi
}
