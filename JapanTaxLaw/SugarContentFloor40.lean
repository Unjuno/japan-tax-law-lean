import JapanTaxLaw.TaxFinance

/-
# SugarContentFloor40 — 関税定率法施行規則 art.10（しよ糖40%以上）

Pinned: law 344M50000040016, Article 10.
原文逐語: 「全重量の百分の四十以上のしよ糖を含有するもの」

Variables (Nat, unit 重量):
  `total` = 全重量, `sugar` = しよ糖の重量.
  `atLeast40Percent total sugar := 40 * total <= 100 * sugar`
  Equivalently `sugar >= ⌈total * 0.40⌉` (ceiling, not Nat floor division).

Scope: ONLY the 40% content floor. Classification into the specific tariff
item, other constituent requirements and measurement methods are NOT MODELLED.
No `sorry`, `admit`, `axiom`.
-/
namespace JapanTaxLaw.SugarContentFloor40

@[reducible] def atLeast40Percent (total sugar : Nat) : Prop :=
  40 * total <= 100 * sugar

example : atLeast40Percent 100 40 := by decide
example : ¬ atLeast40Percent 100 39 := by decide

end JapanTaxLaw.SugarContentFloor40
