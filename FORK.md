<!-- NAMING-OK: FORK.md is the file name the fork standard requires -->
# Fork of seanime-suwayomi (https://github.com/oktavianto/seanime-suwayomi), licence MIT
Fork point: cfef040 on 2026-11-08. Last synced: cfef040 on 2026-12-15. Gap: 0 commits.

Purpose: in use. Carries our `ui_login` patch, so the Seanime extensions can sign in to a multi-user Suwayomi server. An extension installed from our `dist/` takes its updates from this repo.

Install URL of this fork (the READMEs are upstream's and give the upstream URL, which lacks the patch): `https://raw.githubusercontent.com/fernquay/seanime-suwayomi/main/dist/suwayomi-launcher.json`

Sync command (in a local clone): `git remote add upstream https://github.com/oktavianto/seanime-suwayomi.git && git fetch upstream --tags && git merge upstream/main`.

## Overlay folders (ours, new files only)
- FORK.md
- lefthook.yml: Betterleaks on commit and push; on push also `scripts/check.js`, `scripts/test.js` and the manifest policy (run `lefthook install` once per clone; needs `betterleaks`, `conftest`, Node.js)
- policy/: conftest rule that the manifests in `dist/` point at this fork

## Extension points we use
- None.

## Patch register (edits inside upstream files)
| File | Why | Hook considered | Forwarded | Exit plan | Last-Update |
|---|---|---|---|---|---|
| .gitignore | Ignore key and secret files (house secret floor) | none | no | keep | 2026-12-15 |
| build.js (`REPO`) | The manifests point at this repo, so an upstream release does not replace the `ui_login` patch in an installed extension | none | no | drop with the `ui_login` patch | 2026-12-27 |
| src/provider.js, dist/ (built by `node build.js`) | Log in to a Suwayomi server in `ui_login` (multi-user) mode, which ignores Basic auth on its API | none | no | drop when upstream supports it | 2026-12-25 |

## Carried upstream-bound changes
None.

## Upgrade log
| Date | From | To | Conflicts | Notes |
|---|---|---|---|---|
| 2026-12-15 | cfef040 | cfef040 | none | Applied the minimal fork standard |
