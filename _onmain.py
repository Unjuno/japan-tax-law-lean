import json, subprocess
ids = {
 "b8c681082e69caab3f288bf5c824986816c4dde9fb96a4ff4338c23802a970a4":"art15 exception",
 "7683650c1eee7e91e43bab06f869a0234b89d07aab791ea50dc7ebb7f077e00f":"art17 reexport",
 "82d24538082c811fd40812c245cec18adcb9be279741d0f8070dbf6c3497523b":"art32 delegation",
}
s = subprocess.check_output(["git","show","origin/main:data/verification_evidence.json"], text=True, encoding="utf-8", errors="replace")
d = json.loads(s).get("units", {})
print("main units", len(d))
for k,v in ids.items():
    print(v, k[:12], k in d)
print("main sha", subprocess.check_output(["git","rev-parse","origin/main"], text=True, encoding="utf-8").strip()[:12])
