import JapanTaxLaw.ContentLower142c8c98eaSpec

/-! Kernel-decided boundary tests. -/
namespace JapanTaxLaw.ContentLower142c8c98ea

example : lowerYen = 8000000 := by decide
example : meets 7999999 = false := by decide
example : meets 8000000 = true := by decide
example : specMeets 7999999 = meets 7999999 := agree_spec_impl 7999999
example : specMeets 8000000 = meets 8000000 := agree_spec_impl 8000000
example : specMeets 16000000 = meets 16000000 := agree_spec_impl 16000000

end JapanTaxLaw.ContentLower142c8c98ea
