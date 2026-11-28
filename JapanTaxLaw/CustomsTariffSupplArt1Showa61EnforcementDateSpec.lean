import JapanTaxLaw.CustomsTariffSupplArt1Showa61EnforcementDate

/-!
# CustomsTariffSupplArt1Showa61EnforcementDateSpec — 施行日の独立仕様
Sources (pinned): law 143AC0000000054, revision 143AC0000000054_20260601_508AC0000000005.
独立仕様は実装の inForce / dateKey / enforcementKey を参照せず、
原文の元号年（昭和61年）による辞書頁順の日付比較を直接定義する。
-/

namespace JapanTaxLaw.CustomsTariffSupplArt1Showa61EnforcementDate

def specDate : Nat × Nat × Nat := (61, 4, 1)

def specInForce : Nat × Nat × Nat → Bool
  | (y, m, d) => decide (y > 61) || (y == 61 && decide (m > 4)) ||
                 (y == 61 && m == 4 && decide (d >= 1))

example : specInForce (61, 4, 1) = true := by decide
example : specInForce (60, 3, 31) = false := by decide

def agreeCustomsTariffSupplArt1Showa61EnforcementDate : Bool :=
  [(44,1,1),(59,12,31),(61,3,31),(61,4,1),(61,4,2),(62,1,1)].all fun x =>
    match x with
    | (y, m, d) => inForce (showaToSeireki y, m, d) == specInForce (y, m, d)

example : agreeCustomsTariffSupplArt1Showa61EnforcementDate = true := by decide

end JapanTaxLaw.CustomsTariffSupplArt1Showa61EnforcementDate
