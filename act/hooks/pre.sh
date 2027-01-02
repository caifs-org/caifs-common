#!/bin/sh

macos() {
    brew install act
}

linux() {
    MACHINE_TYPE="$(uname -m)"
    case $MACHINE_TYPE in
        i386 | i486 | i586 | i686 | i786 | x86)
            ARCH="i386"
            ;;
        amd64 | x86_64 | x64)
            ARCH="x86_64"
            ;;
        armv6l)
            ARCH="armv6"
            ;;
        arm | armv7l)
            ARCH="armv7"
            ;;
        aarch64 | arm64)
            ARCH="arm64"
            ;;
        riscv64)
            ARCH="riscv64"
            ;;
        *)
            echo "Unknown machine type: $MACHINE_TYPE"
            exit 1
            ;;
    esac

    LATEST_VERSION=$(github_latest_tag "nektos/act")
    VERSION=${TARGET_VERSION:=$LATEST_VERSION}

    FILENAME="act_Linux_${ARCH}.tar.gz"
    BASE_URL="https://github.com/nektos/act/releases/download/v${VERSION}"

    echo "Fetching act ${VERSION} (${FILENAME})"
    curl -sfOL "${BASE_URL}/${FILENAME}" || { echo "Failed to download ${FILENAME}"; exit 1; }
    curl -sfOL "${BASE_URL}/checksums.txt" || { echo "Failed to download checksums.txt"; exit 1; }

    # Verify the archive against the published sha256 checksums
    grep " ${FILENAME}\$" checksums.txt | sha256sum -c - || { echo "Checksum verification failed for ${FILENAME}"; exit 1; }

    tar -xzf "${FILENAME}" act
    install -m 0755 act "${CAIFS_INSTALL_DIR}"/bin/act

    caifs_install
}
