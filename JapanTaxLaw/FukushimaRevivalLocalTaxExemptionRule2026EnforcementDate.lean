import JapanTaxLaw.TaxFinance

/-!
# FukushimaRevivalLocalTaxExemptionRule2026EnforcementDate — 福島復興再生特別措置法第二十六条等の地方税の課税免除又は不均一課税に伴う措置が適用される場合等を定める省令 施行日（附則 art.1）bounded L4 モデル

Sources (pinned):
  Law id: 425M60000008049
  Revision: 425M60000008049_20260401_508M60000008052
  Raw snapshot: data/raw/425M60000008049_20260401_508M60000008052.law.json
  附則 Article 1 (施行期日). Needles contain no U+3000.

原文逐語（附則）:
  「第一条 この省令は、令和八年四月一日から施行する。」

Computation（原文逐語から導出、施行日の算定のみ）:
  令和 8 年 = 2018 + 8 = 2026（令和元年 = 2019、2019+8-1=2026）
  enforcementDate = (2026, 4, 1)
  inForce(d) = dateKey(d) >= 20260401

Scope / NOT MODELLED:
  - 附則の他条（経過措置等）・省令の実体規定（地方税の課税免除又は不均一課税に伴う措置の適用要件等）は NOT MODELLED。
本モデルは法的レビューを提供しない。
-/

namespace JapanTaxLaw.FukushimaRevivalLocalTaxExemptionRule2026EnforcementDate

open JapanTaxLaw.TaxFinance

def reiwaToSeireki (reiwaYear : Nat) : Nat := 2018 + reiwaYear

/-- 施行日 = 令和8年4月1日 = 2026-04-01。 -/
def enforcementDate : Nat × Nat × Nat := (reiwaToSeireki 8, 4, 1)

def dateKey (d : Nat × Nat × Nat) : Nat := d.1 * 10000 + d.2.1 * 100 + d.2.2

def enforcementKey : Nat := dateKey enforcementDate

/-- 指定日が施行日以降か。 -/
def inForce (d : Nat × Nat × Nat) : Bool := dateKey d >= enforcementKey

example : reiwaToSeireki 8 = 2026 := by decide
example : enforcementDate = (2026, 4, 1) := by decide
example : enforcementKey = 20260401 := by decide
example : inForce (2026, 3, 31) = false := by decide
example : inForce (2026, 4, 1) = true := by decide

end JapanTaxLaw.FukushimaRevivalLocalTaxExemptionRule2026EnforcementDate
