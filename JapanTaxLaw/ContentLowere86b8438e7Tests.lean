import JapanTaxLaw.ContentLowere86b8438e7Spec

/-! Kernel-decided boundary tests. -/
namespace JapanTaxLaw.ContentLowere86b8438e7

example : lowerYen = 50000000 := by decide
example : meets 49999999 = false := by decide
example : meets 50000000 = true := by decide
example : specMeets 49999999 = meets 49999999 := agree_spec_impl 49999999
example : specMeets 50000000 = meets 50000000 := agree_spec_impl 50000000
example : specMeets 100000000 = meets 100000000 := agree_spec_impl 100000000

end JapanTaxLaw.ContentLowere86b8438e7
