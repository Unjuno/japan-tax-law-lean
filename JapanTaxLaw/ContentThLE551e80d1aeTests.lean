import JapanTaxLaw.ContentThLE551e80d1aeSpec

/-! Kernel-decided boundary tests. -/
namespace JapanTaxLaw.ContentThLE551e80d1ae

example : limit = 1500000 := by decide
example : meets 0 = meets 0 := rfl
example : specMeets 1500000 = meets 1500000 := agree_spec_impl 1500000
example : specMeets 1500001 = meets 1500001 := agree_spec_impl 1500001
example : specMeets 0 = meets 0 := agree_spec_impl 0

end JapanTaxLaw.ContentThLE551e80d1ae
