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

## Project knowledge

Durable project knowledge lives in the agent context library, `agent-context/`,
which travels with the repo through Git. Start at `agent-context/index.html`:
it routes tasks to docs and says where new knowledge goes. Read
`agent-context/style.html` before writing docs, comments or context files.

Never save project facts, decisions or preferences to per-machine agent memory.
It stays on one machine; no other agent sees it. Add what a future agent needs
to the library instead.

Human-facing docs live in `docs/` (start at `docs/index.html`).
