import JapanTaxLaw.ContentLowerf9bd19d51fSpec

/-! Kernel-decided boundary tests. -/
namespace JapanTaxLaw.ContentLowerf9bd19d51f

example : lowerYen = 752500 := by decide
example : meets 752499 = false := by decide
example : meets 752500 = true := by decide
example : specMeets 752499 = meets 752499 := agree_spec_impl 752499
example : specMeets 752500 = meets 752500 := agree_spec_impl 752500
example : specMeets 1505000 = meets 1505000 := agree_spec_impl 1505000

end JapanTaxLaw.ContentLowerf9bd19d51f
