import Std
import JapanTaxLaw.TaxFinance

/-
# OkinawaFacilityCostExceeds50M — 沖縄振興開発特別措置法不均一課税省令 第三条 第二項 第一号 イ
（対象施設用の減価償却資産の取得価額の合計額が五千万円を超える場合は課税免除の除外）

Pinned sources:
  Law id: 404M50000008008 (沖縄振興開発特別措置法第十五条等の地方税の課税
    免除又は不均一課税に伴う措置が適用される場合を定める省令)
  Revision: 404M50000008008_20020301_414M60000008019
  Raw snapshot: data/raw/404M50000008008_20020301_414M60000008019.law.json
  Article 3, Paragraph 2, Item 1, Subitem イ.
  Normative unit: NORM|c50bec87fd0b4135fc89544fd825f95485e6337f14ff0966628861d9b4e9fc0f

Verbatim 原文 needle (scoped main Article 3, 3439 chars):
  「…を構成する減価償却資産…の取得価額の合計額が五千万円を超えるものであること。」

Variable contract:
  totalCost  = 対象施設用の減価償却資産の取得価額の合計額 (caller-established, Nat 円)
  threshold  = 五千万 = 50000000
  exceeds50M totalCost = threshold < totalCost  （「超える」は strict）

This is a DISQUALIFYING EXCEPTION: exceeding the threshold defeats the
preferential treatment. Kernel-decided boundary at 50,000,000 / +1.

Out of scope: qualifying asset classes (the two sufficient deps), the sibling
ロ 1/2 floor-area test, facility definitions, tax rates, filings, enforcement
dates, other articles and legal effects.
Caveat: aggregate monetary thresholds exist for other statutes; this is a
distinct law/revision/cell pin, not a novelty claim. No human legal review;
LEGAL_REVIEW_PENDING.
-/

namespace JapanTaxLaw.OkinawaFacilityCostExceeds50M

/-- 原文の「五千万」= 50000000（円）。 -/
def costThreshold : Nat := 50000000

/-- 五千万円を超えるか（strict inequality）。 -/
def exceeds50M (totalCost : Nat) : Bool :=
  costThreshold < totalCost

theorem threshold_is_50M : costThreshold = 50000000 := rfl

theorem below_threshold : exceeds50M 49999999 = false := by decide
theorem at_threshold : exceeds50M 50000000 = false := by decide
theorem above_threshold : exceeds50M 50000001 = true := by decide
theorem far_above : exceeds50M 100000000 = true := by decide

end JapanTaxLaw.OkinawaFacilityCostExceeds50M
