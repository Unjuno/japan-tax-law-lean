import JapanTaxLaw.TaxFinance

/-
# UnfiledReturnSurtaxArt66Para3 — 国税通則法 第六十六条第三項（無申告加算税・三百万円超の特例）

Pinned source:
  Law id: 337AC0000000066
  Official title: 国税通則法
  Law type: Act (法律)
  Revision: 337AC0000000066_20261101_507AC0000000013
  Raw snapshot: data/raw/337AC0000000066_20261101_507AC0000000013.law.json
  sha256: 6f8b43e168652d228066cda3389a3bf6823900a9268e6bf97297cb6b25189dee
  Statutory article: 第六十六条 第三項 (Art. 66 paragraph 3, items 1-3)
  Source path: LawBody[2]/MainProvision/MainProvision[5]/Article:66/Article#66/
               Paragraph#3/ParagraphSentence/Sentence#1 and Item#1..#3
  Normative unit id: NORM|4d079f4f8f01db3312c78e81e458245b272c0c68499a3ea4040bab2a4c2eb644

原文逐語（pinned, 一字一句改変なし）:
  「加算後累積納付税額を次の各号に掲げる税額に区分してそれぞれの税額に当該各号に定める割合
    （期限後申告書又は第一項第二号の修正申告書の提出が、その申告に係る国税についての調査が
    あつたことにより当該国税について更正又は決定があるべきことを予知してされたものでない
    ときは、その割合から百分の五の割合を減じた割合。以下この項において同じ。）を乗じて計算
    した金額の合計額から累積納付税額を当該各号に掲げる税額に区分してそれぞれの税額に当該
    各号に定める割合を乗じて計算した金額の合計額を控除した金額とする。」
  「五十万円以下の部分に相当する税額」「百分の十五の割合」
  「五十万円を超え三百万円以下の部分に相当する税額」「百分の二十の割合」
  「三百万円を超える部分に相当する税額」「百分の三十の割合」

Variable contract (all amounts are non-negative yen, Nat):
  adjustedCumulative : Nat — 加算後累積納付税額. The amount deducted under
    政令で定めるところにより計算した金額 (the cabinet-order deduction in the
    parenthetical) is CALLER-ESTABLISHED: it is already reflected in this input.
    The cabinet-order formula itself is NOT MODELLED.
  cumulativePaid : Nat — 累積納付税額.
  reduced : Bool — true when the return was filed without foreknowledge of an
    investigation; each of the three rates is then reduced by 5 points
    (百分の五の割合を減じた割合).

Scope: the COMPLETE rate operator of paragraph 3 (three statutory brackets,
statutory percentages, the five-point reduction, and the subtraction of the
cumulative-paid part). Applicability tests of paragraphs 1 and 9 and the
cabinet-order deduction formula are caller-established inputs.
No `sorry`, `admit`, `axiom`, `Classical.choice` or unverified constant.
-/

namespace JapanTaxLaw.UnfiledReturnSurtaxArt66Para3

/-- 五十万円 = 50 × 10000 yen (第一号の区分上限). -/
def firstCap : Nat := 500000

/-- 三百万円 = 300 × 10000 yen (第二号の区分上限, and the 適用閾値). -/
def secondCap : Nat := 3000000

/-- First slice: 五十万円以下の部分. -/
def slice1 (x : Nat) : Nat := min x firstCap

/-- Second slice: 五十万円を超え三百万円以下の部分. -/
def slice2 (x : Nat) : Nat := min (x - firstCap) (secondCap - firstCap)

/-- Third slice: 三百万円を超える部分. -/
def slice3 (x : Nat) : Nat := x - secondCap

/-- 第一号の割合: 15%, or 10% when the five-point reduction applies. -/
def rate1 (reduced : Bool) : Nat := if reduced then 10 else 15

/-- 第二号の割合: 20%, or 15% when the five-point reduction applies. -/
def rate2 (reduced : Bool) : Nat := if reduced then 15 else 20

/-- 第三号の割合: 30%, or 25% when the five-point reduction applies. -/
def rate3 (reduced : Bool) : Nat := if reduced then 25 else 30

/-- 割合を乗じて計算した金額: amount × percentage / 100. -/
def ratioAmount (amount percentage : Nat) : Nat := amount * percentage / 100

/-- Sum of the three rate-weighted slices of one tax amount. -/
def weighted (x : Nat) (reduced : Bool) : Nat :=
  ratioAmount (slice1 x) (rate1 reduced) +
  ratioAmount (slice2 x) (rate2 reduced) +
  ratioAmount (slice3 x) (rate3 reduced)

/-- 第三項の無申告加算税額: weighted(加算後累積納付税額) − weighted(累積納付税額). -/
def surtax (adjustedCumulative cumulativePaid : Nat) (reduced : Bool) : Nat :=
  weighted adjustedCumulative reduced - weighted cumulativePaid reduced

/-- 適用条件: 加算後累積納付税額が三百万円を超える (strict inequality). -/
def applies (adjustedCumulative : Nat) : Bool :=
  decide (secondCap < adjustedCumulative)

/-- The three statutory slices partition the tax base exactly. -/
theorem slices_partition (x : Nat) : slice1 x + slice2 x + slice3 x = x := by
  unfold slice1 slice2 slice3 firstCap secondCap
  omega

/-- Each slice is monotone, so a larger adjusted base cannot lower the weighted sum. -/
theorem slice1_mono {x y : Nat} (h : x ≤ y) : slice1 x ≤ slice1 y := by
  unfold slice1
  omega

theorem slice2_mono {x y : Nat} (h : x ≤ y) : slice2 x ≤ slice2 y := by
  unfold slice2
  omega

theorem slice3_mono {x y : Nat} (h : x ≤ y) : slice3 x ≤ slice3 y := by
  unfold slice3
  exact Nat.sub_le_sub_right h _

/-- The five-point reduction is exactly five percentage points on every slice. -/
theorem rates_drop_five (r : Bool) :
    rate1 r + (if r then 5 else 0) = 15 ∧
    rate2 r + (if r then 5 else 0) = 20 ∧
    rate3 r + (if r then 5 else 0) = 30 := by
  unfold rate1 rate2 rate3
  cases r <;> decide

end JapanTaxLaw.UnfiledReturnSurtaxArt66Para3
