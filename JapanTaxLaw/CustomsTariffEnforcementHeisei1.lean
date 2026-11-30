import JapanTaxLaw.TaxFinance

/-!
# CustomsTariffEnforcementHeisei1 — 関税定率法 附則 art.1 (平成元年四月一日施行)

Pinned source:
  Law id: 143AC0000000054
  Revision: 143AC0000000054_20260601_508AC0000000005
  Enforcement snapshot: 2026-06-01

Normative unit: NORM|c1eba0f628630c68c7f8946b94e9d3f7072b2686ad40ae64ab46e7bd1da7af6c
Source path: LawBody[48]/SupplProvision/SupplProvision[1]/Article:1/Article#1/Paragraph#1/ParagraphSentence/Sentence#1
Verbatim unit: 「この法律は、平成元年四月一日から施行する。」

Reading (verbatim): 平成元年 = 1989 (Heisei 1 = 1988 + 1); 四月 = month 4;
一日 = day 1. A date (year, month, day) is in force from 1989-04-01 onward.

Scope: only the enforcement-date comparison and the era conversion for Heisei 1.
All other supplementary provisions and the tariff schedule are NOT MODELLED.
One computable slice, not an article- or law-level completion claim.
-/

namespace JapanTaxLaw.CustomsTariffEnforcementHeisei1

/-- 平成 n 年を西暦年に変換 (平成元年 = 1989). -/
def heiseiToSeireki (heiseiYear : Nat) : Nat := 1988 + heiseiYear

/-- 施行日 1989-04-01 を日付キーに変換. -/
def dateKey (year month day : Nat) : Nat :=
  year * 10000 + month * 100 + day

/-- 施行日キー. -/
def enforcementKey : Nat := dateKey (heiseiToSeireki 1) 4 1

/-- 施行日以降か (境界 1989-04-01 を含む). -/
def inForce (year month day : Nat) : Bool :=
  dateKey year month day >= enforcementKey

example : heiseiToSeireki 1 = 1989 := by decide
example : enforcementKey = 19890401 := by decide
example : inForce 1988 12 31 = false := by decide
example : inForce 1989 3 31 = false := by decide
example : inForce 1989 4 1 = true := by decide
example : inForce 1989 4 2 = true := by decide
example : inForce 1990 1 1 = true := by decide

end JapanTaxLaw.CustomsTariffEnforcementHeisei1
