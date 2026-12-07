"""Translate a public companion gzip into self-contained Lean modules.

An endpoint shared by two chunks is checked in both. All compressed input is
untrusted: acceptance depends on the Lean decoder, numeric endpoints and BLS.
"""
import argparse
import gzip
from pathlib import Path

CASES = {
    "B1": ("ratioGap 100", 77386, 1009991, 1130),
    "B2Ratio": ("ratioGap 1000", 476538, 8007869, 709),
    "B2Log": ("logGap", 105545, 8461511, 660),
}


def emit(name, source, chunk):
    gap, count, start, bits = CASES[name]
    folder = Path("BCLean") / name
    folder.mkdir(exist_ok=True)
    with gzip.open(source, "rt", encoding="ascii") as stream:
        rows = []
        for line in stream:
            h, c1, c2 = line.split()
            rows.append(f"{int(h, 16)} {c1} {c2}")
    ends = lambda row: int(row.split()[0])
    if len(rows) != count or ends(rows[0]) != start or ends(rows[-1]) < 2**bits:
        raise ValueError("unexpected public chain bounds")
    imports, names = [], []
    for i in range(0, count-1, chunk):
        part = rows[i:i+chunk+1]
        tag = f"S{i//chunk:03}"
        imports.append(f"import BCLean.{name}.{tag}")
        names.append(tag)
        (folder / f"{tag}.lean").write_text(
            f"import BCLean.Chain\n\nnamespace BC.{name}\n"
            f'private def data : String := "{"|".join(part)}"\n'
            f"theorem {tag} : Covered ({gap}) {ends(part[0])} {ends(part[-1])} :=\n"
            f"  segment_sound (data := data) (by native_decide)\nend BC.{name}\n")
    joined = names[0]
    for n in names[1:]:
        joined = f"(Covered.join {joined} {n})"
    (folder / "All.lean").write_text("\n".join(imports) +
        f"\n\nnamespace BC.{name}\ndef last : ℕ := {ends(rows[-1])}\n"
        f"theorem covered : Covered ({gap}) {start} last :=\n  {joined}\n"
        f"theorem endpoint : 2^{bits} ≤ last := by decide +kernel\nend BC.{name}\n")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("name", choices=CASES)
    parser.add_argument("source", type=Path)
    parser.add_argument("--chunk", type=int, default=20000)
    args = parser.parse_args()
    if args.chunk < 1:
        parser.error("chunk must be positive")
    emit(args.name, args.source, args.chunk)
