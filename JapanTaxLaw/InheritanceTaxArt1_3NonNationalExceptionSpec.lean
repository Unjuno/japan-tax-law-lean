import JapanTaxLaw.InheritanceTaxArt1_3NonNationalException

/-!
# InheritanceTaxArt1_3NonNationalExceptionSpec — independent typed specification

Pinned source identical to the implementation module (相続税法 art.1の3(1)(2)).
The exception is restated as nested complementary conditionals rather than
boolean operators, so it does not reuse the implementation's predicate.
-/

namespace JapanTaxLaw.InheritanceTaxArt1_3NonNationalException

/-- Independent formulation: not Japanese national, and not the excluded decedent case. -/
def specException (nationality : Bool) (decedentForeign : Bool) : Bool :=
  if nationality then false
  else if decedentForeign then false
  else true

example : specException true true = false := by decide
example : specException true false = false := by decide
example : specException false true = false := by decide
example : specException false false = true := by decide

/-- Kernel-decided agreement over all four flag combinations. -/
def agreeInheritanceTaxArt1_3NonNationalException : Bool :=
  let flags := [false, true]
  flags.all fun n =>
    flags.all fun d =>
      inException n d == specException n d

example : agreeInheritanceTaxArt1_3NonNationalException = true := by decide

end JapanTaxLaw.InheritanceTaxArt1_3NonNationalException
