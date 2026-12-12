from pathlib import Path
from zipfile import ZipFile, ZIP_DEFLATED
root = Path(__file__).resolve().parents[1]
output = root / "StreamPal-Roku-sideload.zip"
with ZipFile(output, "w", ZIP_DEFLATED) as z:
    for p in sorted((root / "roku").rglob("*")):
        if p.is_file():
            z.write(p, p.relative_to(root / "roku"))
print(output)
