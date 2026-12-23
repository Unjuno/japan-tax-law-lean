import JapanTaxLaw.TaxFinance

/-!
# EprocCustomsProcedureCabinetOrderEnforcementDate — 電子情報処理組織による税関手続の特例等に関する法律の一部を改正する法律の施行に伴う関係政令の整備及び経過措置に関する政令 施行日（附則 art.1）bounded L4 モデル

Sources (pinned):
  Law id: 420CO0000000210
  Revision: 420CO0000000210_20081001_000000000000000
  Raw snapshot: data/raw/420CO0000000210_20081001_000000000000000.law.json
  附則 Article 1 (施行期日). Needles contain no U+3000.

原文逐語（附則）:
  「第一条 この政令は、平成二十年十月一日から施行する。」

Computation（原文逐語から導出、施行日の算定のみ）:
  平成 20 年 = 1988 + 20 = 2008（平成元年 = 1989、1989+20-1=2008）
  enforcementDate = (2008, 10, 1)
  inForce(d) = dateKey(d) >= 20081001

Scope / NOT MODELLED:
  - 同条のただし書（第十三条の規定は公布の日から施行）は NOT MODELLED。inForce は本文の施行日（2008-10-01）のみを表す。
  - 附則の他条（経過措置等）・政令の実体規定（税関手続の電子化に伴う関係政令の整備・経過措置）は NOT MODELLED。
本モデルは法的レビューを提供しない。
-/

namespace JapanTaxLaw.EprocCustomsProcedureCabinetOrderEnforcementDate

open JapanTaxLaw.TaxFinance

def heiseiToSeireki (heiseiYear : Nat) : Nat := 1988 + heiseiYear

/-- 施行日 = 平成20年10月1日 = 2008-10-01。 -/
def enforcementDate : Nat × Nat × Nat := (heiseiToSeireki 20, 10, 1)

def dateKey (d : Nat × Nat × Nat) : Nat := d.1 * 10000 + d.2.1 * 100 + d.2.2

def enforcementKey : Nat := dateKey enforcementDate

/-- 指定日が施行日以降か。 -/
def inForce (d : Nat × Nat × Nat) : Bool := dateKey d >= enforcementKey

example : heiseiToSeireki 20 = 2008 := by decide
example : enforcementDate = (2008, 10, 1) := by decide
example : enforcementKey = 20081001 := by decide
example : inForce (2008, 9, 30) = false := by decide
example : inForce (2008, 10, 1) = true := by decide

end JapanTaxLaw.EprocCustomsProcedureCabinetOrderEnforcementDate
