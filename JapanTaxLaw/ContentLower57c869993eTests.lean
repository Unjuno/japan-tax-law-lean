import JapanTaxLaw.ContentLower57c869993eSpec

/-! Kernel-decided boundary tests. -/
namespace JapanTaxLaw.ContentLower57c869993e

example : lowerYen = 500000 := by decide
example : meets 499999 = false := by decide
example : meets 500000 = true := by decide
example : specMeets 499999 = meets 499999 := agree_spec_impl 499999
example : specMeets 500000 = meets 500000 := agree_spec_impl 500000
example : specMeets 1000000 = meets 1000000 := agree_spec_impl 1000000

end JapanTaxLaw.ContentLower57c869993e
