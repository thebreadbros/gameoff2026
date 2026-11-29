# gameoff2026
206 Game off entry

## Windows builds

The Windows build workflow runs on branch pushes, pull requests, and manual dispatch.
Download the `gameoff2026-windows` artifact from the Actions run, extract it, and
keep all files together when running `gameoff2026.exe`.

Push a version tag such as `v1.0.0` to build and publish a ZIP on GitHub Releases:

```sh
git tag v1.0.0
git push origin v1.0.0
```

Release downloads are public when the repository is public.
