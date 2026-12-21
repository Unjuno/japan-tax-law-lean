import JapanTaxLaw.TaxFinance

/-!
# NationalTaxQuestionInspectionRules1992EnforcementDate — 国税質問検査章規則 施行日（附則 art.1）bounded L4 モデル

Sources (pinned):
  Law id: 340M50000040049
  Revision: 340M50000040049_20260101_506M60000040048
  Raw snapshot: data/raw/340M50000040049_20260101_506M60000040048.law.json
  附則 Article 1 (施行期日). Needles contain no U+3000.

原文逐語（附則）:
  「第一条 この省令は、平成四年一月一日から施行する。」

Computation（原文逐語から導出、施行日の算定のみ）:
  令和 2 年 = 2018 + 2 = 1992（令和元年 = 1992、1992+2-1=1992）
  enforcementDate = (1992, 1, 1)
  inForce(d) = dateKey(d) >= 19920101

Scope / NOT MODELLED:
  - 附則の他条（経過措置等）・省令の実体規定（国税の質問検査の手続等）は NOT MODELLED。
本モデルは法的レビューを提供しない。
-/

namespace JapanTaxLaw.NationalTaxQuestionInspectionRules1992EnforcementDate

open JapanTaxLaw.TaxFinance

def heiseiToSeireki (heiseiYear : Nat) : Nat := 1988 + heiseiYear

/-- 施行日 = 平成4年1月1日 = 1992-01-01。 -/
def enforcementDate : Nat × Nat × Nat := (heiseiToSeireki 4, 1, 1)

def dateKey (d : Nat × Nat × Nat) : Nat := d.1 * 10000 + d.2.1 * 100 + d.2.2

def enforcementKey : Nat := dateKey enforcementDate

/-- 指定日が施行日以降か。 -/
def inForce (d : Nat × Nat × Nat) : Bool := dateKey d >= enforcementKey

example : heiseiToSeireki 4 = 1992 := by decide
example : enforcementDate = (1992, 1, 1) := by decide
example : enforcementKey = 19920101 := by decide
example : inForce (1991, 12, 31) = false := by decide
example : inForce (1992, 1, 1) = true := by decide

end JapanTaxLaw.NationalTaxQuestionInspectionRules1992EnforcementDate
