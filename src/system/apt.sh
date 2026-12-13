#!/usr/bin/env bash

###############################################################################
# Information
###############################################################################

info_apt() {

    while true
    do

        show_package_menu "APT Operations"

        case "$MENU_SELECTION" in

            1)
                update_apt
                ;;

            2)
                upgrade_apt
                ;;

            3)
                autoremove_apt
                ;;

            4)
                autoclean_apt
                ;;

            5)
                break
                ;;

        esac

    done
}

###############################################################################
# Update metadata
###############################################################################

update_apt() {

    if sudo apt update
    then
        collect_success_metric "update"
    else
        collect_failure_metric "update"
        return 1
    fi
    
}

###############################################################################
# Upgrade packages
###############################################################################

upgrade_apt() {

    if sudo apt full-upgrade
    then
        collect_success_metric "full-upgrade"
    else
        collect_failure_metric "full-upgrade"
        return 1
    fi
    
}

###############################################################################
# Remove unused dependencies
###############################################################################

autoremove_apt() {
    if sudo apt autoremove
    then
        collect_success_metric "autoremove"
    else
        collect_failure_metric "autoremove"
        return 1
    fi
    
}

###############################################################################
# Clean package cache
###############################################################################

autoclean_apt() {
    if sudo apt autoclean
    then
        collect_success_metric "autoclean"
    else
        collect_failure_metric "autoclean"
        return 1
    fi
    

}
