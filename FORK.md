<!-- NAMING-OK: FORK.md is the file name the fork standard requires -->
# Fork of seanime-suwayomi (https://github.com/oktavianto/seanime-suwayomi), licence MIT
Fork point: cfef040 on 2026-11-08. Last synced: cfef040 on 2026-12-15. Gap: 0 commits.

Purpose: a parked fork kept only as a bookmark. Nothing we run uses it (checked 2026-12-15 in personal-infra, mkb-vpsops, mkb-agentops, mkb-winops and Coolify). Seanime is a removed and banned program in mkb-winops.

Sync command (in a local clone): `git remote add upstream https://github.com/oktavianto/seanime-suwayomi.git && git fetch upstream --tags && git merge upstream/main`.

## Overlay folders (ours, new files only)
- FORK.md
- lefthook.yml: Betterleaks on commit and push (run `lefthook install` once per clone)

## Extension points we use
- None.

## Patch register (edits inside upstream files)
| File | Why | Hook considered | Forwarded | Exit plan | Last-Update |
|---|---|---|---|---|---|
| .gitignore | Ignore key and secret files (house secret floor) | none | no | keep | 2026-12-15 |
| src/provider.js, dist/ (built by `node build.js`) | Log in to a Suwayomi server in `ui_login` (multi-user) mode, which ignores Basic auth on its API | none | no | drop when upstream supports it | 2026-12-25 |

## Carried upstream-bound changes
None.

## Upgrade log
| Date | From | To | Conflicts | Notes |
|---|---|---|---|---|
| 2026-12-15 | cfef040 | cfef040 | none | Applied the minimal fork standard |
