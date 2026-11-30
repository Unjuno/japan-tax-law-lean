import subprocess
s = subprocess.check_output(["git","status","--short"], text=True, encoding="utf-8", errors="replace").splitlines()
print("UU", sum(1 for l in s if l.startswith("UU")))
print("untracked", [l for l in s if l.startswith("??")][:10])
