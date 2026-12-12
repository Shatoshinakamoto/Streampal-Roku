from pathlib import Path
import json
import xml.etree.ElementTree as ET
from zipfile import ZipFile
root = Path(__file__).resolve().parents[1]
for p in (root / "roku").rglob("*.xml"):
    ET.parse(p)
items = json.loads((root / "roku/catalog.json").read_text())
required = {"id", "title", "description", "kind", "poster", "url", "streamFormat"}
assert items and all(required <= set(x) for x in items)
for item in items:
    if item["poster"].startswith("pkg:/"):
        assert (root / "roku" / item["poster"][5:]).is_file()
assert (root / "roku/source/main.brs").is_file()
assert "title=StreamPal" in (root / "roku/manifest").read_text()
archive = root / "StreamPal-Roku-sideload.zip"
if archive.exists():
    with ZipFile(archive) as z:
        assert "manifest" in z.namelist()
        assert "source/main.brs" in z.namelist()
        assert z.testzip() is None
print("PASS: XML, catalog schema, bundled poster, manifest, source and (if present) package structure.")
print("NOT TESTED: BrightScript compilation, SceneGraph runtime, media playback, provider integration.")
