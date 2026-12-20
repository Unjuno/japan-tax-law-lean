import JapanTaxLaw.TaxFinance

/-!
# NuclearPowerSiteLocalTaxUnevenRule2025EnforcementDate — 原子力発電施設等立地地域の振興に関する特別措置法第十条の地方税の不均一課税に伴う措置が適用される場合等を定める省令 施行日（附則 art.1）bounded L4 モデル

Sources (pinned):
  Law id: 413M60000008054
  Revision: 413M60000008054_20250401_507M60000008028
  Raw snapshot: data/raw/413M60000008054_20250401_507M60000008028.law.json
  附則 Article 1 (施行期日). Needles contain no U+3000.

原文逐語（附則）:
  「第一条 この省令は、令和七年四月一日から施行する。」

Computation（原文逐語から導出、施行日の算定のみ）:
  令和 7 年 = 2018 + 7 = 2025（令和元年 = 2019、2019+7-1=2025）
  enforcementDate = (2025, 4, 1)
  inForce(d) = dateKey(d) >= 20250401

Scope / NOT MODELLED:
  - 附則の他条（経過措置等）・省令の実体規定（地方税の不均一課税に伴う措置の適用要件等）は NOT MODELLED。
本モデルは法的レビューを提供しない。
-/

namespace JapanTaxLaw.NuclearPowerSiteLocalTaxUnevenRule2025EnforcementDate

open JapanTaxLaw.TaxFinance

def reiwaToSeireki (reiwaYear : Nat) : Nat := 2018 + reiwaYear

/-- 施行日 = 令和7年4月1日 = 2025-04-01。 -/
def enforcementDate : Nat × Nat × Nat := (reiwaToSeireki 7, 4, 1)

def dateKey (d : Nat × Nat × Nat) : Nat := d.1 * 10000 + d.2.1 * 100 + d.2.2

def enforcementKey : Nat := dateKey enforcementDate

/-- 指定日が施行日以降か。 -/
def inForce (d : Nat × Nat × Nat) : Bool := dateKey d >= enforcementKey

example : reiwaToSeireki 7 = 2025 := by decide
example : enforcementDate = (2025, 4, 1) := by decide
example : enforcementKey = 20250401 := by decide
example : inForce (2025, 3, 31) = false := by decide
example : inForce (2025, 4, 1) = true := by decide

end JapanTaxLaw.NuclearPowerSiteLocalTaxUnevenRule2025EnforcementDate
