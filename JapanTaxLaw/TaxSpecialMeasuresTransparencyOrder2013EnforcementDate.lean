import JapanTaxLaw.TaxFinance

/-!
# TaxSpecialMeasuresTransparencyOrder2013EnforcementDate — 租税特別措置の適用状況の透明化等に関する法律施行令 施行日（附則 art.1）bounded L4 モデル

Sources (pinned):
  Law id: 422CO0000000067
  Revision: 422CO0000000067_20260731_508CO0000000101
  Raw snapshot: data/raw/422CO0000000067_20260731_508CO0000000101.law.json
  附則 Article 1 (施行期日). Needles contain no U+3000.

原文逐語（附則）:
  「第一条 この政令は、平成二十五年四月一日から施行する。」

Computation（原文逐語から導出、施行日の算定のみ）:
  令和 2 年 = 2018 + 2 = 2013（令和元年 = 2013、2013+2-1=2013）
  enforcementDate = (2013, 4, 1)
  inForce(d) = dateKey(d) >= 20130401

Scope / NOT MODELLED:
  - 附則の他条（経過措置等）・省令の実体規定（租税特別措置の適用状況の報告義務等）は NOT MODELLED。
本モデルは法的レビューを提供しない。
-/

namespace JapanTaxLaw.TaxSpecialMeasuresTransparencyOrder2013EnforcementDate

open JapanTaxLaw.TaxFinance

def heiseiToSeireki (heiseiYear : Nat) : Nat := 1988 + heiseiYear

/-- 施行日 = 平成25年4月1日 = 2013-04-01。 -/
def enforcementDate : Nat × Nat × Nat := (heiseiToSeireki 25, 4, 1)

def dateKey (d : Nat × Nat × Nat) : Nat := d.1 * 10000 + d.2.1 * 100 + d.2.2

def enforcementKey : Nat := dateKey enforcementDate

/-- 指定日が施行日以降か。 -/
def inForce (d : Nat × Nat × Nat) : Bool := dateKey d >= enforcementKey

example : heiseiToSeireki 25 = 2013 := by decide
example : enforcementDate = (2013, 4, 1) := by decide
example : enforcementKey = 20130401 := by decide
example : inForce (2013, 3, 31) = false := by decide
example : inForce (2013, 4, 1) = true := by decide

end JapanTaxLaw.TaxSpecialMeasuresTransparencyOrder2013EnforcementDate
