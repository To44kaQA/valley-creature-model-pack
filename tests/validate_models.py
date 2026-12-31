"""Static package and model integrity checks. No Roblox Studio runtime required."""
from pathlib import Path
import hashlib
import json
import xml.etree.ElementTree as ET

ROOT = Path(__file__).resolve().parents[1]
manifest = json.loads((ROOT / "model_manifest.json").read_text())
assert len(manifest) == 4
assert {m["name"] + ".rbxmx" for m in manifest} == {p.name for p in (ROOT / "models").glob("*.rbxmx")}
for model in manifest:
    file = ROOT / "models" / (model["name"] + ".rbxmx")
    raw = file.read_bytes()
    assert len(raw) == model["bytes"], file
    assert hashlib.sha256(raw).hexdigest() == model["sha256"], file
    xml = ET.fromstring(raw)
    items = list(xml.iter("Item"))
    refs = {item.attrib.get("referent") for item in items}
    assert sum(i.get("class") == "Part" for i in items) == model["parts"], file
    assert sum(i.get("class") == "Snap" for i in items) == model["snap_joints"], file
    assert not any(i.get("class") in {"Script", "LocalScript", "ModuleScript"} for i in items), file
    assert all(r.text in {None, "null", "nil"} or r.text in refs for r in xml.iter("Ref")), file
    print(f"{file.name}: validated {model['parts']} Parts")
print("All four models passed static validation; Studio runtime testing remains manual.")
