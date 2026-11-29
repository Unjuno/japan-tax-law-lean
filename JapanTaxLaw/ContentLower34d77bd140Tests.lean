import JapanTaxLaw.ContentLower34d77bd140Spec

/-! Kernel-decided boundary tests. -/
namespace JapanTaxLaw.ContentLower34d77bd140

example : lowerYen = 840000 := by decide
example : meets 839999 = false := by decide
example : meets 840000 = true := by decide
example : specMeets 839999 = meets 839999 := agree_spec_impl 839999
example : specMeets 840000 = meets 840000 := agree_spec_impl 840000
example : specMeets 1680000 = meets 1680000 := agree_spec_impl 1680000

end JapanTaxLaw.ContentLower34d77bd140
