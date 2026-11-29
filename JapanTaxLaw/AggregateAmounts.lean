import JapanTaxLaw.TaxFinance

/-!
# AggregateAmounts — 1,190 の 合計額／合算額 規定

Pinned provisions combine component amounts: 「…の合計額」,
「…を合計し、それぞれの合計額を…」. `total` sums a list of Nat yen amounts.
Which components belong in the list, and any rounding or cap applied to the
total, are caller-established and NOT MODELLED.
Not legal advice.
-/

namespace JapanTaxLaw.AggregateAmounts

def total : List Nat → Nat
  | [] => 0
  | x :: xs => x + total xs

example : total [100, 200, 300] = 600 := by decide
example : total [] = 0 := by decide

end JapanTaxLaw.AggregateAmounts
