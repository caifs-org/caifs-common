# act

Run your GitHub Actions locally

```text
act
└── hooks
    ├── pre.sh
    └── rm.sh
```

## Supported target systems

- linux
- macos

## Notes

Sourced from <https://github.com/nektos/act>

On Linux, the release tarball is downloaded from GitHub, verified against the published `checksums.txt` and the `act`
binary installed to `bin/act` under the link root (`~/.local/bin/act` by default).

A specific version can be installed with `caifs add act==0.2.80`.

`act` requires a working docker (or compatible) engine to run workflows; see the `docker` or `docker-cli` targets.
