import Lean

open Lean Elab Command

/-- Reject missing declarations, non-theorems and unapproved transitive assumptions. -/
def auditTheorem (name : Name) : CommandElabM Unit := do
  let some (.thmInfo _) := (← getEnv).find? name
    | throwError "expected a theorem at {name}"
  let allowed := [`propext, `Classical.choice, `Quot.sound]
  let axioms ← collectAxioms name
  for ax in axioms do
    unless allowed.contains ax do
      throwError "disallowed axiom {ax} in {name}"
  IO.println s!"VERIFIED {name} {axioms.toList}"
