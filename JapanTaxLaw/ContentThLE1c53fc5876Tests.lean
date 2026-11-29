import JapanTaxLaw.ContentThLE1c53fc5876Spec

/-! Kernel-decided boundary tests. -/
namespace JapanTaxLaw.ContentThLE1c53fc5876

example : limit = 2100000 := by decide
example : meets 0 = meets 0 := rfl
example : specMeets 2100000 = meets 2100000 := agree_spec_impl 2100000
example : specMeets 2100001 = meets 2100001 := agree_spec_impl 2100001
example : specMeets 0 = meets 0 := agree_spec_impl 0

end JapanTaxLaw.ContentThLE1c53fc5876
