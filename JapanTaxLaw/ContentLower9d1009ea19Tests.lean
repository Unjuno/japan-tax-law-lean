import JapanTaxLaw.ContentLower9d1009ea19Spec

/-! Kernel-decided boundary tests. -/
namespace JapanTaxLaw.ContentLower9d1009ea19

example : lowerYen = 3500000 := by decide
example : meets 3499999 = false := by decide
example : meets 3500000 = true := by decide
example : specMeets 3499999 = meets 3499999 := agree_spec_impl 3499999
example : specMeets 3500000 = meets 3500000 := agree_spec_impl 3500000
example : specMeets 7000000 = meets 7000000 := agree_spec_impl 7000000

end JapanTaxLaw.ContentLower9d1009ea19
