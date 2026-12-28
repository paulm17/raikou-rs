This is a Blood package (`package.blood` + `.blood` files).
Run `blood guide` for syntax/laws, `blood guide std` for typed stdlib signatures, and `blood guide list` for all topics.
Run `blood check` and `blood test` after edits (both auto-sync disk).

## Finding your way
- Start at `docs/components/README.md`. It maps every component: its folder, its source file, what it uses and what uses it.
- Before changing a component, read its `develop.md` and `tbd.md`. The rules for all of them are in `docs/components/develop.md`.
- After a change, update that component's folder, its row in the map, and "Used by" on the pages of anything it now uses.

## Before every commit
Run all of these. Don't commit while any of them fails:
- `blood check`, `blood test` and `blood lint`
- `sh scripts/check_layers.sh`: no package uses one above it.
- `sh scripts/check_docs.sh`: the component docs match the code.
