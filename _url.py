import json
from pathlib import Path
d = json.loads(Path("build/_cr1013.json").read_text(encoding="utf-8"))
for r in d.get("check_runs", []):
    print(r["name"], r["status"], r.get("conclusion"), r.get("html_url"))
