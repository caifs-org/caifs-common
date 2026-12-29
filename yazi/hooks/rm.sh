#!/bin/sh

macos() {
    brew uninstall yazi
}

arch() {
    rootdo pacman -R --noconfirm yazi
}

linux() {
    caifs_remove bin/yazi bin/ya
}
