import JapanTaxLaw.DecimalPlaceRounding

/-! Independent specs expressed with remainder instead of division, plus
    bound and idempotence laws. -/

namespace JapanTaxLaw.DecimalPlaceRounding

def specRoundDown (v scale : Nat) : Nat := v - v % scale
def specRoundHalfUp (v scale : Nat) : Nat :=
  (v + scale / 2) - (v + scale / 2) % scale

theorem roundDown_agrees (v scale : Nat) :
    roundDown v scale = specRoundDown v scale := by
  unfold roundDown specRoundDown
  have h := Nat.mod_add_div v scale
  rw [Nat.mul_comm scale (v / scale)] at h
  omega

theorem halfUp_agrees (v scale : Nat) :
    roundHalfUp v scale = specRoundHalfUp v scale := by
  unfold roundHalfUp specRoundHalfUp
  simpa [roundDown, specRoundDown] using (roundDown_agrees (v + scale / 2) scale)

theorem roundDown_le (v scale : Nat) : roundDown v scale ≤ v := by
  unfold roundDown
  simpa [Nat.mul_comm] using (Nat.div_mul_le_self v scale)

theorem roundDown_idempotent (v scale : Nat) (hs : 0 < scale) :
    roundDown (roundDown v scale) scale = roundDown v scale := by
  unfold roundDown
  rw [Nat.mul_div_left (v / scale) hs]

end JapanTaxLaw.DecimalPlaceRounding
