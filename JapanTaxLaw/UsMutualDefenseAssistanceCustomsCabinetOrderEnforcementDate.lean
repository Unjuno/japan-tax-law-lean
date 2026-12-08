import JapanTaxLaw.TaxFinance

/-!
# UsMutualDefenseAssistanceCustomsCabinetOrderEnforcementDate — 日本国とアメリカ合衆国との間の相互防衛援助協定の実施に伴う関税法等の臨時特例に関する法律施行令 施行日（附則 art.1）bounded L4 モデル

Sources (pinned):
  Law id: 329CO0000000103
  Revision: 329CO0000000103_20250401_507CO0000000006
  Raw snapshot: data/raw/329CO0000000103_20250401_507CO0000000006.law.json
  附則 Article 1 (施行期日). Needles contain no U+3000.

原文逐語（附則）:
  「第一条 この政令は、平成十三年四月一日から施行する。」

Computation（原文逐語から導出、施行日の算定のみ）:
  平成 13 年 = 1988 + 13 = 2001（平成元年 = 1989、1989+13-1=2001）
  enforcementDate = (2001, 4, 1)
  inForce(d) = dateKey(d) >= 20010401

Scope / NOT MODELLED:
  - 附則の他条（経過措置等）・政令の実体規定（関税法等の臨時特例の適用手続等）は NOT MODELLED。
本モデルは法的レビューを提供しない。
-/

namespace JapanTaxLaw.UsMutualDefenseAssistanceCustomsCabinetOrderEnforcementDate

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

end JapanTaxLaw.UsMutualDefenseAssistanceCustomsCabinetOrderEnforcementDate
