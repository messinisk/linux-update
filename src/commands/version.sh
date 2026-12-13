#!/usr/bin/env bash
show_version() {

    echo
    echo "Current version: $VERSION"
    if $VERSION
    then
        collect_success_metric "$VERSION"
    else
        collect_failure_metric "$VERSION"
    fi


}