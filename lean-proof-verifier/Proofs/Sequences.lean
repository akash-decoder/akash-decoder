import Mathlib.Tactic.Ring

/-! Sums from 1 through n. Clearing denominators keeps the statements in ℕ. -/
namespace Verified.Sequences

def total (f : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | n + 1 => total f n + f (n + 1)

theorem total_add (f g : ℕ → ℕ) (n : ℕ) :
    total (fun k => f k + g k) n = total f n + total g n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [total, ih]; ring

theorem triangular (n : ℕ) : 2 * total id n = n * (n + 1) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [total, Nat.mul_add, ih, id_eq]
    ring

theorem squares (n : ℕ) :
    6 * total (fun k => k^2) n = n * (n + 1) * (2*n + 1) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [total, Nat.mul_add, ih]
    ring

/-- Pair count as a witness for divisibility, without truncated division. -/
theorem two_consecutive (n : ℕ) : 2 ∣ n * (n + 1) :=
  ⟨total id n, (triangular n).symm⟩

/-- The difference between adjacent triple products is 3(n+1)(n+2). -/
theorem three_consecutive (n : ℕ) : 6 ∣ n * (n + 1) * (n + 2) := by
  induction n with
  | zero => exact ⟨0, rfl⟩
  | succ n ih =>
    obtain ⟨q, hq⟩ := ih
    obtain ⟨p, hp⟩ := two_consecutive (n + 1)
    refine ⟨q + p, ?_⟩
    calc
      _ = n * (n + 1) * (n + 2) + 3 * ((n + 1) * (n + 1 + 1)) := by ring
      _ = 6 * (q + p) := by rw [hq, hp]; ring

theorem squares_divisible (n : ℕ) : 6 ∣ n * (n + 1) * (2*n + 1) :=
  ⟨_, (squares n).symm⟩

theorem cubes (n : ℕ) : total (fun k => k^3) n = (total id n)^2 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [total, total, id_eq, ih]
    calc
      _ = (total id n)^2 + (n * (n + 1)) * (n + 1) + (n + 1)^2 := by ring
      _ = _ := by rw [← triangular]; ring

theorem geometric (n : ℕ) : total (fun k => 2^k) n + 2 = 2^(n + 1) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [total, Nat.add_right_comm, ih, pow_succ 2 (n + 1)]
    ring

end Verified.Sequences
