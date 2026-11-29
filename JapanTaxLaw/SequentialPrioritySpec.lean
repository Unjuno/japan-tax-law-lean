import JapanTaxLaw.SequentialPriority

/-! Independent spec: an explicit if-then-else comparison instead of `min`,
    plus the global budget bound for the sequential allocation. -/

namespace JapanTaxLaw.SequentialPriority

def specExhaust : Nat → List Nat → List Nat
  | _, [] => []
  | b, c :: cs =>
      if c ≤ b then c :: specExhaust (b - c) cs
      else b :: specExhaust 0 cs

theorem exhaust_agrees (b : Nat) (cs : List Nat) : exhaust b cs = specExhaust b cs := by
  induction cs generalizing b with
  | nil => rfl
  | cons c cs ih =>
      unfold exhaust specExhaust
      by_cases h : c ≤ b
      · have hm : min b c = c := Nat.min_eq_right h
        simp [h, hm, ih]
      · have hm : min b c = b := Nat.min_eq_left (by omega)
        simp [h, hm, ih]

theorem exhaust_sum_le (b : Nat) (cs : List Nat) : sumAmounts (exhaust b cs) ≤ b := by
  induction cs generalizing b with
  | nil => simp [exhaust, sumAmounts]
  | cons c cs ih =>
      unfold exhaust sumAmounts
      have hle : min b c ≤ b := Nat.min_le_left b c
      have hrest := ih (b - min b c)
      omega

theorem exhaust_zero (cs : List Nat) : exhaust 0 cs = cs.map (fun _ => 0) := by
  induction cs with
  | nil => rfl
  | cons c cs ih =>
      simp [exhaust, ih]

end JapanTaxLaw.SequentialPriority
