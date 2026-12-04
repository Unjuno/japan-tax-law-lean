import Std
import JapanTaxLaw.TaxFinance

/-
# ContractChangeLastIfTwice — law 325M50000040017 第三十条
（契約者の変更が二回以上行われた場合は最後の契約者の変更を採用）

Pinned sources:
  Law id: 325M50000040017
  Revision: current enforced revision in data/INVENTORY.json
  Article 30, relevant provision cell.
  Normative unit: NORM|a059e7cb99285b63cdada75e1835556ed1539f7c60abf60c052c6067de570e9e

Verbatim 原文 needle (scoped main Article 30, 6705 chars):
  「当該契約者の変更（当該契約に係る契約者の変更が二回以上行われた場合には、最後の契約者の変更）前の契約者の氏名又は名称及び住所…」

Variable contract (change events are caller-established):
  changeCount = 二 = 2（閾値）
  selectChange changes =
      if changes.length >= changeCount then changes.getLast?  -- 最後の変更
      else changes.head?                                  -- 単一の変更

The clause switches from the (single) change to the LAST change when two or
more changes occurred.

Out of scope: the identity/address data, contract identification, the
underlying tax treatment, other articles and legal effects.
No human legal review; LEGAL_REVIEW_PENDING.
-/

namespace JapanTaxLaw.ContractChangeLastIfTwice

/-- 原文の「二」= 2（回）。 -/
def changeThreshold : Nat := 2

/-- 二回以上なら最後の変更、そうでなければ最初（唯一）の変更。 -/
def selectChange (changes : List Nat) : Option Nat :=
  if changeThreshold <= changes.length then changes.getLast?
  else changes.head?

theorem threshold_is_two : changeThreshold = 2 := rfl

theorem single_change : selectChange [7] = some 7 := by decide
theorem two_changes : selectChange [7, 9] = some 9 := by decide
theorem three_changes : selectChange [7, 9, 11] = some 11 := by decide
theorem no_changes : selectChange [] = none := by decide

end JapanTaxLaw.ContractChangeLastIfTwice
