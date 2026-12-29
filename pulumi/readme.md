# pulumi

Infrastructure as code in general-purpose programming languages

```text
pulumi
└── hooks
    ├── pre.sh
    └── rm.sh
```

## Supported target systems

- arch
- linux
- macos

## Notes

Sourced from <https://github.com/pulumi/pulumi>

On Arch, the target installs the `pulumi` package of the distribution.

On other Linux systems, the hook downloads the release tarball from GitHub. It compares the tarball with the published
checksums. Then it installs `pulumi` and its language plugins to `bin/` under the link root (`~/.local/bin` by default).

You can install a specific version with `caifs add pulumi==3.283.0`.
