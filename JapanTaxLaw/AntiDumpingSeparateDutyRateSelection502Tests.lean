import JapanTaxLaw.AntiDumpingSeparateDutyRateSelection502

/-
# AntiDumpingSeparateDutyRateSelection502 tests

Decidable smoke tests, pinned to law 502CO0000000208 / revision
502CO0000000208_20200917_502CO0000000279.
Boundary inputs: rate selection at 0, 1 and 12/13; treaty present vs absent.
-/

namespace JapanTaxLaw.AntiDumpingSeparateDutyRateSelection502

example : applicableRate 0 none = 0 := by decide
example : applicableRate 1 none = 1 := by decide
example : applicableRate 12 (some 13) = 13 := by decide
example : applicableRate 372 (some 0) = 0 := by decide
example : dutyCount none = 2 := by decide
example : dutyCount (some 5) = 2 := by decide
example : separateDuties = true := by decide

end JapanTaxLaw.AntiDumpingSeparateDutyRateSelection502
