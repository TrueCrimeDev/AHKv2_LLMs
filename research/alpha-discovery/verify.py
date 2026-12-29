r"""AlphaDiscovery verifier. Only this script writes ledger.json and rejected.json.

  python verify.py ingest batches\FILE   split a batch into candidates\
  python verify.py run                   verify every candidate, move to proofs\ or rejected\
  python verify.py rebuild               re-verify proofs\ from scratch and rewrite ledger.json
  python verify.py selftest              run selftest\ files against their ;@expect line

Set ALPHA_AHK to a v2.1-alpha console engine and V20_AHK to a stock v2.0 AutoHotkey64.exe before running.
"""
import sys, os, re, json, subprocess, hashlib, time

ROOT = os.path.dirname(os.path.abspath(__file__))
ALPHA = os.environ.get("ALPHA_AHK", "AutoHotkey64Console.exe")
V20 = os.environ.get("V20_AHK", "AutoHotkey64_v20.exe")
D = {n: os.path.join(ROOT, n) for n in ("proofs", "candidates", "rejected", "selftest", "tmp", "batches")}
for _dir in D.values():
    os.makedirs(_dir, exist_ok=True)
LEDGER = os.path.join(ROOT, "ledger.json")
REJECTED = os.path.join(ROOT, "rejected.json")
CATS = {"syntax", "builtin", "struct", "module", "unset", "error", "changed-behavior"}
SHIM = [
    '#Warn All, StdOut',
    'Print(fmt := "", args*) => FileAppend((args.Length ? Format(fmt, args*) : fmt) "`n", "*")',
    'OnError(__ShimErr)',
    '__ShimErr(e, mode) {',
    '    FileAppend("RUNTIME " Type(e) ": " e.Message " @line " e.Line "`n", "**")',
    '    ExitApp(10)',
    '}',
]
BANNED = re.compile(r"\bEval\(|_ScriptGetLines|#EnableEval|\bGui\(|\bSend(Input|Text|Event|Play)?\b|A_Clipboard|"
                    r"\bMsgBox\b|\bInputBox\b|\bDownload\b|\bReg(Read|Write|Delete)\w*\b|\bRun(Wait)?\(|\bToolTip\b|"
                    r"\bTrayTip\b|\bFile(Delete|Move|Copy|Open)\b|\bDir(Delete|Create|Move|Copy)\b", re.I)


def run(exe, args, timeout=10):
    try:
        p = subprocess.run([exe] + args, capture_output=True, timeout=timeout, cwd=D["tmp"],
                           creationflags=0x08000000, stdin=subprocess.DEVNULL)
        return p.returncode, p.stdout.decode("utf-8", "replace"), p.stderr.decode("utf-8", "replace"), False
    except subprocess.TimeoutExpired:
        return None, "", "", True


def short(s, n=220):
    for ln in s.splitlines():
        if ln.startswith('{"kind"'):
            try:
                d = json.loads(ln)
                s = "%s: %s %s @line %s" % (d.get("type"), d.get("message"), d.get("extra") or "", d.get("line"))
                break
            except Exception:
                pass
    return re.sub(r"\s+", " ", s).strip()[:n]


def parse(path):
    text = open(path, encoding="utf-8-sig").read().replace("\r\n", "\n")
    lines = text.rstrip("\n").split("\n")
    head = {}
    for ln in lines:
        m = re.match(r";@([\w-]+):?\s*(.*)$", ln)
        if m:
            head[m.group(1)] = m.group(2).strip()
    body = [ln for ln in lines if not ln.startswith(";@")]
    return text, lines, head, body


