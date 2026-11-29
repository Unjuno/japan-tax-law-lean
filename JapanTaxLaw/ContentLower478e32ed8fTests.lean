import JapanTaxLaw.ContentLower478e32ed8fSpec

/-! Kernel-decided boundary tests. -/
namespace JapanTaxLaw.ContentLower478e32ed8f

example : lowerYen = 730000 := by decide
example : meets 729999 = false := by decide
example : meets 730000 = true := by decide
example : specMeets 729999 = meets 729999 := agree_spec_impl 729999
example : specMeets 730000 = meets 730000 := agree_spec_impl 730000
example : specMeets 1460000 = meets 1460000 := agree_spec_impl 1460000

end JapanTaxLaw.ContentLower478e32ed8f
