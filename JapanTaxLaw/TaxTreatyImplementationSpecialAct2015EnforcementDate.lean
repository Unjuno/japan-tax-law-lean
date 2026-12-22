import JapanTaxLaw.TaxFinance

/-!
# TaxTreatyImplementationSpecialAct2015EnforcementDate — 租税条約等の実施に伴う所得税法、法人税法及び地方税法の特例等に関する法律 施行日（附則 art.1）bounded L4 モデル

Sources (pinned):
  Law id: 344AC0000000046
  Revision: 344AC0000000046_20260521_508AC0000000012
  Raw snapshot: data/raw/344AC0000000046_20260521_508AC0000000012.law.json
  附則 Article 1 (施行期日). Needles contain no U+3000.

原文逐語（附則）:
  「第一条 この法律は、平成二十七年四月一日から施行する。」

Computation（原文逐語から導出、施行日の算定のみ）:
  平成 27 年 = 1988 + 27 = 2015（平成元年 = 1989、1989+27-1=2015）
  enforcementDate = (2015, 4, 1)
  inForce(d) = dateKey(d) >= 20150401

Scope / NOT MODELLED:
  - 同条のただし書（各号に定める別施行日）は NOT MODELLED。inForce は本文の施行日（2015-04-01）のみを表す。
  - 附則の他条（経過措置等）・法律の実体規定（所得税法・法人税法・地方税法の特例等）は NOT MODELLED。
本モデルは法的レビューを提供しない。
-/

namespace JapanTaxLaw.TaxTreatyImplementationSpecialAct2015EnforcementDate

open JapanTaxLaw.TaxFinance

def heiseiToSeireki (heiseiYear : Nat) : Nat := 1988 + heiseiYear

/-- 施行日 = 平成27年4月1日 = 2015-04-01。 -/
def enforcementDate : Nat × Nat × Nat := (heiseiToSeireki 27, 4, 1)

def dateKey (d : Nat × Nat × Nat) : Nat := d.1 * 10000 + d.2.1 * 100 + d.2.2

def enforcementKey : Nat := dateKey enforcementDate

/-- 指定日が施行日以降か。 -/
def inForce (d : Nat × Nat × Nat) : Bool := dateKey d >= enforcementKey

example : heiseiToSeireki 27 = 2015 := by decide
example : enforcementDate = (2015, 4, 1) := by decide
example : enforcementKey = 20150401 := by decide
example : inForce (2015, 3, 31) = false := by decide
example : inForce (2015, 4, 1) = true := by decide

end JapanTaxLaw.TaxTreatyImplementationSpecialAct2015EnforcementDate
