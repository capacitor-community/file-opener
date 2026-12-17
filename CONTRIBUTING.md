# Contributing

This guide provides instructions for contributing to this Capacitor plugin.

## Developing

### Local Setup

1. Fork and clone the repo.
2. Install the dependencies.

    ```shell
    npm install
    ```

### Scripts

#### `npm run build`

Build the plugin web assets and generate plugin API documentation using [`@capacitor/docgen`](https://github.com/ionic-team/capacitor-docgen).

It will compile the TypeScript code from `src/` into ESM JavaScript in `dist/esm/`. These files are used in apps with bundlers when your plugin is imported.

Then, Rollup will bundle the code into a single file at `dist/plugin.js`. This file is used in apps without bundlers by including it as a script in `index.html`.

#### `npm run verify`

Build the Swift package and run the Android library build and tests.

Run `npm run verify:ios` or `npm run verify:android` separately. Run the `CapacitorCommunityFileOpener` scheme tests on an iOS simulator. The CI workflow also installs the npm tarball into the example and builds it with CocoaPods, SwiftPM and Android (debug and R8 release).

For a manual check, open a local PDF with MIME type `application/pdf`, dismiss it and reopen it. Verify error `9` for a missing file. Exercise both values of `openWithDefault`, confirm an external Android viewer can read the URI and check the iPad popover position.

#### `npm run lint` / `npm run fmt`

Check formatting and code quality, autoformat/autofix if possible.

This template is integrated with ESLint, Prettier. Using these tool is completely optional, but the [Capacitor Community](https://github.com/capacitor-community/) strives to have consistent code style and structure for easier cooperation.

## Publishing

Before merging the migration, preserve the last reviewed Capacitor 8 commit on `8.x`. Keep the native checks workflow on both branches. Use the Node version from the checked-out branch. Run `npm ci`, `npm run build` and `npm pack`, then verify the tarball in a clean app.

| Branch | Stable version | Publish command |
| --- | --- | --- |
| `master` | 9.x | `npm publish --tag latest` |
| `8.x` | 8.x | `npm publish --tag cap8` |

First run the matching command with `--dry-run` and check the package version and file list. After publishing, verify both tags with `npm view @capacitor-community/file-opener dist-tags`. Never publish a maintenance release with the default tag.
