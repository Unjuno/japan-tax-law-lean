import JapanTaxLaw.TaxFinance

/-!
# TaxTreatyImplementationSpecialActShowa62EnforcementDate — 租税条約等の実施に伴う所得税法、法人税法及び地方税法の特例等に関する法律 施行日（附則 art.1）bounded L4 モデル

Sources (pinned):
  Law id: 344AC0000000046
  Revision: 344AC0000000046_20260521_508AC0000000012
  Raw snapshot: data/raw/344AC0000000046_20260521_508AC0000000012.law.json
  附則 Article 1 (施行期日). Needles contain no U+3000.

原文逐語（附則）:
  「第一条 この法律は、昭和六十二年十月一日から施行する。」

Computation（原文逐語から導出、施行日の算定のみ）:
  昭和 62 年 = 1925 + 62 = 1987（昭和元年 = 1926、1926+62-1=1987）
  enforcementDate = (1987, 10, 1)
  inForce(d) = dateKey(d) >= 19871001

Scope / NOT MODELLED:
  - 同条のただし書（各号に定める別施行日、例: 昭和63年4月1日）は NOT MODELLED。inForce は本文の施行日（1987-10-01）のみを表す。
  - 附則の他条（経過措置等）・法律の実体規定（所得税法・法人税法・地方税法の特例等）は NOT MODELLED。
本モデルは法的レビューを提供しない。
-/

namespace JapanTaxLaw.TaxTreatyImplementationSpecialActShowa62EnforcementDate

open JapanTaxLaw.TaxFinance

def showaToSeireki (showaYear : Nat) : Nat := 1925 + showaYear

/-- 施行日 = 昭和62年10月1日 = 1987-10-01。 -/
def enforcementDate : Nat × Nat × Nat := (showaToSeireki 62, 10, 1)

def dateKey (d : Nat × Nat × Nat) : Nat := d.1 * 10000 + d.2.1 * 100 + d.2.2

def enforcementKey : Nat := dateKey enforcementDate

/-- 指定日が施行日以降か。 -/
def inForce (d : Nat × Nat × Nat) : Bool := dateKey d >= enforcementKey

example : showaToSeireki 62 = 1987 := by decide
example : enforcementDate = (1987, 10, 1) := by decide
example : enforcementKey = 19871001 := by decide
example : inForce (1987, 9, 30) = false := by decide
example : inForce (1987, 10, 1) = true := by decide

end JapanTaxLaw.TaxTreatyImplementationSpecialActShowa62EnforcementDate
