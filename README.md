# MobileVLCKit-SPM

Swift Package Manager distribution of MobileVLCKit for iOS and tvOS.

## Overview

This repository provides MobileVLCKit as a Swift Package, wrapping the official VLC iOS framework. MobileVLCKit is a generic multimedia framework for iOS and tvOS that supports most audio and video codecs, network streaming protocols, and media container formats.

## Requirements

- iOS 11.0+ / tvOS 11.0+
- Xcode 12.0+
- Swift 5.3+

## Installation

### Swift Package Manager

Add the following dependency to your `Package.swift`:

```swift
dependencies: [
    .package(url: "https://github.com/rbrovko/MobileVLCKit-SPM.git", from: "3.7.4")
]
```

Or in Xcode:

1. File → Add Package Dependencies
2. Enter the repository URL: `https://github.com/rbrovko/MobileVLCKit-SPM.git`
3. Select version rules and add to your target

## Usage

```swift
import MobileVLCKit

// Create a media player
let player = VLCMediaPlayer()

// Load media
let media = VLCMedia(url: URL(string: "https://example.com/video.mp4")!)
player.media = media

// Play
player.play()
```

## Features

- ✅ Full MobileVLCKit functionality
- ✅ Binary XCFramework distribution
- ✅ Swift Package Manager support
- ✅ iOS and tvOS support
- ✅ Regular updates following official VLC releases

## Version

Current version: **3.7.4**

This package tracks official MobileVLCKit releases from VideoLAN. Check the [releases page](https://github.com/rbrovko/MobileVLCKit-SPM/releases) for version history.

## Documentation

For complete API documentation, visit the official VLC documentation:
- [MobileVLCKit Documentation](https://code.videolan.org/videolan/VLCKit)
- [VLC Wiki](https://wiki.videolan.org/MobileVLCKit/)

## Updating to New Versions

This repository includes an automated update script. See [MAINTAINING.md](MAINTAINING.md) for maintainer instructions.

## License

MobileVLCKit is licensed under LGPL v2.1 or later. See the [official VLC license](https://www.videolan.org/legal.html) for details.

This SPM wrapper repository is provided as-is for convenience and follows the same license terms.

## Credits

- **VLC media player** and **MobileVLCKit** are developed by [VideoLAN](https://www.videolan.org/)
- This Swift Package wrapper is maintained by [Roman Brovko](https://github.com/rbrovko)

## Support

For VLC/MobileVLCKit issues, please use the [official VLC forums](https://forum.videolan.org/).

For SPM packaging issues specific to this repository, open an issue on [GitHub](https://github.com/rbrovko/MobileVLCKit-SPM/issues).
