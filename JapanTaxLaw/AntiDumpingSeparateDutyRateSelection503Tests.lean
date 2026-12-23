import JapanTaxLaw.AntiDumpingSeparateDutyRateSelection503

/-
# AntiDumpingSeparateDutyRateSelection503 tests

Decidable smoke tests, pinned to law 503CO0000000065 / revision
503CO0000000065_20260709_508CO0000000223.
Boundary inputs: zero (0), small inputs (1 and 12/13), and saturation
(treaty rate 0 overriding a large schedule rate, and a large schedule rate).
-/

namespace JapanTaxLaw.AntiDumpingSeparateDutyRateSelection503

example : applicableRate 0 none = 0 := by decide
example : applicableRate 1 none = 1 := by decide
example : applicableRate 12 (some 13) = 13 := by decide
example : applicableRate 372 (some 0) = 0 := by decide
example : applicableRate 999999 none = 999999 := by decide
example : dutyCount none = 2 := by decide
example : dutyCount (some 5) = 2 := by decide
example : separateDuties = true := by decide

end JapanTaxLaw.AntiDumpingSeparateDutyRateSelection503
