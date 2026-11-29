import JapanTaxLaw.TaxFinance

/-!
# ComputedCap — 算出した上限による規制

Pinned provisions state a cap computed from another quantity:
「土地の面積が家屋の床面積の十倍の面積を超える場合には、当該十倍の面積とする」.
`computedCap amount factor base` returns the smaller of `amount` and
`factor * base`. The factor, base and any rounding are caller-established
and NOT MODELLED. Not legal advice.
-/

namespace JapanTaxLaw.ComputedCap

def computedCap (amount factor base : Nat) : Nat := min amount (factor * base)

example : computedCap 1500 10 100 = 1000 := by decide
example : computedCap 800 10 100 = 800 := by decide

end JapanTaxLaw.ComputedCap
