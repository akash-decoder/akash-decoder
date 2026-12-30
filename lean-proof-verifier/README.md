# Lean 4 Mathematical Proof Verification

**Can a missing prediction earn a perfect score?** A scorer that pairs labels with predictions using a plain `zip` can silently drop the last label. This project implements a length-checked scorer in Lean and proves that it returns a full match count exactly when the two lists are equal.

[Proof walkthrough](docs/walkthrough.md) · [Lean source](Proofs) · [Example audit report](docs/verified-example.json) · [GitHub Actions](https://github.com/akash-decoder/akash-decoder/actions/workflows/lean-proof-verifier.yml)

| Labels | Predictions | Matches in shared prefix | Checked result |
| --- | --- | ---: | --- |
| `101` | `10` | 2 | Rejected |
| `101` | `100` | 2 | 2 out of 3 |
| `101` | `101` | 3 | 3 out of 3 |

The example comes from [Python ML Metrics Validator](https://github.com/akash-decoder/python-ml-metrics-validator). The Lean function returns an optional count. Two empty lists give `some 0`. The function never divides by the sample size.

## What Lean checks

| Module | Theorems | Main result |
| --- | ---: | --- |
| [Binary scoring](Proofs/Scoring.lean) | 10 | Reject mismatched lengths, characterise perfect counts and combine aligned batches. |
| [Least squares](Proofs/Loss.lean) | 7 | For a nonempty rational sample, its mean uniquely minimises squared error. |
| [Sums and divisibility](Proofs/Sequences.lean) | 8 | Prove sum identities by induction and construct a witness that six divides the product of three consecutive natural numbers. |

The scoring theorem can be read directly from its type.

```lean
theorem perfect_iff (xs ys : List Bool) :
    score xs ys = some xs.length ↔ xs = ys
```

If two heads disagree, the remaining positions cannot make up the lost point. If they agree, remove them and use the same argument on the tails. The length check stops an extra prediction from escaping this argument.

## Reproduce the checks

Install [Elan](https://github.com/leanprover/elan), Git and Python 3.10 or later. Elan reads the pinned Lean 4.19.0 toolchain. The Lake manifest fixes the Mathlib revision and its dependencies. Python uses only the standard library.

```sh
git clone https://github.com/akash-decoder/akash-decoder.git
cd akash-decoder/lean-proof-verifier
lake exe cache get Mathlib.Tactic.Ring Mathlib.Tactic.Linarith Mathlib.Algebra.Order.Field.Rat Mathlib.Algebra.BigOperators.Group.List.Basic
python3 verify.py
python3 -m unittest discover -s tests -v
```

The initial download includes Lean and precompiled Mathlib modules. A successful verifier run prints

```text
PASS  25 theorems audited
PASS  961 binary list pairs matched the Python reference
```

Run `lake env lean --run Demo.lean` for the three examples above. Use `python3 verify.py --json > report.json` for an axiom report by theorem.

## How the checks work

1. [verify.py](verify.py) calls Lake to build the proof library. Lean checks the proof terms.
2. [Audit.lean](Audit.lean) lists all 25 declarations and checks four key statement signatures. [ProofAudit.lean](ProofAudit.lean) inspects each theorem’s transitive axiom dependencies with `Lean.collectAxioms`. It permits only `propext`, `Classical.choice` and `Quot.sound`. A proof depending on `sorryAx` or an extra assumption fails.
3. [Demo.lean](Demo.lean) enumerates the 31 binary lists of length zero through four. Python compares all 961 ordered pairs with a strict reference calculation and rejects missing or duplicate cases.
4. [Ten tests](tests/test_verify.py) check failure paths, including a false score, an incomplete proof, an indirect axiom and a partial audit report.

The finite comparison tests the executable. The scoring proofs cover lists of every finite length. They apply to the Lean implementation. They do not certify the separate Python package, data ordering or floating-point arithmetic.

## Project notes

This is an AI-assisted portfolio and study project. The [walkthrough](docs/walkthrough.md) includes counterexamples and exercises for reviewing each argument. The audit assumes trusted source files, dependencies and a trusted Lean installation. It cannot decide whether a specification captures the intended real-world behaviour.
