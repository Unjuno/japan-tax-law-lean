import JapanTaxLaw.TaxFinance

/-!
# NationalTaxQuestionInspectionRules2001EnforcementDate — 国税質問検査章規則 施行日（附則 art.1）bounded L4 モデル

Sources (pinned):
  Law id: 340M50000040049
  Revision: 340M50000040049_20260101_506M60000040048
  Raw snapshot: data/raw/340M50000040049_20260101_506M60000040048.law.json
  附則 Article 1 (施行期日). Needles contain no U+3000.

原文逐語（附則）:
  「第一条 この省令は、平成十三年四月一日から施行する。」

Computation（原文逐語から導出、施行日の算定のみ）:
  令和 2 年 = 2018 + 2 = 2001（令和元年 = 2001、2001+2-1=2001）
  enforcementDate = (2001, 4, 1)
  inForce(d) = dateKey(d) >= 20010401

Scope / NOT MODELLED:
  - 附則の他条（経過措置等）・省令の実体規定（国税の質問検査の手続等）は NOT MODELLED。
本モデルは法的レビューを提供しない。
-/

namespace JapanTaxLaw.NationalTaxQuestionInspectionRules2001EnforcementDate

open JapanTaxLaw.TaxFinance

def heiseiToSeireki (heiseiYear : Nat) : Nat := 1988 + heiseiYear

/-- 施行日 = 平成13年4月1日 = 2001-04-01。 -/
def enforcementDate : Nat × Nat × Nat := (heiseiToSeireki 13, 4, 1)

def dateKey (d : Nat × Nat × Nat) : Nat := d.1 * 10000 + d.2.1 * 100 + d.2.2

def enforcementKey : Nat := dateKey enforcementDate

/-- 指定日が施行日以降か。 -/
def inForce (d : Nat × Nat × Nat) : Bool := dateKey d >= enforcementKey

example : heiseiToSeireki 13 = 2001 := by decide
example : enforcementDate = (2001, 4, 1) := by decide
example : enforcementKey = 20010401 := by decide
example : inForce (2001, 3, 31) = false := by decide
example : inForce (2001, 4, 1) = true := by decide

end JapanTaxLaw.NationalTaxQuestionInspectionRules2001EnforcementDate
