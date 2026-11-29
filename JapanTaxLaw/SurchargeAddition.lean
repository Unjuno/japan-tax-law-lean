import JapanTaxLaw.TaxFinance

/-!
# SurchargeAddition — 加算額（税額等への加算）

Pinned provisions state an added amount: 「課税価格に…費用を加算したもの」,
「算定した額に…を加算した額」, 「延滞金を…地方税に加算して納付」.
`addSurcharge base extra` is the sum in Nat yen. Which amounts are added is
caller-established and NOT MODELLED. Not legal advice.
-/

namespace JapanTaxLaw.SurchargeAddition

def addSurcharge (base extra : Nat) : Nat := base + extra

example : addSurcharge 100 40 = 140 := by decide
example : addSurcharge 100 0 = 100 := by decide

end JapanTaxLaw.SurchargeAddition
