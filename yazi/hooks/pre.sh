#!/bin/sh

macos() {
    brew install yazi
}

arch() {
    yay_install yazi
}

linux() {
    has_or_exit unzip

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

    # yazi reads the file type with file(1), and shows no previews without it
    if ! command -v file > /dev/null 2>&1; then
        log_warn "yazi needs the 'file' command. Install the 'file' package"
    fi

    LATEST_VERSION=$(github_latest_tag "sxyazi/yazi")
    VERSION=${TARGET_VERSION:=$LATEST_VERSION}

    # The musl build is static, so it does not depend on the glibc of the system
    NAME="yazi-${ARCH}-unknown-linux-musl"

    echo "Fetching yazi ${VERSION} (${NAME}.zip)"
    curl -sfOL "https://github.com/sxyazi/yazi/releases/download/v${VERSION}/${NAME}.zip" \
        || { echo "Failed to download ${NAME}.zip"; exit 1; }

    unzip -q -o "${NAME}.zip"
    install -m 0755 "${NAME}/yazi" "${NAME}/ya" "${CAIFS_INSTALL_DIR}/bin/"

    caifs_install
}
