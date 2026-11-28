# They Didn't Live

A game built on the PostRetro engine, kept in its own repository. Game content
lives under `content/base/`: maps, textures, models and TypeScript scripts. The
mod id in script is `they-didnt-live`.

## The engine

The engine is a published PostRetro SDK build, unpacked per machine, at
`$env:POSTRETRO_ROOT` (default `~\Tools\postretro-sdk`). Tools
(`postretro-tool`, `prl-build`, `scripts-build`) come from its `bin\`; the
engine trees (`core/`, `sdk/`, `docs/`) from its root. `scripts\run.ps1` and
`scripts\build-map.ps1` resolve it for you.

Do not guess engine APIs. Consult the install:

- `docs/` for author-facing guides: `external-projects.md` (this workflow),
  `level_design.md`, `modding.md`, `scripting-reference.md`.
- `sdk/types/postretro.d.ts` for exact TypeScript signatures.
- Engine internals live in the engine source checkout (`../postretro`,
  `context/lib/index.md`); a published build has no `context/`.

Engine changes belong in the engine repository, not here. Do not copy engine
files into this repo, and do not edit the install from here.
