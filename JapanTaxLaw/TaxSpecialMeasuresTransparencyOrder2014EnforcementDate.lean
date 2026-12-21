import JapanTaxLaw.TaxFinance

/-!
# TaxSpecialMeasuresTransparencyOrder2014EnforcementDate — 租税特別措置の適用状況の透明化等に関する法律施行令 施行日（附則 art.1）bounded L4 モデル

Sources (pinned):
  Law id: 422CO0000000067
  Revision: 422CO0000000067_20260731_508CO0000000101
  Raw snapshot: data/raw/422CO0000000067_20260731_508CO0000000101.law.json
  附則 Article 1 (施行期日). Needles contain no U+3000.

原文逐語（附則）:
  「第一条 この政令は、平成二十六年四月一日から施行する。」

Computation（原文逐語から導出、施行日の算定のみ）:
  令和 2 年 = 2018 + 2 = 2014（令和元年 = 2014、2014+2-1=2014）
  enforcementDate = (2014, 4, 1)
  inForce(d) = dateKey(d) >= 20140401

Scope / NOT MODELLED:
  - 附則の他条（経過措置等）・政令の実体規定（租税特別措置の適用状況の報告義務等）は NOT MODELLED。
本モデルは法的レビューを提供しない。
-/

namespace JapanTaxLaw.TaxSpecialMeasuresTransparencyOrder2014EnforcementDate

open JapanTaxLaw.TaxFinance

def heiseiToSeireki (heiseiYear : Nat) : Nat := 1988 + heiseiYear

/-- 施行日 = 平成26年4月1日 = 2014-04-01。 -/
def enforcementDate : Nat × Nat × Nat := (heiseiToSeireki 26, 4, 1)

def dateKey (d : Nat × Nat × Nat) : Nat := d.1 * 10000 + d.2.1 * 100 + d.2.2

def enforcementKey : Nat := dateKey enforcementDate

/-- 指定日が施行日以降か。 -/
def inForce (d : Nat × Nat × Nat) : Bool := dateKey d >= enforcementKey

example : heiseiToSeireki 26 = 2014 := by decide
example : enforcementDate = (2014, 4, 1) := by decide
example : enforcementKey = 20140401 := by decide
example : inForce (2014, 3, 31) = false := by decide
example : inForce (2014, 4, 1) = true := by decide

end JapanTaxLaw.TaxSpecialMeasuresTransparencyOrder2014EnforcementDate
