import JapanTaxLaw.TaxFinance

/-
# AuctionDepositFloor10 — 国税徴収法 art.100（公売保証金＝見積価額の10%以上）

Pinned: law 334AC0000000147, raw snapshot pinned in INVENTORY, Article 100.

原文逐語: 「税務署長が公売財産の見積価額の百分の十以上の額により定める公売保証金」

Variables (Nat, unit 円):
  `estimate` = 見積価額, `deposit` = 公売保証金.
  `atLeastTenPercent estimate deposit := estimate <= 10 * deposit`
  Equivalently `deposit >= ⌈estimate / 10⌉` (ceiling, not Nat floor division).

Scope: ONLY the numeric floor. Valuation method, auction procedure and the
other deposit modes are NOT MODELLED. No `sorry`, `admit`, `axiom`.
-/
namespace JapanTaxLaw.AuctionDepositFloor10

@[reducible] def atLeastTenPercent (estimate deposit : Nat) : Prop :=
  estimate <= 10 * deposit

example : atLeastTenPercent 1000 100 := by decide
example : ¬ atLeastTenPercent 1000 99 := by decide
example : atLeastTenPercent 0 0 := by decide

end JapanTaxLaw.AuctionDepositFloor10
