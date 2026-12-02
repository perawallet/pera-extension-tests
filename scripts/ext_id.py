#!/usr/bin/env python3
"""Derive the Chrome unpacked-extension ID from its dist directory — no browser launch.

Chromium assigns an unpacked extension the id = first 32 hex chars of sha256(canonical absolute path),
with each hex digit mapped 0->a .. f->p. Computing it here (instead of launching a browser and reading
the service-worker URL) makes id resolution instant and cross-platform, which matters most in CI.

POSIX only: Windows hashes the UTF-16LE path and is not handled (CI is Linux; local dev is macOS).
"""
import hashlib
import os
import sys


def ext_id(dist: str) -> str:
    path = os.path.realpath(dist)
    digest = hashlib.sha256(path.encode("utf-8")).hexdigest()[:32]
    return "".join(chr(ord("a") + int(c, 16)) for c in digest)


if __name__ == "__main__":
    dist = sys.argv[1] if len(sys.argv) > 1 else os.environ.get("EXT_DIST", "")
    if not dist:
        sys.exit("usage: ext_id.py <dist dir>   (or set EXT_DIST)")
    print(ext_id(dist))
