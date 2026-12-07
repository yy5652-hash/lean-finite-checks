"""Generate the proofs of the four complete m ≤ 1/2 tiles from refined hints.
Run after RefineHints.lean has written tiles 0,1,4,5 to certificates/small_m/.
Previously proved patches are referenced by their block and row, checked by rfl.
"""
from dataclasses import dataclass
from pathlib import Path
import re

from audit_coverage import PROJECT, ROOT, SCALE, halves
from pack_replay import choices, literal
from pack_splice import generate_splice, join_declaration

MULTIPLIERS = choices()


def patch_index():
    index = {}
    for file in sorted((PROJECT / "B4Lean/Certificates").glob("Part*.lean")):
        source = file.read_text()
        blocks = re.findall(r"private def (patches\w+) : Patches := \[(.*?)\]", source, re.S)
        for i, (_, body) in enumerate(blocks):
            for j, row in enumerate(re.findall(r"\(⟨(.+?)⟩, (\d+)\)", body)):
                nums = list(map(int, re.findall(r"-?\d+", row[0])))
                box = tuple(zip(nums[::2], nums[1::2]))
                assert len(box) == 4 and box not in index
                index[box] = file.stem, i, j
    return index


@dataclass
class Node:
    box: tuple
    proof: str = ""
    module: str = ""
    children: tuple = ()
    leaves: int = 1
    fresh: int = 0


def parse(raw, box, index):
    code = next(raw)
    if code == 2:
        raise ValueError(f"unverified hole at {box}")
    children = tuple(parse(raw, b, index) for b in halves(box)) if code == 0 else ()
    if box in index:
        module, block, row = index[box]
        return Node(box, f"patchBox_excluded Certificates.{module.lower()} {block} {row} rfl", module)
    if children:
        return Node(box, children=children, leaves=sum(c.leaves for c in children),
                    fresh=sum(c.fresh for c in children))
    if code == 1:
        test = f"close {literal(box)} [] 0"
    else:
        l, f, e = MULTIPLIERS[(code - 3) % 256]
        mode = (code - 3) // 256
        depth = str(mode - 1) if mode else f"(autoBins {literal(box)})"
        test = f"directRow {literal(box)} {l} {f} ({e}) {depth}"
    return Node(box, f"({test}).proof (by decide +kernel)", fresh=1)


def root_tree(index):
    tiles = []
    for i in (0, 1, 4, 5):
        box = ROOT
        for shift in (2, 1, 0):
            box = halves(box)[(i >> shift) & 1]
        text = (PROJECT / f"certificates/small_m/tile{i}.hex").read_text().strip()
        assert len(text) % 4 == 0
        raw = iter(int(text[k:k + 4], 16) for k in range(0, len(text), 4))
        tiles.append(parse(raw, box, index))
        assert next(raw, None) is None

    def join(box, left, right):
        assert halves(box) == (left.box, right.box)
        return Node(box, children=(left, right), leaves=left.leaves + right.leaves,
                    fresh=left.fresh + right.fresh)

    box = ((0, SCALE // 2), *ROOT[1:])
    left, right = halves(box)
    return join(box, join(left, *tiles[:2]), join(right, *tiles[2:]))


def generate():
    tree = root_tree(patch_index())
    pieces = []

    def partition(node):
        if node.leaves <= 180 and node.fresh <= 64:
            name = f"piece{len(pieces):03d}"
            pieces.append((name, node))
            return
        for child in node.children:
            partition(child)

    partition(tree)
    output = PROJECT / "B4Lean/SmallM"
    output.mkdir(exist_ok=True)
    modules = []
    batch = []
    fresh = total = 0

    def write_batch():
        module = f"Part{len(modules):02d}"
        modules.append(module)
        imports = set()
        lines = []
        for name, root in batch:
            serial = 0
            joins = 0

            def emit(node):
                nonlocal serial, joins
                if node.children:
                    left, right = node.children
                    lproof, rproof = emit(left), emit(right)
                    ident = f"{name}Join{joins}"
                    joins += 1
                    lines.extend(join_declaration(
                        ident, node.box, left.box, right.box, lproof, rproof, private=True,
                    ))
                    return ident
                ident = f"{name}Leaf{serial}"
                serial += 1
                if node.module:
                    imports.add(node.module)
                lines.extend([f"private theorem {ident} : Excluded {literal(node.box)} :=",
                              "  " + node.proof, ""])
                return ident

            proof = emit(root)
            lines.extend([f"theorem {name} : Excluded {literal(root.box)} :=", "  " + proof, ""])
        prefix = ["import B4Lean.Direct", "import B4Lean.PatchLookup", "import B4Lean.Splice"]
        prefix.extend("import B4Lean.Certificates." + s for s in sorted(imports))
        prefix += ["", "namespace B4.SmallM", "set_option maxRecDepth 64000",
                   "set_option maxHeartbeats 0", "set_option Elab.async false", ""]
        (output / f"{module}.lean").write_text("\n".join(prefix + lines + ["end B4.SmallM", ""]))

    for name, node in pieces:
        if batch and (fresh + node.fresh > 105 or total + node.leaves > 300):
            write_batch()
            batch = []
            fresh = total = 0
        batch.append((name, node))
        fresh += node.fresh
        total += node.leaves
    if batch:
        write_batch()
    assert set(output.glob("Part*.lean")) == {output / f"{m}.lean" for m in modules}
    generate_splice(output)
    print(f"{len(modules)} modules, {tree.leaves} checked leaves: "
          f"{tree.fresh} new checks, {tree.leaves - tree.fresh} patch references")


if __name__ == "__main__":
    generate()
