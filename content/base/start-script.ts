// Mod entry point. Runs once at engine init, before any level loads.
//
// Grow the manifest from here: the install's docs/modding.md and
// docs/scripting-reference.md cover what it can declare. Add a `maps` catalog
// entry (a plain "maps/<name>.prl" string literal) for each level that should
// ship in a distribution; `postretro-tool dist` refuses a mod with none.
import { defineMod } from "postretro";

export default defineMod({
  name: "They Didn't Live",
  id: "they-didnt-live",
  version: "0.1.0",
});
