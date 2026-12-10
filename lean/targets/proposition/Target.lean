import Mathlib

open scoped BigOperators

variable {N : Nat} {L : Type} [Fintype L]

noncomputable def AloyPIBI.P1 (w : L → Real) (p : L → Fin N → Fin 2 → Fin 3 → Real)
    (a : Fin 3) (x : Fin 2) : Real := ∑ l, w l * ∑ i, p l i x a

noncomputable def AloyPIBI.P2 (w : L → Real) (p : L → Fin N → Fin 2 → Fin 3 → Real)
    (a b : Fin 3) (x y : Fin 2) : Real :=
  ∑ l, w l * ∑ i, ∑ j ∈ Finset.univ.erase i, p l i x a * p l j y b

noncomputable def AloyPIBI.Pt0 (w : L → Real) (p : L → Fin N → Fin 2 → Fin 3 → Real) : Real :=
  AloyPIBI.P1 w p 0 0 + AloyPIBI.P1 w p 0 1 + AloyPIBI.P1 w p 1 0 + AloyPIBI.P1 w p 1 1
noncomputable def AloyPIBI.Pt00 (w : L → Real) (p : L → Fin N → Fin 2 → Fin 3 → Real) : Real :=
  AloyPIBI.P2 w p 0 0 0 0 + AloyPIBI.P2 w p 0 0 1 1 + AloyPIBI.P2 w p 1 1 0 0 + AloyPIBI.P2 w p 1 1 1 1
noncomputable def AloyPIBI.Pt01 (w : L → Real) (p : L → Fin N → Fin 2 → Fin 3 → Real) : Real :=
  AloyPIBI.P2 w p 0 1 0 1 + AloyPIBI.P2 w p 1 0 0 1
noncomputable def AloyPIBI.Pt10 (w : L → Real) (p : L → Fin N → Fin 2 → Fin 3 → Real) : Real :=
  AloyPIBI.P2 w p 0 0 0 1 + AloyPIBI.P2 w p 1 1 0 1
noncomputable def AloyPIBI.Pt11 (w : L → Real) (p : L → Fin N → Fin 2 → Fin 3 → Real) : Real :=
  AloyPIBI.P2 w p 0 1 0 0 + AloyPIBI.P2 w p 0 1 1 1
noncomputable def AloyPIBI.bell (w : L → Real) (p : L → Fin N → Fin 2 → Fin 3 → Real)
    (c : Fin 6 → Real) : Real :=
  c 0 * AloyPIBI.Pt0 w p + c 1 * AloyPIBI.Pt00 w p + c 2 * AloyPIBI.Pt01 w p +
    c 3 * AloyPIBI.Pt10 w p + c 4 * AloyPIBI.Pt11 w p + c 5

def AloyPIBI.table : Fin 5 → Fin 6 → Real :=
  ![![1,1,0,-2,0,0], ![1,1,-2,-2,2,0], ![-2,1,2,2,0,4],
    ![-6,1,4,4,2,12], ![-6,1,4,0,0,24]]

def wishpool_target_prop : Prop := ∀ (k : Fin 5) (N : Nat), 3 < N →
  ∀ (L : Type) [Fintype L] (w : L → Real)
    (p : L → Fin N → Fin 2 → Fin 3 → Real),
  (∀ l, 0 ≤ w l) → ∑ l, w l = 1 → (∀ l i x a, 0 ≤ p l i x a) →
  (∀ l i x, ∑ a, p l i x a = 1) → 0 ≤ AloyPIBI.bell w p (AloyPIBI.table k)
