"""Assemble compiled replay pieces using small, kernel-checked modules."""
import re

from audit_coverage import PROJECT, ROOT, SCALE, halves
from pack_replay import literal

ROOTS = {
    "Slab": (*ROOT[:3], (SCALE // 5, ROOT[3][1])),
    "SmallM": ((0, SCALE // 2), *ROOT[1:]),
}
JOINS_PER_MODULE = 12


def module_for(index):
    return f"Join{index // JOINS_PER_MODULE:02d}"


def join_declaration(name, box, lo, hi, left, right, *, private=False):
    visibility = "private " if private else ""
    return [
        f"{visibility}theorem {name} : Excluded {literal(box)} :=",
        f"  join_excluded_of_split {literal(box)}",
        f"    {literal(lo)}",
        f"    {literal(hi)} rfl {left} {right}",
        "",
    ]


def generate_splice(output):
    region = output.name
    pieces = {}
    for shard in sorted(output.glob("Part*.lean")):
        for name, coordinates in re.findall(
            r"^theorem (piece\d+) : Excluded (.+) :=$", shard.read_text(), re.M
        ):
            numbers = [int(value) for value in re.findall(r"-?\d+", coordinates)]
            box = tuple(zip(numbers[::2], numbers[1::2]))
            assert literal(box) == coordinates and box not in pieces
            pieces[box] = name, shard.stem

    root = ROOTS[region]
    joins = []

    def assemble(box, subset):
        if box in subset:
            assert len(subset) == 1
            return subset[box]

        children = halves(box)
        proofs = []
        for child in children:
            matching = {
                piece: proof
                for piece, proof in subset.items()
                if all(a <= x < y <= b for (a, b), (x, y) in zip(child, piece))
            }
            assert matching
            proofs.append(assemble(child, matching))
        name = "assembled" if box == root else f"join{len(joins):03d}"
        joins.append((name, box, children, proofs))
        return name, module_for(len(joins) - 1)

    assert pieces
    _, last = assemble(root, pieces)
    assert len(joins) == len(pieces) - 1

    for offset in range(0, len(joins), JOINS_PER_MODULE):
        label = module_for(offset)
        module = "Assembly" if label == last else label
        imports = {"B4Lean.Splice"}
        declarations = []
        for name, box, (lo, hi), ((left, lm), (right, rm)) in joins[offset:offset + JOINS_PER_MODULE]:
            imports.update(f"B4Lean.{region}.{part}" for part in (lm, rm) if part != label)
            declarations.extend(join_declaration(name, box, lo, hi, left, right))
        lines = [f"import {dependency}" for dependency in sorted(imports)]
        lines.extend(["", f"namespace B4.{region}", "", *declarations, f"end B4.{region}", ""])
        (output / f"{module}.lean").write_text("\n".join(lines))


if __name__ == "__main__":
    for name in ROOTS:
        generate_splice(PROJECT / "B4Lean" / name)
