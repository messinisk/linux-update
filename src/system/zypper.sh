#!/usr/bin/env bash
# shellcheck disable=SC1091


info_zypper() {

    while true
    do

        show_package_menu "ZYPPER Operations"

        case "$MENU_SELECTION" in

            1) update_zypper ;;
            2) upgrade_zypper ;;
            3) autoremove_zypper ;;
            4) clean_zypper ;;
            5) break ;;

        esac

    done
}


update_zypper() {
    if sudo zypper refresh
    then
        collect_success_metric "refresh"
    else
        collect_failure_metric "refresh"
        return 1
    fi
}

upgrade_zypper() {
    if sudo zypper update -y
    then
        collect_success_metric "update"
    else
        collect_failure_metric "update"
        return 1
    fi
}

autoremove_zypper() {
    if sudo zypper packages --orphaned
    then
        collect_success_metric "autoremove"
    else
        collect_failure_metric "autoremove"
        return 1
    fi
}

clean_zypper() {
    sudo zypper clean --all
    if sudo zypper clean --all
    then
        collect_success_metric "clean"
    else
        collect_failure_metric "clean"
        return 1
    fi
}