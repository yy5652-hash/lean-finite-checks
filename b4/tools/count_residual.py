"""Count baseline hints whose interiors are wholly in the remaining region.

Pass certificates/baseline-depth38.tar.gz or the directory from
`tools/propose_hints.py 38 DIR`. The count measures the work of that search tree.
"""
from array import array
from collections import Counter
from pathlib import Path
import sys
import tarfile

from audit_coverage import ROOT, SCALE, contains, halves, patches


def patch_tree():
    tree = {}
    for box in patches():
        parent, node = ROOT, tree
        while parent != box:
            left, right = halves(parent)
            side = not contains(left, box)
            parent = right if side else left
            node = node.setdefault(side, {})
        node["patch"] = True
    return tree


def tile_texts(source):
    if source.is_dir():
        for tile in range(8):
            yield (source / f"tile{tile}.hex").read_text()
        return
    with tarfile.open(source, "r|gz") as archive:
        seen = 0
        for member in archive:
            assert seen < 8 and member.name == f"tile{seen}.hex" and member.isfile()
            yield archive.extractfile(member).read().decode("ascii")
            seen += 1
        assert seen == 8


def count(source):
    trie = patch_tree()
    totals = Counter()
    for tile, raw in enumerate(tile_texts(source)):
        data = array("H")
        data.frombytes(bytes.fromhex(raw))
        if sys.byteorder == "little":
            data.byteswap()
        assert data.itemsize == 2
        tokens = iter(data)
        box, node = ROOT, trie
        for shift in (2, 1, 0):
            side = (tile >> shift) & 1
            box = halves(box)[side]
            node = node if "patch" in node else node.get(side, {})

        def scan(b, patch):
            # Ignore shared faces, which have zero four-dimensional volume.
            if b[0][1] <= SCALE // 2 or b[3][0] >= SCALE // 5 or "patch" in patch:
                label = "covered"
            elif b[0][0] >= SCALE // 2 and b[3][1] <= SCALE // 5 and not patch:
                label = "residual"
            else:
                token = next(tokens)
                if token == 0:
                    for side, child in enumerate(halves(b)):
                        scan(child, patch.get(side, {}))
                else:
                    assert token != 2
                    totals["mixed", token > 1] += 1
                return

            pending = 1
            empty = rows = 0
            while pending:
                token = next(tokens)
                if token == 0:
                    pending += 1
                else:
                    assert token != 2
                    pending -= 1
                    if token == 1:
                        empty += 1
                    else:
                        rows += 1
            totals[label, False] += empty
            totals[label, True] += rows

        scan(box, node)
        assert next(tokens, None) is None
    for label in ("covered", "mixed", "residual"):
        print(f"{label}: {totals[label, False]} empty hints, {totals[label, True]} multiplier hints")
    print(f"total leaves: {sum(totals.values())}")


if __name__ == "__main__":
    count(Path(sys.argv[1]))
