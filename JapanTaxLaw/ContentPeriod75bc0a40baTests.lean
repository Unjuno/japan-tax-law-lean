import JapanTaxLaw.ContentPeriod75bc0a40baSpec

/-! Kernel-decided boundary tests. -/
namespace JapanTaxLaw.ContentPeriod75bc0a40ba

example : limit = 24 := by decide
example : specMeets 25 = meets 25 := agree_spec_impl 25
example : specMeets 24 = meets 24 := agree_spec_impl 24
example : specMeets 0 = meets 0 := agree_spec_impl 0

end JapanTaxLaw.ContentPeriod75bc0a40ba
