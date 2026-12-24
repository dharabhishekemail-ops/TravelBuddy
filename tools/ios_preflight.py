#!/usr/bin/env python3
"""Checks the iOS release setup (docs/RELEASE_SETUP.md, part C) before any Mac is used.

GitHub's macOS runners are scarce and slow to start, and a TestFlight build that fails on a wrong secret
costs that wait every time.  This script runs on Linux in about a minute and says, in plain words, which
step of part C to redo.  It never prints a secret value.

  python3 tools/ios_preflight.py            # the format of each secret only
  python3 tools/ios_preflight.py --online   # also asks Apple and GitHub (needs `cryptography`)

Exit 0 when nothing blocks a TestFlight build, 1 otherwise.  With GITHUB_STEP_SUMMARY set, the same report
is written to the workflow run's summary page.
"""
from __future__ import annotations

import base64
import binascii
import json
import os
import re
import subprocess
import sys
import tempfile
import time
import urllib.error
import urllib.parse
import urllib.request
from dataclasses import dataclass, field
from typing import Callable

BUNDLE_ID = "in.dharabhishek.travelbuddy"  # decided 24-Dec-2026, RELEASE_SETUP.md A
ASC = "https://api.appstoreconnect.apple.com"

# Apple allows a few distribution certificates per team; match needs one free slot the first time.
DISTRIBUTION_LIMIT = 3

SECRETS = {
    "APP_STORE_CONNECT_API_KEY_ID": "C3",
    "APP_STORE_CONNECT_API_ISSUER_ID": "C3",
    "APP_STORE_CONNECT_API_KEY_CONTENT": "C3",
    "APPLE_TEAM_ID": "C4",
    "IOS_BUNDLE_ID": "C5",
    "MATCH_GIT_URL": "C6",
    "MATCH_GIT_BASIC_AUTHORIZATION": "C7",
    "MATCH_PASSWORD": "C8",
}

# (status, body) for a GET with the given headers.  Replaced in tests.
Http = Callable[[str, dict], "tuple[int, bytes]"]


@dataclass
class Report:
    ok: list[str] = field(default_factory=list)
    fix: list[str] = field(default_factory=list)
    note: list[str] = field(default_factory=list)

    def text(self) -> str:
        lines = [f"OK   {m}" for m in self.ok]
        lines += [f"FIX  {m}" for m in self.fix]
        lines += [f"NOTE {m}" for m in self.note]
        verdict = (
            "Nothing blocks a TestFlight build."
            if not self.fix
            else f"{len(self.fix)} thing(s) to fix before a TestFlight build can work."
        )
        return "\n".join(lines + ["", verdict])


def _b64(value: str) -> bytes | None:
    try:
        return base64.b64decode("".join(value.split()), validate=True)
    except (binascii.Error, ValueError):
        return None


