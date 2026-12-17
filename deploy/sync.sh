# Helpers for init.sh and vendor-libraries.sh. Sourced, not run.
# They touch a file only when its content changes. The notes folder may sync to a cloud drive
# (OneDrive at work), and rewriting identical files on every deploy would upload them again.

# copy_if_changed <src file> <dest file>
copy_if_changed() {
    mkdir -p "$(dirname "$2")"
    if [ ! -f "$2" ] || ! cmp -s "$1" "$2"; then
        cp "$1" "$2"
    fi
}

# mirror_dir <src dir> <dest dir>: make dest identical to src, changing only what differs.
mirror_dir() {
    mkdir -p "$2"
    (cd "$1" && find . -type f) | while IFS= read -r f; do
        copy_if_changed "$1/$f" "$2/$f"
    done
    (cd "$2" && find . -type f) | while IFS= read -r f; do
        [ -f "$1/$f" ] || rm -f "$2/$f"
    done
    find "$2" -mindepth 1 -type d -empty -delete
}
