"""Reuse only cache files whose full source dependency tree is unchanged."""
from pathlib import Path
import re
import sys
from functools import lru_cache

overlay, target, early, early_cache, late, late_cache = (
    Path(arg).resolve() for arg in sys.argv[1:]
)
target.mkdir(parents=True, exist_ok=True)
import_line = re.compile(r"^import (\w+)", re.M)

for original, cache in ((late, late_cache), (early, early_cache)):
    @lru_cache
    def unchanged(name):
        file = overlay / (name + ".lean")
        old = original / file.name
        if not file.is_file():
            return not old.is_file()
        if not old.is_file() or (not file.samefile(old) and file.read_bytes() != old.read_bytes()):
            return False
        return all(unchanged(dep) for dep in import_line.findall(file.read_text()))
    copied = 0
    for obj in cache.glob("*.olean"):
        if not (overlay / (obj.stem + ".lean")).is_file():
            continue
        dest = target / obj.name
        if dest.exists() or not unchanged(obj.stem):
            continue
        dest.symlink_to(obj)
        copied += 1
    print(f"{copied} unchanged modules reused from {original.name}.")
