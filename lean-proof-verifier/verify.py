"""Build the library, run Lean's declaration audit, then check the executable."""
import argparse
import itertools
import json
from pathlib import Path
import re
import subprocess
import sys

ROOT = Path(__file__).resolve().parent
MODULES = {"Scoring": 10, "Loss": 7, "Sequences": 8}


def run(*args: str) -> str:
    result = subprocess.run(args, cwd=ROOT, text=True, encoding="utf-8",
                            stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
    if result.returncode:
        raise RuntimeError(f"{' '.join(args)} failed\n{result.stdout}")
    return result.stdout


def inventory() -> set[str]:
    # A coverage check for the source layout. Lean checks the actual declarations.
    required = set()
    for module, count in MODULES.items():
        source = (ROOT / "Proofs" / f"{module}.lean").read_text(encoding="utf-8")
        names = re.findall(r"^theorem (\w+)", source, re.MULTILINE)
        if len(set(names)) != count:
            raise ValueError(f"{module} must declare {count} distinct theorems")
        required.update(f"Verified.{module}.{name}" for name in names)
    return required


def parse_audit(output: str, expected: set[str]) -> dict[str, list[str]]:
    proofs = {}
    for line in output.splitlines():
        if not line.startswith("VERIFIED "):
            continue
        match = re.fullmatch(r"VERIFIED (\S+) \[([^\]]*)\]", line)
        if not match:
            raise ValueError(f"invalid audit line: {line}")
        name, axioms = match.groups()
        if name in proofs:
            raise ValueError(f"duplicate audit result: {name}")
        proofs[name] = sorted(axioms.split(", ")) if axioms else []
    if not expected or proofs.keys() != expected:
        raise ValueError(f"audit mismatch: {sorted(proofs.keys() ^ expected)}")
    return proofs


def check_samples(output: str) -> int:
    words = ["".join(bits) for n in range(5) for bits in itertools.product("01", repeat=n)]
    remaining = set(itertools.product(words, repeat=2))
    for row in output.splitlines():
        xs, ys, got = row.split(",")
        if (xs, ys) not in remaining:
            raise ValueError(f"unexpected or duplicate case: {row}")
        remaining.remove((xs, ys))
        want = "reject"
        if len(xs) == len(ys):
            want = str(sum(a == b for a, b in zip(xs, ys, strict=True)))
        if got != want:
            raise ValueError(f"score mismatch for {xs!r}, {ys!r}: {got} vs {want}")
    if remaining:
        raise ValueError(f"missing {len(remaining)} cases")
    return len(words) ** 2


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--json", action="store_true", help="write a JSON report to stdout")
    args = parser.parse_args()
    build = run("lake", "build")
    if "warning:" in build:
        print(build, file=sys.stderr)
    proofs = parse_audit(run("lake", "env", "lean", "Audit.lean"), inventory())
    count = check_samples(run("lake", "env", "lean", "--run", "Demo.lean", "exhaustive"))
    if args.json:
        print(json.dumps({"lean": run("lake", "env", "lean", "--version").strip(),
                          "theorems": len(proofs), "cases": count, "axioms": proofs},
                         indent=2, sort_keys=True))
    else:
        print(f"PASS  {len(proofs)} theorems audited")
        print(f"PASS  {count} binary list pairs matched the Python reference")


if __name__ == "__main__":
    try:
        main()
    except (OSError, RuntimeError, ValueError) as error:
        sys.exit(f"FAIL  {error}")
