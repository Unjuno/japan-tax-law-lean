import JapanTaxLaw.ContentUpper83ab2d6eceSpec

/-! Kernel-decided boundary tests. -/
namespace JapanTaxLaw.ContentUpper83ab2d6ece

example : upperYen = 6600000 := by decide
example : meets 6599999 = true := by decide
example : meets 6600000 = false := by decide
example : specMeets 6599999 = meets 6599999 := agree_spec_impl 6599999
example : specMeets 6600000 = meets 6600000 := agree_spec_impl 6600000
example : specMeets 6600001 = meets 6600001 := agree_spec_impl 6600001

end JapanTaxLaw.ContentUpper83ab2d6ece
