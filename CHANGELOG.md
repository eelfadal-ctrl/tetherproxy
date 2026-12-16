# Changelog

All notable changes to this project are recorded here. The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and the project uses [Semantic Versioning](https://semver.org/).

## [1.0.1] - 2026-12-16

### Changed
- Gateway detection rejects `0.0.0.0`, loopback, link-local, multicast and broadcast addresses, and prefers an adapter that has its own IPv4 address. This fixes a wrong proxy address on machines where the first reported gateway was `0.0.0.0`.
- The Server field holds only the host; the port stays in its own field. A saved address containing a port is cleaned on startup.
- Releases are now built by GitHub Actions, so the binaries are reproducible from the source in the repository.

### Added
- Copy address button, Contact the developer button and an About box.
- Code signing policy and uninstall sections.

## [1.0.0] - 2026-12-15

### Added
- One-button toggle for the Windows system proxy.
- Automatic default-gateway detection for phone tethering, plus a custom server mode.
- Port field, bypass list (`ProxyOverride`) and a connection test.
- Copy address to clipboard.
- Contact-the-developer link and an About box.
- Settings remembered in `%APPDATA%\TetherProxy\settings.ini`.
- x64 and x86 builds, MIT license, GitHub Actions build workflow.
