#!/bin/sh

macos() {
    brew uninstall act
}

linux() {
    caifs_remove bin/act
}
