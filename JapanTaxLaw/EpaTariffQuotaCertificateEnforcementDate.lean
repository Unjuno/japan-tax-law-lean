import JapanTaxLaw.TaxFinance

/-!
# EpaTariffQuotaCertificateEnforcementDate — 経済連携協定に基づく経済産業省の所掌事務に係る物資の関税割当制度に関する省令 施行日（附則 art.1）bounded L4 モデル

Sources (pinned):
  Law id: 417M60000400008
  Revision: 417M60000400008_20220523_504M60000400049
  Raw snapshot: data/raw/417M60000400008_20220523_504M60000400049.law.json
  附則 Article 1 (施行期日). Needles contain no U+3000.

原文逐語（附則）:
  「第一条 この省令は、平成二十四年二月二十七日から施行する。」

Computation（原文逐語から導出、施行日の算定のみ）:
  平成 24 年 = 1988 + 24 = 2012（平成元年 = 1989、1989+24-1=2012）
  enforcementDate = (2012, 2, 27)
  inForce(d) = dateKey(d) >= 20120227

Scope / NOT MODELLED:
  - 附則の他条（経過措置等）・省令の実体規定（関税割当証明書の適用要件等）は NOT MODELLED。
本モデルは法的レビューを提供しない。
-/

namespace JapanTaxLaw.EpaTariffQuotaCertificateEnforcementDate

open JapanTaxLaw.TaxFinance

def heiseiToSeireki (heiseiYear : Nat) : Nat := 1988 + heiseiYear

/-- 施行日 = 平成24年2月27日 = 2012-02-27。 -/
def enforcementDate : Nat × Nat × Nat := (heiseiToSeireki 24, 2, 27)

def dateKey (d : Nat × Nat × Nat) : Nat := d.1 * 10000 + d.2.1 * 100 + d.2.2

def enforcementKey : Nat := dateKey enforcementDate

/-- 指定日が施行日以降か。 -/
def inForce (d : Nat × Nat × Nat) : Bool := dateKey d >= enforcementKey

example : heiseiToSeireki 24 = 2012 := by decide
example : enforcementDate = (2012, 2, 27) := by decide
example : enforcementKey = 20120227 := by decide
example : inForce (2012, 2, 26) = false := by decide
example : inForce (2012, 2, 27) = true := by decide

end JapanTaxLaw.EpaTariffQuotaCertificateEnforcementDate
