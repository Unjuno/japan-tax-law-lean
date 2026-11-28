from pathlib import Path
s = Path("build/_lean1013.log").read_text(encoding="utf-8", errors="replace").splitlines()
for l in s:
    if "Classical.choice" in l or "sorryAx" in l or "error:" in l or "unexpected axioms" in l:
        print(l[:400].encode("ascii", "backslashreplace").decode("ascii"))
