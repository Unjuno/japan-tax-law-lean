import JapanTaxLaw.ContentFrac5c926eaa4aSpec

/-! Kernel-decided boundary checks. -/
namespace JapanTaxLaw.ContentFrac5c926eaa4a

example : den = 3 := by decide
example : specMeets 0 3 = meets 0 3 := agree_spec_impl 0 3
example : specMeets 1 3 = meets 1 3 := agree_spec_impl 1 3
example : specMeets 2 3 = meets 2 3 := agree_spec_impl 2 3

end JapanTaxLaw.ContentFrac5c926eaa4a
