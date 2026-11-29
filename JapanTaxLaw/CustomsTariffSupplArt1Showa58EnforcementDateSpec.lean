import JapanTaxLaw.CustomsTariffSupplArt1Showa58EnforcementDate

/-!
# CustomsTariffSupplArt1Showa58EnforcementDateSpec — 施行日の独立仕様
Sources (pinned): law 143AC0000000054, revision 143AC0000000054_20260601_508AC0000000005.
独立仕様は実装の inForce / dateKey / enforcementKey を参照せず、
原文の元号年（昭和58年）による辞書頁順の日付比較を直接定義する。
-/

namespace JapanTaxLaw.CustomsTariffSupplArt1Showa58EnforcementDate

def specDate : Nat × Nat × Nat := (58, 4, 1)

def specInForce : Nat × Nat × Nat → Bool
  | (y, m, d) => decide (y > 58) || (y == 58 && decide (m > 4)) ||
                 (y == 58 && m == 4 && decide (d >= 1))

example : specInForce (58, 4, 1) = true := by decide
example : specInForce (58, 3, 31) = false := by decide

def agreeCustomsTariffSupplArt1Showa58EnforcementDate : Bool :=
  [(43,1,1),(57,12,31),(58,3,31),(58,4,1),(58,4,2),(59,1,1)].all fun x =>
    match x with
    | (y, m, d) => inForce (showaToSeireki y, m, d) == specInForce (y, m, d)

example : agreeCustomsTariffSupplArt1Showa58EnforcementDate = true := by decide

end JapanTaxLaw.CustomsTariffSupplArt1Showa58EnforcementDate
