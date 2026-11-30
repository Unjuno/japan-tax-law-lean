import JapanTaxLaw.TaxFinance

/-
# HalfTonPassengerCarClass — 災害特別交付税政令 art.7 第一号イ(1)（車両重量0.5トン以下の乗用自動車）

Pinned: law 346AC0000000089, revision pinned in INVENTORY,
raw snapshot `data/raw/346AC0000000089_*.law.json`, Article 7 item 1 イ(1).

原文逐語: 「車両重量が〇・五トン以下のもの」

Variable: `scaled : Nat` = 車両重量を 0.1 トン単位で表した値 (0.5 トン → 5).
`atMostHalfTon scaled := scaled <= 5` (INCLUSIVE: 以下).

Scope: ONLY the weight classification. The fee amount, inspection-period
branches, other vehicle classes and the 0.5-multiplier for temporary
inspections are NOT MODELLED. No `sorry`, `admit`, `axiom`.
-/
namespace JapanTaxLaw.HalfTonPassengerCarClass

def halfTonScaled : Nat := 5

@[reducible] def atMostHalfTon (scaled : Nat) : Prop :=
  scaled <= halfTonScaled

theorem zeroIncluded : atMostHalfTon 0 := by decide
theorem boundaryIncluded : atMostHalfTon 5 := by decide
theorem justAboveExcluded : ¬ atMostHalfTon 6 := by decide

end JapanTaxLaw.HalfTonPassengerCarClass
