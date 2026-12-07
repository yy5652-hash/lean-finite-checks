"""Count the delivered certificate leaves and compute the covered real box volume exactly."""
from fractions import Fraction
from math import prod
from pathlib import Path
import re

PROJECT = Path(__file__).resolve().parents[1]
SCALE = 2**22
ROOT = ((0, SCALE), (-SCALE, SCALE), (0, SCALE), (0, (SCALE + 2) // 3))
WEIGHTS = (3, 2, 3, 2)


def halves(box):
    axis = max(range(4), key=lambda j: (box[j][1] - box[j][0]) * WEIGHTS[j])
    lo, hi = box[axis]
    mid = (lo + hi) // 2
    left = box[:axis] + ((lo, mid),) + box[axis + 1:]
    right = box[:axis] + ((mid, hi),) + box[axis + 1:]
    return left, right


def contains(parent, child):
    return all(a <= x < y <= b for (a, b), (x, y) in zip(parent, child))


def patches():
    pattern = r"^  \(⟨⟨(-?\d+),(-?\d+)⟩,⟨(-?\d+),(-?\d+)⟩,⟨(-?\d+),(-?\d+)⟩,⟨(-?\d+),(-?\d+)⟩⟩, (\d+)\)"
    sources = sorted((PROJECT / "B4Lean/Certificates").glob("Part*.lean"))
    coverage = (PROJECT / "B4Lean/Coverage.lean").read_text()
    union = re.search(r"def certifiedBlocks : List Block :=\s*(.*?)\n\n", coverage, re.S)
    assert union and re.split(r"\s*\+\+\s*", union[1].strip()) == [s.stem.lower() for s in sources]
    seen = {}
    for source in sources:
        text = source.read_text()
        tables = re.findall(r"^private def (patches\w+) : Patches :=", text, re.M)
        blocks = re.findall(r"^(?:private )?def (block\w+) : Block := ⟨(patches\w+), by decide \+kernel⟩$",
                            text, re.M)
        part = re.search(rf"^def {source.stem.lower()} : List Block := \[([^\]]*)\]$", text, re.M)
        assert tables and [table for _, table in blocks] == tables
        assert len(set(tables)) == len(tables)
        assert part and part[1].split(", ") == [name for name, _ in blocks]
        rows = re.findall(pattern, text, re.MULTILINE)
        assert len(rows) == text.count("  (⟨"), source
        for raw in rows:
            vals = [int(x) for x in raw]
            box = tuple(zip(vals[:8:2], vals[1:8:2]))
            assert box not in seen and contains(ROOT, box)
            assert vals[-1] == 1 or vals[-1] >= 3
            seen[box] = vals[-1]
    # Every box must be obtained by the same balanced bisections. Distinct
    # branches have disjoint interiors; a listed ancestor would double-count.
    for box in seen:
        parent = ROOT
        while parent != box:
            assert parent not in seen
            left, right = halves(parent)
            parent = left if contains(left, box) else right
            assert contains(parent, box)
    return seen


def slab_leaves():
    counts = [0, 0]
    for source in sorted((PROJECT / "B4Lean/Slab").glob("Part*.lean")):
        text = source.read_text()
        if "import B4Lean.Direct" in text:
            leaves = re.findall(r"private theorem (piece\d+Leaf\d+) : Excluded [^\n]+ :=\n  \((close|directRow) [^\n]+\)\.proof \(by decide \+kernel\)", text)
            assert len(leaves) == text.count("private theorem ")
            for name, method in leaves:
                assert len(re.findall(r"\b" + name + r"\b", text)) == 2
                counts[method == "directRow"] += 1
            continue
        trees = re.findall(r'private def (piece\d+)Text := "([0-9a-f]+)"', text)
        assert len(trees) == text.count("fullCheck_sound")
        for name, raw in trees:
            assert f"(s:={name}Text)" in text
            assert len(raw) % 4 == 0
            pending = 1
            for i in range(0, len(raw), 4):
                token = int(raw[i:i + 4], 16)
                assert pending > 0 and token != 2
                if token == 0:
                    pending += 1
                else:
                    counts[token != 1] += 1
                    pending -= 1
            assert pending == 0
    return counts


def check_piece_references(directory):
    region = PROJECT / "B4Lean" / directory
    pieces = []
    for shard in region.glob("Part*.lean"):
        pieces.extend(re.findall(r"^theorem (piece\d+) : Excluded", shard.read_text(), re.M))
    sources = [*region.glob("Join*.lean"), region / "Assembly.lean"]
    joined = [name for path in sources for name in re.findall(r"\bpiece\d+\b", path.read_text())]
    assert pieces and len(set(pieces)) == len(pieces) and sorted(pieces) == sorted(joined)


def main():
    cells = patches()
    def spatial_units(box):
        return prod(hi - lo for lo, hi in box[:3])

    def high_m_units(box):
        lo, hi = box[0]
        return max(0, hi - max(lo, SCALE // 2)) * prod(y - x for x, y in box[1:3])

    # slabBox 5 starts at the exact dyadic floor used by its Lean membership
    # predicate. Its upper dyadic endpoint is clipped at the domain cap 1/3.
    floor = SCALE // 5

    def below_slab(box):
        lo, hi = box[3]
        return max(0, min(hi, floor) - lo)

    domain_units = Fraction(2 * SCALE**4, 3)
    earlier = 1 - Fraction(3 * floor, SCALE) + sum(
        spatial_units(b) * below_slab(b) for b in cells
    ) / domain_units
    covered = 1 - Fraction(3 * floor, 2 * SCALE) + sum(
        high_m_units(b) * below_slab(b) for b in cells
    ) / domain_units
    spectral, rows = slab_leaves()
    check_piece_references("Slab")
    check_piece_references("SmallM")
    empty_patches = sum(code == 1 for code in cells.values())
    print(f"upper slab: {spectral + rows} leaves ({spectral} empty hints, {rows} multiplier hints)")
    print(f"patch table: {len(cells)} closed boxes ({empty_patches} empty hints, {len(cells)-empty_patches} multiplier hints)")
    small_sources = sorted((PROJECT / "B4Lean/SmallM").glob("Part*.lean"))
    assert small_sources and (PROJECT / "B4Lean/SmallM.lean").is_file()
    small = "\n".join(source.read_text() for source in small_sources)
    reused = small.count("patchBox_excluded")
    fresh = re.findall(r"^  \((close|directRow) .*\)\.proof \(by decide \+kernel\)$", small, re.M)
    leaves = re.findall(r"^private theorem piece\d+Leaf\d+ : Excluded", small, re.M)
    assert len(fresh) + reused == len(leaves)
    print(f"m ≤ 1/2: {reused} patch references and {len(fresh)} fresh checks ({fresh.count('close')} empty hints)")
    print(f"original covered fraction: {earlier} = {float(100*earlier):.8f}% of the domain")
    print(f"newly covered fraction: {covered-earlier} = {float(100*(covered-earlier)):.8f}% of the domain")
    print(f"covered fraction of the four-dimensional domain: {covered} = {float(100*covered):.8f}%")
    print(f"uncovered fraction: {1-covered} = {float(100*(1-covered)):.8f}%")
    # The exact slice 1/6 never lies on a dyadic splitting plane, so
    # projections of its intersecting patches have disjoint interiors.
    at_six = Fraction(1, 2) + Fraction(sum(high_m_units(b) for b in cells
                                           if 6*b[3][0] < SCALE < 6*b[3][1]), 2*SCALE**3)
    print(f"covered fraction of the n=6 slice: {at_six} = {float(100*at_six):.8f}%")
    # At the limiting face, every incident box starts at tau=0. A positive
    # interior overlap of two projections would also overlap above that face.
    limiting = Fraction(1, 2) + Fraction(sum(high_m_units(b) for b in cells if b[3][0] == 0),
                                         2*SCALE**3)
    print(f"covered fraction of the tau=0 face: {limiting} = {float(100*limiting):.8f}%")


if __name__ == "__main__":
    main()
