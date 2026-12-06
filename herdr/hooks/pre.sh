#!/bin/sh

macos() {
    brew install herdr
}

linux() {
    MACHINE_TYPE="$(uname -m)"
    case $MACHINE_TYPE in
        amd64 | x86_64 | x64)
            ARCH="x86_64"
            ;;
        aarch64 | arm64)
            ARCH="aarch64"
            ;;
        *)
            echo "Unknown machine type: $MACHINE_TYPE"
            exit 1
            ;;
    esac

    LATEST_VERSION=$(github_latest_tag "herdrdev/herdr")
    VERSION=${TARGET_VERSION:=$LATEST_VERSION}

    # release assets are plain static binaries, e.g. herdr-linux-x86_64
    FILENAME="herdr-linux-${ARCH}"
    curl -sfLo "${FILENAME}" "https://github.com/herdrdev/herdr/releases/download/v${VERSION}/${FILENAME}"

    install -m 0755 "${FILENAME}" "${CAIFS_INSTALL_DIR}"/bin/herdr
    caifs_install
}
