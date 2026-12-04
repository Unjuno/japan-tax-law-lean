import Std
import JapanTaxLaw.TaxFinance

/-
# ForeignCorpDocSixMonthWindow — 租税特別措置法施行規則 第三条の十八 第三項
（外国法人確認書類は提示日前六月以内に作成されたものに限る）

Pinned sources:
  Law id: 332M50000040015
  Revision: current enforced revision in data/INVENTORY.json
  Article 3_18, relevant provision cell.
  Normative unit: NORM|7b6242bce7090e82251551b80bf907b21ac8504bf53060dfb6862c2d247acbe3

Verbatim 原文 needle (scoped main Article 3_18, 15863 chars, cell-unique):
  「…当該外国法人の名称の記載のあるもので、特定振替機関等の営業所等の長又は適格外国仲介業者の特定国外営業所等の長に提示する日前六月以内に作成されたものに限る。」

Variable contract (month offsets; caller establishes month indices):
  monthLimit = 六 = 6
  within6 months = months <= monthLimit   （「以内」 inclusive）

Out of scope: the document classes, the presentation procedure, the
identification criteria, other articles and legal effects.
No human legal review; LEGAL_REVIEW_PENDING.
-/

namespace JapanTaxLaw.ForeignCorpDocSixMonthWindow

/-- 原文の「六」= 6（月）。 -/
def monthLimit : Nat := 6

/-- 提示日前六月以内（上限 inclusive）。 -/
def within6 (months : Nat) : Bool :=
  months <= monthLimit

theorem limit_is_six : monthLimit = 6 := rfl

theorem zero_months : within6 0 = true := by decide
theorem five_months : within6 5 = true := by decide
theorem at_limit : within6 6 = true := by decide
theorem past_limit : within6 7 = false := by decide

end JapanTaxLaw.ForeignCorpDocSixMonthWindow
