import JapanTaxLaw.TaxFinance

/-
# SelfExerciseNotPrevented — 不当廉売関税政令 第八条ただし書（税関長自ら行う権限を妨げない）

Pinned source:
  Law id: 430CO0000000161
  Official title: （国連軍…）不当廉売関税に関する政令 / customs order
  Revision: 430CO0000000161_20190107_000000000000000
  sha256: 293bf05f58c2221ee51a9dddb76060f28d83f20285f6f88013cc613d28a43c7f
  Statutory article: 第八条 (attr.Num = "8")
  Normative unit id: NORM|7391bde339c6ab7afd52eefdf7be89bb858a80e291799d9dedbb54766634894e

原文逐語（pinned, 一字一句改変なし, EXCEPTION, verbatim-unique in whole law）:
  「ただし、国税通則法（昭和三十七年法律第六十六号）第四十三条第一項ただし書の規定に基づく税関長の権限については、税関長が自ら行うことを妨げない。」

Variable contract:
  `x : Bool` — placeholder for the 税関長 authority under
  国税通則法第四十三条第一項ただし書; it does not affect the result.
  The early-enforcement proviso does NOT prevent the customs officer from
  exercising that authority themselves (税関長が自ら行うことを妨げない);
  `preventsSelfExercise` is false in all cases.

Scope: ONLY this non-prevention exception. The substantive authority itself
is NOT MODELLED (caller-established).

No `sorry`, `admit`, `axiom` or `Classical.choice`.
-/

namespace JapanTaxLaw.SelfExerciseNotPrevented

def preventsSelfExercise (x : Bool) : Bool := false

theorem never_prevents_true : preventsSelfExercise true = false := by decide
theorem never_prevents_false : preventsSelfExercise false = false := by decide

end JapanTaxLaw.SelfExerciseNotPrevented
