generic() {
    export CAIFS_VERSION="${TARGET_VERSION:-latest}"

    # we don't want to manage caifs-common this way, it has its own target
    export INCLUDE_COMMON=1
    curl -sL https://raw.githubusercontent.com/caifs-org/caifs/refs/heads/main/install.sh | sh
}
