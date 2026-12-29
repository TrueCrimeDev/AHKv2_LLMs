"""Exploration helper (not part of the verifier). python probe.py FILE [--v20]
Runs each ';;;; name' section on ALPHA (and on V20 with --v20). A first section named @prelude is prepended to the rest."""
import sys, re, os
import verify as V
text = open(sys.argv[1], encoding="utf-8-sig").read().replace("\r\n", "\n")
both = "--v20" in sys.argv
parts = re.split(r"^;;;; (\S+)\s*$", text, flags=re.M)
def clean(s, n):
    return V.short(re.sub(r"\S+\.ahk", "", s), n)
prelude = ""
for i in range(1, len(parts), 2):
    body = parts[i + 1].strip("\n")
    if parts[i] == "@prelude":
        prelude = body + "\n"
        continue
    body = prelude + body
    p = os.path.join(V.D["tmp"], "probe_%s.ahk" % parts[i])
    open(p, "w", encoding="utf-8").write("#Requires AutoHotkey v2.1-alpha.39\n" + body + "\n")
    code, out, err, to = V.run(V.ALPHA, ["/Headless", "/Diag=json", p], timeout=6)
    print("[%s] %s%s %s%s" % (parts[i], code, "T" if to else "", clean(out, 700), (" !! " + clean(err, 170)) if err.strip() else ""))
    if both:
        q = os.path.join(V.D["tmp"], "probe_%s_v20.ahk" % parts[i])
        open(q, "w", encoding="utf-8").write("\n".join(V.SHIM) + "\n" + body + "\n")
        code, out, err, to = V.run(V.V20, ["/ErrorStdOut", q], timeout=6)
        out = "\n".join(l for l in out.splitlines() if "Warning" not in l and "appears to never" not in l and "Specifically" not in l and l.strip())
        print("     V20: %s%s %s%s" % (code, "T" if to else "", clean(out, 120), (" !! " + clean(err, 110)) if err.strip() else ""))
