import JapanTaxLaw.AviationFuelGrantHalfFloor
import JapanTaxLaw.AviationFuelGrantHalfFloorSpec

/-
# AviationFuelGrantHalfFloorTests — 航空機燃料譲与税法施行規則 1(2) の kernel-decided 検証

Pinned: law 347M50000008026 / revision 347M50000008026_20250905_507M60000008091.
Coverage: 二=2, below/at/above floor, odd total, zero input, impl/spec agreement.
-/

namespace JapanTaxLaw.AviationFuelGrantHalfFloor

example : halfDenominator = 2 := by decide

-- 二分の一の下限
example : allocation 4 10 = 5 := by decide
example : allocation 5 10 = 5 := by decide
example : allocation 6 10 = 6 := by decide
example : allocation 5 11 = 5 := by decide
example : allocation 6 11 = 6 := by decide
example : allocation 0 10 = 5 := by decide

-- impl / 独立仕様の一致
example : halfDenominator = specDen := by decide
example : allocation 4 10 = specFloor 4 10 := by decide
example : allocation 5 10 = specFloor 5 10 := by decide
example : allocation 6 10 = specFloor 6 10 := by decide
example : allocation 5 11 = specFloor 5 11 := by decide
example : allocation 6 11 = specFloor 6 11 := by decide
example : allocation 0 10 = specFloor 0 10 := by decide

end JapanTaxLaw.AviationFuelGrantHalfFloor
