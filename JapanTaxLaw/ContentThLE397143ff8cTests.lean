import JapanTaxLaw.ContentThLE397143ff8cSpec

/-! Kernel-decided boundary tests. -/
namespace JapanTaxLaw.ContentThLE397143ff8c

example : limit = 895000 := by decide
example : meets 0 = meets 0 := rfl
example : specMeets 895000 = meets 895000 := agree_spec_impl 895000
example : specMeets 895001 = meets 895001 := agree_spec_impl 895001
example : specMeets 0 = meets 0 := agree_spec_impl 0

end JapanTaxLaw.ContentThLE397143ff8c
