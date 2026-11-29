import JapanTaxLaw.ContentPerioda2f86babc5Spec

/-! Kernel-decided boundary tests. -/
namespace JapanTaxLaw.ContentPerioda2f86babc5

example : limit = 30 := by decide
example : specMeets 30 = meets 30 := agree_spec_impl 30
example : specMeets 31 = meets 31 := agree_spec_impl 31
example : specMeets 0 = meets 0 := agree_spec_impl 0

end JapanTaxLaw.ContentPerioda2f86babc5
