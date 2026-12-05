# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html) from 3.3.0 on.

Releases before 3.3.0 were published in the [original repository](https://github.com/Andersama/obs-asio) by
Andersama and pkv; their entries are summarised from its release notes.

## [Unreleased]

## [3.3.0] - 2026-12-05

First release of this fork. It collects fixes from the community around the original project and prepares the
plugin for the new plugin location of OBS Studio 33.

### Added

- Windows package as a plugin bundle for `C:\ProgramData\obs-studio\plugins`, the location expected by
  [OBS Studio 33](https://obsproject.com/kb/legacy-plugin-developer-info). The same bundle also works with
  OBS Studio 28 to 32 through a second copy of the DLL in `obs-asio\bin\64bit`.
- Maintenance notes, credits and up-to-date installation and build instructions in the README and the wiki.

### Changed

- The installer installs to `C:\ProgramData\obs-studio\plugins\obs-asio` and removes older copies from
  `C:\Program Files\obs-studio`, also when updating an installation that lived in the OBS Studio folder.
- The ZIP and the installer contain only the plugin; JUCE headers and build tools are no longer packaged.
- JUCE is pinned to the commit the ASIO recovery patch is written against.
- CI actions run on Node.js 24 (`actions/checkout` v7, `actions/upload-artifact` v7,
  `actions/download-artifact` v8, `softprops/action-gh-release` v3.0.5), and the build can be started manually.
  GitHub Actions updated to version 4 by Akira Sawada ([aklaswad](https://github.com/aklaswad)), which also
  covers [Andersama/obs-asio#155](https://github.com/Andersama/obs-asio/pull/155).
- Project links point to this fork.

### Fixed

- An ASIO source no longer goes permanently silent after a driver reset, e.g. after changing driver settings or
  replugging the interface ([Andersama/obs-asio#172](https://github.com/Andersama/obs-asio/issues/172)).
  Contributed by Vern Graner ([ACA-Tech](https://github.com/ACA-Tech)) in
  [Andersama/obs-asio#173](https://github.com/Andersama/obs-asio/pull/173).
- The source recovers automatically when an unplugged interface is plugged in again, instead of staying silent.
- OBS Studio no longer freezes after an ASIO interface is unplugged
  ([Andersama/obs-asio#169](https://github.com/Andersama/obs-asio/issues/169)). The disconnected driver reports
  invalid channel counts, which are now rejected.
- Tag builds can create the GitHub release again: the release job got write access, and the release action no
  longer targets Node.js 12.
- Packaging finds Inno Setup when it is installed for the current user only.

## [3.2.1] - 2024-05-21

### Changed

- All ASIO sources are processed on a single shared thread
  ([Andersama/obs-asio#153](https://github.com/Andersama/obs-asio/pull/153)).

## [3.2.0] - 2023-12-31

### Fixed

- Channel list not being displayed ([Andersama/obs-asio#140](https://github.com/Andersama/obs-asio/issues/140)).

### Removed

- 32-bit builds, as OBS Studio no longer ships x86.

## [3.1.1] - 2022-09-13

### Changed

- Requires OBS Studio 28 or later.

### Fixed

- Silent buffer no longer allocated in the audio thread
  ([Andersama/obs-asio#92](https://github.com/Andersama/obs-asio/pull/92)).

## [3.1.0] - 2021-04-21

### Changed

- Support for OBS Studio 27; earlier OBS Studio versions are no longer supported.
- JUCE updated to 6.0.8; the plugin relies exclusively on JUCE and no longer on bassasio.

### Fixed

- A few bugs, see the commit history.

## [2.0.3] - 2020-09-29

### Changed

- Linked against libobs 26, for OBS Studio 26.
- Minor improvements when freeing resources.

## [2.0.2] - 2020-04-03

### Added

- Source icon.

### Fixed

- Compatibility with OBS Studio 25 and later.
- The installer removes earlier versions of obs-asio.
- An issue with duplicating sources.

## [2.0.0] - 2019-09-07

### Added

- Multi-device capability: several ASIO devices can be captured at the same time.

### Changed

- Rewritten on top of the JUCE library by Andersama, with better stability and wider device support.
  For OBS Studio 23 and 24.

## [1.3.1] - 2019-03-15

### Changed

- Updated to libobs 23.0.

## [1.2.0] - 2018-09-30

### Changed

- New UI with a separate ASIO menu; all settings windows can be opened from the source properties.

## [1.1.0] - 2018-08-20

### Changed

- Requires OBS Studio 22 or later.

### Fixed

- The installer detects the OBS Studio installation folder instead of assuming Program Files.

[Unreleased]: https://github.com/alpham8/obs-asio/compare/3.3.0...HEAD
[3.3.0]: https://github.com/alpham8/obs-asio/compare/a250623...3.3.0
[3.2.1]: https://github.com/Andersama/obs-asio/releases/tag/v3.2.1f
[3.2.0]: https://github.com/Andersama/obs-asio/releases/tag/v3.2.0
[3.1.1]: https://github.com/Andersama/obs-asio/releases/tag/v3.1.1
[3.1.0]: https://github.com/Andersama/obs-asio/releases/tag/v3.1.0b
[2.0.3]: https://github.com/Andersama/obs-asio/releases/tag/2.0.3
[2.0.2]: https://github.com/Andersama/obs-asio/releases/tag/v2.0.2b
[2.0.0]: https://github.com/Andersama/obs-asio/releases/tag/2.0.0
[1.3.1]: https://github.com/Andersama/obs-asio/releases/tag/v1.3.1b
[1.2.0]: https://github.com/Andersama/obs-asio/releases/tag/1.2.0
[1.1.0]: https://github.com/Andersama/obs-asio/releases/tag/1.1.0
