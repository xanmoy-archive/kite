#!/usr/bin/env bash

set -euo pipefail

# ============================================================
# Kite Release Script
#
# Usage:
#   ./scripts/release.sh patch
#   ./scripts/release.sh minor
#   ./scripts/release.sh major
#   ./scripts/release.sh 0.3.0
#
# Example:
#   ./scripts/release.sh patch
#
# This will:
#   1. Calculate the new version
#   2. Update all Kite version files
#   3. Update Cargo.lock
#   4. Show the changes
#   5. Commit the release
#   6. Push main
#   7. Create the Git tag
#   8. Push the tag
#
# GitHub Actions then builds the release.
# ============================================================

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

TAURI_CONF="src-tauri/tauri.conf.json"
CARGO_TOML="src-tauri/Cargo.toml"
PACKAGE_JSON="package.json"
SNAPCRAFT="snap/snapcraft.yaml"
FLATPAK_METAINFO="flatpak/com.xanmoy.Kite.metainfo.xml"

# ------------------------------------------------------------
# Check arguments
# ------------------------------------------------------------

if [[ $# -ne 1 ]]; then
    echo
    echo "Usage:"
    echo "  $0 patch"
    echo "  $0 minor"
    echo "  $0 major"
    echo "  $0 X.Y.Z"
    echo
    exit 1
fi

# ------------------------------------------------------------
# Check required files
# ------------------------------------------------------------

for file in "$TAURI_CONF" "$CARGO_TOML" "$PACKAGE_JSON"; do
    if [[ ! -f "$file" ]]; then
        echo "Error: required file not found:"
        echo "  $file"
        exit 1
    fi
done

# ------------------------------------------------------------
# Check working tree
# ------------------------------------------------------------

if [[ -n "$(git status --porcelain)" ]]; then
    echo
    echo "Error: working tree is not clean."
    echo
    echo "Please commit your changes before creating a release."
    echo
    git status --short
    echo
    exit 1
fi

# ------------------------------------------------------------
# Read current version
# ------------------------------------------------------------

CURRENT_VERSION=$(python3 - "$TAURI_CONF" <<'PY'
import json
import sys

with open(sys.argv[1], "r", encoding="utf-8") as f:
    data = json.load(f)

print(data["version"])
PY
)

if [[ ! "$CURRENT_VERSION" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
    echo "Error: invalid current version: $CURRENT_VERSION"
    exit 1
fi

IFS='.' read -r MAJOR MINOR PATCH <<< "$CURRENT_VERSION"

# ------------------------------------------------------------
# Calculate new version
# ------------------------------------------------------------

case "$1" in

    patch)
        PATCH=$((PATCH + 1))
        ;;

    minor)
        MINOR=$((MINOR + 1))
        PATCH=0
        ;;

    major)
        MAJOR=$((MAJOR + 1))
        MINOR=0
        PATCH=0
        ;;

    *)
        if [[ "$1" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
            IFS='.' read -r MAJOR MINOR PATCH <<< "$1"
        else
            echo "Error: invalid version '$1'"
            echo
            echo "Use:"
            echo "  patch"
            echo "  minor"
            echo "  major"
            echo "  X.Y.Z"
            exit 1
        fi
        ;;
esac

NEW_VERSION="$MAJOR.$MINOR.$PATCH"
TAG="v$NEW_VERSION"

# ------------------------------------------------------------
# Check tag
# ------------------------------------------------------------

if git rev-parse "$TAG" >/dev/null 2>&1; then
    echo
    echo "Error: Git tag $TAG already exists."
    echo
    exit 1
fi

# ------------------------------------------------------------
# Display release information
# ------------------------------------------------------------

echo
echo "======================================"
echo "           Kite Release"
echo "======================================"
echo
echo "Current version : $CURRENT_VERSION"
echo "New version     : $NEW_VERSION"
echo "Git tag         : $TAG"
echo
echo "Files to update:"
echo "  - $PACKAGE_JSON"
echo "  - $TAURI_CONF"
echo "  - $CARGO_TOML"

if [[ -f "$SNAPCRAFT" ]]; then
    echo "  - $SNAPCRAFT"
fi

if [[ -f "$FLATPAK_METAINFO" ]]; then
    echo "  - $FLATPAK_METAINFO"
fi

echo

# ------------------------------------------------------------
# Update package.json
# ------------------------------------------------------------

python3 - "$PACKAGE_JSON" "$NEW_VERSION" <<'PY'
import json
import sys

path = sys.argv[1]
version = sys.argv[2]

with open(path, "r", encoding="utf-8") as f:
    data = json.load(f)

data["version"] = version

with open(path, "w", encoding="utf-8") as f:
    json.dump(data, f, indent=2)
    f.write("\n")
PY

# ------------------------------------------------------------
# Update tauri.conf.json
# ------------------------------------------------------------

python3 - "$TAURI_CONF" "$NEW_VERSION" <<'PY'
import json
import sys

path = sys.argv[1]
version = sys.argv[2]

with open(path, "r", encoding="utf-8") as f:
    data = json.load(f)

data["version"] = version

with open(path, "w", encoding="utf-8") as f:
    json.dump(data, f, indent=2)
    f.write("\n")
PY

# ------------------------------------------------------------
# Update Cargo.toml
# ------------------------------------------------------------

python3 - "$CARGO_TOML" "$NEW_VERSION" <<'PY'
import re
import sys

path = sys.argv[1]
version = sys.argv[2]

with open(path, "r", encoding="utf-8") as f:
    text = f.read()

pattern = r'(\[package\][\s\S]*?\nversion\s*=\s*)"[^"]+"'

text, count = re.subn(
    pattern,
    rf'\1"{version}"',
    text,
    count=1,
)

if count != 1:
    raise SystemExit("Error: could not update Cargo.toml version")

with open(path, "w", encoding="utf-8") as f:
    f.write(text)
PY

# ------------------------------------------------------------
# Update Snap version
# ------------------------------------------------------------

if [[ -f "$SNAPCRAFT" ]]; then

    python3 - "$SNAPCRAFT" "$NEW_VERSION" <<'PY'
import re
import sys

path = sys.argv[1]
version = sys.argv[2]

with open(path, "r", encoding="utf-8") as f:
    text = f.read()

pattern = r"(^version:\s*)['\"]?[0-9]+\.[0-9]+\.[0-9]+['\"]?"

text, count = re.subn(
    pattern,
    rf"\g<1>'{version}'",
    text,
    count=1,
    flags=re.MULTILINE,
)

if count != 1:
    raise SystemExit("Error: could not update snap/snapcraft.yaml version")

with open(path, "w", encoding="utf-8") as f:
    f.write(text)
PY

fi

# ------------------------------------------------------------
# Update Flatpak AppStream release version
# ------------------------------------------------------------

if [[ -f "$FLATPAK_METAINFO" ]]; then

    python3 - "$FLATPAK_METAINFO" "$NEW_VERSION" <<'PY'
import re
import sys

path = sys.argv[1]
version = sys.argv[2]

with open(path, "r", encoding="utf-8") as f:
    text = f.read()

pattern = r'(<release\s+version=")[^"]+(")'

text, count = re.subn(
    pattern,
    rf'\g<1>{version}\g<2>',
    text,
    count=1,
)

if count != 1:
    raise SystemExit(
        "Error: could not update Flatpak release version"
    )

with open(path, "w", encoding="utf-8") as f:
    f.write(text)
PY

fi

# ------------------------------------------------------------
# Update Cargo.lock
# ------------------------------------------------------------

echo
echo "Updating Cargo.lock..."

cargo check \
    --manifest-path src-tauri/Cargo.toml \
    --quiet

# ------------------------------------------------------------
# Verify versions
# ------------------------------------------------------------

echo
echo "Verifying versions..."

TAURI_VERSION=$(python3 - "$TAURI_CONF" <<'PY'
import json
import sys

with open(sys.argv[1], "r", encoding="utf-8") as f:
    print(json.load(f)["version"])
PY
)

PACKAGE_VERSION=$(python3 - "$PACKAGE_JSON" <<'PY'
import json
import sys

with open(sys.argv[1], "r", encoding="utf-8") as f:
    print(json.load(f)["version"])
PY
)

CARGO_VERSION=$(python3 - "$CARGO_TOML" <<'PY'
import re
import sys

with open(sys.argv[1], "r", encoding="utf-8") as f:
    text = f.read()

match = re.search(
    r'\[package\][\s\S]*?\nversion\s*=\s*"([^"]+)"',
    text,
)

if not match:
    raise SystemExit("Could not read Cargo version")

print(match.group(1))
PY
)

if [[ "$TAURI_VERSION" != "$NEW_VERSION" ]]; then
    echo "Error: Tauri version mismatch."
    exit 1
fi

if [[ "$PACKAGE_VERSION" != "$NEW_VERSION" ]]; then
    echo "Error: package.json version mismatch."
    exit 1
fi

if [[ "$CARGO_VERSION" != "$NEW_VERSION" ]]; then
    echo "Error: Cargo version mismatch."
    exit 1
fi

if [[ -f "$SNAPCRAFT" ]]; then

    SNAP_VERSION=$(grep -m1 '^version:' "$SNAPCRAFT" | sed -E "s/version:[[:space:]]*['\"]?([^'\"]+)['\"]?/\1/")

    if [[ "$SNAP_VERSION" != "$NEW_VERSION" ]]; then
        echo "Error: Snap version mismatch."
        exit 1
    fi

fi

if [[ -f "$FLATPAK_METAINFO" ]]; then

    FLATPAK_VERSION=$(grep -m1 '<release version=' "$FLATPAK_METAINFO" | sed -E 's/.*version="([^"]+)".*/\1/')

    if [[ "$FLATPAK_VERSION" != "$NEW_VERSION" ]]; then
        echo "Error: Flatpak version mismatch."
        exit 1
    fi

fi

echo "All versions are $NEW_VERSION"

# ------------------------------------------------------------
# Show changes
# ------------------------------------------------------------

echo
echo "======================================"
echo "           Version Changes"
echo "======================================"
echo

git diff -- \
    "$PACKAGE_JSON" \
    "$TAURI_CONF" \
    "$CARGO_TOML" \
    Cargo.lock \
    src-tauri/Cargo.lock \
    "$SNAPCRAFT" \
    "$FLATPAK_METAINFO" || true

echo

# ------------------------------------------------------------
# Confirm
# ------------------------------------------------------------

read -r -p "Create and push $TAG? [y/N] " CONFIRM

if [[ "$CONFIRM" != "y" && "$CONFIRM" != "Y" ]]; then
    echo
    echo "Release cancelled."
    echo "Version files were changed locally."
    echo
    exit 0
fi

# ------------------------------------------------------------
# Commit
# ------------------------------------------------------------

echo
echo "Creating release commit..."

git add \
    "$PACKAGE_JSON" \
    "$TAURI_CONF" \
    "$CARGO_TOML" \
    Cargo.lock \
    src-tauri/Cargo.lock

if [[ -f "$SNAPCRAFT" ]]; then
    git add "$SNAPCRAFT"
fi

if [[ -f "$FLATPAK_METAINFO" ]]; then
    git add "$FLATPAK_METAINFO"
fi

git commit -m "chore: release $TAG"

# ------------------------------------------------------------
# Push main
# ------------------------------------------------------------

echo
echo "Pushing main..."

git push origin main

# ------------------------------------------------------------
# Create tag
# ------------------------------------------------------------

echo
echo "Creating tag $TAG..."

git tag -a "$TAG" -m "Kite $TAG"

# ------------------------------------------------------------
# Push tag
# ------------------------------------------------------------

echo
echo "Pushing tag $TAG..."

git push origin "$TAG"

# ------------------------------------------------------------
# Done
# ------------------------------------------------------------

echo
echo "======================================"
echo "       Kite $NEW_VERSION Released"
echo "======================================"
echo
echo "Tag: $TAG"
echo
echo "GitHub Actions should now build:"
echo
echo "  Linux"
echo "    - DEB"
echo "    - RPM"
echo
echo "  Windows"
echo "    - MSI"
echo
echo "  macOS"
echo "    - DMG"
echo
echo "  Snap / Flatpak"
echo "    - Packaging metadata updated"
echo
echo "GitHub Release:"
echo "https://github.com/xanmoy/kite/releases/tag/$TAG"
echo
