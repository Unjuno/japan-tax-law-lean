import JapanTaxLaw.ContractChangeLastIfTwice
import JapanTaxLaw.ContractChangeLastIfTwiceSpec

/-
# ContractChangeLastIfTwiceTests — law 325M50000040017 art.30 の kernel-decided 検証

Pinned: law 325M50000040017 / Article 30.
Coverage: 二=2 threshold, single/two/three/no change selection, impl/spec agreement.
-/

namespace JapanTaxLaw.ContractChangeLastIfTwice

example : changeThreshold = 2 := by decide
example : selectChange [7] = some 7 := by decide
example : selectChange [7, 9] = some 9 := by decide
example : selectChange [7, 9, 11] = some 11 := by decide
example : selectChange [] = none := by decide

example : selectChange [7] = specSelect [7] := by decide
example : selectChange [7, 9] = specSelect [7, 9] := by decide
example : selectChange [7, 9, 11] = specSelect [7, 9, 11] := by decide
example : selectChange [] = specSelect [] := by decide

end JapanTaxLaw.ContractChangeLastIfTwice
