# PackageKit package management tools packaging

This recipe builds `1.3.1-1+deb13u1+getpatched1` from the exact Debian 13 Trixie amd64 source `1.3.1-1+deb13u1` with no GetPatched patches. The target records the Debian snapshot and SHA-256 for the descriptor, upstream archive, and Debian packaging. [Upstream PackageKit](https://www.freedesktop.org/software/PackageKit/) · [Pinned target](targets/debian/trixie-amd64.json) · [Patch metadata](patches/metadata.json)

[Package CI](.github/workflows/package-ci.yml) runs on pushes to `main` and builds the targets pinned at the pushed branch tip. These checks use a temporary signed APT repository.

[Package CI](.github/workflows/package-ci.yml) builds in a Debian Trixie amd64 container. The Debian build runs its configured tests. The CI report separately requires 11 upstream GLib cases and 7 APT backend cases. The installed check queries the local APT cache through the rebuilt PackageKit backend and verifies that it finds the exact installed version. CI also verifies installation through a temporary signed APT repository and compares advisory results with the pinned Debian packages.

The containers share the runner kernel. The recipe has no kernel-specific test matrix. This vendor baseline is for CI only and has no GetPatched release policy.
