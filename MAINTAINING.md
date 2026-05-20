# Maintaining MobileVLCKit-SPM

This guide is for repository maintainers who need to update MobileVLCKit to new versions.

## Prerequisites

- macOS with Xcode and Swift installed
- Git access to this repository
- Access to create GitHub Releases

## Quick Update Process

When a new MobileVLCKit version is released by VideoLAN:

### 1. Run the Update Script

```bash
./update.sh <version> <download_url>
```

**Example:**
```bash
./update.sh 3.7.4 https://download.videolan.org/pub/cocoapods/prod/MobileVLCKit-3.7.4-abc123.tar.xz
```

### 2. What the Script Does

The `update.sh` script automatically:
- Downloads the MobileVLCKit `.tar.xz` archive from VideoLAN
- Extracts the XCFramework
- Re-packages it as a `.zip` file
- Computes the Swift Package checksum
- Updates `Package.swift` with new version and checksum
- Leaves the `.zip` file ready for GitHub Release upload

### 3. Verify Changes

Check that `Package.swift` was updated correctly:

```swift
let version = "3.7.4"  // ← new version
let checksum = "..."   // ← new checksum
```

### 4. Commit and Tag

```bash
git add Package.swift
git commit -m "Update MobileVLCKit to 3.7.4"
git tag 3.7.4
git push origin main --tags
```

### 5. Create GitHub Release

1. Go to: `https://github.com/rbrovko/MobileVLCKit-SPM/releases/new`
2. Select the tag you just pushed (e.g., `3.7.4`)
3. Set release title: `MobileVLCKit 3.7.4`
4. Add release notes (see template below)
5. **Important:** Attach the `MobileVLCKit-<version>.zip` file created by the script
6. Publish release

#### Release Notes Template

```markdown
## MobileVLCKit 3.7.4

This release updates MobileVLCKit to version 3.7.4.

### What's Changed
- Updated to MobileVLCKit 3.7.4
- See [VLC release notes](https://code.videolan.org/videolan/VLCKit/-/releases) for details

### Installation
Add to your `Package.swift`:
```swift
.package(url: "https://github.com/rbrovko/MobileVLCKit-SPM.git", from: "3.7.4")
```

**Full Changelog**: https://github.com/rbrovko/MobileVLCKit-SPM/compare/3.7.3...3.7.4
```

## Finding New Releases

### Official Sources

Check these locations for new MobileVLCKit releases:

1. **CocoaPods CDN:**
   - https://cdn.cocoapods.org/
   - Look for `MobileVLCKit` pod updates

2. **VideoLAN Repository:**
   - https://code.videolan.org/videolan/VLCKit/-/releases
   - Official release announcements

3. **Download URLs:**
   - Format: `https://download.videolan.org/pub/cocoapods/prod/MobileVLCKit-<version>-<hash>.tar.xz`
   - You'll need the full URL with the correct hash for each version

### Getting the Download URL

The easiest way to find the correct download URL:

```bash
# Check the CocoaPods spec for the version
curl -s https://cdn.cocoapods.org/Specs/5/8/e/MobileVLCKit/<version>/MobileVLCKit.podspec.json | grep "http"
```

Or visit: `https://cdn.cocoapods.org/Specs/5/8/e/MobileVLCKit/`

## Troubleshooting

### Script Fails with "sed: illegal option"

The script uses macOS-specific `sed` syntax. If you're on Linux, modify the sed lines:

```bash
# Change from:
sed -i '' "s/pattern/replacement/" Package.swift

# To:
sed -i "s/pattern/replacement/" Package.swift
```

### Checksum Mismatch Error

If users report checksum errors:

1. Re-download the archive from VideoLAN
2. Verify the archive integrity
3. Re-run the update script
4. Create a new patch release

### XCFramework Extraction Issues

If the archive structure changes:

1. Manually extract and inspect: `tar -xf archive.tar.xz`
2. Update the script's extraction path if needed
3. Ensure `MobileVLCKit.xcframework` is at the root of the zip

## Version Numbering

This repository follows MobileVLCKit's version numbers exactly:
- No prefix (not `v3.7.4`, just `3.7.4`)
- Matches official VideoLAN releases
- Tags should match versions in Package.swift

## Testing

Before publishing a release:

1. **Local Test:**
   ```bash
   # In a test iOS project
   swift package resolve
   ```

2. **Xcode Integration Test:**
   - Create a new iOS project
   - Add this package via SPM
   - Build and verify it resolves correctly

3. **Runtime Test:**
   ```swift
   import MobileVLCKit
   let player = VLCMediaPlayer()
   print("VLC Version: \(VLCLibrary.version())")
   ```

## Rollback Procedure

If a release has critical issues:

1. Delete the GitHub Release (keeps the tag)
2. Delete the tag: `git push --delete origin 3.7.4`
3. Revert the commit: `git revert HEAD`
4. Push: `git push origin main`
5. Notify users via GitHub issue

## Automation Ideas

Consider setting up:
- GitHub Actions to monitor VideoLAN releases
- Automated PR creation when new versions are detected
- Automated testing before release publication

## Questions?

Open an issue on GitHub or contact the repository maintainers.
