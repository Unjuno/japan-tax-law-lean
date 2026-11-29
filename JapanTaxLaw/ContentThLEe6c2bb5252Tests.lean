import JapanTaxLaw.ContentThLEe6c2bb5252Spec

/-! Kernel-decided boundary tests. -/
namespace JapanTaxLaw.ContentThLEe6c2bb5252

example : limit = 637500 := by decide
example : meets 0 = meets 0 := rfl
example : specMeets 637500 = meets 637500 := agree_spec_impl 637500
example : specMeets 637501 = meets 637501 := agree_spec_impl 637501
example : specMeets 0 = meets 0 := agree_spec_impl 0

end JapanTaxLaw.ContentThLEe6c2bb5252
