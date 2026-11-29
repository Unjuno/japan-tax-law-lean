import JapanTaxLaw.ContentUpperf8cf214344Spec

/-! Kernel-decided boundary tests. -/
namespace JapanTaxLaw.ContentUpperf8cf214344

example : upperYen = 1 := by decide
example : meets 0 = true := by decide
example : meets 1 = false := by decide
example : specMeets 0 = meets 0 := agree_spec_impl 0
example : specMeets 1 = meets 1 := agree_spec_impl 1
example : specMeets 2 = meets 2 := agree_spec_impl 2

end JapanTaxLaw.ContentUpperf8cf214344
