import Std
import JapanTaxLaw.TaxFinance

/-
# LpgDocSubmissionThreeMonths — law 340AC0000000156 第十二条
（書類を申告書提出期限から三月以内に提出する予定日の届出）

Pinned sources:
  Law id: 340AC0000000156
  Revision: current enforced revision in data/INVENTORY.json
  Article 12, relevant condition cell.
  Normative unit: NORM|d533e5cba011ab5224eaa0216decea670793d67537ffb31c3aef3e1c4ad4c2a1

Verbatim 原文 needle (scoped main Article 12, 1332 chars):
  「石油ガスの充てん者が、当該書類を当該申告書の提出期限から三月以内に提出することを予定している場合において、政令で定めるところによりその予定日を当該申告書の提出先の税務署長に届け出たとき」

Variable contract (month offsets; caller establishes month indices):
  monthLimit = 三 = 3
  within3 months = months <= monthLimit   （「以内」 inclusive）

Out of scope: the document classes, the cabinet-order procedure, the
filing-notice mechanics, other articles and legal effects.
No human legal review; LEGAL_REVIEW_PENDING.
-/

namespace JapanTaxLaw.LpgDocSubmissionThreeMonths

/-- 原文の「三」= 3（月）。 -/
def monthLimit : Nat := 3

/-- 提出期限から三月以内（上限 inclusive）。 -/
def within3 (months : Nat) : Bool :=
  months <= monthLimit

theorem limit_is_three : monthLimit = 3 := rfl

theorem zero_months : within3 0 = true := by decide
theorem two_months : within3 2 = true := by decide
theorem at_limit : within3 3 = true := by decide
theorem past_limit : within3 4 = false := by decide

end JapanTaxLaw.LpgDocSubmissionThreeMonths
