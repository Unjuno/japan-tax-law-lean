import Std
import JapanTaxLaw.TaxFinance

/-
# NuclearSiteLandOneYearWindow — 原子力発電施設等立地地域振興特別措置法不均一課税省令 第一条 第一項 第二号
（土地取得の日の翌日から起算して一年以内に家屋建設の着手があった場合）

Pinned sources:
  Law id: 413M60000008054 (原子力発電施設等立地地域の振興に関する特別措置法
    第十条の地方税の不均一課税に伴う措置が適用される場合等を定める省令)
  Revision: 413M60000008054_20250401_507M60000008028
  Raw snapshot: data/raw/413M60000008054_20250401_507M60000008028.law.json
  Article 1, Paragraph 1, Item 2, ItemSentence, Column#2, Sentence 1.
  Normative unit: NORM|98a7660b53ae67209b62de9cb335f806698314428611a96c3ed16f895d39eb6f

Verbatim 原文 needle (scoped main Article 1, 1242 chars):
  「土地の取得については、その取得の日の翌日から起算して一年以内に当該土地を敷地とする当該家屋の建設の着手があった場合における当該土地の取得に限る。」

Variable contract (day indices; caller establishes the day conversion of 一年):
  pubDay    = 公示日（法第三条第三項）
  acqDay    = 土地の取得の日
  startDay  = 家屋の建設の着手の日
  oneYearDays = caller-established number of days corresponding to 一年
  eligibleLand pubDay acqDay startDay oneYearDays =
      pubDay <= acqDay && acqDay < startDay && startDay <= acqDay + oneYearDays

「取得の日の翌日から起算して」 gives a STRICT lower bound (starting on the
acquisition day itself fails); 「一年以内」 gives an INCLUSIVE upper bound.

Out of scope: definitions of 対象設備/対象設備設置者/公示日, non-uniform rate
and base determination, 不動産取得税 assessment, sibling items 1 (事業税) and
3 (固定資産税), art. 2 proration, leap-year/calendar conversion, other laws
and legal effects. No human legal review; LEGAL_REVIEW_PENDING.
-/

namespace JapanTaxLaw.NuclearSiteLandOneYearWindow

/-- 原文の「一」= 1（年）。 -/
def yearCount : Nat := 1

/-- 公示日 <= 取得日 < 着手日 <= 取得日 + 一年（翌日から起算・一年以内）。 -/
def eligibleLand (pubDay acqDay startDay oneYearDays : Nat) : Bool :=
  pubDay <= acqDay && acqDay < startDay && startDay <= acqDay + oneYearDays

theorem year_is_one : yearCount = 1 := rfl

-- 境界（取得日=10, 一年=365 日）
theorem before_public_notice : eligibleLand 11 10 11 365 = false := by decide
theorem same_day_as_acquisition : eligibleLand 0 10 10 365 = false := by decide
theorem next_day : eligibleLand 0 10 11 365 = true := by decide
theorem at_one_year : eligibleLand 0 10 375 365 = true := by decide
theorem past_one_year : eligibleLand 0 10 376 365 = false := by decide

end JapanTaxLaw.NuclearSiteLandOneYearWindow
