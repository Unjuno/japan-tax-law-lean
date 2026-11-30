import JapanTaxLaw.CustomsTariffEnforcementHeisei1

/-!
# CustomsTariffEnforcementHeisei1Spec — independent typed specification

Pinned source identical to the implementation module (関税定率法 附則 art.1).
The month 「四」 is restated as a plain `Nat` literal read independently from the
verbatim text. Rather than reusing the implementation's date-key arithmetic,
the specification compares (year, month, day) component-wise against a
caller-supplied base year; this is an independent formulation of the same
inclusive enforcement boundary.
-/

namespace JapanTaxLaw.CustomsTariffEnforcementHeisei1

/-- Independent restatement of 「四」 (month). -/
def specMonth : Nat := 4

/-- Component-wise comparison against base year and 四月一日. -/
def specInForce (baseYear year month day : Nat) : Bool :=
  if year < baseYear then false
  else if baseYear < year then true
  else if month < specMonth then false
  else if specMonth < month then true
  else day >= 1

example : specMonth = 4 := by decide
example : specInForce 1989 1988 12 31 = false := by decide
example : specInForce 1989 1989 3 31 = false := by decide
example : specInForce 1989 1989 4 1 = true := by decide
example : specInForce 1989 1989 4 2 = true := by decide

/-- Kernel-decided agreement on an enumerated grid (finite, not universal). -/
def agreeCustomsTariffEnforcementHeisei1 : Bool :=
  let dates := [(1988, 12, 31), (1989, 3, 31), (1989, 4, 1),
                (1989, 4, 2), (1990, 1, 1)]
  dates.all fun d => inForce d.1 d.2.1 d.2.2 == specInForce 1989 d.1 d.2.1 d.2.2

example : agreeCustomsTariffEnforcementHeisei1 = true := by decide

end JapanTaxLaw.CustomsTariffEnforcementHeisei1
