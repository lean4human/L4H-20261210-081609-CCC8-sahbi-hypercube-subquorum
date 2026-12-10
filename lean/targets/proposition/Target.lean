import Mathlib

open scoped Classical

/-- Two Boolean vertices are adjacent when they differ in exactly one coordinate. -/
def sahbiCubeAdj {n : Nat} (x y : Fin n -> Bool) : Prop :=
  (Finset.univ.filter (fun i : Fin n => x i ≠ y i)).card = 1

/-- Only colored neighbors contribute to the counts, and each count includes the center. -/
def sahbiIsSubQuorumColoring {n k : Nat} (S : Finset (Fin n -> Bool))
    (color : S -> Fin k) : Prop :=
  0 < k ∧ Function.Surjective color ∧
    ∀ v : S,
      (1 + (S.attach.filter fun w : S =>
        sahbiCubeAdj v.1 w.1 ∧ color w = color v).card) * 2 ≥
      1 + (S.attach.filter fun w : S => sahbiCubeAdj v.1 w.1).card

def sahbiSubQuorumAttainable (n k : Nat) : Prop :=
  ∃ (S : Finset (Fin n -> Bool)) (color : S -> Fin k),
    sahbiIsSubQuorumColoring S color

/-- A surjective partial coloring uses at most as many colors as the cube has vertices. -/
noncomputable def sahbiSubQuorumChromaticNumber (n : Nat) : Nat :=
  Nat.findGreatest (sahbiSubQuorumAttainable n) (2 ^ n)

def wishpool_target_prop : Prop :=
  ∀ n : Nat, 2 ≤ n → sahbiSubQuorumChromaticNumber n = 2 ^ (n - 1)
