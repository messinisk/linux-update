get_rpm_file() {

    VERSION=$(<version.txt)

    if [ ! -f "/tmp/linux-update-rpm.path" ]
    then

        bash packaging/scripts/build-rpm.sh

        find "dist/v${VERSION}" \
             -name "*.rpm" \
             | head -n1 \
             > /tmp/linux-update-rpm.path
    fi

    cat /tmp/linux-update-rpm.path
}