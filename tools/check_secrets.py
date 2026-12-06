#!/usr/bin/env python3
"""Fail if a key-shaped string or a signing file is tracked by git.

Run from the repository root: python3 tools/check_secrets.py
Exit 0 = clean.  Exit 1 = findings printed.  A line may be allow-listed by adding the
comment marker  secret-scan: allow  on the same line (for documentation examples).
"""
from __future__ import annotations

import re
import subprocess
import sys

PATTERNS = {
    "Google API key": re.compile(r"AIza[0-9A-Za-z_\-]{35}"),
    "OpenAI-style key": re.compile(r"\bsk-[A-Za-z0-9_\-]{20,}"),
    "GitHub token": re.compile(r"\b(?:ghp|gho|ghu|ghs|ghr|github_pat)_[A-Za-z0-9_]{20,}"),
    "AWS access key": re.compile(r"\bAKIA[0-9A-Z]{16}\b"),
    "Slack token": re.compile(r"\bxox[abprs]-[A-Za-z0-9\-]{10,}"),
    "Private key block": re.compile(r"-----BEGIN (?:RSA |EC |OPENSSH |DSA )?PRIVATE KEY-----"),
    "Cloudflare token assignment": re.compile(r"CLOUDFLARE_API_TOKEN\s*[:=]\s*['\"]?[A-Za-z0-9_\-]{30,}"),
    # A literal password; references such as $VAR, ${{ secrets.X }} and property lookups are not literals.
    "Password assignment": re.compile(
        r"(?i)\b(?:storePassword|keyPassword|password)\s*=\s*(?![\$\{\(\[]|keystoreProperties|ENV)[\"']?[A-Za-z0-9!@#%^&*_+\-./]{8,}"
    ),
}

FORBIDDEN_FILES = re.compile(
    r"(?:^|/)(?:key\.properties|.*\.jks|.*\.keystore|.*\.p8|.*\.p12|.*\.mobileprovision|"
    r"\.env(?:\..*)?|google-services\.json|GoogleService-Info\.plist)$"
)

ALLOW_MARKER = "secret-scan: allow"
SELF = "tools/check_secrets.py"


def tracked_files() -> list[str]:
    out = subprocess.run(["git", "ls-files", "-z"], check=True, capture_output=True).stdout
    return [p for p in out.decode().split("\0") if p]


def main() -> int:
    findings: list[str] = []
    for path in tracked_files():
        if FORBIDDEN_FILES.search(path):
            findings.append(f"{path}: signing or secret file must not be tracked")
            continue
        if path == SELF or path.endswith((".pdf", ".png", ".jpg", ".jpeg", ".gif", ".ico", ".jar")):
            continue
        try:
            with open(path, encoding="utf-8", errors="ignore") as fh:
                for lineno, line in enumerate(fh, 1):
                    if ALLOW_MARKER in line:
                        continue
                    for name, pat in PATTERNS.items():
                        if pat.search(line):
                            findings.append(f"{path}:{lineno}: {name}")
        except OSError:
            continue
    if findings:
        print("Secret scan FAILED:")
        for f in findings:
            print("  " + f)
        return 1
    print("Secret scan clean.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
