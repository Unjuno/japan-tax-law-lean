import JapanTaxLaw.DivisionQuotientSpec

/-! Regression tests — quotient boundaries, division algorithm, monotonicity. -/

namespace JapanTaxLaw.DivisionQuotient

example : divide 7 3 = 2 := by decide
example : specQuotient 7 3 2 := by decide
example : ¬ specQuotient 7 3 3 := by decide
example : 7 < (divide 7 3 + 1) * 3 := (divide_satisfies_spec 7 3 (by decide)).2.2
example : 3 * divide 7 3 ≤ 7 := (divide_satisfies_spec 7 3 (by decide)).2.1
example : 2 = divide 7 3 := quotient_unique 7 3 2 (by decide)
example : divide 0 5 = 0 := divide_zero 5
example : divide 9 1 = 9 := divide_one 9
example : divide 5 5 = 1 := divide_self 5 (by decide)
example : divide (5 * 4) 5 = 4 := divide_multiple 5 4 (by decide)
example : divide 6 4 ≤ divide 8 4 := divide_monotone 6 8 4 (by decide)

end JapanTaxLaw.DivisionQuotient
