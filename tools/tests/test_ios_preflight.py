"""Tests for tools/ios_preflight.py: run with `python3 -m unittest discover -s tools/tests`."""
from __future__ import annotations

import base64
import json
import sys
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
import ios_preflight as pf  # noqa: E402

try:
    from cryptography.hazmat.primitives import hashes, serialization
    from cryptography.hazmat.primitives.asymmetric import ec
    from cryptography.hazmat.primitives.asymmetric.utils import encode_dss_signature

    HAVE_CRYPTO = True
except ImportError:  # pragma: no cover
    HAVE_CRYPTO = False


# A key-shaped placeholder with no key in it ("AAAA"), for the format checks.
FAKE_PEM = b"-----BEGIN PRIVATE KEY-----\nAAAA\n-----END PRIVATE KEY-----\n"  # secret-scan: allow


def b64(raw: bytes | str) -> str:
    return base64.b64encode(raw.encode() if isinstance(raw, str) else raw).decode()


def make_key():
    key = ec.generate_private_key(ec.SECP256R1())
    pem = key.private_bytes(
        serialization.Encoding.PEM, serialization.PrivateFormat.PKCS8, serialization.NoEncryption()
    )
    return key, pem


def good_env(pem: bytes = FAKE_PEM) -> dict:
    return {
        "APP_STORE_CONNECT_API_KEY_ID": "ABCDE12345",
        "APP_STORE_CONNECT_API_ISSUER_ID": "69a6de70-03db-47e3-e053-5b8c7c11a4d1",
        "APP_STORE_CONNECT_API_KEY_CONTENT": b64(pem),
        "APPLE_TEAM_ID": "TEAM123456",
        "IOS_BUNDLE_ID": "com.travelbuddy.travelbuddy",
        "MATCH_GIT_URL": "https://github.com/someone/travelbuddy-certs.git",
        "MATCH_GIT_BASIC_AUTHORIZATION": b64("someone:github_pat_x"),
        "MATCH_PASSWORD": "a long enough passphrase",
    }


class Apple:
    """A stand-in for App Store Connect and GitHub, answering by URL."""

    def __init__(self, **over):
        self.answers = {
            "/v1/bundleIds": (200, {"data": [{"attributes": {"identifier": pf.BUNDLE_ID, "seedId": "TEAM123456"}}]}),
            "/v1/apps": (200, {"data": [{"id": "1"}]}),
            "/v1/certificates": (200, {"data": [{"id": "c1"}]}),
            "api.github.com/repos": (404, {}),
        }
        self.answers.update(over)
        self.calls: list[tuple[str, dict]] = []

    def __call__(self, url: str, headers: dict):
        self.calls.append((url, headers))
        for part, (status, body) in self.answers.items():
            if part in url:
                return status, json.dumps(body).encode()
        raise AssertionError(url)


