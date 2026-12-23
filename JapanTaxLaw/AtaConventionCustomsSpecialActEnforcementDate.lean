import JapanTaxLaw.TaxFinance

/-!
# AtaConventionCustomsSpecialActEnforcementDate — 物品の一時輸入のための通関手帳に関する通関条約（ＡＴＡ条約）の実施に伴う関税法等の特例に関する法律 施行日（附則 art.1）bounded L4 モデル

Sources (pinned):
  Law id: 348AC0000000070
  Revision: 348AC0000000070_20060301_417AC0000000022
  Raw snapshot: data/raw/348AC0000000070_20060301_417AC0000000022.law.json
  附則 Article 1 (施行期日). Needles contain no U+3000.

原文逐語（附則）:
  「第一条 この法律は、平成十七年四月一日から施行する。」

Computation（原文逐語から導出、施行日の算定のみ）:
  平成 17 年 = 1988 + 17 = 2005（平成元年 = 1989、1989+17-1=2005）
  enforcementDate = (2005, 4, 1)
  inForce(d) = dateKey(d) >= 20050401

Scope / NOT MODELLED:
  - 同条のただし書（各号に定める別施行日）は NOT MODELLED。inForce は本文の施行日（2005-04-01）のみを表す。
  - 附則の他条（経過措置等）・法律の実体規定（通関手帳による一時輸入の手続等）は NOT MODELLED。
本モデルは法的レビューを提供しない。
-/

namespace JapanTaxLaw.AtaConventionCustomsSpecialActEnforcementDate

open JapanTaxLaw.TaxFinance

def heiseiToSeireki (heiseiYear : Nat) : Nat := 1988 + heiseiYear

/-- 施行日 = 平成17年4月1日 = 2005-04-01。 -/
def enforcementDate : Nat × Nat × Nat := (heiseiToSeireki 17, 4, 1)

def dateKey (d : Nat × Nat × Nat) : Nat := d.1 * 10000 + d.2.1 * 100 + d.2.2

def enforcementKey : Nat := dateKey enforcementDate

/-- 指定日が施行日以降か。 -/
def inForce (d : Nat × Nat × Nat) : Bool := dateKey d >= enforcementKey

example : heiseiToSeireki 17 = 2005 := by decide
example : enforcementDate = (2005, 4, 1) := by decide
example : enforcementKey = 20050401 := by decide
example : inForce (2005, 3, 31) = false := by decide
example : inForce (2005, 4, 1) = true := by decide

end JapanTaxLaw.AtaConventionCustomsSpecialActEnforcementDate
