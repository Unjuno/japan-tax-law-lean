import JapanTaxLaw.TaxFinance

/-
# AlcoholContentInterval — 酒税法施行令 art.13（アルコール分 36度以上45度以下）

Pinned: law 337M50000040026, raw snapshot pinned in INVENTORY, Article 13.

原文逐語: 「アルコール分が四十五度以下三十六度以上のもの」
(原文は上限を先に記述するが、意味は 36度以上 かつ 45度以下。)

Variables: `degrees : Nat` = アルコール分 (度, whole degrees).
`inAlcoholRange d := 36 <= d ∧ d <= 45` (both bounds INCLUSIVE: 以上/以下).

Scope: ONLY the numeric interval. Classification of the beverage, the tax
rate and all other articles are NOT MODELLED. No `sorry`, `admit`, `axiom`.
-/
namespace JapanTaxLaw.AlcoholContentInterval

def lowerDegree : Nat := 36
def upperDegree : Nat := 45

@[reducible] def inAlcoholRange (degrees : Nat) : Prop :=
  lowerDegree <= degrees ∧ degrees <= upperDegree

@[reducible] def lowerIncluded : inAlcoholRange 36 := by decide
@[reducible] def upperIncluded : inAlcoholRange 45 := by decide
@[reducible] def belowExcluded : ¬ inAlcoholRange 35 := by decide
@[reducible] def aboveExcluded : ¬ inAlcoholRange 46 := by decide

end JapanTaxLaw.AlcoholContentInterval
