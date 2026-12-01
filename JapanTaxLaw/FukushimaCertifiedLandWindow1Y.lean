import Std
import JapanTaxLaw.TaxFinance

/-
# FukushimaCertifiedLandWindow1Y — 福島復興再生特別措置法不均一課税省令 第一条 第一項 第二号
（提出日以後の土地取得、かつ取得の翌日から一年以内に家屋建設着手）

Pinned sources:
  Law id: 425M60000008049 (福島復興再生特別措置法第二十六条等の地方税の
    課税免除又は不均一課税に伴う措置が適用される場合等を定める省令)
  Revision: 425M60000008049_20260401_508M60000008052
  Raw snapshot: data/raw/425M60000008049_20260401_508M60000008052.law.json
  Article 1, Paragraph 1, Item 2, Column#2, Sentence 1.
  Normative unit: NORM|a7a699d7b859ff18f5f521bb9bec30cc9c81649863e7c5644b471050973911d1

Verbatim 原文 needle (scoped main Article 1, 887 chars):
  「…土地の取得については、その取得の日の翌日から起算して一年以内に当該土地を敷地とする当該家屋の建設の着手があった場合における当該土地の取得に限る。」（全文が needle）

Variable contract (day indices; caller establishes the day conversion of 一年):
  submitDay   = 提出日
  acqDay      = 土地の取得の日
  startDay    = 家屋の建設の着手の日
  oneYearDays = caller-established days corresponding to 一年
  eligibleLand submitDay acqDay startDay oneYearDays =
      submitDay <= acqDay && acqDay < startDay && startDay <= acqDay + oneYearDays

「提出日以後」 inclusive gate + 「翌日から起算」 strict lower + 「一年以内」 inclusive
upper. The full cell text is pinned because shorter `一年以内` occurs 4 times in
the law and in sibling item 3.

Out of scope: 対象認定事業者/企業立地施設等の定義, tax exemption/rate computation,
item 1 (事業税), item 3 (固定資産税), arts. 2–5, supplementary provisions,
calendar conversion, other laws and legal effects. LEGAL_REVIEW_PENDING.
-/

namespace JapanTaxLaw.FukushimaCertifiedLandWindow1Y

/-- 原文の「一」= 1（年）。 -/
def yearCount : Nat := 1

/-- 提出日以後かつ取得翌日から一年以内に着手。 -/
def eligibleLand (submitDay acqDay startDay oneYearDays : Nat) : Bool :=
  submitDay <= acqDay && acqDay < startDay && startDay <= acqDay + oneYearDays

theorem year_is_one : yearCount = 1 := rfl

-- 境界（提出=0, 取得=10, 一年=365 日）
theorem before_submit : eligibleLand 11 10 11 365 = false := by decide
theorem same_day_start : eligibleLand 0 10 10 365 = false := by decide
theorem next_day_start : eligibleLand 0 10 11 365 = true := by decide
theorem at_one_year : eligibleLand 0 10 375 365 = true := by decide
theorem past_one_year : eligibleLand 0 10 376 365 = false := by decide

end JapanTaxLaw.FukushimaCertifiedLandWindow1Y
