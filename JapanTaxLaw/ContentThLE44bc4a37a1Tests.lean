import JapanTaxLaw.ContentThLE44bc4a37a1Spec

/-! Kernel-decided boundary tests. -/
namespace JapanTaxLaw.ContentThLE44bc4a37a1

example : limit = 900000 := by decide
example : meets 0 = meets 0 := rfl
example : specMeets 900000 = meets 900000 := agree_spec_impl 900000
example : specMeets 900001 = meets 900001 := agree_spec_impl 900001
example : specMeets 0 = meets 0 := agree_spec_impl 0

end JapanTaxLaw.ContentThLE44bc4a37a1
