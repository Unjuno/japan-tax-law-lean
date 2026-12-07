import JapanTaxLaw.TaxFinance

/-!
# EpaTariffQuotaCabinetOrderEnforcementDate — 経済連携協定に基づく関税割当制度に関する政令 施行日（附則 art.1）bounded L4 モデル

Sources (pinned):
  Law id: 417CO0000000035
  Revision: 417CO0000000035_20220401_504CO0000000135
  Raw snapshot: data/raw/417CO0000000035_20220401_504CO0000000135.law.json
  附則 Article 1 (施行期日). Needles contain no U+3000.

原文逐語（附則）:
  「第一条 この政令は、平成十八年四月一日から施行する。」

Computation（原文逐語から導出、施行日の算定のみ）:
  平成 18 年 = 1988 + 18 = 2006（平成元年 = 1989、1989+18-1=2006）
  enforcementDate = (2006, 4, 1)
  inForce(d) = dateKey(d) >= 20060401

Scope / NOT MODELLED:
  - 附則の他条（経過措置等）・政令の実体規定（関税割当制度の適用要件等）は NOT MODELLED。
本モデルは法的レビューを提供しない。
-/

namespace JapanTaxLaw.EpaTariffQuotaCabinetOrderEnforcementDate

open JapanTaxLaw.TaxFinance

def heiseiToSeireki (heiseiYear : Nat) : Nat := 1988 + heiseiYear

/-- 施行日 = 平成18年4月1日 = 2006-04-01。 -/
def enforcementDate : Nat × Nat × Nat := (heiseiToSeireki 18, 4, 1)

def dateKey (d : Nat × Nat × Nat) : Nat := d.1 * 10000 + d.2.1 * 100 + d.2.2

def enforcementKey : Nat := dateKey enforcementDate

/-- 指定日が施行日以降か。 -/
def inForce (d : Nat × Nat × Nat) : Bool := dateKey d >= enforcementKey

example : heiseiToSeireki 18 = 2006 := by decide
example : enforcementDate = (2006, 4, 1) := by decide
example : enforcementKey = 20060401 := by decide
example : inForce (2006, 3, 31) = false := by decide
example : inForce (2006, 4, 1) = true := by decide

end JapanTaxLaw.EpaTariffQuotaCabinetOrderEnforcementDate
