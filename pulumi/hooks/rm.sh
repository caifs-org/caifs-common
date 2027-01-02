#!/bin/sh

macos() {
    brew uninstall pulumi
}

arch() {
    rootdo pacman -R --noconfirm pulumi
}

linux() {
    BIN_DIR="$LINK_ROOT/bin"
    if [ "$LINK_ROOT" = "$HOME" ]; then
        BIN_DIR="$HOME/.local/bin"
    fi

    # The set of language plugins changes between releases
    for file in "$BIN_DIR"/pulumi "$BIN_DIR"/pulumi-language-* "$BIN_DIR"/pulumi-resource-pulumi-*; do
        [ -e "$file" ] || continue
        caifs_remove "bin/$(basename "$file")"
    done
}
