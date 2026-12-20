#!/usr/bin/env python3
"""Align STORED entries in an unsigned APK without recompressing them.

Python's zipfile module cannot emit separate local/central extra fields, so
this copies entries from the central directory directly, adds zero-byte local
header padding to align STORED entries (4 bytes, or 16 KiB for .so files),
and rewrites the local headers and central directory offsets.
"""

import struct
import sys


EOCD_SIG = b"PK\x05\x06"
CENTRAL_SIG = b"PK\x01\x02"
LOCAL_SIG = b"PK\x03\x04"


def align_apk(src, dst):
    with open(src, "rb") as handle:
        data = handle.read()

    eocd_at = data.rfind(EOCD_SIG)
    if eocd_at < 0 or eocd_at + 22 > len(data):
        raise ValueError("ZIP end-of-central-directory record not found")
    (
        _sig,
        disk_no,
        cd_disk,
        entries_disk,
        total_entries,
        cd_size,
        cd_offset,
        comment_len,
    ) = struct.unpack_from("<4s4H2LH", data, eocd_at)
    if disk_no != 0 or cd_disk != 0 or entries_disk != total_entries:
        raise ValueError("Multi-disk ZIP files are not supported")
    if cd_offset == 0xFFFFFFFF or cd_size == 0xFFFFFFFF or total_entries == 0xFFFF:
        raise ValueError("ZIP64 archives are not supported")
    if cd_offset + cd_size > eocd_at:
        raise ValueError("Invalid central directory bounds")
    comment = data[eocd_at + 22 : eocd_at + 22 + comment_len]

    entries = []
    pos = cd_offset
    for _ in range(total_entries):
        if data[pos : pos + 4] != CENTRAL_SIG:
            raise ValueError("Missing central directory entry at %d" % pos)
        fields = struct.unpack_from("<4s6H3L5H2L", data, pos)
        (
            _csig,
            version_made_by,
            version_needed,
            flags,
            method,
            mod_time,
            mod_date,
            crc,
            comp_size,
            uncomp_size,
            name_len,
            extra_len,
            entry_comment_len,
            disk_start,
            internal_attr,
            external_attr,
            local_offset,
        ) = fields
        name_start = pos + 46
        name = data[name_start : name_start + name_len]
        extra = data[name_start + name_len : name_start + name_len + extra_len]
        entry_comment = data[
            name_start + name_len + extra_len :
            name_start + name_len + extra_len + entry_comment_len
        ]
        pos = name_start + name_len + extra_len + entry_comment_len
        entries.append(
            {
                "version_made_by": version_made_by,
                "version_needed": version_needed,
                "flags": flags & ~0x08,  # Data descriptor is not emitted below.
                "method": method,
                "mod_time": mod_time,
                "mod_date": mod_date,
                "crc": crc,
                "comp_size": comp_size,
                "uncomp_size": uncomp_size,
                "name": name,
                "extra": extra,
                "comment": entry_comment,
                "disk_start": disk_start,
                "internal_attr": internal_attr,
                "external_attr": external_attr,
                "local_offset": local_offset,
            }
        )
    if pos != cd_offset + cd_size:
        raise ValueError("Central directory size mismatch")

    out = bytearray()
    for entry in entries:
        local_offset = entry["local_offset"]
        if data[local_offset : local_offset + 4] != LOCAL_SIG:
            raise ValueError("Missing local header for %r" % entry["name"])
        l_name_len, l_extra_len = struct.unpack_from("<HH", data, local_offset + 26)
        data_offset = local_offset + 30 + l_name_len + l_extra_len
        raw = data[data_offset : data_offset + entry["comp_size"]]
        if len(raw) != entry["comp_size"]:
            raise ValueError("Truncated entry data for %r" % entry["name"])

        name = entry["name"]
        extra = b""
        if entry["method"] == 0:
            alignment = 16384 if name.endswith(b".so") else 4
            base = len(out) + 30 + len(name)
            pad = (alignment - (base % alignment)) % alignment
            extra = b"\x00" * pad

        entry["new_offset"] = len(out)
        out.extend(
            struct.pack(
                "<4sHHHHHLLLHH",
                LOCAL_SIG,
                entry["version_needed"],
                entry["flags"],
                entry["method"],
                entry["mod_time"],
                entry["mod_date"],
                entry["crc"],
                entry["comp_size"],
                entry["uncomp_size"],
                len(name),
                len(extra),
            )
        )
        out.extend(name)
        out.extend(extra)
        out.extend(raw)

    new_cd_offset = len(out)
    for entry in entries:
        out.extend(
            struct.pack(
                "<4s6H3L5H2L",
                CENTRAL_SIG,
                entry["version_made_by"],
                entry["version_needed"],
                entry["flags"],
                entry["method"],
                entry["mod_time"],
                entry["mod_date"],
                entry["crc"],
                entry["comp_size"],
                entry["uncomp_size"],
                len(entry["name"]),
                0,
                len(entry["comment"]),
                entry["disk_start"],
                entry["internal_attr"],
                entry["external_attr"],
                entry["new_offset"],
            )
        )
        out.extend(entry["name"])
        out.extend(entry["comment"])

    new_cd_size = len(out) - new_cd_offset
    out.extend(
        struct.pack(
            "<4s4H2LH",
            EOCD_SIG,
            0,
            0,
            total_entries,
            total_entries,
            new_cd_size,
            new_cd_offset,
            len(comment),
        )
    )
    out.extend(comment)

    with open(dst, "wb") as handle:
        handle.write(out)


def verify_alignment(path):
    import zipfile

    with open(path, "rb") as handle:
        data = handle.read()
    with zipfile.ZipFile(path) as archive:
        bad = archive.testzip()
        if bad is not None:
            raise ValueError("Corrupt ZIP entry: %s" % bad)
        for info in archive.infolist():
            if info.compress_type != zipfile.ZIP_STORED:
                continue
            local = info.header_offset
            name_len, extra_len = struct.unpack_from("<HH", data, local + 26)
            data_offset = local + 30 + name_len + extra_len
            alignment = 16384 if info.filename.endswith(".so") else 4
            if data_offset % alignment:
                raise ValueError(
                    "%s is not %d-byte aligned (offset %d)"
                    % (info.filename, alignment, data_offset)
                )
    return len(archive.infolist())


if __name__ == "__main__":
    if len(sys.argv) != 3:
        print("usage: align_apk.py INPUT_UNSIGNED.apk OUTPUT_ALIGNED.apk", file=sys.stderr)
        sys.exit(2)
    align_apk(sys.argv[1], sys.argv[2])
    count = verify_alignment(sys.argv[2])
    print("Aligned and verified %d ZIP entries: %s" % (count, sys.argv[2]))
