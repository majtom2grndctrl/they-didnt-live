# They Didn't Live

A game built on the PostRetro engine, kept in its own repository.

## Prerequisites

A published PostRetro SDK build, unpacked somewhere on this machine. The scripts
look for it at `$env:POSTRETRO_ROOT`, defaulting to `~\Tools\postretro-sdk`.
The editor's TypeScript setup (`content/base/tsconfig.json`) points at that
default location's `sdk/types/postretro.d.ts`; change its three `paths` if your
install lives elsewhere.

## Layout

```
postretro.toml        project marker (name, mod = "base")
content/base/         the game: maps, textures, models, scripts, start-script.ts
scripts/              run.ps1 and build-map.ps1
docs/                 design and direction docs (open docs/index.html)
agent-context/        conventions and decisions for AI coding agents
baked/                generated .prm material sidecars (ignored)
.build-caches/        disposable compiler scratch (ignored)
dist/                 distribution payloads (ignored)
```

## Everyday commands

Launch the authoring engine (boots to the fallback menu until a level exists):

```powershell
.\scripts\run.ps1
```

Compile a map at `content\base\maps\start.map`, then open it:

```powershell
.\scripts\build-map.ps1 start
```

```powershell
.\scripts\run.ps1 maps/start.prl
```

Build a distribution (needs at least one `maps` catalog entry in
`start-script.ts`):

```powershell
& "$HOME\Tools\postretro-sdk\bin\postretro-tool.exe" dist
```

The install's `docs/` covers the rest: `external-projects.md` (this workflow),
`level_design.md`, `modding.md` and `scripting-reference.md`.
