import JapanTaxLaw.ContentPeriod71b6d1cd56Spec

/-! Kernel-decided boundary tests. -/
namespace JapanTaxLaw.ContentPeriod71b6d1cd56

example : limit = 3 := by decide
example : specMeets 3 = meets 3 := agree_spec_impl 3
example : specMeets 4 = meets 4 := agree_spec_impl 4
example : specMeets 0 = meets 0 := agree_spec_impl 0

end JapanTaxLaw.ContentPeriod71b6d1cd56
