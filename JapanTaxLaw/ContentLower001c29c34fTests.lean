import JapanTaxLaw.ContentLower001c29c34fSpec

/-! Kernel-decided boundary tests. -/
namespace JapanTaxLaw.ContentLower001c29c34f

example : lowerYen = 4100000 := by decide
example : meets 4099999 = false := by decide
example : meets 4100000 = true := by decide
example : specMeets 4099999 = meets 4099999 := agree_spec_impl 4099999
example : specMeets 4100000 = meets 4100000 := agree_spec_impl 4100000
example : specMeets 8200000 = meets 8200000 := agree_spec_impl 8200000

end JapanTaxLaw.ContentLower001c29c34f
