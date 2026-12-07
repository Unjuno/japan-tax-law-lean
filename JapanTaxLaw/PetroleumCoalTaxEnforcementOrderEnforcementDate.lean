import JapanTaxLaw.TaxFinance

/-!
# PetroleumCoalTaxEnforcementOrderEnforcementDate — 石油石炭税法施行令 施行日（附則 art.1）bounded L4 モデル

Sources (pinned):
  Law id: 353CO0000000132
  Revision: 353CO0000000132_20250401_507CO0000000006
  Raw snapshot: data/raw/353CO0000000132_20250401_507CO0000000006.law.json
  附則 Article 1 (施行期日). Needles contain no U+3000.

原文逐語（附則）:
  「第一条 この政令は、平成九年四月一日から施行する。」

Computation（原文逐語から導出、施行日の算定のみ）:
  平成 9 年 = 1988 + 9 = 1997（平成元年 = 1989、1989+9-1=1997）
  enforcementDate = (1997, 4, 1)
  inForce(d) = dateKey(d) >= 19970401

Scope / NOT MODELLED:
  - 附則の他条（経過措置等）・政令の実体規定（石油石炭税の税率・控除等）は NOT MODELLED。
本モデルは法的レビューを提供しない。
-/

namespace JapanTaxLaw.PetroleumCoalTaxEnforcementOrderEnforcementDate

open JapanTaxLaw.TaxFinance

def heiseiToSeireki (heiseiYear : Nat) : Nat := 1988 + heiseiYear

/-- 施行日 = 平成9年4月1日 = 1997-04-01。 -/
def enforcementDate : Nat × Nat × Nat := (heiseiToSeireki 9, 4, 1)

def dateKey (d : Nat × Nat × Nat) : Nat := d.1 * 10000 + d.2.1 * 100 + d.2.2

def enforcementKey : Nat := dateKey enforcementDate

/-- 指定日が施行日以降か。 -/
def inForce (d : Nat × Nat × Nat) : Bool := dateKey d >= enforcementKey

example : heiseiToSeireki 9 = 1997 := by decide
example : enforcementDate = (1997, 4, 1) := by decide
example : enforcementKey = 19970401 := by decide
example : inForce (1997, 3, 31) = false := by decide
example : inForce (1997, 4, 1) = true := by decide

end JapanTaxLaw.PetroleumCoalTaxEnforcementOrderEnforcementDate
