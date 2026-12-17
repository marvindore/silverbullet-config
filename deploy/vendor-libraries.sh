#!/bin/sh
# Copies pinned third-party libraries into <space>/Library/.
# Usage: vendor-libraries.sh <space folder>
# To update a library, change its SHA below and redeploy. Nothing here follows a branch.
#
# A library's page and the files in its `files:` frontmatter go to Library/<author>/,
# the same place the Library Manager puts them. Only those files are copied, so a
# repository's README or CHANGELOG never lands in the space.
set -eu

SPACE="${1:?usage: vendor-libraries.sh <space folder>}"
. "$(dirname "$0")/sync.sh"

SILVERWARE_REPO="https://github.com/damesene/silverware-libraries.git"
SILVERWARE_SHA="0221b15aa0ee5e7c5c8cb4d26b7dc805f068577d"
# Order does not matter. silverware-core is required by the others.
SILVERWARE_LIBS="core table layout database assets assets-pdf assets-docx assets-xlsx toolbar icons editor tags chart"

EXCALIDRAW_REPO="https://github.com/LogeshG5/silverbullet-excalidraw.git"
EXCALIDRAW_SHA="874f50c32b10e064faa069a81393b75f80a5d277"

# Official SilverBullet libraries: only Pele is used.
OFFICIAL_REPO="https://github.com/silverbulletmd/silverbullet-libraries.git"
OFFICIAL_SHA="dfca1b9748e36290dc7702ab64037a1bbf73c9a2"

# Pele draws mermaid blocks. Its page would load the renderer from a CDN at run time when no
# local copy exists, so the page is installed only after the bundle passes its checksum.
# pele@1.13.0 dist/pele.js, same bytes as the npm tarball (integrity checked when pinned).
PELE_URL="https://cdn.jsdelivr.net/npm/pele@1.13.0/dist/pele.js"
PELE_SHA256="37bea5005aa6d2dde929032ced5d2958cf642667cbc1fe675f9dfacf4ba15a51"


# Shallow fetch of one commit into $2.
fetch_sha() {
    rm -rf "$2"
    mkdir -p "$2"
    git -C "$2" init -q
    git -C "$2" remote add origin "$1"
    git -C "$2" fetch -q --depth 1 origin "$3"
    git -C "$2" checkout -q FETCH_HEAD
}

# fetch_verified <url> <sha256> <dest file>: download, check the checksum, then copy if changed.
# Returns 1 and installs nothing when the download fails or the checksum differs.
fetch_verified() {
    tmp="$(mktemp)"
    if command -v wget >/dev/null 2>&1; then
        wget -q -O "$tmp" "$1" || { rm -f "$tmp"; echo "vendor: download failed: $1" >&2; return 1; }
    else
        curl -fsSL -o "$tmp" "$1" || { rm -f "$tmp"; echo "vendor: download failed: $1" >&2; return 1; }
    fi
    got="$(sha256sum "$tmp" | cut -d' ' -f1)"
    if [ "$got" != "$2" ]; then
        rm -f "$tmp"
        echo "vendor: CHECKSUM MISMATCH for $1 (got $got), not installed" >&2
        return 1
    fi
    chmod 644 "$tmp"
    copy_if_changed "$tmp" "$3"
    rm -f "$tmp"
}

# Lines under `files:` in the frontmatter of $1, without the "- ".
frontmatter_files() {
    awk '
        NR == 1 && $0 == "---" { fm = 1; next }
        fm && $0 == "---" { exit }
        fm && /^files:/ { in_files = 1; next }
        fm && in_files && /^- / { sub(/^- /, ""); print; next }
        fm && in_files { in_files = 0 }
    ' "$1"
}

# install_library <source dir> <library page, relative to it> <destination dir>
install_library() {
    src="$1"; page="$2"; dest="$3"
    pagedir="$(dirname "$page")"
    copy_if_changed "$src/$page" "$dest/$(basename "$page")"
    frontmatter_files "$src/$page" | while IFS= read -r f; do
        [ -n "$f" ] || continue
        copy_if_changed "$src/$pagedir/$f" "$dest/$f"
    done
}

WORK=/tmp/vendor
rm -rf "$WORK"

echo "vendor: silverware @ $SILVERWARE_SHA"
fetch_sha "$SILVERWARE_REPO" "$WORK/silverware" "$SILVERWARE_SHA"
for lib in $SILVERWARE_LIBS; do
    install_library "$WORK/silverware" "silverware-$lib/silverware-$lib.md" "$SPACE/Library/damesene"
done

echo "vendor: excalidraw @ $EXCALIDRAW_SHA"
fetch_sha "$EXCALIDRAW_REPO" "$WORK/excalidraw" "$EXCALIDRAW_SHA"
# Its library page is PLUG.md. It installs as Library/LogeshG5/silverbullet-excalidraw.md.
copy_if_changed "$WORK/excalidraw/PLUG.md" "$SPACE/Library/LogeshG5/silverbullet-excalidraw.md"
frontmatter_files "$WORK/excalidraw/PLUG.md" | while IFS= read -r f; do
    [ -n "$f" ] || continue
    copy_if_changed "$WORK/excalidraw/$f" "$SPACE/Library/LogeshG5/$f"
done

echo "vendor: official libraries @ $OFFICIAL_SHA"
fetch_sha "$OFFICIAL_REPO" "$WORK/official" "$OFFICIAL_SHA"
if fetch_verified "$PELE_URL" "$PELE_SHA256" "$SPACE/Library/silverbulletmd/Pele/pele.js"; then
    copy_if_changed "$WORK/official/Library/silverbulletmd/Pele.md" "$SPACE/Library/silverbulletmd/Pele.md"
else
    echo "vendor: Pele skipped" >&2
fi

rm -rf "$WORK"
echo "vendor: done"
