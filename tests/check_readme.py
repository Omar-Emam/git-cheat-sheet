#!/usr/bin/env python3
"""Checks README.md: internal links, images, tables, and command names.

Usage: python3 tests/check_readme.py [--external]
  --external  also check that web links respond (needs internet access)
"""
import re
import subprocess
import sys
import urllib.error
import urllib.request
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
TEXT = (ROOT / "README.md").read_text(encoding="utf-8")
PROSE = re.sub(r"```.*?```", "", TEXT, flags=re.S)

# Commands the README covers that a normal Git build may not include.
OPTIONAL = {
    "lfs", "filter-repo", "svn", "p4", "gui", "citool", "send-email", "subtree",
    "cvsimport", "cvsexportcommit", "cvsserver", "archimport", "instaweb",
    "sh-setup", "sh-i18n", "credential-cache", "http-fetch", "http-push",
    "imap-send",
    # Newer commands, absent from older versions of Git
    "backfill", "diff-pairs", "format-rev", "history", "last-modified", "refs",
    "replay", "repo", "url-parse",
    # Aliases defined in the README itself
    "st", "lg",
}

errors = []

# Internal links
headings = {
    re.sub(r"[^\w\- ]", "", h.lower()).replace(" ", "-")
    for h in re.findall(r"^#+ (.+)$", PROSE, flags=re.M)
}
for anchor in re.findall(r"\]\(#([^)]+)\)", TEXT):
    if anchor not in headings:
        errors.append(f"broken internal link: #{anchor}")

# Local files and images
for target in re.findall(r"\]\((?!https?:|#)([^)#]+)\)", TEXT):
    if not (ROOT / target).exists():
        errors.append(f"missing file: {target}")

# Every row of a table must have the same number of columns
columns = None
for number, line in enumerate(TEXT.split("\n"), 1):
    if line.startswith("|"):
        count = len(re.findall(r"(?<!\\)\|", line))
        if columns and count != columns:
            errors.append(f"line {number}: table row has the wrong number of columns")
        columns = count
    else:
        columns = None

if TEXT.count("```") % 2:
    errors.append("a code block is not closed")

# Command names
known = set(
    subprocess.run(
        ["git", "--list-cmds=main,others"], capture_output=True, text=True, check=True
    ).stdout.split()
)
used = set(re.findall(r"`git ([a-z][\w-]*)", PROSE)) | set(
    re.findall(r"^git ([a-z][\w-]*)", TEXT, flags=re.M)
)
for name in sorted(used - known - OPTIONAL):
    errors.append(f"unknown command: git {name}")

# Web links
if "--external" in sys.argv:
    skip = ("example.com", "github.com/user", "github.com/original")
    urls = {u for u in re.findall(r"\]\((https?://[^)]+)\)", TEXT)}
    for url in sorted(urls):
        if any(s in url for s in skip):
            continue
        request = urllib.request.Request(url, headers={"User-Agent": "Mozilla/5.0"})
        try:
            urllib.request.urlopen(request, timeout=20).close()
        except urllib.error.HTTPError as error:
            if error.code in (404, 410):
                errors.append(f"dead link ({error.code}): {url}")
            else:
                print(f"warning: {url} returned {error.code}")
        except OSError as error:
            print(f"warning: could not reach {url}: {error}")

for error in errors:
    print("ERROR", error)
print(f"{len(used)} commands checked, {len(errors)} problem(s)")
sys.exit(bool(errors))
