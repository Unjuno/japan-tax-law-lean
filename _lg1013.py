from pathlib import Path
s = Path("build/_lean1013.log").read_text(encoding="utf-8", errors="replace").splitlines()
print("lines", len(s))
for l in s:
    if "error" in l.lower() or "FAIL" in l or "axiom" in l.lower():
        print(l[:300].encode("ascii", "backslashreplace").decode("ascii"))
print("TAIL")
print("\n".join(s[-20:]).encode("ascii", "backslashreplace").decode("ascii"))
