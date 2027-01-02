#!/bin/sh

# caifs runs only one function: the one of the distribution, or linux().
# arch() and fedora() must therefore call linux() to install ansible.

arch() {
    yay_install sshpass
    linux
}

fedora() {
    rootdo dnf install -y sshpass
    linux
}

linux() {
    has uv
    uv tool install --with-executables-from ansible-core,ansible-lint \
       --with requests \
       ansible
}
