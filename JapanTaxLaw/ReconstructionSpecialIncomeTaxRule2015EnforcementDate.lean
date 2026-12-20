import JapanTaxLaw.TaxFinance

/-!
# ReconstructionSpecialIncomeTaxRule2015EnforcementDate — 復興特別所得税に関する省令 施行日（附則 art.1）bounded L4 モデル

Sources (pinned):
  Law id: 424M60000040006
  Revision: 424M60000040006_20260901_506M60000040028
  Raw snapshot: data/raw/424M60000040006_20260901_506M60000040028.law.json
  附則 Article 1 (施行期日). Needles contain no U+3000.

原文逐語（附則）:
  「第一条 この省令は、平成二十七年十月一日から施行する。」

Computation（原文逐語から導出、施行日の算定のみ）:
  令和 2 年 = 2018 + 2 = 2015（令和元年 = 2015、2015+2-1=2015）
  enforcementDate = (2015, 10, 1)
  inForce(d) = dateKey(d) >= 20151001

Scope / NOT MODELLED:
  - 附則の他条（経過措置等）・省令の実体規定（復興特別所得税の課税・納付等）は NOT MODELLED。
本モデルは法的レビューを提供しない。
-/

namespace JapanTaxLaw.ReconstructionSpecialIncomeTaxRule2015EnforcementDate

open JapanTaxLaw.TaxFinance

def heiseiToSeireki (heiseiYear : Nat) : Nat := 1988 + heiseiYear

/-- 施行日 = 平成27年10月1日 = 2015-10-01。 -/
def enforcementDate : Nat × Nat × Nat := (heiseiToSeireki 27, 10, 1)

def dateKey (d : Nat × Nat × Nat) : Nat := d.1 * 10000 + d.2.1 * 100 + d.2.2

def enforcementKey : Nat := dateKey enforcementDate

/-- 指定日が施行日以降か。 -/
def inForce (d : Nat × Nat × Nat) : Bool := dateKey d >= enforcementKey

example : heiseiToSeireki 27 = 2015 := by decide
example : enforcementDate = (2015, 10, 1) := by decide
example : enforcementKey = 20151001 := by decide
example : inForce (2015, 9, 30) = false := by decide
example : inForce (2015, 10, 1) = true := by decide

end JapanTaxLaw.ReconstructionSpecialIncomeTaxRule2015EnforcementDate
