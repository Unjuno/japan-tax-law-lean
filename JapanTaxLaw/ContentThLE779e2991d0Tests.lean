import JapanTaxLaw.ContentThLE779e2991d0Spec

/-! Kernel-decided boundary tests. -/
namespace JapanTaxLaw.ContentThLE779e2991d0

example : limit = 530000 := by decide
example : meets 0 = meets 0 := rfl
example : specMeets 530000 = meets 530000 := agree_spec_impl 530000
example : specMeets 530001 = meets 530001 := agree_spec_impl 530001
example : specMeets 0 = meets 0 := agree_spec_impl 0

end JapanTaxLaw.ContentThLE779e2991d0
