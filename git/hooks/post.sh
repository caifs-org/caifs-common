# Loads the ~/.config/git/*.gitconfig files of all targets. Git has no wildcard include, so the alias
# `git reload-config` from the linked ~/.config/git/config writes them to an index file.
generic() {
    if ! command -v git >/dev/null 2>&1; then
        log_warn "git not found. Install git, then run 'git reload-config'."
        return 0
    fi

    # Without ~/.gitconfig, `git config --global` writes to ~/.config/git/config. That file is a link into the
    # collection, so the command fails or changes the collection.
    if [ -L "$HOME/.config/git/config" ] && [ ! -e "$HOME/.gitconfig" ] && [ ! -L "$HOME/.gitconfig" ]; then
        touch "$HOME/.gitconfig"
    fi

    if git config --get alias.reload-config >/dev/null 2>&1; then
        git reload-config
    else
        # CAIFS does not replace a file that exists
        log_warn "Your own ~/.config/git/config stays in place, so git does not load ~/.config/git/*.gitconfig."
        log_warn "Move your settings to ~/.gitconfig, remove ~/.config/git/config, then run 'caifs add git' again."
    fi
}
