import JapanTaxLaw.ContentThGTab9fc6c1faSpec

/-! Kernel-decided boundary tests. -/
namespace JapanTaxLaw.ContentThGTab9fc6c1fa

example : limit = 10000000 := by decide
example : meets 0 = meets 0 := rfl
example : specMeets 10000000 = meets 10000000 := agree_spec_impl 10000000
example : specMeets 10000001 = meets 10000001 := agree_spec_impl 10000001
example : specMeets 0 = meets 0 := agree_spec_impl 0

end JapanTaxLaw.ContentThGTab9fc6c1fa
