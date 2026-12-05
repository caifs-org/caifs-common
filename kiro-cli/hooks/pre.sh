# Sets VERSION from `caifs add kiro-cli==<version>`, else $KIRO_CLI_VERSION, else latest
kiro_version() {
    VERSION="${TARGET_VERSION:-${KIRO_CLI_VERSION:-latest}}"
    if [ "${VERSION}" != "latest" ] && ! echo "${VERSION}" | grep -qE '^[0-9]+\.[0-9]+\.[0-9]+$'; then
        echo "Error: kiro-cli version must be 'latest' or a full version like '2.3.0' (got: '${VERSION}')" >&2
        exit 1
    fi
}

macos() {
    kiro_version
    # The official installer picks the right macOS package per version (3.x ships a
    # universal zip, 2.x only a .dmg app) and verifies its checksum
    if [ "${VERSION}" = "latest" ]; then
        curl -fsSL https://cli.kiro.dev/install | bash
    else
        curl -fsSL https://cli.kiro.dev/install | bash -s -- --version "${VERSION}"
    fi
}

linux() {
    MACHINE_TYPE="$(uname -m)"
    case $MACHINE_TYPE in
        amd64 | x86_64 | x64)
            ARCH="x86_64"
            ;;
        aarch64)
            ARCH="aarch64"
            ;;
        *)
            echo "Unknown machine type: $MACHINE_TYPE"
            exit 1
            ;;
    esac

    kiro_version

    echo "Downloading kiro-cli ${VERSION}, this may take a while so curl progress is enabled"
    curl --proto '=https' --tlsv1.2 -LSf "https://prod.download.cli.kiro.dev/stable/${VERSION}/kirocli-${ARCH}-linux.zip" -o 'kirocli.zip'

    unzip kirocli.zip

    install -m 755 "kirocli/bin/kiro-cli" "${CAIFS_INSTALL_DIR}/bin/"
    # kiro-cli-chat and kiro-cli-term shipped up to 2.x but were removed in 3.x
    # (3.3.0+ ships only kiro-cli), so only install them when present
    for bin in kiro-cli-chat kiro-cli-term; do
        if [ -f "kirocli/bin/${bin}" ]; then
            install -m 755 "kirocli/bin/${bin}" "${CAIFS_INSTALL_DIR}/bin/"
        fi
    done

    caifs_install
}