class Formats(unittest.TestCase):
    def test_all_good(self):
        r = pf.preflight(good_env(), online=False)
        self.assertEqual(r.fix, [])
        self.assertIn("Nothing blocks", r.text())

    def test_missing_names_the_step(self):
        env = good_env()
        del env["MATCH_PASSWORD"]
        env["APPLE_TEAM_ID"] = "  "
        r = pf.preflight(env, online=False)
        self.assertTrue(any("MATCH_PASSWORD is not set" in f and "C8" in f for f in r.fix))
        self.assertTrue(any("APPLE_TEAM_ID is not set" in f and "C4" in f for f in r.fix))

    def test_each_wrong_value(self):
        cases = {
            "APP_STORE_CONNECT_API_KEY_ID": ("TravelBuddy key", "Key ID"),
            "APP_STORE_CONNECT_API_ISSUER_ID": ("issuer", "Issuer ID"),
            "APP_STORE_CONNECT_API_KEY_CONTENT": (FAKE_PEM.decode(), "not base64"),
            "APPLE_TEAM_ID": ("team", "Team ID"),
            "IOS_BUNDLE_ID": ("com.example.app", "exactly"),
            "MATCH_GIT_URL": ("git@github.com:x/y.git", "MATCH_GIT_URL"),
            "MATCH_GIT_BASIC_AUTHORIZATION": (b64("no-colon"), "username:the-token"),
        }
        for name, (value, says) in cases.items():
            env = good_env()
            env[name] = value
            r = pf.preflight(env, online=False)
            self.assertEqual(len(r.fix), 1, name)
            self.assertIn(says, r.fix[0], name)

    def test_short_passphrase_is_a_note_not_a_blocker(self):
        env = good_env()
        env["MATCH_PASSWORD"] = "Zq7#xP"
        r = pf.preflight(env, online=False)
        self.assertEqual(r.fix, [])
        self.assertTrue(any("12 characters" in n for n in r.note))

    def test_login_split_over_lines(self):
        env = good_env()
        one = env["MATCH_GIT_BASIC_AUTHORIZATION"]
        env["MATCH_GIT_BASIC_AUTHORIZATION"] = one[:8] + "\n" + one[8:]
        r = pf.preflight(env, online=False)
        self.assertEqual(len(r.fix), 1)
        self.assertIn("one line", r.fix[0])

    def test_base64_that_is_not_a_key(self):
        env = good_env()
        env["APP_STORE_CONNECT_API_KEY_CONTENT"] = b64("hello")
        self.assertIn("does not decode to a .p8 key", pf.preflight(env, online=False).fix[0])

    def test_never_prints_a_secret(self):
        env = good_env()
        env["MATCH_PASSWORD"] = "Zq7#xP"
        text = pf.preflight(env, online=False).text()
        public = {"IOS_BUNDLE_ID", "MATCH_GIT_URL"}  # shown on purpose; not secrets
        for name, value in env.items():
            if name not in public:
                self.assertNotIn(value, text, name)

    def test_online_waits_for_good_values(self):
        env = good_env()
        env["APPLE_TEAM_ID"] = "x"
        apple = Apple()
        r = pf.preflight(env, online=True, http=apple, run=lambda a, e: 0)
        self.assertEqual(apple.calls, [])
        self.assertIn("were not asked", r.note[0])


