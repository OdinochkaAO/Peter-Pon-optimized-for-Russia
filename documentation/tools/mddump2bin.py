#!/usr/bin/env python3
"""Convert a U-Boot "md.b" hex dump, captured from a serial terminal log, back into a binary file.

Typical use (see docs/06-uart.md): in U-Boot read a flash region into RAM and print it,
    sf probe 0
    sf read 0x80800000 0x40000 0x80000        (boot settings, 512 KiB)
    md.b 0x80800000 0x80000
with the terminal program logging to a file, then
    python mddump2bin.py terminal.log boot-settings.bin --start 0x80800000 --length 0x80000

The tool refuses to write a file when a line is missing, repeated or garbled: it checks that every address from
--start to --start+--length is present exactly once. A flash backup with a hole is worse than none.
"""
import argparse
import re
import sys

LINE = re.compile(r"^\s*([0-9a-fA-F]{8}):\s+((?:[0-9a-fA-F]{2}\s+){1,16})", re.M)


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("log", help="terminal log containing the md.b output")
    ap.add_argument("out", help="binary file to write")
    ap.add_argument("--start", required=True, help="first address that was dumped, for example 0x80800000")
    ap.add_argument("--length", required=True, help="number of bytes that were dumped, for example 0x80000")
    a = ap.parse_args()
    start, length = int(a.start, 0), int(a.length, 0)
    text = open(a.log, encoding="latin-1", errors="replace").read().replace("\r", "")

    data = bytearray(length)
    seen = bytearray(length)
    dup = 0
    for m in LINE.finditer(text):
        addr = int(m.group(1), 16)
        toks = m.group(2).split()
        # the ASCII column of md.b follows the bytes; only the leading hex tokens (at most 16) are data
        for i, t in enumerate(toks[:16]):
            off = addr + i - start
            if 0 <= off < length:
                if seen[off] and data[off] != int(t, 16):
                    dup += 1  # the same address printed twice with different content: a garbled log
                data[off] = int(t, 16)
                seen[off] = 1
    missing = length - sum(seen)
    if dup:
        sys.exit("refused: %d bytes were printed twice with different values (the log is garbled)" % dup)
    if missing:
        first = seen.index(0)
        sys.exit("refused: %d of %d bytes are missing, the first at address 0x%08X. "
                 "Capture the dump again (lower the terminal's speed or turn off its line delay)." % (missing, length, start + first))
    open(a.out, "wb").write(data)
    import hashlib
    print("wrote %s: %d bytes, SHA-256 %s" % (a.out, length, hashlib.sha256(data).hexdigest()))


if __name__ == "__main__":
    main()