def check_formats(env: dict[str, str], r: Report) -> None:
    """What can be told from the values alone."""
    missing = [n for n in SECRETS if not env.get(n, "").strip()]
    for name in missing:
        r.fix.append(f"{name} is not set (RELEASE_SETUP.md step {SECRETS[name]}).")
    get = lambda n: env.get(n, "").strip()  # noqa: E731

    if get("APP_STORE_CONNECT_API_KEY_ID"):
        if re.fullmatch(r"[A-Z0-9]{10}", get("APP_STORE_CONNECT_API_KEY_ID")):
            r.ok.append("API key ID looks right (10 letters and digits).")
        else:
            r.fix.append(
                "APP_STORE_CONNECT_API_KEY_ID should be the 10-character Key ID shown next to the key "
                "(step C3), not its name."
            )
    if get("APP_STORE_CONNECT_API_ISSUER_ID"):
        if re.fullmatch(r"[0-9a-f]{8}(-[0-9a-f]{4}){3}-[0-9a-f]{12}", get("APP_STORE_CONNECT_API_ISSUER_ID").lower()):
            r.ok.append("Issuer ID looks right.")
        else:
            r.fix.append(
                "APP_STORE_CONNECT_API_ISSUER_ID should be the Issuer ID shown above the list of keys "
                "(step C3): five groups of letters and digits joined by dashes."
            )
    if get("APP_STORE_CONNECT_API_KEY_CONTENT"):
        pem = _b64(get("APP_STORE_CONNECT_API_KEY_CONTENT"))
        if pem is None:
            r.fix.append(
                "APP_STORE_CONNECT_API_KEY_CONTENT is not base64: paste the output of the base64 command "
                "in step C3, not the .p8 file itself."
            )
        elif b"BEGIN PRIVATE KEY" not in pem:
            r.fix.append(
                "APP_STORE_CONNECT_API_KEY_CONTENT does not decode to a .p8 key: encode the AuthKey_....p8 "
                "file you downloaded in step C3."
            )
        else:
            r.ok.append("API key content decodes to a private key.")
    if get("APPLE_TEAM_ID"):
        if re.fullmatch(r"[A-Z0-9]{10}", get("APPLE_TEAM_ID")):
            r.ok.append("Team ID looks right (10 letters and digits).")
        else:
            r.fix.append("APPLE_TEAM_ID should be the 10-character Team ID from developer.apple.com > Membership (C4).")
    if get("IOS_BUNDLE_ID"):
        if get("IOS_BUNDLE_ID") == BUNDLE_ID:
            r.ok.append(f"Bundle ID is {BUNDLE_ID}.")
        else:
            r.fix.append(f"IOS_BUNDLE_ID must be exactly {BUNDLE_ID} (decided in step A).")
    if get("MATCH_GIT_URL"):
        if re.fullmatch(r"https://github\.com/[\w.-]+/[\w.-]+?(\.git)?", get("MATCH_GIT_URL")):
            r.ok.append("Certificate repository address looks right.")
        else:
            r.fix.append(
                "MATCH_GIT_URL should look like https://github.com/<you>/travelbuddy-certs.git (step C6)."
            )
    if get("MATCH_GIT_BASIC_AUTHORIZATION"):
        raw = get("MATCH_GIT_BASIC_AUTHORIZATION")
        pair = _b64(raw)
        text = pair.decode("utf-8", "replace") if pair is not None else ""
        if any(c.isspace() for c in raw):
            # fastlane puts the value into the request header as it is: a line break breaks the login.
            r.fix.append(
                "MATCH_GIT_BASIC_AUTHORIZATION is split over lines or has spaces: encode it on one line "
                "(`base64 -w0` on Linux) and paste it again (step C7)."
            )
        elif pair is None or ":" not in text or not all(text.split(":", 1)):
            r.fix.append(
                "MATCH_GIT_BASIC_AUTHORIZATION should be base64 of your-github-username:the-token, on one "
                "line (step C7)."
            )
        else:
            r.ok.append("Certificate repository login decodes to a user name and a token.")
    if get("MATCH_PASSWORD"):
        r.ok.append("Certificate passphrase is set.")
        if len(get("MATCH_PASSWORD")) < 12:
            # Not a blocker: fastlane accepts it, and changing it later needs `match change_password`.
            r.note.append(
                "MATCH_PASSWORD is shorter than 12 characters; a longer one is safer if you have not built yet."
            )


def asc_token(key_id: str, issuer: str, pem: bytes, now: float | None = None) -> str:
    """The short-lived ES256 token App Store Connect expects."""
    from cryptography.hazmat.primitives import hashes, serialization
    from cryptography.hazmat.primitives.asymmetric import ec
    from cryptography.hazmat.primitives.asymmetric.utils import decode_dss_signature

    def part(obj: dict) -> str:
        raw = json.dumps(obj, separators=(",", ":")).encode()
        return base64.urlsafe_b64encode(raw).rstrip(b"=").decode()

    t = int(now if now is not None else time.time())
    head = part({"alg": "ES256", "kid": key_id, "typ": "JWT"})
    body = part({"iss": issuer, "iat": t, "exp": t + 600, "aud": "appstoreconnect-v1"})
    key = serialization.load_pem_private_key(pem, password=None)
    if not isinstance(key, ec.EllipticCurvePrivateKey):
        raise ValueError("not an App Store Connect (EC) key")
    der = key.sign(f"{head}.{body}".encode(), ec.ECDSA(hashes.SHA256()))
    rr, ss = decode_dss_signature(der)
    sig = base64.urlsafe_b64encode(rr.to_bytes(32, "big") + ss.to_bytes(32, "big")).rstrip(b"=").decode()
    return f"{head}.{body}.{sig}"


