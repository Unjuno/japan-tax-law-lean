import JapanTaxLaw.SurchargeAddition

/-! Independent spec: addition by iterated successor on the second operand,
    plus order/identity laws for surcharge combination. -/

namespace JapanTaxLaw.SurchargeAddition

def specAdd (base extra : Nat) : Nat :=
  Nat.rec base (fun _ acc => Nat.succ acc) extra

theorem addSurcharge_agrees (base extra : Nat) :
    addSurcharge base extra = specAdd base extra := by
  induction extra with
  | zero => rfl
  | succ e ih =>
      simp [addSurcharge, specAdd] at ih ⊢
      omega

theorem addSurcharge_comm (a b : Nat) : addSurcharge a b = addSurcharge b a := by
  unfold addSurcharge
  exact Nat.add_comm a b

theorem addSurcharge_zero (a : Nat) : addSurcharge a 0 = a := by
  unfold addSurcharge
  exact Nat.add_zero a

theorem addSurcharge_mono (a b c : Nat) (h : a ≤ b) :
    addSurcharge a c ≤ addSurcharge b c := by
  unfold addSurcharge
  exact Nat.add_le_add_right h c

end JapanTaxLaw.SurchargeAddition
