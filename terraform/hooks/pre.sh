#!/bin/sh


arch() {
    yay_install terraform
}

fedora() {
    # Without --overwrite, a second run fails because the repository file exists
    rootdo dnf config-manager addrepo --overwrite \
        --from-repofile https://rpm.releases.hashicorp.com/"$OS_ID"/hashicorp.repo
    rootdo dnf install -y terraform
}
