import JapanTaxLaw.TaxFinance

/-!
# TaxTreatyImplementationSpecialActShowa63EnforcementDate — 租税条約等の実施に伴う所得税法、法人税法及び地方税法の特例等に関する法律 施行日（附則 art.1）bounded L4 モデル

Sources (pinned):
  Law id: 344AC0000000046
  Revision: 344AC0000000046_20260521_508AC0000000012
  Raw snapshot: data/raw/344AC0000000046_20260521_508AC0000000012.law.json
  附則 Article 1 (施行期日). Needles contain no U+3000.

原文逐語（附則）:
  「第一条 この法律は、昭和六十三年四月一日から施行する。」

Computation（原文逐語から導出、施行日の算定のみ）:
  昭和 63 年 = 1925 + 63 = 1988（昭和元年 = 1926、1926+63-1=1988）
  enforcementDate = (1988, 4, 1)
  inForce(d) = dateKey(d) >= 19880401

Scope / NOT MODELLED:
  - 附則の他条（経過措置等）・法律の実体規定（所得税法・法人税法・地方税法の特例等）は NOT MODELLED。
本モデルは法的レビューを提供しない。
-/

namespace JapanTaxLaw.TaxTreatyImplementationSpecialActShowa63EnforcementDate

open JapanTaxLaw.TaxFinance

def showaToSeireki (showaYear : Nat) : Nat := 1925 + showaYear

/-- 施行日 = 昭和63年4月1日 = 1988-04-01。 -/
def enforcementDate : Nat × Nat × Nat := (showaToSeireki 63, 4, 1)

def dateKey (d : Nat × Nat × Nat) : Nat := d.1 * 10000 + d.2.1 * 100 + d.2.2

def enforcementKey : Nat := dateKey enforcementDate

/-- 指定日が施行日以降か。 -/
def inForce (d : Nat × Nat × Nat) : Bool := dateKey d >= enforcementKey

example : showaToSeireki 63 = 1988 := by decide
example : enforcementDate = (1988, 4, 1) := by decide
example : enforcementKey = 19880401 := by decide
example : inForce (1988, 3, 31) = false := by decide
example : inForce (1988, 4, 1) = true := by decide

end JapanTaxLaw.TaxTreatyImplementationSpecialActShowa63EnforcementDate
