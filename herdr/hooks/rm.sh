#!/bin/sh

macos() {
    brew uninstall herdr
}

linux() {
    caifs_remove bin/herdr
}
