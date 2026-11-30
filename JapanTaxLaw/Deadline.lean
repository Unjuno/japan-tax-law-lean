import JapanTaxLaw.TaxFinance

/-!
# Deadline — 期間内／期間超過（〜以内）

Pinned provisions state a bounded period: 「輸入の許可の日から二年以内に
輸出されないこととなつた場合…」, 「一年以内に…しなければならない」.
`within` tests whether an elapsed period is at or below the statutory limit;
`overdue` tests whether it exceeds it. The period computation and the limit are
caller-established and NOT MODELLED. Not legal advice.
-/

namespace JapanTaxLaw.Deadline

def within (elapsed limit : Nat) : Bool := elapsed ≤ limit
def overdue (elapsed limit : Nat) : Bool := limit < elapsed

example : within 2 2 = true := by decide
example : within 3 2 = false := by decide
example : overdue 2 2 = false := by decide
example : overdue 3 2 = true := by decide

end JapanTaxLaw.Deadline
