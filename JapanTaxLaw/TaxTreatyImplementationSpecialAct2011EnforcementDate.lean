import JapanTaxLaw.TaxFinance

/-!
# TaxTreatyImplementationSpecialAct2011EnforcementDate — 租税条約等の実施に伴う所得税法、法人税法及び地方税法の特例等に関する法律 施行日（附則 art.1）bounded L4 モデル

Sources (pinned):
  Law id: 344AC0000000046
  Revision: 344AC0000000046_20260521_508AC0000000012
  Raw snapshot: data/raw/344AC0000000046_20260521_508AC0000000012.law.json
  附則 Article 1 (施行期日). Needles contain no U+3000.

原文逐語（附則）:
  「第一条 この法律は、平成二十三年四月一日から施行する。」

Computation（原文逐語から導出、施行日の算定のみ）:
  平成 23 年 = 1988 + 23 = 2011（平成元年 = 1989、1989+23-1=2011）
  enforcementDate = (2011, 4, 1)
  inForce(d) = dateKey(d) >= 20110401

Scope / NOT MODELLED:
  - 同条のただし書（次条の規定は公布の日から施行）は NOT MODELLED。inForce は本文の施行日（2011-04-01）のみを表す。
  - 附則の他条（経過措置等）・法律の実体規定（所得税法・法人税法・地方税法の特例等）は NOT MODELLED。
本モデルは法的レビューを提供しない。
-/

namespace JapanTaxLaw.TaxTreatyImplementationSpecialAct2011EnforcementDate

open JapanTaxLaw.TaxFinance

def heiseiToSeireki (heiseiYear : Nat) : Nat := 1988 + heiseiYear

/-- 施行日 = 平成23年4月1日 = 2011-04-01。 -/
def enforcementDate : Nat × Nat × Nat := (heiseiToSeireki 23, 4, 1)

def dateKey (d : Nat × Nat × Nat) : Nat := d.1 * 10000 + d.2.1 * 100 + d.2.2

def enforcementKey : Nat := dateKey enforcementDate

/-- 指定日が施行日以降か。 -/
def inForce (d : Nat × Nat × Nat) : Bool := dateKey d >= enforcementKey

example : heiseiToSeireki 23 = 2011 := by decide
example : enforcementDate = (2011, 4, 1) := by decide
example : enforcementKey = 20110401 := by decide
example : inForce (2011, 3, 31) = false := by decide
example : inForce (2011, 4, 1) = true := by decide

end JapanTaxLaw.TaxTreatyImplementationSpecialAct2011EnforcementDate
