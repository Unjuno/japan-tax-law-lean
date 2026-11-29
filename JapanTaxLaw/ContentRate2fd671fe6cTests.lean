import JapanTaxLaw.ContentRate2fd671fe6cSpec

/-! Kernel-decided boundary tests. -/
namespace JapanTaxLaw.ContentRate2fd671fe6c

example : rate.den = 100 := by decide
example : amount 0 = 0 := by decide
example : amount 100 = 200 := by decide
example : specAmount 0 = amount 0 := agree_spec_impl 0
example : specAmount 100 = amount 100 := agree_spec_impl 100
example : specAmount 1_000 = amount 1_000 := agree_spec_impl 1_000

end JapanTaxLaw.ContentRate2fd671fe6c
