import Std

/-! Exact-match counts for binary labels. Keep the length check at the API boundary. -/
namespace Verified.Scoring

/-- Counts the matching positions in the common prefix. Unsafe as a standalone metric. -/
def hits : List Bool → List Bool → Nat
  | a :: xs, b :: ys => (if a = b then 1 else 0) + hits xs ys
  | _, _ => 0

/-- Reject misalignment before counting. The result is a count, not a ratio. -/
def score (xs ys : List Bool) : Option Nat :=
  if xs.length = ys.length then some (hits xs ys) else none

theorem rejected_iff (xs ys : List Bool) :
    score xs ys = none ↔ xs.length ≠ ys.length := by
  simp [score]

theorem accepted_iff (xs ys : List Bool) (k : Nat) :
    score xs ys = some k ↔ xs.length = ys.length ∧ hits xs ys = k := by
  unfold score
  split <;> simp_all

theorem hits_bound (xs ys : List Bool) : hits xs ys ≤ xs.length := by
  induction xs generalizing ys with
  | nil => simp [hits]
  | cons a xs ih =>
    cases ys with
    | nil => simp [hits]
    | cons b ys =>
      have := ih ys
      simp only [hits, List.length_cons]
      split <;> omega

theorem score_bound {xs ys : List Bool} {k : Nat} (h : score xs ys = some k) :
    k ≤ xs.length := by
  obtain ⟨_, rfl⟩ := (accepted_iff xs ys k).mp h
  exact hits_bound xs ys

theorem hits_self (xs : List Bool) : hits xs xs = xs.length := by
  induction xs with
  | nil => rfl
  | cons a xs ih => simp [hits, ih, Nat.add_comm]

theorem hits_symmetric (xs ys : List Bool) : hits xs ys = hits ys xs := by
  induction xs generalizing ys with
  | nil => cases ys <;> rfl
  | cons a xs ih =>
    cases ys with
    | nil => rfl
    | cons b ys => simp only [hits, ih ys, eq_comm (a := a) (b := b)]

/-- If the heads disagree the tail cannot earn enough points to recover. -/
theorem full_hits {xs ys : List Bool} (hl : xs.length = ys.length)
    (h : hits xs ys = xs.length) : xs = ys := by
  induction xs generalizing ys with
  | nil => cases ys <;> simp_all
  | cons a xs ih =>
    cases ys with
    | nil => simp at hl
    | cons b ys =>
      simp only [List.length_cons, Nat.succ.injEq] at hl
      simp only [hits, List.length_cons] at h
      split at h
      · rename_i hab
        rw [hab, ih (ys := ys) hl (by omega)]
      · have := hits_bound xs ys
        omega

theorem perfect_iff (xs ys : List Bool) :
    score xs ys = some xs.length ↔ xs = ys := by
  rw [accepted_iff]
  constructor
  · exact fun ⟨hl, h⟩ => full_hits hl h
  · rintro rfl
    exact ⟨rfl, hits_self xs⟩

/-- Aligned batch boundaries preserve positional matching. -/
theorem hits_append {xs ys : List Bool} (hl : xs.length = ys.length)
    (us vs : List Bool) : hits (xs ++ us) (ys ++ vs) = hits xs ys + hits us vs := by
  induction xs generalizing ys with
  | nil => cases ys <;> simp_all [hits]
  | cons a xs ih =>
    cases ys with
    | nil => simp at hl
    | cons b ys =>
      simp only [List.length_cons, Nat.succ.injEq] at hl
      simp only [List.cons_append, hits, ih hl, Nat.add_assoc]

theorem merge_batches {xs ys us vs : List Bool} {p q : Nat}
    (h₁ : score xs ys = some p) (h₂ : score us vs = some q) :
    score (xs ++ us) (ys ++ vs) = some (p + q) := by
  obtain ⟨hl, rfl⟩ := (accepted_iff _ _ _).mp h₁
  obtain ⟨hr, rfl⟩ := (accepted_iff _ _ _).mp h₂
  exact (accepted_iff _ _ _).mpr ⟨by simp [hl, hr], hits_append hl us vs⟩

end Verified.Scoring
