#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

TAURI_CONF="src-tauri/tauri.conf.json"
CARGO_TOML="src-tauri/Cargo.toml"
CARGO_LOCK="src-tauri/Cargo.lock"
PACKAGE_JSON="package.json"
SNAPCRAFT="snap/snapcraft.yaml"
FLATPAK_METAINFO="flatpak/com.xanmoy.Kite.metainfo.xml"

if [[ $# -ne 1 ]]; then
    echo "Usage:"
    echo "  $0 patch"
    echo "  $0 minor"
    echo "  $0 major"
    echo "  $0 X.Y.Z"
    exit 1
fi

for file in "$TAURI_CONF" "$CARGO_TOML" "$PACKAGE_JSON"; do
    if [[ ! -f "$file" ]]; then
        echo "Error: required file not found: $file"
        exit 1
    fi
done

if [[ -n "$(git status --porcelain)" ]]; then
    echo
    echo "Error: working tree is not clean."
    echo
    git status --short
    echo
    echo "Commit your changes before creating a release."
    exit 1
fi

CURRENT_VERSION=$(python3 - "$TAURI_CONF" <<'PY'
import json
import sys

with open(sys.argv[1], "r", encoding="utf-8") as f:
    print(json.load(f)["version"])
PY
)

if [[ ! "$CURRENT_VERSION" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
    echo "Error: invalid current version: $CURRENT_VERSION"
    exit 1
fi

IFS='.' read -r MAJOR MINOR PATCH <<< "$CURRENT_VERSION"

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
            exit 1
        fi
        ;;
esac

NEW_VERSION="$MAJOR.$MINOR.$PATCH"
TAG="v$NEW_VERSION"

if git rev-parse "$TAG" >/dev/null 2>&1; then
    echo "Error: tag $TAG already exists."
    exit 1
fi

echo
echo "======================================"
echo "           Kite Release"
echo "======================================"
echo
echo "Current version : $CURRENT_VERSION"
echo "New version     : $NEW_VERSION"
echo "Git tag         : $TAG"
echo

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
    raise SystemExit("Error: could not update Cargo.toml")

with open(path, "w", encoding="utf-8") as f:
    f.write(text)
PY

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
    raise SystemExit("Error: could not update snap/snapcraft.yaml")

with open(path, "w", encoding="utf-8") as f:
    f.write(text)
PY
fi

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
    raise SystemExit("Error: could not update Flatpak metainfo")

with open(path, "w", encoding="utf-8") as f:
    f.write(text)
PY
fi

echo
echo "Updating Cargo.lock..."

cargo check \
    --manifest-path src-tauri/Cargo.toml \
    --quiet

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

[[ "$TAURI_VERSION" == "$NEW_VERSION" ]] || {
    echo "Error: Tauri version mismatch."
    exit 1
}

[[ "$PACKAGE_VERSION" == "$NEW_VERSION" ]] || {
    echo "Error: package.json version mismatch."
    exit 1
}

[[ "$CARGO_VERSION" == "$NEW_VERSION" ]] || {
    echo "Error: Cargo version mismatch."
    exit 1
}

if [[ -f "$SNAPCRAFT" ]]; then
    SNAP_VERSION=$(grep -m1 '^version:' "$SNAPCRAFT" |
        sed -E "s/version:[[:space:]]*['\"]?([^'\"]+)['\"]?/\1/")

    [[ "$SNAP_VERSION" == "$NEW_VERSION" ]] || {
        echo "Error: Snap version mismatch."
        exit 1
    }
fi

if [[ -f "$FLATPAK_METAINFO" ]]; then
    FLATPAK_VERSION=$(grep -m1 '<release version=' "$FLATPAK_METAINFO" |
        sed -E 's/.*version="([^"]+)".*/\1/')

    [[ "$FLATPAK_VERSION" == "$NEW_VERSION" ]] || {
        echo "Error: Flatpak version mismatch."
        exit 1
    }
fi

echo "All versions are $NEW_VERSION"

echo
echo "======================================"
echo "           Version Changes"
echo "======================================"
echo

git diff -- \
    "$PACKAGE_JSON" \
    "$TAURI_CONF" \
    "$CARGO_TOML" \
    "$CARGO_LOCK" \
    "$SNAPCRAFT" \
    "$FLATPAK_METAINFO" || true

echo

read -r -p "Create and push $TAG? [y/N] " CONFIRM

if [[ "$CONFIRM" != "y" && "$CONFIRM" != "Y" ]]; then
    echo
    echo "Release cancelled."
    echo "Version files were changed locally."
    exit 0
fi

echo
echo "Creating release commit..."

git add \
    "$PACKAGE_JSON" \
    "$TAURI_CONF" \
    "$CARGO_TOML" \
    "$CARGO_LOCK"

if [[ -f "$SNAPCRAFT" ]]; then
    git add "$SNAPCRAFT"
fi

if [[ -f "$FLATPAK_METAINFO" ]]; then
    git add "$FLATPAK_METAINFO"
fi

git commit -m "chore: release $TAG"

echo
echo "Pushing main..."
git push origin main

echo
echo "Creating tag $TAG..."
git tag -a "$TAG" -m "Kite $TAG"

echo
echo "Pushing tag $TAG..."
git push origin "$TAG"

echo
echo "======================================"
echo "       Kite $NEW_VERSION Released"
echo "======================================"
echo
echo "GitHub Actions will now build the release."
echo