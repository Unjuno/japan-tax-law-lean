import JapanTaxLaw.ContentPeriodbede2d8599Spec

/-! Kernel-decided boundary tests. -/
namespace JapanTaxLaw.ContentPeriodbede2d8599

example : limit = 1 := by decide
example : specMeets 1 = meets 1 := agree_spec_impl 1
example : specMeets 2 = meets 2 := agree_spec_impl 2
example : specMeets 0 = meets 0 := agree_spec_impl 0

end JapanTaxLaw.ContentPeriodbede2d8599
