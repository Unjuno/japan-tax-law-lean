import Std
import JapanTaxLaw.TaxFinance

/-
# PetrochemicalApprovalDeemedFilingOneMonth — 所得税法改正法附則119の2経過措置政令 第十五条 第一項
（同日の翌日から一月以内に申請書提出・確認を受けた場合、承認を受けた製造とみなす）

Pinned sources:
  Law id: 420CO0000000164 (所得税法等の一部を改正する法律附則第百十九条の二の
    規定による経過措置を定める政令)
  Revision: 420CO0000000164_20090401_421CO0000000107
  Raw snapshot: data/raw/420CO0000000164_20090401_421CO0000000107.law.json
  Article 15, Paragraph 1, ParagraphSentence, Sentence 2.
  Normative unit: NORM|ad70313f7d5c159d3e50c2daeffd2a9d7edfffee0958ca03b692364c7661ad6b

Verbatim 原文 needle (scoped main Article 15, 491 chars) includes:
  「…同日の翌日から起算して一月以内に…申請書を…提出し、…確認を受けた場合には、
  当該製造を同項の規定による承認を受けて行った…製造とみなす。」

Variable contract (day indices; caller establishes the day count of 一月):
  baseDay      = 同日
  filingDay    = 申請書を提出した日
  oneMonthDays = caller-established days corresponding to 一月
  confirmed    = 承認を受けることができた旨の確認を受けた (caller-established)
  filedInWindow baseDay filingDay oneMonthDays =
      baseDay < filingDay && filingDay <= baseDay + oneMonthDays
      （「翌日から起算して」 strict lower, 「一月以内」 inclusive upper）
  deemed baseDay filingDay oneMonthDays confirmed =
      filedInWindow baseDay filingDay oneMonthDays && confirmed

The statutory numeral is 一 (一月); the day conversion is out of scope.

Out of scope: 90条の5(1) approval criteria, 施行令49(2) item list, computation of
同日, other transitional paragraphs, the ordinary approval procedure and legal
effects. No human legal review; LEGAL_REVIEW_PENDING.
-/

namespace JapanTaxLaw.PetrochemicalApprovalDeemedFilingOneMonth

/-- 原文の「一」= 1（月）。 -/
def monthCount : Nat := 1

/-- 同日の翌日から一月以内（strict lower, inclusive upper）。 -/
def filedInWindow (baseDay filingDay oneMonthDays : Nat) : Bool :=
  baseDay < filingDay && filingDay <= baseDay + oneMonthDays

/-- 期限内提出 かつ 確認 → 承認製造とみなす。 -/
def deemed (baseDay filingDay oneMonthDays : Nat) (confirmed : Bool) : Bool :=
  filedInWindow baseDay filingDay oneMonthDays && confirmed

theorem month_is_one : monthCount = 1 := rfl

-- 境界（同日=10, 一月=30 日）
theorem same_day_no : filedInWindow 10 10 30 = false := by decide
theorem next_day_ok : filedInWindow 10 11 30 = true := by decide
theorem at_one_month : filedInWindow 10 40 30 = true := by decide
theorem past_one_month : filedInWindow 10 41 30 = false := by decide

-- みなし: 期限内 + 確認 -> true; 確認なし / 期限外 -> false
theorem deemed_ok : deemed 10 40 30 true = true := by decide
theorem no_confirmation : deemed 10 40 30 false = false := by decide
theorem late_filing : deemed 10 41 30 true = false := by decide

end JapanTaxLaw.PetrochemicalApprovalDeemedFilingOneMonth
