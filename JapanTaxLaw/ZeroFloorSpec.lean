import JapanTaxLaw.ZeroFloor

/-! Independent spec: an explicit conditional, plus non-negativity and
    idempotence of the statutory floor. -/

namespace JapanTaxLaw.ZeroFloor

def specClampZero (x : Int) : Int := if x < 0 then 0 else x

theorem clampZero_agrees (x : Int) : clampZero x = specClampZero x := by
  unfold clampZero specClampZero
  by_cases h : x < 0
  · have : max 0 x = 0 := Int.max_eq_left (by omega)
    simp [h, this]
  · have : max 0 x = x := Int.max_eq_right (by omega)
    simp [h, this]

theorem clampZero_nonneg (x : Int) : 0 ≤ clampZero x := by
  unfold clampZero
  exact Int.le_max_left 0 x

theorem clampZero_idempotent (x : Int) : clampZero (clampZero x) = clampZero x := by
  unfold clampZero
  have h : 0 ≤ max 0 x := Int.le_max_left 0 x
  exact Int.max_eq_right h

end JapanTaxLaw.ZeroFloor
