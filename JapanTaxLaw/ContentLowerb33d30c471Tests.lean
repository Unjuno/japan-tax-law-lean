import JapanTaxLaw.ContentLowerb33d30c471Spec

/-! Kernel-decided boundary tests. -/
namespace JapanTaxLaw.ContentLowerb33d30c471

example : lowerYen = 1100000 := by decide
example : meets 1099999 = false := by decide
example : meets 1100000 = true := by decide
example : specMeets 1099999 = meets 1099999 := agree_spec_impl 1099999
example : specMeets 1100000 = meets 1100000 := agree_spec_impl 1100000
example : specMeets 2200000 = meets 2200000 := agree_spec_impl 2200000

end JapanTaxLaw.ContentLowerb33d30c471
