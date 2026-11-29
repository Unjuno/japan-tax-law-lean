import JapanTaxLaw.ContentLower97d142cc10Spec

/-! Kernel-decided boundary tests. -/
namespace JapanTaxLaw.ContentLower97d142cc10

example : lowerYen = 15000000 := by decide
example : meets 14999999 = false := by decide
example : meets 15000000 = true := by decide
example : specMeets 14999999 = meets 14999999 := agree_spec_impl 14999999
example : specMeets 15000000 = meets 15000000 := agree_spec_impl 15000000
example : specMeets 30000000 = meets 30000000 := agree_spec_impl 30000000

end JapanTaxLaw.ContentLower97d142cc10
