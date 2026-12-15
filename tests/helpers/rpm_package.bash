get_rpm_file() {

    local VERSION
    VERSION=$(<version.txt)

    if [ ! -f /tmp/linux-update-rpm.path ]
    then

        bash packaging/scripts/build-rpm.sh >/dev/null

        find "dist/v${VERSION}" \
            -name "*.rpm" \
            | head -n1 \
            > /tmp/linux-update-rpm.path
    fi

    cat /tmp/linux-update-rpm.path
}