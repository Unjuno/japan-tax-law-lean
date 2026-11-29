import JapanTaxLaw.ContentLower2e63285cbeSpec

/-! Kernel-decided boundary tests. -/
namespace JapanTaxLaw.ContentLower2e63285cbe

example : lowerYen = 837500 := by decide
example : meets 837499 = false := by decide
example : meets 837500 = true := by decide
example : specMeets 837499 = meets 837499 := agree_spec_impl 837499
example : specMeets 837500 = meets 837500 := agree_spec_impl 837500
example : specMeets 1675000 = meets 1675000 := agree_spec_impl 1675000

end JapanTaxLaw.ContentLower2e63285cbe
