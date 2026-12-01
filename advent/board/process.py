"""Advent of Hotkeys leaderboard bot.

Reads every open issue whose title starts with "AoH solve", checks each "solve:" line against
the real answers, adds the good ones to board.json, answers the issue and closes it.
Runs in GitHub Actions. Uses only the standard library.

A solve line is:   solve: <tier> <day> <part> <proof>
where proof = sha256(salt|board|<github login, lowercase>|tier|day|part|answer).
The proof is tied to the poster's account, so copying someone else's line fails.

Two phases: "process.py check" saves board.json and the replies, the workflow pushes board.json,
then "process.py reply" comments on and closes each issue. A failed push leaves the issues open.

Environment: GITHUB_TOKEN, GITHUB_REPOSITORY, ANSWERS_FILE (decrypted answers JSON),
BOARD_FILE (board.json path), MANIFEST (advent.json path or URL), REPLIES_FILE, GITHUB_OUTPUT.
"""
import hashlib
import json
import os
import re
import sys
import urllib.error
import urllib.request
from datetime import datetime, timezone

TITLE_PREFIX = "AoH solve"
LINE = re.compile(r"^\s*solve:\s*([a-z]+)\s+(\d{1,2})\s+([12])\s+([0-9a-f]{64})\s*$", re.I | re.M)
MAX_LINES = 30
API = "https://api.github.com"


def gh(method, path, body=None):
    req = urllib.request.Request(
        API + path,
        method=method,
        data=None if body is None else json.dumps(body).encode(),
        headers={
            "Authorization": "Bearer " + os.environ["GITHUB_TOKEN"],
            "Accept": "application/vnd.github+json",
            "X-GitHub-Api-Version": "2022-11-28",
            "User-Agent": "aoh-leaderboard",
        },
    )
    try:
        with urllib.request.urlopen(req, timeout=30) as r:
            text = r.read().decode()
            return json.loads(text) if text else None
    except urllib.error.HTTPError as e:
        detail = e.read().decode(errors="replace")
        if method == "POST" and path.endswith("/labels") and e.code == 422:
            return None  # label already exists
        raise RuntimeError(f"{method} {path}: {e.code} {detail}") from None


ISSUES_QUERY = """
query($owner: String!, $name: String!, $cursor: String) {
  repository(owner: $owner, name: $name) {
    issues(states: OPEN, first: 100, after: $cursor, orderBy: {field: CREATED_AT, direction: ASC}) {
      pageInfo { hasNextPage endCursor }
      nodes { number title body createdAt lastEditedAt author { login __typename } }
    }
  }
}"""


def open_solve_issues(repo):
    owner, name = repo.split("/")
    cursor, found = None, []
    while True:
        data = gh("POST", "/graphql", {"query": ISSUES_QUERY, "variables": {"owner": owner, "name": name, "cursor": cursor}})
        if data.get("errors"):
            raise RuntimeError(json.dumps(data["errors"]))
        page = data["data"]["repository"]["issues"]
        for n in page["nodes"]:
            if n["title"].strip().lower().startswith(TITLE_PREFIX.lower()):
                found.append(n)
        if not page["pageInfo"]["hasNextPage"]:
            return found
        cursor = page["pageInfo"]["endCursor"]


def load_manifest(where):
    if where.startswith("http"):
        with urllib.request.urlopen(where, timeout=30) as r:
            return json.loads(r.read().decode())
    with open(where, encoding="utf-8") as f:
        return json.load(f)


def parse_time(s):
    return datetime.fromisoformat(s.replace("Z", "+00:00"))


