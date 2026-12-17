# silverbullet-config

Public, generic SilverBullet config. Shared by work and home. Requires SilverBullet **3.0 or later**.

- `Library/Local/` — pages copied into `<space>/Library/Local` at each stack start.
  Local edits in that folder are overwritten. Put private pages elsewhere under `Library/`:
  SilverBullet 3 only runs `space-lua` and `space-style` blocks from `Library/`.
- `deploy/` — compose files, the init script and the library list. For Portainer (git stack) and local Docker.

## Deploy

SilverBullet 3 keeps its server data (`spaces.json`, `users.json`) apart from the notes.
Compose mounts both: `DATA_PATH` as `/data` and `SPACE_PATH` as `/notes`.
The image is pinned (`SB_VERSION`). Change it on purpose to upgrade.

Home (Portainer): new stack, build method Repository, compose path
`deploy/docker-compose.yml`. Set the variables from `deploy/.env.example`.
On the first start, open the server, create the admin account, then create the first space:
name it `SilverBullet`, folder `/notes`, path `/`.

Work: add `-f deploy/docker-compose.work.yml` and set `CA_BUNDLE`. It sets `SB_LOCAL_MODE=1`:
the init container seeds a single space and no accounts, so the local port opens straight into the notes.

## Init container

`deploy/init.sh` runs before the server on every deploy:

1. Seeds `spaces.json` and `users.json` in local mode, only when missing.
2. Replaces `Library/Local` in the space with this repo's copy.
3. Runs `deploy/vendor-libraries.sh`.

## Third-party libraries

`deploy/vendor-libraries.sh` copies pinned commits of these into `Library/`:

| Library | Source | Gives you |
|---|---|---|
| Silverware (core, table, layout, database, assets, toolbar, icons, editor) | `damesene/silverware-libraries` | Notion-style databases (table, list, board, calendar, timeline), editable tables, columns, file cards, a selection toolbar |
| Silverware Tags, Chart | same repo | A tag manager and panel (rename, merge, bulk tag, undo), and charts from tables or Mermaid `xychart`/`pie` blocks |
| Pele | same repo, plus `pele@1.13.0` | Fast Mermaid-syntax diagrams with zoom and pan. The renderer is downloaded at deploy and checked against a SHA-256; without it Pele is not installed, so it never loads code from a CDN at run time |
| Excalidraw | `LogeshG5/silverbullet-excalidraw` | Drawings in pages |

To update one, change its SHA (or checksum) in the script and redeploy. Nothing follows a branch.
A download that fails or does not match its checksum is skipped with a warning; the deploy continues.
Full-text search needs no library: SilverBullet 3 has it built in (`Space: Search`).

## Pages

| Page | Purpose |
|---|---|
| `Themes/Studio` | Shared shape, spacing and Notion-style polish (neutral shadows, quotes, tasks, tables, page links, line spacing, slash menu) for the Studio themes, scoped to them |
| `Themes/Studio/Light`, `Themes/Studio/Dark` | The two themes: palette and font suggestions only |
| `Features` | Follows the system light or dark setting, turns off the built-in selection bubble |
| `Tree` | Left sidebar tree. Built in. No plug. |
| `Banner` | Page cover from `banner:` frontmatter |
| `Keys`, `Dashboard` | Shortcut and dashboard |

## Test locally

```sh
cd deploy
mkdir -p ~/.cache/sb-dev/{data,space,study}
cat > /tmp/sb-dev.env << EOF
DATA_PATH=$HOME/.cache/sb-dev/data
SPACE_PATH=$HOME/.cache/sb-dev/space
STUDY_PATH=$HOME/.cache/sb-dev/study
BIND=127.0.0.1:3099
SB_LOCAL_MODE=1
CFG_SRC=$PWD/..
EOF
docker compose --env-file /tmp/sb-dev.env -p sb-dev -f docker-compose.yml -f docker-compose.dev.yml up -d
```

`docker-compose.dev.yml` mounts this working tree, so uncommitted changes deploy. With Colima, keep the
folders under `$HOME`: Colima shares only that.

Never commit secrets or internal names here.
