#!/usr/bin/env python3
"""Validate the PE/COFF headers of an AArch64 UEFI application."""

from __future__ import annotations

import struct
import sys
from pathlib import Path


def fail(message: str) -> int:
    print(f"EFI validation failed: {message}", file=sys.stderr)
    return 1


def main() -> int:
    if len(sys.argv) != 2:
        return fail("usage: validate_efi.py PATH_TO_EFI")

    path = Path(sys.argv[1])
    try:
        data = path.read_bytes()
    except OSError as exc:
        return fail(str(exc))

    if len(data) < 0x40 or data[:2] != b"MZ":
        return fail("missing DOS MZ header")

    pe_offset = struct.unpack_from("<I", data, 0x3C)[0]
    if pe_offset + 24 > len(data) or data[pe_offset:pe_offset + 4] != b"PE\0\0":
        return fail("missing or truncated PE signature")

    machine, section_count, _, _, _, optional_size, _ = struct.unpack_from(
        "<HHIIIHH", data, pe_offset + 4
    )
    if machine != 0xAA64:
        return fail(f"expected AArch64 machine 0xAA64, got 0x{machine:04X}")

    optional_offset = pe_offset + 24
    if optional_size < 70 or optional_offset + optional_size > len(data):
        return fail("truncated PE optional header")

    magic = struct.unpack_from("<H", data, optional_offset)[0]
    if magic != 0x20B:
        return fail(f"expected PE32+ optional header 0x20B, got 0x{magic:04X}")

    subsystem = struct.unpack_from("<H", data, optional_offset + 68)[0]
    if subsystem != 10:
        return fail(f"expected EFI application subsystem 10, got {subsystem}")

    if section_count == 0:
        return fail("PE image contains no sections")

    print(f"EFI validation passed: {path}")
    print("Format: PE32+ / AArch64 / EFI application")
    print(f"Sections: {section_count}")
    print(f"Size: {len(data)} bytes")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
