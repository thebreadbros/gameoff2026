# gameoff2026
206 Game off entry

## Builds

The Windows and macOS build workflows can be run manually from GitHub Actions.
Download the corresponding artifact and extract it. For Windows, keep all files
together when running `gameoff2026.exe`.

Push a version tag such as `v1.0.0` to build and publish both ZIPs on GitHub Releases:

```sh
git tag v1.0.0
git push origin v1.0.0
```

Release downloads are public when the repository is public. The macOS build is
ad-hoc signed, not notarized, so macOS Gatekeeper may block it when downloaded.
