# kiro cli is not supported via homebrew, so everything goes via generic

generic() {
    kiro-cli uninstall

    # the above should take care of it, but this is bezos so lets be sure
    caifs_remove bin/kiro-cli

    # kiro-cli-chat and kiro-cli-term only exist for kiro 2.x installs (3.3.0+
    # ships only kiro-cli), so only remove them when present. Resolve the path
    # the same way caifs_remove does: $LINK_ROOT/.local when LINK_ROOT is $HOME
    if [ "$LINK_ROOT" = "$HOME" ]; then
        install_root="$LINK_ROOT/.local"
    else
        install_root="$LINK_ROOT"
    fi
    for bin in kiro-cli-chat kiro-cli-term; do
        if [ -e "${install_root}/bin/${bin}" ]; then
            caifs_remove "bin/${bin}"
        fi
    done
}
