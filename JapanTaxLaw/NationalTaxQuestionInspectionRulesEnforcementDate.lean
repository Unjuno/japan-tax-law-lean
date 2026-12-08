import JapanTaxLaw.TaxFinance

/-!
# NationalTaxQuestionInspectionRulesEnforcementDate — 国税質問検査章規則 施行日（附則 art.1）bounded L4 モデル

Sources (pinned):
  Law id: 340M50000040049
  Revision: 340M50000040049_20260101_506M60000040048
  Raw snapshot: data/raw/340M50000040049_20260101_506M60000040048.law.json
  附則 Article 1 (施行期日). Needles contain no U+3000.

原文逐語（附則）:
  「第一条 この省令は、平成二年十月一日から施行する。」

Computation（原文逐語から導出、施行日の算定のみ）:
  平成 2 年 = 1988 + 2 = 1990（平成元年 = 1989、1989+2-1=1990）
  enforcementDate = (1990, 10, 1)
  inForce(d) = dateKey(d) >= 19901001

Scope / NOT MODELLED:
  - 附則の他条（経過措置等）・省令の実体規定（国税の質問検査の手続等）は NOT MODELLED。
本モデルは法的レビューを提供しない。
-/

namespace JapanTaxLaw.NationalTaxQuestionInspectionRulesEnforcementDate

open JapanTaxLaw.TaxFinance

def heiseiToSeireki (heiseiYear : Nat) : Nat := 1988 + heiseiYear

/-- 施行日 = 平成2年10月1日 = 1990-10-01。 -/
def enforcementDate : Nat × Nat × Nat := (heiseiToSeireki 2, 10, 1)

def dateKey (d : Nat × Nat × Nat) : Nat := d.1 * 10000 + d.2.1 * 100 + d.2.2

def enforcementKey : Nat := dateKey enforcementDate

/-- 指定日が施行日以降か。 -/
def inForce (d : Nat × Nat × Nat) : Bool := dateKey d >= enforcementKey

example : heiseiToSeireki 2 = 1990 := by decide
example : enforcementDate = (1990, 10, 1) := by decide
example : enforcementKey = 19901001 := by decide
example : inForce (1990, 9, 31) = false := by decide
example : inForce (1990, 10, 1) = true := by decide

end JapanTaxLaw.NationalTaxQuestionInspectionRulesEnforcementDate