def iso(dt):
    return dt.astimezone(timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")


def after_open(seconds):
    seconds = int(seconds)
    d, rest = divmod(seconds, 86400)
    h, rest = divmod(rest, 3600)
    m, s = divmod(rest, 60)
    if d:
        return f"{d}d {h}h {m}m"
    if h:
        return f"{h}h {m}m {s}s"
    if m:
        return f"{m}m {s}s"
    return f"{s}s"


def proof_for(salt, login, tier, day, part, answer):
    text = "|".join([salt, "board", login.lower(), tier, str(day), str(part), str(answer)])
    return hashlib.sha256(text.encode()).hexdigest()


def check_issue(issue, manifest, answers, board):
    """Returns (lines of reply, list of accepted solve records)."""
    login = (issue.get("author") or {}).get("login") or ""
    at = parse_time(issue.get("lastEditedAt") or issue["createdAt"])
    tiers = {t["id"]: t for t in manifest["tiers"]}
    have = {(s["user"].lower(), s["tier"], s["day"], s["part"]) for s in board["solves"]}
    lines = LINE.findall(issue.get("body") or "")[:MAX_LINES]
    replies, accepted = [], []
    for tier_id, day, part, proof in lines:
        tier_id, day, part, proof = tier_id.lower(), int(day), int(part), proof.lower()
        tier = tiers.get(tier_id)
        d = next((x for x in tier["days"] if x["day"] == day), None) if tier else None
        if not d:
            replies.append(f"- `{tier_id} {day} {part}`: there's no puzzle with that tier and day.")
            continue
        label = f"{tier['name'].replace(' tier', '')} Day {day} Part {part}"
        opens = parse_time(d["opens"]) if d.get("opens") else None
        key = (login.lower(), tier_id, day, part)
        if opens and at < opens:
            replies.append(f"- {label}: this puzzle wasn't open yet when the issue was posted.")
        elif key in have:
            replies.append(f"- {label}: already on the leaderboard.")
        elif proof != proof_for(manifest["salt"], login, tier_id, day, part, answers.get(f"{tier_id}|{day}|{part}", "")):
            replies.append(
                f"- {label}: the proof doesn't match the answer for @{login}. "
                f"Check that the puzzle page has your GitHub username set to `{login}`, then post again."
            )
        else:
            have.add(key)
            rec = {"user": login, "tier": tier_id, "day": day, "part": part, "at": iso(at), "issue": issue["number"]}
            accepted.append(rec)
            took = f", {after_open((at - opens).total_seconds())} after it opened" if opens else ""
            replies.append(f"- {label}: added{took}.")
    return replies, accepted


def dump_board(board):
    """board.json with one solve per line, so each update is a small diff."""
    rows = ",\n".join("  " + json.dumps(x, separators=(", ", ": ")) for x in board["solves"])
    return ('{\n "version": 1,\n "updated": ' + json.dumps(board.get("updated")) +
            ',\n "solves": [' + ("\n" + rows + "\n ]" if rows else "]") + "\n}\n")


def check():
    """Phase 1: check open solve issues, save board.json, and write the replies to send after it's pushed."""
    repo = os.environ["GITHUB_REPOSITORY"]
    board_file = os.environ["BOARD_FILE"]
    manifest = load_manifest(os.environ["MANIFEST"])
    with open(os.environ["ANSWERS_FILE"], encoding="utf-8") as f:
        answers = json.load(f)
    try:
        with open(board_file, encoding="utf-8") as f:
            board = json.load(f)
    except FileNotFoundError:
        board = {"version": 1, "updated": None, "solves": []}

    issues = open_solve_issues(repo)
    print(f"{len(issues)} open solve issue(s)")
    pending, changed = [], False
    for issue in issues:
        author = issue.get("author") or {}
        if author.get("__typename") == "Bot":
            continue
        replies, accepted = check_issue(issue, manifest, answers, board)
        if accepted:
            board["solves"].extend(accepted)
            changed = True
        if replies:
            head = ("Thanks for posting. Here's how each line went:" if accepted
                    else "Nothing in this issue could be added to the leaderboard:")
            text = head + "\n\n" + "\n".join(replies)
        else:
            text = ("I couldn't find any solve lines in this issue. Post your solves from the "
                    "Advent of Hotkeys page, which fills in the issue for you.")
        text += "\n\nThe leaderboard on the puzzle page updates within a few minutes. This issue closes automatically."
        pending.append({"number": issue["number"], "body": text, "accepted": len(accepted)})
        print(f"#{issue['number']} @{author.get('login')}: {len(accepted)} accepted, {len(replies) - len(accepted)} not")

    if changed:
        board["updated"] = iso(datetime.now(timezone.utc))
        with open(board_file, "w", encoding="utf-8") as f:
            f.write(dump_board(board))
    with open(os.environ["REPLIES_FILE"], "w", encoding="utf-8") as f:
        json.dump(pending, f)
    out = os.environ.get("GITHUB_OUTPUT")
    if out:
        with open(out, "a", encoding="utf-8") as f:
            f.write(f"changed={'true' if changed else 'false'}\n")
            f.write(f"replies={'true' if pending else 'false'}\n")


def reply():
    """Phase 2, after board.json is pushed: answer each issue, label it and close it.
    If the push failed this phase never runs, so the issues stay open and the next run retries them."""
    repo = os.environ["GITHUB_REPOSITORY"]
    with open(os.environ["REPLIES_FILE"], encoding="utf-8") as f:
        pending = json.load(f)
    if not pending:
        return
    for name, color, about in [
        ("leaderboard", "d4a72c", "Advent of Hotkeys solve posted from the puzzle page"),
        ("solve-accepted", "2da44e", "Added to the Advent of Hotkeys leaderboard"),
        ("solve-rejected", "cf222e", "Nothing in this issue could be added to the leaderboard"),
    ]:
        gh("POST", f"/repos/{repo}/labels", {"name": name, "color": color, "description": about})
    for item in pending:
        num, ok = item["number"], item["accepted"] > 0
        gh("POST", f"/repos/{repo}/issues/{num}/comments", {"body": item["body"]})
        gh("POST", f"/repos/{repo}/issues/{num}/labels", {"labels": ["leaderboard", "solve-accepted" if ok else "solve-rejected"]})
        gh("PATCH", f"/repos/{repo}/issues/{num}", {"state": "closed", "state_reason": "completed" if ok else "not_planned"})


if __name__ == "__main__":
    try:
        {"check": check, "reply": reply}[sys.argv[1] if len(sys.argv) > 1 else "check"]()
    except Exception as e:  # noqa: BLE001
        print(f"::error::{e}")
        sys.exit(1)
