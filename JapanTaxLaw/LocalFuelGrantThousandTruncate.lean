import Std
import JapanTaxLaw.TaxFinance

/-
# LocalFuelGrantThousandTruncate — 地方揮発油譲与税法施行規則 第五条
（譲与税額に千円未満の端数があるときはその端数金额を控除）

Pinned sources:
  Law id: 330AC0000000113
  Revision: current enforced revision in data/INVENTORY.json
  Article 5, relevant provision.
  Normative unit: NORM|1fd81f075a6f5075b19672ebab915f1458a7ba42a9ddebf2102f9febbb04aef8

Verbatim 原文 needle (scoped main Article 5, 149 chars):
  「…計算した金額に千円未満の端数金額があるときは、その端数金額を控除した金額をもつて、当該各譲与時期ごとに譲与すべき地方揮発油譲与税の額とする。」

Variable contract:
  unit = 千 = 1000 (yen)
  truncate amount = amount - (amount % unit)  （千円未満の端数を切り捨て）

Unlike the two-band 500/1000 rounding modules, this clause is a single-band
truncation at 1000.

Out of scope: the underlying grant computation (前三条), the timing of
installments, other articles and legal effects. No human legal review;
LEGAL_REVIEW_PENDING.
-/

namespace JapanTaxLaw.LocalFuelGrantThousandTruncate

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

end JapanTaxLaw.LocalFuelGrantThousandTruncate
