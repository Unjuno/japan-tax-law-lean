import JapanTaxLaw.ContentThLE43495ea9b6Spec

/-! Kernel-decided boundary tests. -/
namespace JapanTaxLaw.ContentThLE43495ea9b6

example : limit = 527500 := by decide
example : meets 0 = meets 0 := rfl
example : specMeets 527500 = meets 527500 := agree_spec_impl 527500
example : specMeets 527501 = meets 527501 := agree_spec_impl 527501
example : specMeets 0 = meets 0 := agree_spec_impl 0

end JapanTaxLaw.ContentThLE43495ea9b6
