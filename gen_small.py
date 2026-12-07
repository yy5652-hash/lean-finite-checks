"""Generate candidate covering blocks. Lean verifies the blocks and their shared boundaries."""
from argparse import ArgumentParser
from array import array
from math import isqrt
from pathlib import Path

# (positive / negative threshold, rough flag). B2 has different starts with roughness.
CASES = {
    "B1": ("ratio", 100, 1009991, [(5584, 5584, True)]),
    "B3": ("theta", 0, 1000001, [(2, 5, True)]),
    "B3Distinct": ("twinTheta", 0, 1100001, [(3, 5, True)]),
    "B2Ratio": ("ratio", 1000, 8007869, [(143928, 158393, False), (227766, 212459, True)]),
    "B2Log": ("log", 0, 8461511, [(2, 5, True)]),
}


def least_factors(limit):
    t = array("I", range(limit+1))
    for p in range(isqrt(limit), 1, -1):
        if all(p % d for d in range(2, isqrt(p)+1)):
            indices = range(p*p, limit+1, p)
            t[p*p::p] = array("I", [p])*len(indices)
    return t


def generate(name):
    kind, d, start, thresholds = CASES[name]
    factors = least_factors(start + start//max(d,100) + 20)
    body = []
    for plus, minus, rough in thresholds:
        for shift, lo in [(2, plus), (-2, minus)]:
            side = "plus" if shift == 2 else "minus"
            stop = start + (2 if shift == -2 and kind not in ("theta", "twinTheta") else 0)
            begin = lo
            blocks = []
            while lo < stop:
                p = lo*(d+1)//d if kind == "ratio" else lo
                while p >= 2:
                    m = p+shift
                    if m >= 2 and factors[p] == p:
                        q = factors[m]
                        v = m//q
                        if (v == 1 or (kind != "twinTheta" and factors[v] == v)) and (not rough or q**10 > p):
                            break
                    p -= 1
                if p < 2 or (kind == "ratio" and p <= lo):
                    raise ValueError((kind, side, lo))
                if kind == "ratio":
                    hi = min(p, stop)
                elif kind in ("theta", "twinTheta"):
                    # A short partition; the checker tests every n in the block.
                    hi = min(stop, lo+max(1, lo//4))
                else:
                    # Find the first n that a conservative integer log bound misses.
                    def ok(n):
                        return (n-p)*6932*n.bit_length() < 10000*lo
                    if not ok(lo):
                        raise ValueError((kind, side, lo, p))
                    a, b = lo, stop
                    while b-a > 1:
                        mid = (a+b)//2
                        if ok(mid):
                            a = mid
                        else:
                            b = mid
                    hi = b
                blocks.append(f"{hi} {p} {1 if v == 1 else q}")
                lo = hi
            r = str(rough).lower()
            tag = side+("Rough" if rough else "Plain")
            test = f"(ratioBlock {d})" if d else kind+"Block"
            window = f"(Ratio {d})" if d else ("ThetaInt" if kind == "theta" else "LogWindow")
            if kind == "twinTheta":
                test, window = f"(twinThetaBlock .{side})", f"(TwinTheta .{side})"
            sound = kind+"Block_sound"
            body.extend([f'private def {tag}Data : String := "{"|".join(blocks)}"',
                         f"theorem {tag}Small : ∀ n, {begin} ≤ n → n < {stop} →",
                         f"    Found .{side} {r} {window} n :=",
                         f"  small_sound (show small .{side} {r} {test} {begin} {stop} {tag}Data = true by native_decide) (fun h hl hu => {sound} h hl hu)", ""])
    folder = Path("BCLean") / name
    folder.mkdir(exist_ok=True)
    dep = {"ratio": "Small", "theta": "Theta", "log": "Log", "twinTheta": "Distinct"}[kind]
    (folder / "SmallData.lean").write_text(f"import BCLean.{dep}\n\nnamespace BC.{name}\n"
            + "\n".join(body)+f"\nend BC.{name}\n")


if __name__ == "__main__":
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("name", choices=CASES)
    generate(parser.parse_args().name)
