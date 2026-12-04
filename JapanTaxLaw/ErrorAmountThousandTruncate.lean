import Std
import JapanTaxLaw.TaxFinance

/-
# ErrorAmountThousandTruncate — 国税庁長官等の錯誤訂正省令? (law 346M50000008013) 第五条
（錯誤に係る額に千円未満の端数があるときはその端数を控除）

Pinned sources:
  Law id: 346M50000008013
  Revision: current enforced revision in data/INVENTORY.json
  Article 5, relevant provision.
  Normative unit: NORM|a1ca0723bfd244612a3c28b66c704dcade49ab27effdc3f40ec5020c8ab8c70a

Verbatim 原文 needle (scoped main Article 5, 1016 chars):
  「第一項後段又は第二項後段の錯誤に係る額に千円未満の端数金額があるときは、その端数金額を控除した金額をもつて、当該錯誤に係る額とする。」

Variable contract:
  truncate amount = amount - amount % 1000 (千円未満の端数を控除)

Out of scope: the error classifications (1後段/2後段), the underlying tax
amount, other articles and legal effects. No human legal review;
LEGAL_REVIEW_PENDING.
-/

namespace JapanTaxLaw.ErrorAmountThousandTruncate

/-- 原文の「千」= 1000（円）。 -/
def truncateUnit : Nat := 1000

/-- 千円未満の端数を控除。 -/
def truncate (amount : Nat) : Nat :=
  amount - amount % truncateUnit

theorem unit_is_1000 : truncateUnit = 1000 := rfl

theorem below_unit : truncate 999 = 0 := by decide
theorem at_unit : truncate 1000 = 1000 := by decide
theorem within_unit : truncate 1499 = 1000 := by decide
theorem next_unit : truncate 1500 = 1000 := by decide

end JapanTaxLaw.ErrorAmountThousandTruncate
