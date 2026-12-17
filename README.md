<p align="center"><br><img src="https://user-images.githubusercontent.com/236501/85893648-1c92e880-b7a8-11ea-926d-95355b8175c7.png" width="128" height="128" /></p>
<h3 align="center">File Opener</h3>
<p align="center"><strong><code>@capacitor-community/file-opener</code></strong></p>
<p align="center">
  Capacitor File Opener. The plugin is able to open a file given the mimeType and the file uri.
</p>

<p align="center">
  <img src="https://img.shields.io/maintenance/yes/2026?style=flat-square" />
  <a href="https://www.npmjs.com/package/@capacitor-community/file-opener"><img src="https://img.shields.io/npm/l/@capacitor-community/file-opener?style=flat-square" /></a>
  <br>
  <a href="https://www.npmjs.com/package/@capacitor-community/file-opener"><img src="https://img.shields.io/npm/dw/@capacitor-community/file-opener?style=flat-square" /></a>
  <a href="https://www.npmjs.com/package/@capacitor-community/file-opener"><img src="https://img.shields.io/npm/v/@capacitor-community/file-opener?style=flat-square" /></a>
<!-- ALL-CONTRIBUTORS-BADGE:START - Do not remove or modify this section -->
<a href="#contributors-"><img src="https://img.shields.io/badge/all%20contributors-1-orange?style=flat-square" /></a>
<!-- ALL-CONTRIBUTORS-BADGE:END -->
</p>

## Table of Contents

- [Table of Contents](#table-of-contents)
- [Maintainers](#maintainers)
- [About](#about)
- [Plugin versions](#plugin-versions)
- [Installation](#installation)
- [Usage](#usage)
- [API](#api)
  - [open(...)](#open)
  - [Interfaces](#interfaces)
    - [FileOpenerOptions](#fileopeneroptions)
  - [List of Error Codes and Meanings](#list-of-error-codes-and-meanings)
  - [Android](#android)
  - [iOS](#ios)

## Maintainers

| Maintainer | GitHub                          | Active |
| ---------- | ------------------------------- | ------ |
| ryaa       | [ryaa](https://github.com/ryaa) | yes    |

## About

This plugin is similar to cordova-plugin-file-opener2 but without installation support.

## Plugin versions

| Capacitor version | Plugin version |
| ----------------- | -------------- |
| 9.x               | 9.x            |
| 8.x               | 8.x            |
| 7.x               | 7.x            |
| 6.x               | 6.x            |
| 5.x               | 1.0.5          |
| 4.x               | 1.0.4          |

## Installation

```bash
npm install @capacitor-community/file-opener@^9.0.0
npx cap sync
```

Version 9 requires Capacitor 9 and Node.js 24 or newer. For Capacitor 8, install `@capacitor-community/file-opener@8` and run `npx cap sync`.

## Usage

```typescript
import { FileOpener, FileOpenerOptions } from '@capacitor-community/file-opener';

try {
  const fileOpenerOptions: FileOpenerOptions = {
    filePath: 'file:///path/to/file',
    contentType: 'application/pdf',
    openWithDefault: true,
  };
  await FileOpener.open(fileOpenerOptions);
} catch (e) {
  console.log('Error opening file', e);
}
```

or please see **example-app** for a complete example.

## API

<docgen-index>

* [`open(...)`](#open)
* [Interfaces](#interfaces)

</docgen-index>

<docgen-api>
<!--Update the source file JSDoc comments and rerun docgen to update the docs below-->

### open(...)

```typescript
open(options: FileOpenerOptions) => Promise<void>
```

Method to open a file.

| Param         | Type                                                            |
| ------------- | --------------------------------------------------------------- |
| **`options`** | <code><a href="#fileopeneroptions">FileOpenerOptions</a></code> |

**Since:** 1.0.0

--------------------


### Interfaces


#### FileOpenerOptions

file open method options

| Prop                  | Type                                   | Description                                                                                                                                                                                                                                                                                                        | Since |
| --------------------- | -------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ----- |
| **`filePath`**        | <code>string</code>                    | file path                                                                                                                                                                                                                                                                                                          | 1.0.0 |
| **`contentType`**     | <code>string</code>                    | MIME type (optional)                                                                                                                                                                                                                                                                                               | 1.0.0 |
| **`openWithDefault`** | <code>boolean</code>                   | Defaults to true. Android opens the default viewer or shows the system chooser. Set false to request the chooser even when a default viewer exists. On iOS, true resolves after the preview closes and false resolves when the menu opens. Dismiss the current preview or menu before opening another file on iOS. | 1.0.0 |
| **`chooserPosition`** | <code>{ x: number; y: number; }</code> | (iOS only; iPad only) Position to anchor the chooser (ShareSheet) menu in the view (optional) Please note that this is applicable only when the application runs on iPad and when openWithDefault is false, otherwise this is ignored                                                                              | 1.0.3 |

</docgen-api>

### List of Error Codes and Meanings

When an error is thrown, one of the following codes (as a string value) will be used.

|  Code | Description          |
| ----: | :------------------- |
|   '1' | `INTERNAL_ERROR`     |
|   '2' | `INVALID_ARGUMENT`   |
|   '8' | `FILE_NOT_SUPPORTED` or viewer unavailable, including an active iOS presentation |
|   '9' | `FILE_NOT_FOUND`     |
|  '10' | `UNKNOWN`            |

### Android

Use minSdk 26 or higher and compileSdk 37. The plugin grants the viewer temporary read access to a content URI. Keep local files in app storage and ensure your app can read any supplied content URI. The npm package includes consumer rules for R8.

### iOS

Set the app deployment target to iOS 16 or later. Swift Package Manager and CocoaPods are supported. For CocoaPods, also set `platform :ios, '16.0'` in `ios/App/Podfile`. Run `npx cap sync ios` after installation.

By default, the promise resolves when the preview closes. With `openWithDefault: false`, it resolves when the menu is presented. Dismiss the current preview or menu before opening another file. A concurrent presentation is rejected with code `8`. On iPad, `chooserPosition` specifies the popover anchor in points relative to the presenting view.
