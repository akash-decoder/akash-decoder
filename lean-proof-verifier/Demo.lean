import Proofs.Scoring

open Verified.Scoring

def samples : Nat → List (List Bool)
  | 0 => [[]]
  | n + 1 => (samples n).flatMap fun xs => [false :: xs, true :: xs]

def bits (xs : List Bool) : String :=
  String.mk (xs.map fun x => if x then '1' else '0')

def main (args : List String) : IO Unit := do
  if args == ["exhaustive"] then
    let lists := (List.range 5).flatMap samples
    for xs in lists do
      for ys in lists do
        let result := (score xs ys).map toString |>.getD "reject"
        IO.println s!"{bits xs},{bits ys},{result}"
  else
    let xs := [true, false, true]
    for ys in [[true, false], [true, false, false], xs] do
      let count := (score xs ys).map (fun n => s!"{n}/{xs.length}") |>.getD "rejected"
      IO.println s!"actual={bits xs} predicted={bits ys} prefix hits={hits xs ys} score={count}"
