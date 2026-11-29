import JapanTaxLaw.ContentThLE0c7c5073daSpec

/-! Kernel-decided boundary tests. -/
namespace JapanTaxLaw.ContentThLE0c7c5073da

example : limit = 695000 := by decide
example : meets 0 = meets 0 := rfl
example : specMeets 695000 = meets 695000 := agree_spec_impl 695000
example : specMeets 695001 = meets 695001 := agree_spec_impl 695001
example : specMeets 0 = meets 0 := agree_spec_impl 0

end JapanTaxLaw.ContentThLE0c7c5073da