def check_format(pid, lines, head, body):
    for k in ("claim", "category", "source", "mutate"):
        if not head.get(k):
            return "missing ;@" + k
    if head["category"] not in CATS:
        return "bad category " + head["category"]
    if head["source"] == "novel" and not head.get("novel-check"):
        return "novel claim without ;@novel-check"
    if len(lines) > 40:
        return "%d lines (max 40)" % len(lines)
    code = [ln for ln in body if ln.strip() and not ln.strip().startswith(";")]
    if not code or not re.match(r"#Requires AutoHotkey v2\.1-alpha\.\d+\s*$", code[0]):
        return "first code line is not #Requires AutoHotkey v2.1-alpha.N"
    nocomment = "\n".join(re.sub(r"\s;.*$", "", ln) for ln in code)
    b = BANNED.search(nocomment)
    if b:
        return "banned token " + b.group(0)
    if "ExitApp(14)" not in nocomment:
        return "no ExitApp(14) assertion"
    if code[-1].strip() != 'Print("PASS %s")' % pid:
        return "last line is not Print(\"PASS %s\")" % pid
    if " => " not in head["mutate"]:
        return ";@mutate needs old => new"
    old = head["mutate"].split(" => ", 1)[0]
    if "\n".join(body).count(old) != 1:
        return ";@mutate old text must occur exactly once in the body (found %d)" % "\n".join(body).count(old)
    return None


def verify(path):
    """Return (ok, record). record always carries the gate that decided."""
    name = os.path.basename(path)
    m = re.match(r"(\d{3})_[\w-]+\.ahk$", name)
    if not m:
        return False, {"id": name, "gate": "format", "reason": "file name must be NNN_slug.ahk"}
    pid = m.group(1)
    text, lines, head, body = parse(path)
    rec = {"id": pid, "file": name, "claim": head.get("claim", ""), "category": head.get("category", ""),
           "source": head.get("source", ""), "novel": head.get("source") == "novel",
           "novel_check": head.get("novel-check", ""), "sha256": hashlib.sha256(text.encode()).hexdigest()}
    bad = check_format(pid, lines, head, body)
    if bad:
        rec.update(gate="format", reason=bad)
        return False, rec
    rec["min_alpha"] = int(re.search(r"alpha\.(\d+)", "\n".join(body)).group(1))
    passline = "PASS " + pid
    # gate 1: parse
    code, out, err, to = run(ALPHA, ["check", path])
    if to or code != 0:
        rec.update(gate="parse", reason="check exit %s: %s" % (code, short(re.sub(r"\S+\.ahk", "", err or out))))
        return False, rec
    # gate 2: run three times
    outs = []
    for i in range(3):
        code, out, err, to = run(ALPHA, ["/Headless", "/Diag=json", path], timeout=6)
        last = out.strip().split("\n")[-1].strip() if out.strip() else ""
        if to or code != 0 or last != passline:
            rec.update(gate="run", reason="run %d exit %s timeout=%s: %s" % (i + 1, code, to, short(err or out)))
            return False, rec
        outs.append(out)
    if len(set(outs)) != 1:
        rec.update(gate="run", reason="output differs between runs")
        return False, rec
    # gate 3: mutation must trip the assertion (exit 14)
    old, new = head["mutate"].split(" => ", 1)
    mut = os.path.join(D["tmp"], pid + "_mut.ahk")
    open(mut, "w", encoding="utf-8").write("\n".join(body).replace(old, new) + "\n")
    code, out, err, to = run(ALPHA, ["/Headless", "/Diag=json", mut], timeout=6)
    if to or code != 14:
        rec.update(gate="mutation", reason="mutant exit %s timeout=%s (need 14): %s" % (code, to, short(err or out)))
        return False, rec
    # gate 4: differential against stock v2.0
    v20body = [ln for ln in body if not ln.startswith("#Requires")]
    v20 = os.path.join(D["tmp"], pid + "_v20.ahk")
    open(v20, "w", encoding="utf-8").write("\n".join(SHIM + v20body) + "\n")
    code, out, err, to = run(V20, ["/ErrorStdOut", v20], timeout=10)
    msg = (err + " " + out).strip()
    if to:
        rec.update(gate="differential", reason="v2.0 run timed out (inconclusive)")
        return False, rec
    if passline in out:
        rec.update(gate="differential", reason="runs identically on v2.0")
        return False, rec
    ln = re.search(r"\((\d+)\) : ==>", msg) or re.search(r"@line (\d+)", msg)
    v20line = int(ln.group(1)) if ln else None
    if v20line is not None and v20line <= len(SHIM):
        rec.update(gate="differential", reason="v2.0 failure came from the shim: " + short(msg))
        return False, rec
    kind = "assert" if code == 14 else ("runtime" if "RUNTIME" in msg else "load")
    src = v20body[v20line - len(SHIM) - 1].strip() if v20line and v20line - len(SHIM) - 1 < len(v20body) else ""
    rec.update(gate="all", v20={"exit": code, "kind": kind, "error": short(msg, 260), "failing_line": src})
    return True, rec


