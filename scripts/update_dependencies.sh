#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TEMP="$(mktemp -d)"

trap 'rm -rf "$TEMP"' EXIT

cd "$ROOT"

vendor_git() {
    local name="$1"
    local repository="$2"
    local version="$3"
    local destination="$ROOT/third_party/$name"

    echo "Updating $name to $version"

    git clone \
        --depth 1 \
        --branch "$version" \
        "$repository" \
        "$TEMP/$name"

    local revision
    revision="$(git -C "$TEMP/$name" rev-parse HEAD)"

    rm -rf "$TEMP/$name/.git"

    rm -rf "$destination"
    mv "$TEMP/$name" "$destination"

    printf '%s\t%s\t%s\t%s\n' \
        "$name" "$repository" "$version" "$revision" \
        >> "$TEMP/versions.tsv"
}

vendor_git \
    zlib \
    https://github.com/madler/zlib.git \
    v1.4

vendor_git \
    libpng \
    https://github.com/pnggroup/libpng.git \
    v1.6.59

vendor_git \
    freetype2 \
    https://gitlab.freedesktop.org/freetype/freetype.git \
    VER-2-15-0

vendor_git \
    gtest \
    https://github.com/google/googletest.git \
    v1.18.0

vendor_git \
    libwebp \
    https://chromium.googlesource.com/webm/libwebp \
    v1.6.0

cp "$TEMP/versions.tsv" \
    "$ROOT/third_party/VERSIONS.tsv"

echo "Dependencies updated."