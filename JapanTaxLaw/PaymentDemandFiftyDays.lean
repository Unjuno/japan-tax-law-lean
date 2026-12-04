import Std
import JapanTaxLaw.TaxFinance

/-
# PaymentDemandFiftyDays — law 334AC0000000147 第三十二条 但し書
（納付催告書は納付の期限から五十日以内に発する）

Pinned sources:
  Law id: 334AC0000000147
  Revision: current enforced revision in data/INVENTORY.json
  Article 32, relevant proviso cell.
  Normative unit: NORM|55225c9a7ac3610857e49c82c40e7954c5823285d6601e413e2324081637756f

Verbatim 原文 needle (scoped main Article 32, 549 chars):
  「この場合においては、その納付催告書は、国税に関する法律に別段の定めがあるものを除き、その納付の期限から五十日以内に発するものとする。」

Variable contract (elapsed whole days; caller establishes day indices):
  dayLimit = 五十 = 50
  within50 days = days <= dayLimit   （「以内」 inclusive）

Out of scope: the "別段の定め" carve-out, demand content/procedure, other
articles and legal effects. No human legal review; LEGAL_REVIEW_PENDING.
-/

namespace JapanTaxLaw.PaymentDemandFiftyDays

/-- 原文の「五十」= 50（日）。 -/
def dayLimit : Nat := 50

/-- 納付期限から五十日以内（上限 inclusive）。 -/
def within50 (days : Nat) : Bool :=
  days <= dayLimit

theorem limit_is_50 : dayLimit = 50 := rfl

theorem zero_days : within50 0 = true := by decide
theorem forty_nine_days : within50 49 = true := by decide
theorem at_limit : within50 50 = true := by decide
theorem past_limit : within50 51 = false := by decide

end JapanTaxLaw.PaymentDemandFiftyDays
