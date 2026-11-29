import Std
import JapanTaxLaw.TaxFinance

/-
# PaymentCapFiftyPercent — law 328CO0000000407 第三十一条 但し書
（納付すべき税額の百分の五十に相当する金額をこえてはならない）

Pinned sources:
  Law id: 328CO0000000407
  Revision: current enforced revision in data/INVENTORY.json
  Article 31, proviso.
  Normative unit: NORM|196469772a4049ec6a0588d52d55b8c70fc0eb5d2fa452d8231e86d6521608eb

Verbatim 原文 needle (scoped main Article 31, 692 chars):
  「但し、納付すべき税額の百分の五十に相当する金額をこえてはならない。」

Variable contract (cross-multiplied exact fraction; inputs caller-established):
  percentBase = 百 = 100, capPercent = 五十 = 50
  withinCap amount tax = 100 * amount <= 50 * tax
      （amount <= 50/100 × tax = tax/2, 「こえてはならない」 inclusive）

Out of scope: the underlying tax computation, other paragraphs/articles and
legal effects. No human legal review; LEGAL_REVIEW_PENDING.
-/

namespace JapanTaxLaw.PaymentCapFiftyPercent

/-- 原文の「百」= 100（百分率の基数）。 -/
def percentBase : Nat := 100

/-- 原文の「五十」= 50（上限割合）。 -/
def capPercent : Nat := 50

/-- 百分の五十をこえない（交差乗算、上限 inclusive）。 -/
def withinCap (amount tax : Nat) : Bool :=
  percentBase * amount <= capPercent * tax

theorem base_is_100 : percentBase = 100 := rfl
theorem cap_is_50 : capPercent = 50 := rfl

-- 境界: tax=100 -> amount<=50
theorem half_ok : withinCap 50 100 = true := by decide
theorem over_cap : withinCap 51 100 = false := by decide
theorem zero_amount : withinCap 0 100 = true := by decide
theorem full_tax : withinCap 100 100 = false := by decide

end JapanTaxLaw.PaymentCapFiftyPercent
