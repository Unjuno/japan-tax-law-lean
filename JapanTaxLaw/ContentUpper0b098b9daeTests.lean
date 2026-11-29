import JapanTaxLaw.ContentUpper0b098b9daeSpec

/-! Kernel-decided boundary tests. -/
namespace JapanTaxLaw.ContentUpper0b098b9dae

example : upperYen = 100000000 := by decide
example : meets 99999999 = true := by decide
example : meets 100000000 = false := by decide
example : specMeets 99999999 = meets 99999999 := agree_spec_impl 99999999
example : specMeets 100000000 = meets 100000000 := agree_spec_impl 100000000
example : specMeets 100000001 = meets 100000001 := agree_spec_impl 100000001

end JapanTaxLaw.ContentUpper0b098b9dae
