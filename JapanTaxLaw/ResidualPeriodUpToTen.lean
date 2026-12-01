import JapanTaxLaw.TaxFinance

/-!
# ResidualPeriodUpToTen — 相続税法 art.23（残存期間が十年以下のもの）

Pinned source:
  Law id: 325AC0000000073
  Revision: 325AC0000000073_20260401_506AC0000000008
  Snapshot: data/raw/325AC0000000073_20260401_506AC0000000008.law.json
  SHA-256: c01bb9be910ce849c82e26f1dd5d262ddf5bb55a1bf042512451460f275043a7
  Source path: LawBody[3]/MainProvision/MainProvision[2]/Article:23/Article#23/Paragraph#1/List/ListSentence/Column#1/Sentence#1

Normative unit: NORM|d5a66ff1b06fc056fd9ac865c49e901671853629ac2e087f189151171a59dc39
原文逐語: 「残存期間が十年以下のもの」

Computation: `limitYears : Nat := 10`; `withinLimit years := years <= limitYears`.
「以下」 is INCLUSIVE: the threshold 10 itself is true. `years` is a
caller-established natural number of residual years (unit: years).

Scope: ONLY the ≤10-year inclusive threshold. The valuation ratio (百分の五),
the 時価, the remaining period bands (10超15以下 etc.), the superficies/
emphyteusis distinction and the assessment procedure are NOT MODELLED.
One bounded computable slice, not an article- or law-level completion claim.
No legal conclusion is provided: LEGAL_REVIEW_PENDING.
No `sorry`, `admit`, `axiom`, no `Classical.choice`.
-/
namespace JapanTaxLaw.ResidualPeriodUpToTen

open JapanTaxLaw.TaxFinance

/-- art.23: 「十年」. Unit: years; domain: Nat. -/
def limitYears : Nat := 10

/-- Inclusive test: 残存期間が十年以下 (true at exactly 10). -/
def withinLimit (years : Nat) : Bool :=
  years <= limitYears

example : limitYears = 10 := by decide
example : withinLimit 0 = true := by decide
example : withinLimit 9 = true := by decide
example : withinLimit 10 = true := by decide
example : withinLimit 11 = false := by decide

end JapanTaxLaw.ResidualPeriodUpToTen
