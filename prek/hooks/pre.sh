macos() {
    brew install prek
}

bazzite() {
    macos
}

linux() {
    uv_install prek
    prek util generate-shell-completion bash > "$CAIFS_INSTALL_DIR/share/bash-completion/completions/prek"
    prek util generate-shell-completion zsh > "$CAIFS_INSTALL_DIR/share/zsh/completions/_prek"
    caifs_install
}
