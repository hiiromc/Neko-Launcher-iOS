#!/usr/bin/env python3
"""Enable debugger-backed mirror mappings in the pinned JRE 17 and 21 builds.

Both bundled runtimes already contain Amethyst's MirrorMappedCodeCache support,
but their DeviceRequiresTXMWorkaround implementations predate the iOS 26.6
Preboot permission change. JRE 17 returns false and skips the debugger mapping;
JRE 21 dereferences the failed opendir result. The launcher only enables the
option after it has established the Universal JIT protocol, so the detector is
replaced with an unconditional true return.

The full-file hashes, patch offsets, and expected instruction bytes pin this
bridge to the exact published runtimes. Unknown or partially modified binaries
are rejected rather than patched heuristically.
"""

from __future__ import annotations

import argparse
import hashlib
import os
import sys
from dataclasses import dataclass
from pathlib import Path


RETURN_TRUE = bytes.fromhex(
    "20008052"  # mov w0, #1
    "c0035fd6"  # ret
)
MARKER_NAME = ".amethyst-mirror-mapping"
MARKER_CONTENT = "amethyst-mirror-mapping-v1\n"


@dataclass(frozen=True)
class RuntimePatch:
    detector_offset: int
    original_sha256: str
    patched_sha256: str
    original_prefix: bytes


RUNTIMES = {
    17: RuntimePatch(
        detector_offset=0x7B3E0C,
        original_sha256=(
            "8f686c8b4c95a9c93fffddd5e944bbb9"
            "8dfb423ac84c29f8280aeb26d58aa6ac"
        ),
        patched_sha256=(
            "36c2e94f57ed832f43c47059b88817cc"
            "c8b1562f14463201ee1bbce62c1f90b7"
        ),
        original_prefix=bytes.fromhex("fd7bbfa9fd030091"),
    ),
    21: RuntimePatch(
        detector_offset=0x81FB8C,
        original_sha256=(
            "628ecae014da8029f4b9182ca4eacb53"
            "c71c42a95e66f88cb7f09164f76a2c35"
        ),
        patched_sha256=(
            "6c56f8af7b967088baf06ea812add9593"
            "d6b88fcb849a8afae0df688ba7264bd"
        ),
        original_prefix=bytes.fromhex(
            "fc6fbda9f44f01a9fd7b02a9fd830091"
        ),
    ),
}


class PatchError(RuntimeError):
    pass


def _sha256(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def _find_all(data: bytes, needle: bytes) -> list[int]:
    offsets = []
    start = 0
    while True:
        offset = data.find(needle, start)
        if offset < 0:
            return offsets
        offsets.append(offset)
        start = offset + 1


def _marker_path(libjvm: Path) -> Path:
    try:
        return libjvm.parents[2] / MARKER_NAME
    except IndexError as error:
        raise PatchError("libjvm path is not inside a Java runtime") from error


def patch_runtime(
    runtime_version: int,
    libjvm: Path,
    check_only: bool = False,
) -> str:
    profile = RUNTIMES[runtime_version]
    data = libjvm.read_bytes()
    digest = _sha256(data)
    marker = _marker_path(libjvm)

    if digest == profile.patched_sha256:
        if data[
            profile.detector_offset:
            profile.detector_offset + len(RETURN_TRUE)
        ] != RETURN_TRUE:
            raise PatchError("patched hash has an unexpected detector body")
        if check_only and marker.read_text(errors="replace") != MARKER_CONTENT:
            raise PatchError(f"runtime marker is missing or invalid: {marker}")
        if not check_only:
            marker.write_text(MARKER_CONTENT)
        return "already patched"

    if digest != profile.original_sha256:
        candidates = _find_all(data, profile.original_prefix)
        locations = ", ".join(f"0x{offset:x}" for offset in candidates)
        if locations:
            locations = f"; matching detector prologue found at {locations}"
        raise PatchError(
            f"unsupported JRE {runtime_version} SHA-256 "
            f"(expected {profile.original_sha256} or "
            f"{profile.patched_sha256}, got {digest}){locations}"
        )

    prefix = data[
        profile.detector_offset:
        profile.detector_offset + len(profile.original_prefix)
    ]
    if prefix != profile.original_prefix:
        raise PatchError(
            "unexpected DeviceRequiresTXMWorkaround prologue at "
            f"0x{profile.detector_offset:x}: {prefix.hex()}"
        )
    if check_only:
        raise PatchError("runtime still needs the mirror-mapping detector fix")

    with libjvm.open("r+b") as stream:
        stream.seek(profile.detector_offset)
        stream.write(RETURN_TRUE)
        stream.flush()
        os.fsync(stream.fileno())

    patched_digest = _sha256(libjvm.read_bytes())
    if patched_digest != profile.patched_sha256:
        raise PatchError(
            "patched runtime hash mismatch "
            f"(expected {profile.patched_sha256}, got {patched_digest})"
        )
    marker.write_text(MARKER_CONTENT)
    return "applied detector fix"


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument(
        "--check",
        action="store_true",
        help="verify the runtime and marker without modifying them",
    )
    parser.add_argument("runtime_version", type=int, choices=sorted(RUNTIMES))
    parser.add_argument("libjvm", type=Path)
    args = parser.parse_args()

    try:
        result = patch_runtime(
            args.runtime_version,
            args.libjvm,
            args.check,
        )
    except (OSError, PatchError) as error:
        print(f"[jre-mirror-patch] ERROR: {error}", file=sys.stderr)
        return 1

    print(
        f"[jre-mirror-patch] JRE {args.runtime_version}: "
        f"{result}: {args.libjvm}"
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
