import JapanTaxLaw.TaxFinance

/-!
# DivisionQuotient — 「AをBで除して得た額」

Pinned provisions state 「不足税額を…納期の数で除して得た額」 or
「従業者の数を…月数で除して得た数」. The implementation is the natural-number
quotient `amount / divisor`. The divisor is a caller-established positive count
(periods, months, heads); the zero-divisor convention is NOT a statutory rule
and is excluded by the precondition in the spec. Remainder handling (rounding
of a fractional result) is caller-established and NOT MODELLED: this module
formalizes only the quotient step. Not legal advice.
-/

namespace JapanTaxLaw.DivisionQuotient

def divide (amount divisor : Nat) : Nat := amount / divisor

example : divide 7 3 = 2 := by decide
example : divide 6 3 = 2 := by decide

end JapanTaxLaw.DivisionQuotient