def http_get(url: str, headers: dict) -> tuple[int, bytes]:
    """Status 0 when the server could not be reached at all."""
    req = urllib.request.Request(url, headers=headers)
    try:
        with urllib.request.urlopen(req, timeout=30) as resp:
            return resp.status, resp.read()
    except urllib.error.HTTPError as e:
        return e.code, e.read()
    except (urllib.error.URLError, OSError):
        return 0, b""


def _json(body: bytes) -> dict:
    try:
        data = json.loads(body)
    except ValueError:
        return {}
    return data if isinstance(data, dict) else {}


def _status_problem(status: int, what: str) -> str:
    """Plain words for an answer other than 200 or 401."""
    if status == 0:
        return f"Apple could not be reached when asking for {what}; run the preflight again in a few minutes."
    if status == 403:
        return (
            f"The API key may not read {what}: generate a new key with the Admin role (step C3) and replace "
            "the three APP_STORE_CONNECT_ secrets."
        )
    return f"Apple answered {status} when asked for {what}; run the preflight again later."


def check_apple(env: dict[str, str], r: Report, http: Http, token: str) -> None:
    """The key works, the app and its identifier exist, and match can create a certificate."""
    auth = {"Authorization": f"Bearer {token}"}
    bundle = env["IOS_BUNDLE_ID"].strip()
    q = urllib.parse.quote

    status, body = http(f"{ASC}/v1/bundleIds?filter[identifier]={q(bundle)}&limit=5", auth)
    if status == 401:
        r.fix.append(
            "Apple refused the API key: the Key ID, Issuer ID and .p8 file must belong together, and the "
            "key must not be revoked (redo step C3)."
        )
        return
    if status != 200:
        r.fix.append(_status_problem(status, "the app identifier"))
        return
    found = [
        d
        for d in _json(body).get("data", [])
        if isinstance(d, dict) and d.get("attributes", {}).get("identifier") == bundle
    ]
    if not found:
        r.fix.append(f"No App ID {bundle} is registered: do step C1 (Identifiers > +, explicit App ID).")
    else:
        r.ok.append(f"App ID {bundle} is registered.")
        seed = found[0].get("attributes", {}).get("seedId", "")
        team = env["APPLE_TEAM_ID"].strip()
        if seed and team and seed != team:
            r.note.append(
                "The App ID's prefix differs from APPLE_TEAM_ID; if signing fails, check the Team ID on "
                "developer.apple.com > Membership."
            )

    status, body = http(f"{ASC}/v1/apps?filter[bundleId]={q(bundle)}&limit=5", auth)
    if status == 200 and _json(body).get("data"):
        r.ok.append("The app exists in App Store Connect.")
    elif status == 200:
        r.fix.append(
            "There is no app in App Store Connect for this bundle ID: do step C2 (Apps > + > New App)."
        )
    else:
        r.fix.append(_status_problem(status, "the app"))

    status, body = http(
        f"{ASC}/v1/certificates?filter[certificateType]=DISTRIBUTION,IOS_DISTRIBUTION&limit=50", auth
    )
    if status == 403:
        r.fix.append(
            "The API key may not see certificates, and the first TestFlight build must create one: generate "
            "a new key with the Admin role (step C3) and replace the three APP_STORE_CONNECT_ secrets."
        )
    elif status == 200:
        count = len(_json(body).get("data", []))
        # Reading is all that can be checked without creating a certificate; creating one needs the
        # Admin role, which step C3 asks for.
        r.ok.append(f"The API key can read certificates ({count} distribution certificate(s) on the account).")
        r.note.append(
            "Creating the first certificate needs the key's role to be Admin (step C3); a read cannot "
            "confirm the role.  If the first build stops at 'match', check the role in App Store Connect."
        )
        if count >= DISTRIBUTION_LIMIT:
            r.note.append(
                f"The account already has {count} distribution certificates, Apple's usual limit.  If the "
                "certificate repository is still empty, the first build cannot create one: revoke an unused "
                "one at developer.apple.com > Certificates."
            )
    else:
        r.fix.append(_status_problem(status, "certificates"))


