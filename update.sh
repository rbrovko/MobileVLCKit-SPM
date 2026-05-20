#!/bin/bash
# update.sh — update MobileVLCKit to a new version
#
# Usage:
#   ./update.sh 3.7.4 https://download.videolan.org/pub/cocoapods/prod/MobileVLCKit-3.7.4-HASH.tar.xz
#
# After running:
#   1. Check Package.swift — version and checksum are updated
#   2. Commit, tag, and push
#   3. Create a GitHub Release and attach MobileVLCKit-<version>.zip

set -e

# ── arguments ──────────────────────────────────────────────────────────────
VERSION=$1
DOWNLOAD_URL=$2
GITHUB_REPO="rbrovko/MobileVLCKit-SPM"

if [ -z "$VERSION" ] || [ -z "$DOWNLOAD_URL" ]; then
    echo "Usage: ./update.sh <version> <download_url>"
    echo "Example: ./update.sh 3.7.4 https://download.videolan.org/pub/cocoapods/prod/MobileVLCKit-3.7.4-abc123.tar.xz"
    exit 1
fi

ARCHIVE="MobileVLCKit-${VERSION}.tar.xz"
ZIP="MobileVLCKit-${VERSION}.zip"
WORK_DIR=$(mktemp -d)

echo "📦 Downloading MobileVLCKit ${VERSION}..."
curl -L "$DOWNLOAD_URL" -o "$WORK_DIR/$ARCHIVE"

echo "📂 Extracting..."
tar -xf "$WORK_DIR/$ARCHIVE" -C "$WORK_DIR"

echo "🗜  Zipping XCFramework..."
# XCFramework is nested inside a subdirectory (e.g. MobileVLCKit-binary/)
XCFRAMEWORK_DIR=$(find "$WORK_DIR" -name "MobileVLCKit.xcframework" -maxdepth 3 | head -1 | xargs dirname)
if [ -z "$XCFRAMEWORK_DIR" ]; then
    echo "❌ MobileVLCKit.xcframework not found. Archive contents:"
    ls "$WORK_DIR"
    exit 1
fi
cd "$XCFRAMEWORK_DIR"
zip -r "$WORK_DIR/$ZIP" MobileVLCKit.xcframework
cd - > /dev/null

echo "🔐 Computing checksum..."
CHECKSUM=$(swift package compute-checksum "$WORK_DIR/$ZIP")
echo "   checksum: $CHECKSUM"

echo "📝 Updating Package.swift..."
sed -i '' "s/let version = \".*\"/let version = \"$VERSION\"/" Package.swift
sed -i '' "s/let checksum = \".*\"/let checksum = \"$CHECKSUM\"/" Package.swift

echo "💾 Copying zip for GitHub Releases upload..."
cp "$WORK_DIR/$ZIP" "./$ZIP"

echo ""
echo "✅ Done! Next steps:"
echo ""
echo "   1. Verify Package.swift:"
echo "      version  = $VERSION"
echo "      checksum = $CHECKSUM"
echo ""
echo "   2. Commit and tag:"
echo "      git add Package.swift"
echo "      git commit -m \"Update MobileVLCKit to $VERSION\""
echo "      git tag $VERSION"
echo "      git push origin main --tags"
echo ""
echo "   3. Create GitHub Release:"
echo "      https://github.com/$GITHUB_REPO/releases/new"
echo "      Tag: $VERSION"
echo "      Attach file: $ZIP"
echo ""

# Clean up temp directory
rm -rf "$WORK_DIR"
