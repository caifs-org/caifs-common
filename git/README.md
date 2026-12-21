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
