import JapanTaxLaw.CustomsTariffSupplArt1Showa56EnforcementDate

/-!
# CustomsTariffSupplArt1Showa56EnforcementDateSpec — 施行日の独立仕様
Sources (pinned): law 143AC0000000054, revision 143AC0000000054_20260601_508AC0000000005.
独立仕様は実装の inForce / dateKey / enforcementKey を参照せず、
原文の元号年（昭和56年）による辞書頁順の日付比較を直接定義する。
-/

namespace JapanTaxLaw.CustomsTariffSupplArt1Showa56EnforcementDate

def specDate : Nat × Nat × Nat := (56, 4, 1)

def specInForce : Nat × Nat × Nat → Bool
  | (y, m, d) => decide (y > 56) || (y == 56 && decide (m > 4)) ||
                 (y == 56 && m == 4 && decide (d >= 1))

example : specInForce (56, 4, 1) = true := by decide
example : specInForce (56, 3, 31) = false := by decide

def agreeCustomsTariffSupplArt1Showa56EnforcementDate : Bool :=
  [(43,1,1),(55,12,31),(56,3,31),(56,4,1),(56,4,2),(57,1,1)].all fun x =>
    match x with
    | (y, m, d) => inForce (showaToSeireki y, m, d) == specInForce (y, m, d)

example : agreeCustomsTariffSupplArt1Showa56EnforcementDate = true := by decide

end JapanTaxLaw.CustomsTariffSupplArt1Showa56EnforcementDate
