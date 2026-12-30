#!/bin/sh

generic() {
    just --completions bash > "$CAIFS_INSTALL_DIR/share/bash-completion/completions/just"
    just --completions zsh > "$CAIFS_INSTALL_DIR/share/zsh/completions/_just"
    caifs_install
}