@unittest.skipUnless(HAVE_CRYPTO, "needs cryptography")
class Online(unittest.TestCase):
    def setUp(self):
        self.key, pem = make_key()
        self.env = good_env(pem)
        self.git: list[tuple[list[str], dict]] = []

    def run_git(self, code=0):
        def run(args, extra):
            self.git.append((args, extra))
            return code

        return run

    def test_token_is_a_valid_es256_jwt(self):
        token = pf.asc_token("ABCDE12345", "issuer-1", self.env_pem(), now=1_000)
        head, body, sig = token.split(".")
        pad = lambda s: s + "=" * (-len(s) % 4)  # noqa: E731
        self.assertEqual(json.loads(base64.urlsafe_b64decode(pad(head))), {"alg": "ES256", "kid": "ABCDE12345", "typ": "JWT"})
        claims = json.loads(base64.urlsafe_b64decode(pad(body)))
        self.assertEqual(claims, {"iss": "issuer-1", "iat": 1000, "exp": 1600, "aud": "appstoreconnect-v1"})
        raw = base64.urlsafe_b64decode(pad(sig))
        self.assertEqual(len(raw), 64)
        der = encode_dss_signature(int.from_bytes(raw[:32], "big"), int.from_bytes(raw[32:], "big"))
        self.key.public_key().verify(der, f"{head}.{body}".encode(), ec.ECDSA(hashes.SHA256()))

    def env_pem(self) -> bytes:
        return base64.b64decode(self.env["APP_STORE_CONNECT_API_KEY_CONTENT"])

    def test_everything_in_place(self):
        apple = Apple()
        r = pf.preflight(self.env, online=True, http=apple, run=self.run_git())
        self.assertEqual(r.fix, [], r.text())
        self.assertTrue(all(h.get("Authorization", "").startswith("Bearer ") for u, h in apple.calls if "apple" in u))
        # The login reaches git through its environment, not the command line.
        args, extra = self.git[0]
        self.assertNotIn(self.env["MATCH_GIT_BASIC_AUTHORIZATION"], " ".join(args))
        self.assertEqual(extra["GIT_CONFIG_VALUE_0"], "Authorization: Basic " + self.env["MATCH_GIT_BASIC_AUTHORIZATION"])
        self.assertIn(self.env["MATCH_GIT_BASIC_AUTHORIZATION"], extra["GIT_CONFIG_VALUE_0"])

    def test_refused_key(self):
        r = pf.preflight(self.env, online=True, http=Apple(**{"/v1/bundleIds": (401, {})}), run=self.run_git())
        self.assertEqual(len(r.fix), 1)
        self.assertIn("refused the API key", r.fix[0])

    def test_missing_app_id_and_app(self):
        apple = Apple(**{"/v1/bundleIds": (200, {"data": []}), "/v1/apps": (200, {"data": []})})
        fixes = pf.preflight(self.env, online=True, http=apple, run=self.run_git()).fix
        self.assertTrue(any("step C1" in f for f in fixes))
        self.assertTrue(any("step C2" in f for f in fixes))

    def test_key_without_certificate_rights(self):
        r = pf.preflight(self.env, online=True, http=Apple(**{"/v1/certificates": (403, {})}), run=self.run_git())
        self.assertTrue(any("Admin role" in f for f in r.fix))

    def test_certificate_limit_is_a_note(self):
        apple = Apple(**{"/v1/certificates": (200, {"data": [{}, {}, {}]})})
        r = pf.preflight(self.env, online=True, http=apple, run=self.run_git())
        self.assertEqual(r.fix, [])
        self.assertTrue(any("Apple's usual limit" in n for n in r.note))

    def test_other_team_prefix_is_a_note(self):
        apple = Apple(**{"/v1/bundleIds": (200, {"data": [{"attributes": {"identifier": pf.BUNDLE_ID, "seedId": "OTHER12345"}}]})})
        r = pf.preflight(self.env, online=True, http=apple, run=self.run_git())
        self.assertEqual(r.fix, [])
        self.assertTrue(any("prefix differs" in n for n in r.note))

    def test_public_or_unreachable_certificate_repo(self):
        r = pf.preflight(self.env, online=True, http=Apple(**{"api.github.com/repos": (200, {})}), run=self.run_git())
        self.assertTrue(any("is public" in f for f in r.fix))
        r = pf.preflight(self.env, online=True, http=Apple(), run=self.run_git(code=128))
        self.assertTrue(any("does not open" in f for f in r.fix))

    def test_unreachable_apple_and_odd_answers(self):
        for answer, says in [
            ((0, {}), "could not be reached"),
            ((403, {}), "Admin role"),
            ((500, {}), "answered 500"),
        ]:
            r = pf.preflight(self.env, online=True, http=Apple(**{"/v1/bundleIds": answer}), run=self.run_git())
            self.assertIn(says, r.fix[0])
        # A 200 that is not JSON does not crash.
        def html(url, headers):
            return 200, b"<html>maintenance</html>"
        r = pf.preflight(self.env, online=True, http=html, run=self.run_git())
        self.assertTrue(any("C1" in f for f in r.fix))
        self.assertTrue(any("C2" in f for f in r.fix))

    def test_real_http_get_reports_unreachable_as_zero(self):
        self.assertEqual(pf.http_get("http://127.0.0.1:9/", {})[0], 0)

    def test_certificate_read_is_not_claimed_as_create(self):
        r = pf.preflight(self.env, online=True, http=Apple(), run=self.run_git())
        self.assertTrue(any("can read certificates" in m for m in r.ok))
        self.assertTrue(any("Admin" in n for n in r.note))

    def test_not_an_ec_key(self):
        from cryptography.hazmat.primitives.asymmetric import rsa

        rsa_pem = rsa.generate_private_key(public_exponent=65537, key_size=2048).private_bytes(
            serialization.Encoding.PEM, serialization.PrivateFormat.PKCS8, serialization.NoEncryption()
        )
        r = pf.preflight(good_env(rsa_pem), online=True, http=Apple(), run=self.run_git())
        self.assertIn("cannot be read", r.fix[0])

    def test_unreadable_key(self):
        env = good_env(FAKE_PEM)
        r = pf.preflight(env, online=True, http=Apple(), run=self.run_git())
        self.assertIn("cannot be read", r.fix[0])


class Git(unittest.TestCase):
    def test_runs_outside_any_repository_and_survives_a_hang(self):
        import subprocess
        import tempfile

        seen = {}
        real = subprocess.run

        def fake(args, **kw):
            seen.update(kw)
            raise subprocess.TimeoutExpired(args, 60)

        subprocess.run = fake
        try:
            self.assertEqual(pf._git(["git", "ls-remote", "x"], {"GIT_CONFIG_COUNT": "1"}), 1)
        finally:
            subprocess.run = real
        self.assertTrue(seen["cwd"].startswith(tempfile.gettempdir()))
        self.assertEqual(seen["env"]["GIT_CONFIG_COUNT"], "1")


if __name__ == "__main__":
    unittest.main()
