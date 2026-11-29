import JapanTaxLaw.ContentUppera410c745cfSpec

/-! Kernel-decided boundary tests. -/
namespace JapanTaxLaw.ContentUppera410c745cf

example : upperYen = 1 := by decide
example : meets 0 = true := by decide
example : meets 1 = false := by decide
example : specMeets 0 = meets 0 := agree_spec_impl 0
example : specMeets 1 = meets 1 := agree_spec_impl 1
example : specMeets 2 = meets 2 := agree_spec_impl 2

end JapanTaxLaw.ContentUppera410c745cf
