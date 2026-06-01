#!/bin/zsh
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
VERSION="${1:-1.0.0}"
IDENTIFIER="com.withoutbg.quickaction"
PKG_NAME="WithoutBG-Quick-Action-${VERSION}.pkg"
DIST_DIR="$ROOT_DIR/dist"
BUILD_DIR="$ROOT_DIR/build"
PKG_ROOT="$BUILD_DIR/pkgroot"

mkdir -p "$DIST_DIR"
rm -rf "$PKG_ROOT"
mkdir -p \
  "$PKG_ROOT/usr/local/bin" \
  "$PKG_ROOT/Library/Services/WithoutBG Remove Background.workflow/Contents/Resources"

install -m 755 "$ROOT_DIR/scripts/withoutbg-finder" "$PKG_ROOT/usr/local/bin/withoutbg-finder"
install -m 644 \
  "$ROOT_DIR/installer/Library/Services/WithoutBG Remove Background.workflow/Contents/Info.plist" \
  "$PKG_ROOT/Library/Services/WithoutBG Remove Background.workflow/Contents/Info.plist"
install -m 644 \
  "$ROOT_DIR/installer/Library/Services/WithoutBG Remove Background.workflow/Contents/Resources/document.wflow" \
  "$PKG_ROOT/Library/Services/WithoutBG Remove Background.workflow/Contents/Resources/document.wflow"

find "$PKG_ROOT" -name "._*" -delete
xattr -cr "$PKG_ROOT" 2>/dev/null || true
export COPYFILE_DISABLE=1
export COPY_EXTENDED_ATTRIBUTES_DISABLE=1

pkgbuild \
  --root "$PKG_ROOT" \
  --scripts "$ROOT_DIR/packaging/scripts" \
  --filter '(^|/)\._[^/]*$' \
  --filter '(^|/)\.DS_Store$' \
  --filter '(^|/)\.svn(/|$)' \
  --filter '(^|/)CVS(/|$)' \
  --identifier "$IDENTIFIER" \
  --version "$VERSION" \
  --install-location "/" \
  "$DIST_DIR/$PKG_NAME"

echo "Built: $DIST_DIR/$PKG_NAME"
