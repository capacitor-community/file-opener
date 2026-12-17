# Changelog

All notable changes to this project will be documented in this file.

## 9.0.0 (unreleased)

- Require Capacitor 9, Node.js 24, Android API 26 and iOS 16.
- Update the Android build to AGP 9.4.1, Gradle 9.8.2 and compileSdk 37. Ship R8 consumer rules.
- Use the Capacitor Swift package directly and support SwiftUI presentation with both SwiftPM and CocoaPods.
- Preserve the active PDF preview callback across overlapping calls and anchor the iPad menu at the requested coordinates.

## [v8.0.1](https://github.com/capacitor-community/file-opener/compare/v8.0.0...v8.0.1) (2026-05-29)

### Enhancements

- replace Android default ProGuard file with `proguard-android-optimize.txt` for AGP 9 compatibility ([#87](https://github.com/capacitor-community/file-opener/pull/87))

### Chores

- bumped **example-app** to v8.0.1
- updated **example-app** Android build to AGP 9.2.1 and Gradle 9.4.1

## [v8.0.0](https://github.com/capacitor-community/file-opener/compare/v7.0.1...v8.0.0) (2025-12-25)

### Chores

- support capacitor v8.0.0 ([#81](https://github.com/capacitor-community/file-opener/pull/81)), ([39b7e1f](https://github.com/capacitor-community/file-opener/commit/39b7e1f76ad2dad1059b46b02d675fc5f6574944))
- bumped **example-app** to v8.0.0 and updated dependencies
- bumbed node version to 22.21.1

## [v7.0.1](https://github.com/capacitor-community/file-opener/compare/v7.0.0...v7.0.1) (2025-03-04)

### Enhancements

- support for spm ([#75](https://github.com/capacitor-community/file-opener/pull/75)), ([f210f49](https://github.com/capacitor-community/file-opener/commit/f210f4966f18aa4e82e6478be1ebce28495295f4)), closes [#69](https://github.com/capacitor-community/file-opener/issues/64)
- bumped **example-app** to v7.0.1

## [v7.0.0](https://github.com/capacitor-community/file-opener/compare/v6.0.1...v7.0.0) (2025-01-27)

### Chores

- support capacitor v7.0.0 ([#71](https://github.com/capacitor-community/file-opener/pull/71)), ([884c15c](https://github.com/capacitor-community/file-opener/commit/884c15cb33785dc48195c398a2d3b17734d494cb)), closes [#69](https://github.com/capacitor-community/file-opener/issues/69)
- added **example-app** to demo the file opener plugin usage

## [v6.0.1](https://github.com/capacitor-community/file-opener/compare/v6.0.0...v6.0.1) (2024-09-04)

### Enhancements

- added support for content:// paths on Android ([#61](https://github.com/capacitor-community/file-opener/pull/61)), ([8f20fdc](https://github.com/capacitor-community/file-opener/commit/8f20fdc98a65873f89424282a0b1db43e46ae1f4))

### Chores

- updated dev dependencies to the latest versions

## [v6.0.0](https://github.com/capacitor-community/file-opener/compare/v1.0.6...v6.0.0) (2024-04-22)

### Chores

- support capacitor v6.0.0 ([#55](https://github.com/capacitor-community/file-opener/pull/55)), ([9427ffc](https://github.com/capacitor-community/file-opener/commit/9427ffc4acd2a5bbf93a66fe89d5574d610beee8)), closes [#54](https://github.com/capacitor-community/file-opener/issues/54)

## [v1.0.6](https://github.com/capacitor-community/file-opener/compare/v1.0.5...v1.0.6) (2024-04-11)

### Chores

- Removed `prepare` script from `package.json` ([#50](https://github.com/capacitor-community/file-opener/pull/50)), ([e5d97ab](https://github.com/capacitor-community/file-opener/commit/e5d97ab83635fd321ffea6865ae21f5d98c4199d)), closes [#48](https://github.com/capacitor-community/file-opener/issues/48)
- Bumped node version to 20.11.1
- Added **Usage** section to `README.md`

## [v1.0.5](https://github.com/capacitor-community/file-opener/compare/v1.0.4...v1.0.5) (2023-05-07)

### Chores

- Capacitor 5 support ([#35](https://github.com/capacitor-community/file-opener/pull/35)), ([06d1c76](https://github.com/capacitor-community/file-opener/commit/06d1c76a31a488a7d4b018d198a5827060359506)), closes [#36](https://github.com/capacitor-community/file-opener/issues/36) and [#37](https://github.com/capacitor-community/file-opener/issues/37)

## [v1.0.4](https://github.com/capacitor-community/file-opener/compare/v1.0.3...v1.0.4) (2022-12-22)

### Chores

- Support Node 14 ([#24](https://github.com/capacitor-community/file-opener/pull/24)) and ([#25](https://github.com/capacitor-community/file-opener/pull/25)), ([33b0d93](https://github.com/capacitor-community/file-opener/commit/33b0d931e515aa2f2901b277fd5d529f8f14bd55)), closes [#23](https://github.com/capacitor-community/file-opener/issues/23)

## [v1.0.3](https://github.com/capacitor-community/file-opener/compare/v1.0.2...v1.0.3) (2022-11-01)

### Bug Fixes

- ShareSheet do not open on iPad when openWithDefault: false ([#15](https://github.com/capacitor-community/file-opener/pull/15)), ([b07ca8e](https://github.com/capacitor-community/file-opener/commit/b07ca8ebf390c2307d9794279c04405cf96a5d29)), closes [#13](https://github.com/capacitor-community/file-opener/issues/13)
- Installation/build issue with 1.0.2 ([#19](https://github.com/capacitor-community/file-opener/pull/19)), ([#16](https://github.com/capacitor-community/file-opener/pull/16)) ([c387bb9](https://github.com/capacitor-community/file-opener/commit/c387bb95f1c3e0821d9bb9b2ea43782ebbff75c6)), ([36c3ab9](https://github.com/capacitor-community/file-opener/commit/36c3ab9c3f0edca41e9b016164c310f2a2d0b594)), closes [#18](https://github.com/capacitor-community/file-opener/issues/18), [#14](https://github.com/capacitor-community/file-opener/issues/14)

## [v1.0.2](https://github.com/capacitor-community/file-opener/compare/v1.0.1...v1.0.2) (2022-10-26)

- relaxed node and npm version requirements ([#10](https://github.com/capacitor-community/file-opener/pull/10)), ([#7](https://github.com/capacitor-community/file-opener/pull/7)), ([da8ef0c](https://github.com/capacitor-community/file-opener/commit/da8ef0c8143dc1dd61d12b20252755b0ff38dc6d)), ([1be93e6](https://github.com/capacitor-community/file-opener/commit/1be93e655ff50d3287d62436442c912caf97506a)), closes ([#6](https://github.com/capacitor-community/file-opener/issues/6))
- upgraded dependencies to the latest versions

## 1.0.1

- enabled support for iOS platform and minor improvements for Android platform related to error handling

## 1.0.0

- initial release
