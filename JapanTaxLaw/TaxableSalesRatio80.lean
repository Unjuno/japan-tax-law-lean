import JapanTaxLaw.TaxFinance

/-
# TaxableSalesRatio80 — 消費税法施行令 art.57の2（課税売上割合80%以上）

Pinned: law 340CO0000000096, Article 57の2.
原文逐語: 「課税売上割合に準ずる割合として財務省令で定めるところにより計算した割合が百分の八十以上である年」

Variables (Nat, unit 円):
  `taxable` = 課税売上, `total` = 総売上.
  `atLeast80Percent taxable total := 80 * total <= 100 * taxable`

Scope: ONLY the 80% ratio comparison. The eligible-year condition, the
asset-related non-deductible tax amount, and other consumption-tax
provisions are NOT MODELLED. No `sorry`, `admit`, `axiom`.
-/
namespace JapanTaxLaw.TaxableSalesRatio80

@[reducible] def atLeast80Percent (taxable total : Nat) : Prop :=
  80 * total <= 100 * taxable

example : atLeast80Percent 80 100 := by decide
example : ¬ atLeast80Percent 79 100 := by decide

end JapanTaxLaw.TaxableSalesRatio80
