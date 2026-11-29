import JapanTaxLaw.ContentLower2211475b32Spec

/-! Kernel-decided boundary tests. -/
namespace JapanTaxLaw.ContentLower2211475b32

example : lowerYen = 500 := by decide
example : meets 499 = false := by decide
example : meets 500 = true := by decide
example : specMeets 499 = meets 499 := agree_spec_impl 499
example : specMeets 500 = meets 500 := agree_spec_impl 500
example : specMeets 1000 = meets 1000 := agree_spec_impl 1000

end JapanTaxLaw.ContentLower2211475b32
