import JapanTaxLaw.TaxFinance

/-!
# MeijiSterlingBondNonTaxableExclusionCabinetOrderEnforcementDate — 明治三十二年発行の英貨公債を償還する等のため発行する外貨公債に関する特別措置法に基づく外貨債の利子の非課税等に関する規定の適用を受けない者の範囲を定める政令 施行日（附則 art.1）bounded L4 モデル

Sources (pinned):
  Law id: 338CO0000000275
  Revision: 338CO0000000275_20171001_429CO0000000106
  Raw snapshot: data/raw/338CO0000000275_20171001_429CO0000000106.law.json
  附則 Article 1 (施行期日). Needles contain no U+3000.

原文逐語（附則）:
  「第一条 この政令は、平成二十七年四月一日から施行する。」

Computation（原文逐語から導出、施行日の算定のみ）:
  平成 27 年 = 1988 + 27 = 2015（平成元年 = 1989、1989+27-1=2015）
  enforcementDate = (2015, 4, 1)
  inForce(d) = dateKey(d) >= 20150401

Scope / NOT MODELLED:
  - 附則の他条（経過措置等）・政令の実体規定（外貨債の利子の非課税等の適用を受けない者の範囲等）は NOT MODELLED。
本モデルは法的レビューを提供しない。
-/

namespace JapanTaxLaw.MeijiSterlingBondNonTaxableExclusionCabinetOrderEnforcementDate

open JapanTaxLaw.TaxFinance

def heiseiToSeireki (heiseiYear : Nat) : Nat := 1988 + heiseiYear

/-- 施行日 = 平成27年4月1日 = 2015-04-01。 -/
def enforcementDate : Nat × Nat × Nat := (heiseiToSeireki 27, 4, 1)

def dateKey (d : Nat × Nat × Nat) : Nat := d.1 * 10000 + d.2.1 * 100 + d.2.2

def enforcementKey : Nat := dateKey enforcementDate

/-- 指定日が施行日以降か。 -/
def inForce (d : Nat × Nat × Nat) : Bool := dateKey d >= enforcementKey

example : heiseiToSeireki 27 = 2015 := by decide
example : enforcementDate = (2015, 4, 1) := by decide
example : enforcementKey = 20150401 := by decide
example : inForce (2015, 3, 31) = false := by decide
example : inForce (2015, 4, 1) = true := by decide

end JapanTaxLaw.MeijiSterlingBondNonTaxableExclusionCabinetOrderEnforcementDate
