import JapanTaxLaw.TaxFinance

/-!
# WaterSourceRegionFixedAssetTaxEnforcementDate — 水源地域対策特別措置法第十三条の固定資産税の不均一課税に伴う措置が適用される場合等を定める省令 施行日（附則 art.1）bounded L4 モデル

Sources (pinned):
  Law id: 407M50000008013
  Revision: 407M50000008013_20190401_431M60000008044
  Raw snapshot: data/raw/407M50000008013_20190401_431M60000008044.law.json
  附則 Article 1 (施行期日). Needles contain no U+3000.

原文逐語（附則）:
  「第一条 この省令は、平成二十九年四月一日から施行する。」

Computation（原文逐語から導出、施行日の算定のみ）:
  平成 29 年 = 1988 + 29 = 2017（平成元年 = 1989、1989+29-1=2017）
  enforcementDate = (2017, 4, 1)
  inForce(d) = dateKey(d) >= 20170401

Scope / NOT MODELLED:
  - 附則の他条（経過措置等）・省令の実体規定（固定資産税の不均一課税の適用要件等）は NOT MODELLED。
本モデルは法的レビューを提供しない。
-/

namespace JapanTaxLaw.WaterSourceRegionFixedAssetTaxEnforcementDate

open JapanTaxLaw.TaxFinance

def heiseiToSeireki (heiseiYear : Nat) : Nat := 1988 + heiseiYear

/-- 施行日 = 平成29年4月1日 = 2017-04-01。 -/
def enforcementDate : Nat × Nat × Nat := (heiseiToSeireki 29, 4, 1)

def dateKey (d : Nat × Nat × Nat) : Nat := d.1 * 10000 + d.2.1 * 100 + d.2.2

def enforcementKey : Nat := dateKey enforcementDate

/-- 指定日が施行日以降か。 -/
def inForce (d : Nat × Nat × Nat) : Bool := dateKey d >= enforcementKey

example : heiseiToSeireki 29 = 2017 := by decide
example : enforcementDate = (2017, 4, 1) := by decide
example : enforcementKey = 20170401 := by decide
example : inForce (2017, 3, 31) = false := by decide
example : inForce (2017, 4, 1) = true := by decide

end JapanTaxLaw.WaterSourceRegionFixedAssetTaxEnforcementDate
