import JapanTaxLaw.TaxFinance

/-!
# MinimumPeriod — 月数の最低一月ルール

Pinned provisions state: 「月数は、暦に従つて計算し、一月に満たないときは
一月とし、一月に満たない端数を生じたときは切り捨てる」.
`effectiveMonths n` returns at least one month for a caller-supplied count of
complete months (the fractional part is already floored by the caller).
The calendar computation of `n` is NOT MODELLED. Not legal advice.
-/

namespace JapanTaxLaw.MinimumPeriod

def effectiveMonths (n : Nat) : Nat := max 1 n

example : effectiveMonths 0 = 1 := by decide
example : effectiveMonths 1 = 1 := by decide
example : effectiveMonths 7 = 7 := by decide

end JapanTaxLaw.MinimumPeriod
