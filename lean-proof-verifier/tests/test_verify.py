"""Negative controls exercise Lean itself as well as Python's report checks."""
import subprocess
import unittest

import verify


class ReportTests(unittest.TestCase):
    def test_inventory(self):
        self.assertEqual(len(verify.inventory()), 25)

    def test_report(self):
        line = "VERIFIED A [propext, Quot.sound]"
        self.assertEqual(verify.parse_audit(line, {"A"}), {"A": ["Quot.sound", "propext"]})

    def test_partial_report(self):
        with self.assertRaisesRegex(ValueError, "mismatch"):
            verify.parse_audit("VERIFIED A []", {"A", "B"})

    def test_duplicate(self):
        with self.assertRaisesRegex(ValueError, "duplicate"):
            verify.parse_audit("VERIFIED A []\nVERIFIED A []", {"A"})

    def test_reject_truncation(self):
        with self.assertRaisesRegex(ValueError, "score mismatch"):
            verify.check_samples("101,10,2")

    def test_missing_samples(self):
        with self.assertRaisesRegex(ValueError, "missing"):
            verify.check_samples(",,0")


class LeanControls(unittest.TestCase):
    def check_failure(self, body, expected):
        result = subprocess.run(
            ["lake", "env", "lean", "--stdin"], cwd=verify.ROOT,
            input="import ProofAudit\nimport Proofs.Scoring\n" + body,
            capture_output=True, text=True, encoding="utf-8")
        self.assertNotEqual(result.returncode, 0)
        self.assertIn(expected, result.stdout + result.stderr)

    def test_incomplete_proof(self):
        self.check_failure("""
theorem incomplete : False := by sorry
run_cmd auditTheorem `incomplete
""", "disallowed axiom sorryAx")

    def test_indirect_assumption(self):
        self.check_failure("""
axiom unsupported : False
theorem helper : False := unsupported
theorem indirect : 1 = 2 := False.elim helper
run_cmd auditTheorem `indirect
""", "disallowed axiom unsupported")

    def test_definition_instead_of_theorem(self):
        self.check_failure("run_cmd auditTheorem `Verified.Scoring.hits",
                           "expected a theorem")

    def test_false_score(self):
        self.check_failure("""
example : Verified.Scoring.score [true, false, true] [true, false] = some 2 := by
  rfl
""", "rfl")


if __name__ == "__main__":
    unittest.main()
