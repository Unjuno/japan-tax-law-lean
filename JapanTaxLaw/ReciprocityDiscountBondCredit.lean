import JapanTaxLaw.TaxFinance

/-
# ReciprocityDiscountBondCredit — 相互主義非課税法施行令 art.17(1)(1)（割引債償還差益の税額控除）

Pinned source:
  Law id: 337CO0000000227
  Revision: 337CO0000000227_20260401_508CO0000000083
  Raw snapshot: data/raw/337CO0000000227_20260401_508CO0000000083.law.json
  sha256: 3c3d7bf35b36affbdf14afd8060063dd4499fb2dceb6507e6a20d99beb1c6c7f
  Normative unit id: NORM|fe0ea01879b05abaf39acfcd891a21c202430972e229850e99b58a3c33101125
  Source path: LawBody[3]/MainProvision/MainProvision[0]/Article:17/Article#17/
               Paragraph#1/Item#1/ItemSentence/Column#2/Sentence#1
  Statutory article: 第十七条 第一項 第一号 第二欄 (EFFECT)

原文逐語（pinned, 一字一句改変なし）:
  「当該償還差益に対する源泉徴収による所得税の額に当該外国居住者等の当該割引債に係る所有期間割合を乗じて計算した金額から期間対応差益（当該割引債の償還差益に当該外国居住者等の当該割引債に係る所有期間割合を乗じて計算した金額をいう。）に百分の十の税率を乗じて計算した金額を控除した残額に相当する金額」

Variable contract:
  `incomeTax` = 源泉徴収による所得税の額 (円), `gain` = 割引債の償還差益 (円),
  `num`/`den` = 所有期間割合 (dimensionless, caller-established; den = 0 is
  guarded). `statutoryRateNumerator`/`Denominator` = 10/100 (百分の十).
  All amounts are Nat with 円 units; subtraction is Nat saturating at zero.

Scope: ONLY the credit arithmetic with the fixed 10/100 rate. The determination
of the holding-period ratio, the withholding tax amount, the eligibility
conditions and other items are NOT MODELLED. This is a computable slice of one
norm unit, not a proof of the whole article or statute.

No `sorry`, `admit`, `axiom` or `Classical.choice`.
-/

namespace JapanTaxLaw.ReciprocityDiscountBondCredit

/-- Apply a ratio with a zero-denominator guard. Unit: 円 in, 円 out. -/
def applyRatio (amount num den : Nat) : Nat :=
  if den = 0 then 0 else amount * num / den

/-- 「百分の十」 — the fixed statutory rate. -/
def statutoryRateNumerator : Nat := 10
def statutoryRateDenominator : Nat := 100

/-- Period-corresponding gain taxed at 10/100. Unit: 円. -/
def limitedTax (gain num den : Nat) : Nat :=
  applyRatio gain num den * statutoryRateNumerator / statutoryRateDenominator

/-- The credit: ratio-applied withholding tax minus the 10/100 limited tax,
    saturating at zero. Unit: 円. -/
def credit (incomeTax gain num den : Nat) : Nat :=
  applyRatio incomeTax num den - limitedTax gain num den

end JapanTaxLaw.ReciprocityDiscountBondCredit
