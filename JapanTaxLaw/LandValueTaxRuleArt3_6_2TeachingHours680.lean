import Std
import JapanTaxLaw.TaxFinance

/-
# LandValueTaxRuleArt3_6_2TeachingHours680 — 地価税法施行規則 第三条 第六項 第二号
（一年の授業時間数が六百八十時間以上であること）

Pinned sources:
  Law id: 403M50000040031 (地価税法施行規則)
  Revision: 403M50000040031_20260401_508M60000040010
  Raw snapshot: data/raw/403M50000040031_20260401_508M60000040010.law.json
  Article 3, Paragraph 6, Item 2, ItemSentence, Sentence 1.
  Normative unit: NORM|e9663200ab48ed8489cb6a054b5b05f8ef5da8c45eb11ce3ec2a8da9b9421877

Verbatim 原文 needle (scoped main Article 3, 6233 chars):
  「一年の授業時間数（普通科、専攻科その他これらに類する区別された課程がある場合には、それぞれの課程の授業時間数）が六百八十時間以上であること。」

Variable contract:
  requiredHours = 六百八十 = 680
  qualifies hours = requiredHours <= hours   （「以上」 inclusive）

Each distinct course track's hours are caller-established; the module models the
single-track comparison.

Out of scope: what counts as 授業時間, certification/audit, the course-classification
list, sibling criteria in art. 3(6) items 1/3–6, land-value-tax assessment, other
laws and legal effects. No human legal review; LEGAL_REVIEW_PENDING.
-/

namespace JapanTaxLaw.LandValueTaxRuleArt3_6_2TeachingHours680

/-- 原文の「六百八十」= 680（時間）。 -/
def requiredHours : Nat := 680

/-- 六百八十時間以上（上限 inclusive）。 -/
def qualifies (hours : Nat) : Bool :=
  requiredHours <= hours

theorem hours_is_680 : requiredHours = 680 := rfl

theorem below_threshold : qualifies 679 = false := by decide
theorem at_threshold : qualifies 680 = true := by decide
theorem above_threshold : qualifies 681 = true := by decide
theorem zero_hours : qualifies 0 = false := by decide

end JapanTaxLaw.LandValueTaxRuleArt3_6_2TeachingHours680
