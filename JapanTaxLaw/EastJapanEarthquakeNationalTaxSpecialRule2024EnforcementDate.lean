import JapanTaxLaw.TaxFinance

/-!
# EastJapanEarthquakeNationalTaxSpecialRule2024EnforcementDate — 東日本大震災の被災者等に係る国税関係法律の臨時特例に関する法律施行規則 施行日（附則 art.1）bounded L4 モデル

Sources (pinned):
  Law id: 423M60000040020
  Revision: 423M60000040020_20260414_508M60000040039
  Raw snapshot: data/raw/423M60000040020_20260414_508M60000040039.law.json
  附則 Article 1 (施行期日). Needles contain no U+3000.

原文逐語（附則）:
  「第一条 この省令は、令和六年四月一日から施行する。」

Computation（原文逐語から導出、施行日の算定のみ）:
  令和 6 年 = 2018 + 6 = 2024（令和元年 = 2019、2019+6-1=2024）
  enforcementDate = (2024, 4, 1)
  inForce(d) = dateKey(d) >= 20240401

Scope / NOT MODELLED:
  - 附則の他条（経過措置等）・省令の実体規定（東日本大震災の被災者等に係る国税の減免・徴収猶予等）は NOT MODELLED。
本モデルは法的レビューを提供しない。
-/

namespace JapanTaxLaw.EastJapanEarthquakeNationalTaxSpecialRule2024EnforcementDate

open JapanTaxLaw.TaxFinance

def reiwaToSeireki (reiwaYear : Nat) : Nat := 2018 + reiwaYear

/-- 施行日 = 令和6年4月1日 = 2024-04-01。 -/
def enforcementDate : Nat × Nat × Nat := (reiwaToSeireki 6, 4, 1)

def dateKey (d : Nat × Nat × Nat) : Nat := d.1 * 10000 + d.2.1 * 100 + d.2.2

def enforcementKey : Nat := dateKey enforcementDate

/-- 指定日が施行日以降か。 -/
def inForce (d : Nat × Nat × Nat) : Bool := dateKey d >= enforcementKey

example : reiwaToSeireki 6 = 2024 := by decide
example : enforcementDate = (2024, 4, 1) := by decide
example : enforcementKey = 20240401 := by decide
example : inForce (2024, 3, 31) = false := by decide
example : inForce (2024, 4, 1) = true := by decide

end JapanTaxLaw.EastJapanEarthquakeNationalTaxSpecialRule2024EnforcementDate
