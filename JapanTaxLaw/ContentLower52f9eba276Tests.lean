import JapanTaxLaw.ContentLower52f9eba276Spec

/-! Kernel-decided boundary tests. -/
namespace JapanTaxLaw.ContentLower52f9eba276

example : lowerYen = 1300000 := by decide
example : meets 1299999 = false := by decide
example : meets 1300000 = true := by decide
example : specMeets 1299999 = meets 1299999 := agree_spec_impl 1299999
example : specMeets 1300000 = meets 1300000 := agree_spec_impl 1300000
example : specMeets 2600000 = meets 2600000 := agree_spec_impl 2600000

end JapanTaxLaw.ContentLower52f9eba276
