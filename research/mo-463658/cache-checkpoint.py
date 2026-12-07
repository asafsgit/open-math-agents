"""Pack or restore a source-matched cache of successful local Lean builds."""
from hashlib import sha256
from pathlib import Path
from zipfile import ZipFile, ZIP_DEFLATED
import json
import sys
import time

mode, src_root, cache_root, target = sys.argv[1:]
source = Path(src_root).resolve()
cache = Path(cache_root).resolve()
archive = Path(target).resolve()
folders = {"geometry": "lean-geometry", "replay": "lean-replay"}

def digest(data):
    return sha256(data).hexdigest()

def relative(folder, name):
    return f"{folder}/{name}"

if mode == "pack":
    manifest = {"lean": "4.33.1", "entries": {}}
    with ZipFile(archive, "w", compression=ZIP_DEFLATED, compresslevel=4) as z:
        for folder, local in folders.items():
            for binary in sorted((cache / local).glob("*.olean")):
                source_path = source / folder / binary.with_suffix(".lean").name
                log = binary.with_suffix(".log")
                if not source_path.is_file() or not log.is_file():
                    continue
                age = time.time() - max(binary.stat().st_mtime, log.stat().st_mtime)
                if age < 3 or "error:" in log.read_text():
                    continue
                key = relative(folder, binary.name)
                data = binary.read_bytes()
                manifest["entries"][key] = {
                    "source_sha256": digest(source_path.read_bytes()),
                    "olean_sha256": digest(data),
                }
                z.writestr(key, data)
        z.writestr("manifest.json", json.dumps(manifest, indent=2))
    print(json.dumps({
        folder: sum(key.startswith(folder + "/") for key in manifest["entries"])
        for folder in folders
    }))
elif mode == "restore":
    with ZipFile(archive) as z:
        manifest = json.loads(z.read("manifest.json"))
        assert manifest["lean"] == "4.33.1"
        for key, expected in manifest["entries"].items():
            folder, name = key.split("/")
            assert folder in folders and name.endswith(".olean")
            leaf = Path(name).with_suffix(".lean").name
            assert digest((source / folder / leaf).read_bytes()) == expected["source_sha256"], key
            data = z.read(key)
            assert digest(data) == expected["olean_sha256"], key
            dest = cache / folders[folder]
            dest.mkdir(exist_ok=True)
            (dest / name).write_bytes(data)
    print(f"Restored {len(manifest['entries'])} source-matched compiled modules.")
else:
    raise SystemExit("Expected pack or restore")
