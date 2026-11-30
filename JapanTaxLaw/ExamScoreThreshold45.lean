import JapanTaxLaw.TaxFinance

/-
# ExamScoreThreshold45 — 沖縄復帰特別措置省令 art.15（試験成績の45%下限）

Pinned: law 347M50000040044, revision 347M50000040044_19740711_349M50000040044,
enforcement 1974-07-11, Article 15, source path
LawBody[2]/MainProvision/MainProvision[3]/Article:15/.../Sentence#1.

原文逐語: 「試験科目の成績である得点の合計数が総点数の百分の四十五以上である者」

Variables (Nat, unit 点):
  `total` = 総点数, `score` = 得点の合計数.
  `atLeast45Percent total score := 45 * total <= 100 * score`

Scope: ONLY the 45% threshold comparison. The year-credit addition, the
30-year cap, the 1/200-per-year increment and the whole examination procedure
are NOT MODELLED. No `sorry`, `admit`, `axiom`.
-/
namespace JapanTaxLaw.ExamScoreThreshold45

@[reducible] def atLeast45Percent (total score : Nat) : Prop :=
  45 * total <= 100 * score

example : atLeast45Percent 100 45 := by decide
example : ¬ atLeast45Percent 100 44 := by decide
example : atLeast45Percent 0 0 := by decide

end JapanTaxLaw.ExamScoreThreshold45
