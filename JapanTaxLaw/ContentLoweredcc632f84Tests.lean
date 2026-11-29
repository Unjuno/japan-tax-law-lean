import JapanTaxLaw.ContentLoweredcc632f84Spec

/-! Kernel-decided boundary tests. -/
namespace JapanTaxLaw.ContentLoweredcc632f84

example : lowerYen = 5050000 := by decide
example : meets 5049999 = false := by decide
example : meets 5050000 = true := by decide
example : specMeets 5049999 = meets 5049999 := agree_spec_impl 5049999
example : specMeets 5050000 = meets 5050000 := agree_spec_impl 5050000
example : specMeets 10100000 = meets 10100000 := agree_spec_impl 10100000

end JapanTaxLaw.ContentLoweredcc632f84
