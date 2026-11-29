import JapanTaxLaw.ContentLower9d2068ff4eSpec

/-! Kernel-decided boundary tests. -/
namespace JapanTaxLaw.ContentLower9d2068ff4e

example : lowerYen = 950000 := by decide
example : meets 949999 = false := by decide
example : meets 950000 = true := by decide
example : specMeets 949999 = meets 949999 := agree_spec_impl 949999
example : specMeets 950000 = meets 950000 := agree_spec_impl 950000
example : specMeets 1900000 = meets 1900000 := agree_spec_impl 1900000

end JapanTaxLaw.ContentLower9d2068ff4e
