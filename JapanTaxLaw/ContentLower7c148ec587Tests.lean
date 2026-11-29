import JapanTaxLaw.ContentLower7c148ec587Spec

/-! Kernel-decided boundary tests. -/
namespace JapanTaxLaw.ContentLower7c148ec587

example : lowerYen = 1600000 := by decide
example : meets 1599999 = false := by decide
example : meets 1600000 = true := by decide
example : specMeets 1599999 = meets 1599999 := agree_spec_impl 1599999
example : specMeets 1600000 = meets 1600000 := agree_spec_impl 1600000
example : specMeets 3200000 = meets 3200000 := agree_spec_impl 3200000

end JapanTaxLaw.ContentLower7c148ec587
