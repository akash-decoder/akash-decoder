import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Algebra.Order.Field.Rat
import Mathlib.Algebra.BigOperators.Group.List.Basic

/-! Exact least squares on rational samples. No floating-point rounding or division by zero. -/
namespace Verified.Loss

def loss (xs : List ℚ) (c : ℚ) : ℚ :=
  match xs with
  | [] => 0
  | x :: tail => (x - c)^2 + loss tail c

theorem loss_nonneg (xs : List ℚ) (c : ℚ) : 0 ≤ loss xs c := by
  induction xs with
  | nil => exact le_refl _
  | cons x xs ih => exact add_nonneg (sq_nonneg (x - c)) ih

theorem loss_append (xs ys : List ℚ) (c : ℚ) :
    loss (xs ++ ys) c = loss xs c + loss ys c := by
  induction xs with
  | nil => simp [loss]
  | cons x xs ih => simp only [List.cons_append, loss, ih, add_assoc]

/-- The mixed term is linear in the sum of the residuals. -/
theorem shift (xs : List ℚ) (m c : ℚ) :
    loss xs c = loss xs m + xs.length * (c - m)^2
      + 2 * (m - c) * (xs.sum - xs.length * m) := by
  induction xs with
  | nil => simp [loss]
  | cons x xs ih =>
    simp only [loss, List.sum_cons, List.length_cons, Nat.cast_add, Nat.cast_one]
    rw [ih]
    ring

/-- Stating the mean condition without division also covers the empty sample. -/
theorem excess {xs : List ℚ} {m : ℚ} (hm : xs.sum = xs.length * m) (c : ℚ) :
    loss xs c = loss xs m + xs.length * (c - m)^2 := by
  rw [shift xs m c, hm, sub_self, mul_zero, add_zero]

theorem minimum {xs : List ℚ} {m : ℚ} (hm : xs.sum = xs.length * m) (c : ℚ) :
    loss xs m ≤ loss xs c := by
  rw [excess hm c]
  exact le_add_of_nonneg_right (mul_nonneg (Nat.cast_nonneg _) (sq_nonneg _))

theorem unique {xs : List ℚ} {m c : ℚ} (hn : 0 < xs.length)
    (hm : xs.sum = xs.length * m) (he : loss xs c = loss xs m) : c = m := by
  have hp : (0 : ℚ) < xs.length := Nat.cast_pos.mpr hn
  rw [excess hm c] at he
  have hz : (xs.length : ℚ) * (c - m)^2 = 0 := by linarith
  exact sub_eq_zero.mp (sq_eq_zero_iff.mp ((mul_eq_zero.mp hz).resolve_left hp.ne'))

theorem mean_optimal (xs : List ℚ) (hn : 0 < xs.length) (c : ℚ) :
    loss xs (xs.sum / xs.length) ≤ loss xs c := by
  have hp : (0 : ℚ) < xs.length := Nat.cast_pos.mpr hn
  apply minimum
  rw [mul_div_cancel₀ _ hp.ne']

end Verified.Loss
