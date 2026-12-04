import JapanTaxLaw.SelfExerciseNotPrevented

/-
# SelfExerciseNotPreventedSpec — independent spec for 第八条ただし書

Pinned source:
  Law id: 430CO0000000161
  Revision: 430CO0000000161_20190107_000000000000000
  原文逐語: 「ただし、国税通則法（昭和三十七年法律第六十六号）第四十三条第一項ただし書の規定に基づく税関長の権限については、税関長が自ら行うことを妨げない。」
  Normative unit: NORM|7391bde339c6ab7afd52eefdf7be89bb858a80e291799d9dedbb54766634894e

No implementation definition appears inside the spec formula; this module
carries no statutory numeral. Universal `agree_not_prevented` is the ONLY
bridge, kernel-reduced by definitional equality (axiom-free).
Not modelled: the substantive authority.
-/

namespace JapanTaxLaw.SelfExerciseNotPrevented

def specPrevents (x : Bool) : Bool := false

theorem agree_not_prevented (x : Bool) : preventsSelfExercise x = specPrevents x := by
  unfold preventsSelfExercise specPrevents
  rfl

example : specPrevents true = false := by decide

end JapanTaxLaw.SelfExerciseNotPrevented
