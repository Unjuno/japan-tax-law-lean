import JapanTaxLaw.ContentPeriod59b483709fSpec

/-! Kernel-decided boundary tests. -/
namespace JapanTaxLaw.ContentPeriod59b483709f

example : limit = 1 := by decide
example : specMeets 0 = meets 0 := agree_spec_impl 0
example : specMeets 1 = meets 1 := agree_spec_impl 1
example : specMeets 0 = meets 0 := agree_spec_impl 0

end JapanTaxLaw.ContentPeriod59b483709f
