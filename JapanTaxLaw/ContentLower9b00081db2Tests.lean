import JapanTaxLaw.ContentLower9b00081db2Spec

/-! Kernel-decided boundary tests. -/
namespace JapanTaxLaw.ContentLower9b00081db2

example : lowerYen = 1095000 := by decide
example : meets 1094999 = false := by decide
example : meets 1095000 = true := by decide
example : specMeets 1094999 = meets 1094999 := agree_spec_impl 1094999
example : specMeets 1095000 = meets 1095000 := agree_spec_impl 1095000
example : specMeets 2190000 = meets 2190000 := agree_spec_impl 2190000

end JapanTaxLaw.ContentLower9b00081db2
