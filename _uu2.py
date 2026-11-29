import subprocess
s = subprocess.check_output(["git", "status", "--short"], text=True, encoding="utf-8", errors="replace").splitlines()
u = [l[3:] for l in s if l.startswith("UU")]
print("UU", len(u))
print("\n".join(u[:50]))