Run = Callable[[list[str], dict], int]


def check_cert_repo(env: dict[str, str], r: Report, http: Http, run: Run) -> None:
    """The certificate repository is reachable with the given login, and not public."""
    url = env["MATCH_GIT_URL"].strip()
    m = re.fullmatch(r"https://github\.com/([\w.-]+)/([\w.-]+?)(\.git)?", url)
    if m:
        status, _ = http(f"https://api.github.com/repos/{m.group(1)}/{m.group(2)}", {"User-Agent": "preflight"})
        if status == 200:
            r.fix.append(
                "The certificate repository is public: make it private (GitHub > the repository > Settings > "
                "Danger Zone > Change visibility), as step C6 says."
            )
    # The login goes to git through its environment, never on a command line other processes can read.
    login = env["MATCH_GIT_BASIC_AUTHORIZATION"].strip()
    code = run(
        ["git", "ls-remote", "--heads", url],
        {
            "GIT_CONFIG_COUNT": "1",
            "GIT_CONFIG_KEY_0": "http.extraHeader",
            "GIT_CONFIG_VALUE_0": f"Authorization: Basic {login}",
        },
    )
    if code == 0:
        r.ok.append("The certificate repository opens with the given login.")
    else:
        r.fix.append(
            "The certificate repository does not open with MATCH_GIT_BASIC_AUTHORIZATION: check that it "
            "exists (C6), that the token may read and write its contents and has not expired (C7)."
        )


def _git(args: list[str], extra: dict) -> int:
    """Runs git in an empty folder, so no repository's own config (such as the workflow checkout's stored
    login) adds a second Authorization header."""
    env = dict(os.environ, GIT_TERMINAL_PROMPT="0", GIT_CONFIG_NOSYSTEM="1", **extra)
    with tempfile.TemporaryDirectory() as empty:
        try:
            return subprocess.run(
                args, env=env, cwd=empty, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, timeout=60
            ).returncode
        except (subprocess.TimeoutExpired, OSError):
            return 1


def preflight(
    env: dict[str, str],
    online: bool,
    http: Http = http_get,
    run: Run = _git,
    now: float | None = None,
) -> Report:
    r = Report()
    check_formats(env, r)
    if not online:
        return r
    if r.fix:
        r.note.append("Apple and GitHub were not asked: fix the values above first.")
        return r
    pem = _b64(env["APP_STORE_CONNECT_API_KEY_CONTENT"].strip()) or b""
    try:
        token = asc_token(
            env["APP_STORE_CONNECT_API_KEY_ID"].strip(), env["APP_STORE_CONNECT_API_ISSUER_ID"].strip(), pem, now
        )
    except ValueError:
        r.fix.append("The .p8 key in APP_STORE_CONNECT_API_KEY_CONTENT cannot be read: encode the file again (C3).")
        return r
    check_apple(env, r, http, token)
    check_cert_repo(env, r, http, run)
    return r


def main(argv: list[str]) -> int:
    report = preflight(dict(os.environ), online="--online" in argv)
    text = report.text()
    print(text)
    summary = os.environ.get("GITHUB_STEP_SUMMARY")
    if summary:
        with open(summary, "a", encoding="utf-8") as f:
            f.write("## iOS release preflight\n\n```\n" + text + "\n```\n")
    return 1 if report.fix else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
