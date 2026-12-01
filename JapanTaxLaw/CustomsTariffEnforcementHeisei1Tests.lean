import JapanTaxLaw.CustomsTariffEnforcementHeisei1
import JapanTaxLaw.CustomsTariffEnforcementHeisei1Spec

/-!
# CustomsTariffEnforcementHeisei1Tests — kernel-decided regression checks

関税定率法 附則 art.1: enforcement from 1989-04-01 inclusive. Every assertion is
kernel-decided; the enumerated grid is not presented as a universal proof.
-/

namespace JapanTaxLaw.CustomsTariffEnforcementHeisei1

example : heiseiToSeireki 1 = 1989 := by decide
example : enforcementKey = 19890401 := by decide
example : specMonth = 4 := by decide
example : inForce 1988 12 31 = false := by decide
example : inForce 1989 3 31 = false := by decide
example : inForce 1989 4 1 = true := by decide
example : inForce 1989 4 2 = true := by decide
example : inForce 1990 1 1 = true := by decide
example : specInForce 1989 1989 3 31 = false := by decide
example : specInForce 1989 1989 4 1 = true := by decide
example : 4 - 4 = 0 := by decide
example : agreeCustomsTariffEnforcementHeisei1 = true := by decide

end JapanTaxLaw.CustomsTariffEnforcementHeisei1
