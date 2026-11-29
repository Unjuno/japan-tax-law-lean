import JapanTaxLaw.EpaTariffQuotaCertificateEnforcementDate

/-!
# EpaTariffQuotaCertificateEnforcementDate spec — 施行日の独立定式
Sources (pinned): law 417M60000400008, revision 417M60000400008_20220523_504M60000400049.
-/

namespace JapanTaxLaw.EpaTariffQuotaCertificateEnforcementDate

def specDate : Nat × Nat × Nat := (2012, 2, 27)
def specInForce (d : Nat × Nat × Nat) : Bool :=
  decide (d.1 > 2012) || (d.1 == 2012 && decide (d.2.1 > 2)) ||
  (d.1 == 2012 && d.2.1 == 2 && decide (d.2.2 >= 27))

example : specInForce (2012, 2, 27) = true := by decide
example : specInForce (2012, 2, 26) = false := by decide

def agreeEpaTariffQuotaCertificateEnforcementDate : Bool :=
  [(1990,1,1),(2012,2,26),(2012,2,27),(2012,2,28),(2015,1,1)].all fun d => inForce d == specInForce d

example : agreeEpaTariffQuotaCertificateEnforcementDate = true := by decide

end JapanTaxLaw.EpaTariffQuotaCertificateEnforcementDate
