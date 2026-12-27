linux () {
    LATEST_VERSION=$(github_latest_tag "docker/docker-language-server")
    VERSION=${TARGET_VERSION:=$LATEST_VERSION}
    FILENAME=docker-language-server-linux-amd64-v${VERSION}
    curl -sfL \
         --output "${CAIFS_INSTALL_DIR}"/bin/docker-language-server \
         --create-dirs \
         https://github.com/docker/docker-language-server/releases/download/v"${VERSION}"/"${FILENAME}"

    chmod 0755 "${CAIFS_INSTALL_DIR}/bin/docker-language-server"
    caifs_install
}
