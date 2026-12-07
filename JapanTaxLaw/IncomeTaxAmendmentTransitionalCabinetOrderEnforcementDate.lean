import JapanTaxLaw.TaxFinance

/-!
# IncomeTaxAmendmentTransitionalCabinetOrderEnforcementDate — 所得税法等の一部を改正する法律附則第百十九条の二の規定による経過措置を定める政令 施行日（附則 art.1）bounded L4 モデル

Sources (pinned):
  Law id: 420CO0000000164
  Revision: 420CO0000000164_20090401_421CO0000000107
  Raw snapshot: data/raw/420CO0000000164_20090401_421CO0000000107.law.json
  附則 Article 1 (施行期日). Needles contain no U+3000.

原文逐語（附則）:
  「第一条 この政令は、平成二十一年四月一日から施行する。」

Computation（原文逐語から導出、施行日の算定のみ）:
  平成 21 年 = 1988 + 21 = 2009（平成元年 = 1989、1989+21-1=2009）
  enforcementDate = (2009, 4, 1)
  inForce(d) = dateKey(d) >= 20090401

Scope / NOT MODELLED:
  - 附則の他条（経過措置等）・政令の実体規定（所得税法等の改正に伴う経過措置等）は NOT MODELLED。
本モデルは法的レビューを提供しない。
-/

namespace JapanTaxLaw.IncomeTaxAmendmentTransitionalCabinetOrderEnforcementDate

open JapanTaxLaw.TaxFinance

def heiseiToSeireki (heiseiYear : Nat) : Nat := 1988 + heiseiYear

/-- 施行日 = 平成21年4月1日 = 2009-04-01。 -/
def enforcementDate : Nat × Nat × Nat := (heiseiToSeireki 21, 4, 1)

def dateKey (d : Nat × Nat × Nat) : Nat := d.1 * 10000 + d.2.1 * 100 + d.2.2

def enforcementKey : Nat := dateKey enforcementDate

/-- 指定日が施行日以降か。 -/
def inForce (d : Nat × Nat × Nat) : Bool := dateKey d >= enforcementKey

example : heiseiToSeireki 21 = 2009 := by decide
example : enforcementDate = (2009, 4, 1) := by decide
example : enforcementKey = 20090401 := by decide
example : inForce (2009, 3, 31) = false := by decide
example : inForce (2009, 4, 1) = true := by decide

end JapanTaxLaw.IncomeTaxAmendmentTransitionalCabinetOrderEnforcementDate
