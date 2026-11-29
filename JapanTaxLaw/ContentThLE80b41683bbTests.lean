import JapanTaxLaw.ContentThLE80b41683bbSpec

/-! Kernel-decided boundary tests. -/
namespace JapanTaxLaw.ContentThLE80b41683bb

example : limit = 537500 := by decide
example : meets 0 = meets 0 := rfl
example : specMeets 537500 = meets 537500 := agree_spec_impl 537500
example : specMeets 537501 = meets 537501 := agree_spec_impl 537501
example : specMeets 0 = meets 0 := agree_spec_impl 0

end JapanTaxLaw.ContentThLE80b41683bb
