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

    LATEST_VERSION=$(github_latest_tag "blopker/codebook")
    VERSION=${TARGET_VERSION:=$LATEST_VERSION}
    FILENAME="codebook-lsp-${ARCH}-unknown-linux-musl.tar.gz"

    curl -sfL "https://github.com/blopker/codebook/releases/download/v${VERSION}/${FILENAME}" | tar xzvf -

    install -m 0755 codebook-lsp "$CAIFS_INSTALL_DIR/bin"

    caifs_install

}