def load(p):
    return json.load(open(p, encoding="utf-8")) if os.path.exists(p) else []


def save(p, data):
    json.dump(data, open(p, "w", encoding="utf-8"), indent=1, ensure_ascii=False)


def line(ok, rec):
    if ok:
        return "%s OK   v20=%s | %s" % (rec["id"], rec["v20"]["kind"], short(re.sub(r"\S+\.ahk", "", rec["v20"]["error"]), 70))
    return "%s REJ  %s | %s" % (rec["id"], rec["gate"], rec["reason"])


def cmd_ingest(batch):
    text = open(batch, encoding="utf-8-sig").read().replace("\r\n", "\n")
    parts = re.split(r"^;;;; (\d{3}_[\w-]+)\s*$", text, flags=re.M)
    n = 0
    for i in range(1, len(parts), 2):
        pid = parts[i][:3]
        if any(f.startswith(pid + "_") for f in os.listdir(D["proofs"])):
            print("skip %s: already verified" % pid)
            continue
        open(os.path.join(D["candidates"], parts[i] + ".ahk"), "w", encoding="utf-8").write(parts[i + 1].strip("\n") + "\n")
        n += 1
    print("ingested %d" % n)


def cmd_run():
    ledger, rejected = load(LEDGER), load(REJECTED)
    seen = {r["sha256"] for r in ledger}
    for f in sorted(os.listdir(D["candidates"])):
        src = os.path.join(D["candidates"], f)
        ok, rec = verify(src)
        rec["verified_at"] = time.strftime("%Y-%m-%d %H:%M:%S")
        if ok and rec["sha256"] in seen:
            ok = False
            rec.update(gate="format", reason="duplicate of an already verified proof")
        if ok:
            ledger = [r for r in ledger if r["id"] != rec["id"]] + [rec]
            os.replace(src, os.path.join(D["proofs"], f))
        else:
            rejected.append(rec)
            os.replace(src, os.path.join(D["rejected"], "%s_%s.ahk" % (f[:-4], rec["sha256"][:6])))
        print(line(ok, rec))
    ledger.sort(key=lambda r: r["id"])
    save(LEDGER, ledger)
    save(REJECTED, rejected)
    print("ledger: %d verified, %d novel | rejected attempts: %d" % (len(ledger), sum(r["novel"] for r in ledger), len(rejected)))


def cmd_rebuild():
    ledger, fails = [], 0
    for f in sorted(os.listdir(D["proofs"])):
        ok, rec = verify(os.path.join(D["proofs"], f))
        rec["verified_at"] = time.strftime("%Y-%m-%d %H:%M:%S")
        if ok:
            ledger.append(rec)
        else:
            fails += 1
            print(line(ok, rec))
    save(LEDGER, ledger)
    print("rebuilt ledger: %d verified, %d novel, %d failed re-verification" % (len(ledger), sum(r["novel"] for r in ledger), fails))


def cmd_selftest():
    bad = 0
    for f in sorted(os.listdir(D["selftest"])):
        path = os.path.join(D["selftest"], f)
        want = parse(path)[2].get("expect", "")
        ok, rec = verify(path)
        got = "accept" if ok else "reject"
        flag = "ok  " if got == want else "FAIL"
        bad += got != want
        print("%s %s want=%s got=%s %s" % (flag, f, want, got, "" if ok else "[%s] %s" % (rec["gate"], rec["reason"])))
    print("selftest: %s" % ("all correct" if not bad else "%d wrong" % bad))


if __name__ == "__main__":
    a = sys.argv[1:]
    if a[:1] == ["ingest"] and len(a) == 2:
        cmd_ingest(a[1])
    elif a == ["run"]:
        cmd_run()
    elif a == ["rebuild"]:
        cmd_rebuild()
    elif a == ["selftest"]:
        cmd_selftest()
    else:
        print(__doc__)
