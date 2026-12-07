"""Regenerate original patch and upper-slab replay modules in an output directory.

Usage: python3 tools/pack_replay.py OUTPUT
OUTPUT receives Certificates/ and Slab/, including the upper-slab splice.
The source trees in certificates/ contain hints only. The generated declarations
independently recheck their arithmetic and subdivisions in the Lean kernel.
"""
from dataclasses import dataclass
from math import prod
from pathlib import Path
import argparse

from audit_coverage import PROJECT, ROOT, SCALE, halves


def literal(box):
    return "⟨" + ",".join(f"⟨{x},{y}⟩" for x, y in box) + "⟩"


def tile_box(root, i):
    for shift in (2, 1, 0):
        root = halves(root)[(i >> shift) & 1]
    return root


def tokens(folder, i):
    data = (PROJECT / "certificates" / folder / f"tile{i}.hex").read_text().strip()
    assert len(data) % 4 == 0
    return iter(int(data[j:j+4], 16) for j in range(0, len(data), 4))


def read_patches(folder):
    def walk(box, raw):
        code = next(raw)
        if code == 0:
            for child in halves(box):
                yield from walk(child, raw)
        elif code != 2:
            yield code, box, i
    patches = []
    for i in range(8):
        raw = tokens(folder, i)
        patches.extend(walk(tile_box(ROOT, i), raw))
        assert next(raw, None) is None
    return patches


def volume(row):
    _, b, _ = row
    return prod(y-x for x, y in b[:3]) * (min(3*b[3][1], SCALE)-3*b[3][0])


def generate_patches(out):
    base, extra = read_patches("base20"), read_patches("refinement22")
    multipliers = sorted((r for r in extra if r[0] > 2), key=lambda r: (-volume(r), (r[0]-3)//256))
    rows = base + [r for r in extra if r[0] == 1] + multipliers[:5000-sum(c > 2 for c, _, _ in base)]
    rows.sort(key=lambda r: (-volume(r), r[0] != 1, r[2]))
    blocks = []
    block = []
    work = 0
    for row in rows:
        block.append(row)
        work += 1 if row[0] == 1 else 16
        if work >= 320 or len(block) >= 96:
            blocks.append(block)
            block, work = [], 0
    if block:
        blocks.append(block)
    out.mkdir(exist_ok=True, parents=True)
    for offset in range(0, len(blocks), 8):
        part = offset // 8
        batch = [[r for r in blk if part < 2 or 5*r[1][3][0] < SCALE] for blk in blocks[offset:offset+8]]
        if part >= 15:
            # Bound the kernel normalization cache per Boolean proof.
            multiplier_limit = 1 if part >= 24 else 3
            groups = []
            block, work = [], 0
            for row in (r for blk in batch for r in blk):
                if len(block) >= 24 or work >= multiplier_limit:
                    groups.append(block)
                    block, work = [], 0
                block.append(row)
                work += row[0] != 1
            if block:
                groups.append(block)
            batch = groups
        lines = ["import B4Lean.Certificate", "", "namespace B4.Certificates",
                 "set_option maxRecDepth 64000", "set_option maxHeartbeats 0"]
        if part >= 15:
            lines.append("set_option Elab.async false")
        lines.append("")
        names = []
        for j, blk in enumerate(batch):
            suffix = f"{part:02}_{j:03}" if part >= 15 else f"{j+offset:03}"
            name, data = "block" + suffix, "patches" + suffix
            names.append(name)
            table = ",\n".join(f"  ({literal(b)}, {c})" for c, b, _ in blk)
            prefix = "private " if part >= 15 else ""
            lines.extend([f"private def {data} : Patches := [\n{table}]",
                          f"{prefix}def {name} : Block := ⟨{data}, by decide +kernel⟩", ""])
        lines.extend([f"def part{part:02} : List Block := [{', '.join(names)}]", "end B4.Certificates", ""])
        (out / f"Part{part:02}.lean").write_text("\n".join(lines))


@dataclass
class Tree:
    code: int
    children: tuple = ()
    size: int = 1
    rows: int = 0


def join(a, b):
    return Tree(0, (a,b), 1+a.size+b.size, a.rows+b.rows)


def parse(raw):
    code = next(raw)
    if code == 0:
        return join(parse(raw), parse(raw))
    if code == 2:
        raise ValueError("hole in upper slab")
    return Tree(code, rows=int(code != 1))


def encode(tree):
    return f"{tree.code:04x}" + "".join(map(encode, tree.children))


def choices():
    seq = [(10,100,0),(0,80,0),(5,70,0),(15,100,0),(5,90,0),(8,80,0),(13,90,0),(2,60,0)]
    seq += [(l,10*f,0) for f in (10,9,8,7,6,5,4,2,0) for l in (0,3,6,9,12,15,18,20)]
    seq += [(l,f,0) for f in (65,75,85,95) for l in (0,2,4,6,8,10,12,15)]
    seq += [(l,f,e) for e in (-2,2,-4,4,-1,1) for f in (70,75,80,85,90,100) for l in (0,4,8,12)]
    return seq


def generate_slab(out):
    level = []
    for i in range(8):
        raw = tokens("upper_slab", i)
        level.append(parse(raw))
        assert next(raw, None) is None
    while len(level) > 1:
        level = [join(a,b) for a,b in zip(level[::2], level[1::2])]
    pieces = []
    def partition(tree, b):
        if tree.rows <= 32 and tree.size <= 250:
            name = f"piece{len(pieces):04}"
            pieces.append((name, b, tree))
            return
        for child, sub in zip(tree.children, halves(b)):
            partition(child, sub)
    slab = (*ROOT[:3], (SCALE//5, ROOT[3][1]))
    partition(level[0], slab)
    out.mkdir(exist_ok=True, parents=True)
    triples = choices()
    for offset in range(0, len(pieces), 8):
        part = offset // 8
        imp = "Direct" if part >= 8 else "SlabTools"
        lines = [f"import B4Lean.{imp}", "", "namespace B4.Slab", "set_option maxRecDepth 64000",
                 "set_option maxHeartbeats 0"]
        if part >= 9:
            lines.append("set_option Elab.async false")
        lines.append("")
        for name, b, node in pieces[offset:offset+8]:
            serial = 0
            def emit(t, box):
                nonlocal serial
                if t.children:
                    exprs = [emit(c, sub) for c, sub in zip(t.children, halves(box))]
                    return f"(join_excluded {literal(box)} {exprs[0]} {exprs[1]})"
                leaf = f"{name}Leaf{serial}"
                serial += 1
                test = f"close {literal(box)} [] 0"
                if t.code != 1:
                    l, f, e = triples[(t.code-3)%256]
                    depth = (t.code-3)//256-1
                    assert depth >= 0
                    test = f"directRow {literal(box)} {l} {f} ({e}) {depth}"
                lines.extend([f"private theorem {leaf} : Excluded {literal(box)} :=",
                              f"  ({test}).proof (by decide +kernel)", ""])
                return leaf
            if part >= 8:
                expr = emit(node, b)
            else:
                lines.append(f'private def {name}Text := "{encode(node)}"')
                expr = f"fullCheck_sound (s:={name}Text) (by decide +kernel)"
            lines.extend([f"theorem {name} : Excluded {literal(b)} :=", "  "+expr, ""])
        (out / f"Part{part:02}.lean").write_text("\n".join(lines + ["end B4.Slab", ""]))


if __name__ == "__main__":
    from pack_splice import generate_splice

    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    generate_patches(args.output / "Certificates")
    generate_slab(args.output / "Slab")
    generate_splice(args.output / "Slab")
