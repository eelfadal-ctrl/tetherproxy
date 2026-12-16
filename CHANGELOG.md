# Changelog

All notable changes to this project are recorded here. The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and the project uses [Semantic Versioning](https://semver.org/).

## [1.1.0] - 2026-12-16

### Changed
- Renamed the project from TetherProxy to TetherVPN, so the name says what it does: share your phone's VPN with your PC. The executable is now `TetherVPN.exe` and settings live in `%APPDATA%\TetherVPN`.

## [1.0.1] - 2026-12-16

### Changed
- Releases are now built by GitHub Actions from the source in this repository, so the binaries are reproducible and provably match the code. The built executables are no longer committed to the repo.

### Added
- Code signing policy and uninstall sections in the README.

## [1.0.0] - 2026-12-15

### Added
- One-button toggle for the Windows system proxy.
- Automatic default-gateway detection for phone tethering, plus a custom server mode.
- Port field, bypass list (`ProxyOverride`) and a connection test.
- Copy address to clipboard.
- Contact-the-developer link and an About box.
- Settings remembered in `%APPDATA%\TetherVPN\settings.ini`.
- x64 and x86 builds, MIT license, GitHub Actions build workflow.

### Fixed

- Gateway detection rejects `0.0.0.0`, loopback, link-local, multicast and broadcast addresses, and prefers an adapter that has its own IPv4 address. Without this, some machines produced a proxy address of `0.0.0.0:8080`.
- The Server field holds only the host, with the port in its own field, and a saved address containing a port is cleaned on startup.
