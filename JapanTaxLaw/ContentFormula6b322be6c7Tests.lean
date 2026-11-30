import JapanTaxLaw.ContentFormula6b322be6c7Spec

/-! Kernel-decided boundary tests. -/
namespace JapanTaxLaw.ContentFormula6b322be6c7

example : rate.den = 100 := by decide
example : amount 0 = 0 := by decide
example : amount 100 = 20 := by decide
example : specAmount 0 = amount 0 := agree_spec_impl 0
example : specAmount 100 = amount 100 := agree_spec_impl 100
example : specAmount 1_000 = amount 1_000 := agree_spec_impl 1_000

end JapanTaxLaw.ContentFormula6b322be6c7
