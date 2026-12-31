# Valley Creature Model Pack

**Initial release / experimental:** Studio import and runtime rendering still need manual verification.

Four sculpted, micro-voxel-style fantasy creatures created by [To44kaQA](https://github.com/To44kaQA) and selected from their Roblox Valley model gallery, packaged separately from the full game. Includes a small Luau model inspection and orbit-preview utility.

| Model | Original name | Parts |
| --- | --- | ---: |
| Small-Guardian | Малый страж | 814 |
| Shard-Golem | Осколок | 1,640 |
| Marionette | Марионетка | 932 |
| Marsh-Shadow | Болотная тень | 1,598 |

**4,984 total Parts.** These are detailed, static, anchored presentation models, not optimized character rigs. The individual limbs are grouped inside each model. Use a lower-detail rig or optimization pass before spawning many in a live game.

## Package contents

- `models/*.rbxmx`: four standalone Roblox Studio model files.
- `src/ModelGallery.luau`: reusable ViewportFrame preview controller, clone management, framing, orbit, zoom and object count.
- `examples/GalleryDemo.client.luau`: simple in-game gallery with previous/next, zoom and rotation controls.
- `model_manifest.json`: counts, removed external stage connections and file hashes.
- `default.project.json`: optional Rojo project mapping.

Only the four models listed above and the standalone gallery utility are included.

## How to use with Roblox Studio

1. Open a separate test place. Create a Folder named `ValleyCreatureModels` in ReplicatedStorage.
2. Import each `.rbxmx` file from `models/` via Roblox Studio's Insert from File action; move the models into that folder.
3. In ReplicatedStorage create `ValleyModelTools` (Folder), then `ModelGallery` (ModuleScript). Paste the contents of `src/ModelGallery.luau`.
4. Add a LocalScript to StarterPlayerScripts and paste `examples/GalleryDemo.client.luau`.
5. Press Play and verify each model in the gallery; previous/next changes the creature, plus/minus adjusts the view, and the rotation toggle stops/starts automatic orbit.
6. Alternatively use Rojo with `default.project.json` in a **new** test place, then perform the same checks.

## Verification and limitations

The four exported XML files were parsed again; Part and internal connection counts were verified, no executable scripts were embedded in the models, and no unresolved object references or external asset URLs were detected by the export checks. Links from each creature to its original display platform were removed, along with unnecessary instance IDs and opaque metadata. The original source files were not changed.

Neither import nor rendering has been tested in Roblox Studio. Run the [smoke tests](docs/SMOKE_TEST.md) in a separate test place; reports and bug fixes are welcome. Use `python3 tests/validate_models.py` to repeat the offline validation.

## Licensing

- Models in `models/`: [Creative Commons Attribution 4.0 International (CC BY 4.0)](https://creativecommons.org/licenses/by/4.0/). See [model license and attribution](models/LICENSE.md).
- Gallery code, examples, project configuration, test code and documentation: [MIT](LICENSE). The MIT license does not apply to the model assets.

Suggested attribution in your game credits: "Valley Creature Model Pack by To44kaQA, CC BY 4.0 — https://github.com/To44kaQA/valley-creature-model-pack". Indicate if you have modified the models.
