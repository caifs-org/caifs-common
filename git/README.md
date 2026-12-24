# Git Target

The git target will ensure the `git` binary is installed. This is a useful target for unattended installations such
as CI pipelines or Docker images

It also installs a very bare-minimum `~/.config/git/config` file that provides the facility for other CAIFS targets to
drop `*.gitconfig` configuration snippets into `~/.config/git/` and have them automatically loaded.

This follows an established pattern of ssh/bash/zsh etc.

Doing it this way allows a user to still maintain a master `~/.gitconfig` file and keep their personal dots separate.

As part of this change, an alias of `git reload-config` is provided to automatically generate the config index, this is
to support git not having a native wildcard include directive. If it even supports that, then `git reload-config` can be
removed.

The post hook runs `git reload-config`, so the snippets that are already in `~/.config/git/` are active immediately. If
you add a snippet later, run `git reload-config` again.

If `~/.gitconfig` does not exist, the post hook creates an empty one. Without it, `git config --global` writes to
`~/.config/git/config`, which is a link into the collection.

If you already have your own `~/.config/git/config`, CAIFS keeps it and the post hook gives a warning. To use the
snippets, move your settings to `~/.gitconfig`, remove `~/.config/git/config`, then run `caifs add git` again.
