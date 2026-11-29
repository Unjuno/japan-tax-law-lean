import JapanTaxLaw.DecimalPlaceRounding

/-! Independent specs expressed with remainder instead of division, plus
    bound and idempotence laws. -/

namespace JapanTaxLaw.DecimalPlaceRounding

def specRoundDown (v scale : Nat) : Nat := v - v % scale
def specRoundHalfUp (v scale : Nat) : Nat :=
  (v + scale / 2) - (v + scale / 2) % scale
def specRoundUp (v scale : Nat) : Nat :=
  v + ((scale - v % scale) % scale)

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

theorem roundUp_agrees (v scale : Nat) (hs : 0 < scale) :
    roundUp v scale = specRoundUp v scale := by
  unfold roundUp ceilDiv specRoundUp
  have h := Nat.mod_add_div v scale
  rw [Nat.mul_comm scale (v / scale)] at h
  by_cases hz : v % scale = 0
  · simp [hz]
    omega
  · have hp : 0 < v % scale := Nat.pos_of_ne_zero hz
    have hlt : v % scale < scale := Nat.mod_lt v hs
    have hmod : (scale - v % scale) % scale = scale - v % scale :=
      Nat.mod_eq_of_lt (by omega)
    simp [hz, hmod]
    rw [Nat.add_mul, Nat.one_mul]
    omega

end JapanTaxLaw.DecimalPlaceRounding
