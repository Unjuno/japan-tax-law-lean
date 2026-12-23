import JapanTaxLaw.AntiDumpingSeparateDutyRateSelection

/-
# AntiDumpingSeparateDutyRateSelection tests

Decidable smoke tests, pinned to law 429CO0000000234 / revision
429CO0000000234_20230204_505CO0000000028.
Boundary inputs: rate selection at 0, 1 and 12/13; treaty present vs absent.
-/

namespace JapanTaxLaw.AntiDumpingSeparateDutyRateSelection

example : applicableRate 0 none = 0 := by decide
example : applicableRate 1 none = 1 := by decide
example : applicableRate 12 (some 13) = 13 := by decide
example : dutyCount none = 2 := by decide
example : dutyCount (some 5) = 2 := by decide
example : separateDuties = true := by decide

end JapanTaxLaw.AntiDumpingSeparateDutyRateSelection
