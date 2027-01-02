#!/bin/sh

macos() {
    brew install pulumi
}

arch() {
    yay_install pulumi
}

linux() {
    MACHINE_TYPE="$(uname -m)"
    case $MACHINE_TYPE in
        amd64 | x86_64 | x64)
            ARCH="x64"
            ;;
        aarch64 | arm64)
            ARCH="arm64"
            ;;
        *)
            echo "Unknown machine type: $MACHINE_TYPE"
            exit 1
            ;;
    esac

    LATEST_VERSION=$(github_latest_tag "pulumi/pulumi")
    VERSION=${TARGET_VERSION:=$LATEST_VERSION}

    FILENAME="pulumi-v${VERSION}-linux-${ARCH}.tar.gz"
    CHECKSUMS="pulumi-${VERSION}-checksums.txt"
    BASE_URL="https://github.com/pulumi/pulumi/releases/download/v${VERSION}"

    echo "Fetching pulumi ${VERSION} (${FILENAME})"
    curl -sfOL "${BASE_URL}/${FILENAME}" || { echo "Failed to download ${FILENAME}"; exit 1; }
    curl -sfOL "${BASE_URL}/${CHECKSUMS}" || { echo "Failed to download ${CHECKSUMS}"; exit 1; }

    # Verify the archive against the published sha256 checksums
    grep " ${FILENAME}\$" "${CHECKSUMS}" | sha256sum -c - || { echo "Checksum verification failed for ${FILENAME}"; exit 1; }

    # The archive holds pulumi and its language plugins. pulumi finds the
    # plugins on PATH, so they all go into the same directory.
    tar -xzf "${FILENAME}"
    install -m 0755 pulumi/* "${CAIFS_INSTALL_DIR}/bin/"

    caifs_install
}
