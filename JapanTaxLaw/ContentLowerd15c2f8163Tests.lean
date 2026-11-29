import JapanTaxLaw.ContentLowerd15c2f8163Spec

/-! Kernel-decided boundary tests. -/
namespace JapanTaxLaw.ContentLowerd15c2f8163

example : lowerYen = 2000000 := by decide
example : meets 1999999 = false := by decide
example : meets 2000000 = true := by decide
example : specMeets 1999999 = meets 1999999 := agree_spec_impl 1999999
example : specMeets 2000000 = meets 2000000 := agree_spec_impl 2000000
example : specMeets 4000000 = meets 4000000 := agree_spec_impl 4000000

end JapanTaxLaw.ContentLowerd15c2f8163
