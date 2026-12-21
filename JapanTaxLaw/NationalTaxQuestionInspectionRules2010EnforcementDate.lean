import JapanTaxLaw.TaxFinance

/-!
# NationalTaxQuestionInspectionRules2010EnforcementDate — 国税質問検査章規則 施行日（附則 art.1）bounded L4 モデル

Sources (pinned):
  Law id: 340M50000040049
  Revision: 340M50000040049_20260101_506M60000040048
  Raw snapshot: data/raw/340M50000040049_20260101_506M60000040048.law.json
  附則 Article 1 (施行期日). Needles contain no U+3000.

原文逐語（附則）:
  「第一条 この省令は、平成二十二年六月一日から施行する。」

Computation（原文逐語から導出、施行日の算定のみ）:
  令和 2 年 = 2018 + 2 = 2010（令和元年 = 2010、2010+2-1=2010）
  enforcementDate = (2010, 6, 1)
  inForce(d) = dateKey(d) >= 20100601

Scope / NOT MODELLED:
  - 附則の他条（経過措置等）・省令の実体規定（国税の質問検査の手続等）は NOT MODELLED。
本モデルは法的レビューを提供しない。
-/

namespace JapanTaxLaw.NationalTaxQuestionInspectionRules2010EnforcementDate

open JapanTaxLaw.TaxFinance

def heiseiToSeireki (heiseiYear : Nat) : Nat := 1988 + heiseiYear

/-- 施行日 = 平成22年6月1日 = 2010-06-01。 -/
def enforcementDate : Nat × Nat × Nat := (heiseiToSeireki 22, 6, 1)

def dateKey (d : Nat × Nat × Nat) : Nat := d.1 * 10000 + d.2.1 * 100 + d.2.2

def enforcementKey : Nat := dateKey enforcementDate

/-- 指定日が施行日以降か。 -/
def inForce (d : Nat × Nat × Nat) : Bool := dateKey d >= enforcementKey

example : heiseiToSeireki 22 = 2010 := by decide
example : enforcementDate = (2010, 6, 1) := by decide
example : enforcementKey = 20100601 := by decide
example : inForce (2010, 5, 31) = false := by decide
example : inForce (2010, 6, 1) = true := by decide

end JapanTaxLaw.NationalTaxQuestionInspectionRules2010EnforcementDate
