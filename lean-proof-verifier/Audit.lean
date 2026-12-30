import Proofs
import ProofAudit

run_cmd auditTheorem `Verified.Scoring.rejected_iff
run_cmd auditTheorem `Verified.Scoring.accepted_iff
run_cmd auditTheorem `Verified.Scoring.hits_bound
run_cmd auditTheorem `Verified.Scoring.score_bound
run_cmd auditTheorem `Verified.Scoring.hits_self
run_cmd auditTheorem `Verified.Scoring.hits_symmetric
run_cmd auditTheorem `Verified.Scoring.full_hits
run_cmd auditTheorem `Verified.Scoring.perfect_iff
run_cmd auditTheorem `Verified.Scoring.hits_append
run_cmd auditTheorem `Verified.Scoring.merge_batches

run_cmd auditTheorem `Verified.Loss.loss_nonneg
run_cmd auditTheorem `Verified.Loss.loss_append
run_cmd auditTheorem `Verified.Loss.shift
run_cmd auditTheorem `Verified.Loss.excess
run_cmd auditTheorem `Verified.Loss.minimum
run_cmd auditTheorem `Verified.Loss.unique
run_cmd auditTheorem `Verified.Loss.mean_optimal

run_cmd auditTheorem `Verified.Sequences.total_add
run_cmd auditTheorem `Verified.Sequences.triangular
run_cmd auditTheorem `Verified.Sequences.squares
run_cmd auditTheorem `Verified.Sequences.two_consecutive
run_cmd auditTheorem `Verified.Sequences.three_consecutive
run_cmd auditTheorem `Verified.Sequences.squares_divisible
run_cmd auditTheorem `Verified.Sequences.cubes
run_cmd auditTheorem `Verified.Sequences.geometric

-- These signatures catch a weaker statement published under an existing name.
open Verified

example (xs ys : List Bool) :
    Scoring.score xs ys = none ↔ xs.length ≠ ys.length :=
  Scoring.rejected_iff xs ys

example (xs ys : List Bool) :
    Scoring.score xs ys = some xs.length ↔ xs = ys :=
  Scoring.perfect_iff xs ys

example (xs : List ℚ) (hn : 0 < xs.length) (c : ℚ) :
    Loss.loss xs (xs.sum / xs.length) ≤ Loss.loss xs c :=
  Loss.mean_optimal xs hn c

example (n : ℕ) : 6 ∣ n * (n + 1) * (n + 2) :=
  Sequences.three_consecutive n
