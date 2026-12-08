import JapanTaxLaw.TaxFinance

/-!
# PrivateCarTemporaryImportCustomsTreatyEnforcementDate — 自家用自動車の一時輸入に関する通関条約の実施に伴う関税法等の特例に関する法律 施行日（附則 art.1）bounded L4 モデル

Sources (pinned):
  Law id: 339AC0000000101
  Revision: 339AC0000000101_20010106_411AC0000000160
  Raw snapshot: data/raw/339AC0000000101_20010106_411AC0000000160.law.json
  附則 Article 1 (施行期日). Needles contain no U+3000.

原文逐語（附則）:
  「第一条 この法律は、平成三年十月一日から施行する。」

Computation（原文逐語から導出、施行日の算定のみ）:
  平成 3 年 = 1988 + 3 = 1991（平成元年 = 1989、1989+3-1=1991）
  enforcementDate = (1991, 10, 1)
  inForce(d) = dateKey(d) >= 19911001

Scope / NOT MODELLED:
  - 附則の他条（経過措置等）・法律の実体規定（関税法等の特例（自家用自動車の一時輸入））は NOT MODELLED。
本モデルは法的レビューを提供しない。
-/

namespace JapanTaxLaw.PrivateCarTemporaryImportCustomsTreatyEnforcementDate

open JapanTaxLaw.TaxFinance

def heiseiToSeireki (heiseiYear : Nat) : Nat := 1988 + heiseiYear

/-- 施行日 = 平成3年10月1日 = 1991-10-01。 -/
def enforcementDate : Nat × Nat × Nat := (heiseiToSeireki 3, 10, 1)

def dateKey (d : Nat × Nat × Nat) : Nat := d.1 * 10000 + d.2.1 * 100 + d.2.2

def enforcementKey : Nat := dateKey enforcementDate

/-- 指定日が施行日以降か。 -/
def inForce (d : Nat × Nat × Nat) : Bool := dateKey d >= enforcementKey

example : heiseiToSeireki 3 = 1991 := by decide
example : enforcementDate = (1991, 10, 1) := by decide
example : enforcementKey = 19911001 := by decide
example : inForce (1991, 9, 31) = false := by decide
example : inForce (1991, 10, 1) = true := by decide

end JapanTaxLaw.PrivateCarTemporaryImportCustomsTreatyEnforcementDate
