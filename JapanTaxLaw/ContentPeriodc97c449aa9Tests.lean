import JapanTaxLaw.ContentPeriodc97c449aa9Spec

/-! Kernel-decided boundary tests. -/
namespace JapanTaxLaw.ContentPeriodc97c449aa9

example : limit = 4 := by decide
example : specMeets 4 = meets 4 := agree_spec_impl 4
example : specMeets 5 = meets 5 := agree_spec_impl 5
example : specMeets 0 = meets 0 := agree_spec_impl 0

end JapanTaxLaw.ContentPeriodc97c449aa9
