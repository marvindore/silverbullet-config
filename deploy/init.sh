#!/bin/sh
# Init container for SilverBullet 3.x. Runs before the server on every deploy.
# 1. Started by the compose bootstrap, with SB_CFG_SRC set to this repo's checkout
# (the mounted working tree in dev, otherwise a shallow clone).
# 2. In local mode (SB_LOCAL_MODE=1), seeds /data/spaces.json and /data/users.json when missing.
# 3. Mirrors the repo's Library/Local into /notes/Library/Local.
# 4. Vendors the pinned third-party libraries.
set -eu

CFG="${SB_CFG_SRC:?SB_CFG_SRC is set by the compose bootstrap}"

# Server data root.
mkdir -p /data /notes
# Local mode (work Mac): one space at the root of the port, no accounts, no setup page.
# Seeded only when missing. Hosts without it (home) start the setup wizard instead:
# create the admin, then give the wizard the folder /notes.
if [ "${SB_LOCAL_MODE:-}" = "1" ]; then
    if [ ! -f /data/spaces.json ]; then
        echo "init: seeding /data/spaces.json (local mode)"
        cat > /data/spaces.json << 'JSON'
{"main":{"name":"SilverBullet","folder":"/notes","binding":{"prefix":""},"access":"write"}}
JSON
    fi
    # An empty users.json is a server without accounts: no setup page, no login.
    if [ ! -f /data/users.json ]; then
        echo "init: seeding /data/users.json (no accounts)"
        echo '{}' > /data/users.json
    fi
    chmod 600 /data/spaces.json /data/users.json
fi

# Managed pages. Local edits in Library/Local are overwritten, and pages removed from the repo
# are removed here. Files with the same content are left alone.
. "$CFG/deploy/sync.sh"
mirror_dir "$CFG/Library/Local" /notes/Library/Local

sh "$CFG/deploy/vendor-libraries.sh" /notes
echo "init: done"
