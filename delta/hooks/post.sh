generic() {
    # call the caifs supplied git alias to reload the configuration, if the alias is available
    if git config --get alias.reload-config >/dev/null 2>&1; then
        echo "Reloading git config for glab settings to take effect"
        git reload-config
    else
        echo "Git alias reload-config not found, have you installed the caifs common git target?"
    fi
}
