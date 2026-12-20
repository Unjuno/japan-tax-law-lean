import JapanTaxLaw.TaxFinance

/-!
# ReconstructionSpecialIncomeTaxRule2020EnforcementDate — 復興特別所得税に関する省令 施行日（附則 art.1）bounded L4 モデル

Sources (pinned):
  Law id: 424M60000040006
  Revision: 424M60000040006_20260901_506M60000040028
  Raw snapshot: data/raw/424M60000040006_20260901_506M60000040028.law.json
  附則 Article 1 (施行期日). Needles contain no U+3000.

原文逐語（附則）:
  「第一条 この省令は、令和二年四月一日から施行する。」

Computation（原文逐語から導出、施行日の算定のみ）:
  令和 2 年 = 2018 + 2 = 2020（令和元年 = 2020、2020+2-1=2020）
  enforcementDate = (2020, 4, 1)
  inForce(d) = dateKey(d) >= 20200401

Scope / NOT MODELLED:
  - 附則の他条（経過措置等）・省令の実体規定（復興特別所得税の課税・納付等）は NOT MODELLED。
本モデルは法的レビューを提供しない。
-/

namespace JapanTaxLaw.ReconstructionSpecialIncomeTaxRule2020EnforcementDate

open JapanTaxLaw.TaxFinance

def reiwaToSeireki (reiwaYear : Nat) : Nat := 2018 + reiwaYear

/-- 施行日 = 令和2年4月1日 = 2020-04-01。 -/
def enforcementDate : Nat × Nat × Nat := (reiwaToSeireki 2, 4, 1)

def dateKey (d : Nat × Nat × Nat) : Nat := d.1 * 10000 + d.2.1 * 100 + d.2.2

def enforcementKey : Nat := dateKey enforcementDate

/-- 指定日が施行日以降か。 -/
def inForce (d : Nat × Nat × Nat) : Bool := dateKey d >= enforcementKey

example : reiwaToSeireki 2 = 2020 := by decide
example : enforcementDate = (2020, 4, 1) := by decide
example : enforcementKey = 20200401 := by decide
example : inForce (2020, 3, 31) = false := by decide
example : inForce (2020, 4, 1) = true := by decide

end JapanTaxLaw.ReconstructionSpecialIncomeTaxRule2020EnforcementDate
