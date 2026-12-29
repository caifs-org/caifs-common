# yazi

Terminal file manager written in Rust

```text
yazi
└── hooks
    ├── pre.sh
    └── rm.sh
```

## Supported target systems

- arch
- linux
- macos

## Notes

Sourced from <https://github.com/sxyazi/yazi>

On Arch, the target installs the `yazi` package of the distribution.

On other Linux systems, the hook downloads the static musl build from GitHub. It installs `yazi` and `ya` to `bin/`
under the link root (`~/.local/bin` by default). The hook needs `unzip`. The `file` command must be present when yazi
runs, because yazi reads the file types with it. The icons need a Nerd Font.

You can install a specific version with `caifs add yazi==26.9.1`.
