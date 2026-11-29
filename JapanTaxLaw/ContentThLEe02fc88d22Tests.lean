import JapanTaxLaw.ContentThLEe02fc88d22Spec

/-! Kernel-decided boundary tests. -/
namespace JapanTaxLaw.ContentThLEe02fc88d22

example : limit = 737500 := by decide
example : meets 0 = meets 0 := rfl
example : specMeets 737500 = meets 737500 := agree_spec_impl 737500
example : specMeets 737501 = meets 737501 := agree_spec_impl 737501
example : specMeets 0 = meets 0 := agree_spec_impl 0

end JapanTaxLaw.ContentThLEe02fc88d22
