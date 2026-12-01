import JapanTaxLaw.CustomsTariffSupplArt1Showa55EnforcementDate

/-!
# CustomsTariffSupplArt1Showa55EnforcementDateSpec — 施行日の独立仕様
Sources (pinned): law 143AC0000000054, revision 143AC0000000054_20260601_508AC0000000005.
独立仕様は実装の inForce / dateKey / enforcementKey を参照せず、
原文の元号年（昭和55年）による辞書頁順の日付比較を直接定義する。
-/

namespace JapanTaxLaw.CustomsTariffSupplArt1Showa55EnforcementDate

def specDate : Nat × Nat × Nat := (55, 4, 1)

def specInForce : Nat × Nat × Nat → Bool
  | (y, m, d) => decide (y > 55) || (y == 55 && decide (m > 4)) ||
                 (y == 55 && m == 4 && decide (d >= 1))

example : specInForce (55, 4, 1) = true := by decide
example : specInForce (55, 3, 31) = false := by decide

def agreeCustomsTariffSupplArt1Showa55EnforcementDate : Bool :=
  [(43,1,1),(54,12,31),(55,3,31),(55,4,1),(55,4,2),(56,1,1)].all fun x =>
    match x with
    | (y, m, d) => inForce (showaToSeireki y, m, d) == specInForce (y, m, d)

example : agreeCustomsTariffSupplArt1Showa55EnforcementDate = true := by decide

end JapanTaxLaw.CustomsTariffSupplArt1Showa55EnforcementDate
