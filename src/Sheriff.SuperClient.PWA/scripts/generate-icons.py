#!/usr/bin/env python3
"""Generate minimal PWA icon PNGs without external dependencies."""

import struct
import zlib
from pathlib import Path


def png_chunk(tag: bytes, data: bytes) -> bytes:
    crc = zlib.crc32(tag + data) & 0xFFFFFFFF
    return struct.pack(">I", len(data)) + tag + data + struct.pack(">I", crc)


def write_solid_png(path: Path, size: int, rgb: tuple[int, int, int]) -> None:
    r, g, b = rgb
    row = bytes([0, r, g, b] * size)
    raw = row * size
    compressed = zlib.compress(raw, 9)
    ihdr = struct.pack(">IIBBBBB", size, size, 8, 2, 0, 0, 0)
    png = b"\x89PNG\r\n\x1a\n"
    png += png_chunk(b"IHDR", ihdr)
    png += png_chunk(b"IDAT", compressed)
    png += png_chunk(b"IEND", b"")
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_bytes(png)


def main() -> None:
    root = Path(__file__).resolve().parent.parent / "assets" / "icons"
    color = (15, 159, 115)
    write_solid_png(root / "icon-192.png", 192, color)
    write_solid_png(root / "icon-512.png", 512, color)


if __name__ == "__main__":
    main()
