import JapanTaxLaw.AviationFuelGrantHalfFloor

/-
# AviationFuelGrantHalfFloorSpec — 航空機燃料譲与税法施行規則 1(2) の独立定式

Pinned: law 347M50000008026, revision 347M50000008026_20250905_507M60000008091,
Article 1 Paragraph 2; needle 「…延べ重量の二分の一の重量に満たないときは、
同項の規定にかかわらず、…二分の一の重量を…按分延べ重量とする」.

Independent restatement: the allocation is the larger of the default apportioned
weight and half the aggregate; the one-half comparison is cross-multiplied.
Agreement with the implementation is a separate bridge.
-/

namespace JapanTaxLaw.AviationFuelGrantHalfFloor

/-- 独立定式: 二 = 2。 -/
def specDen : Nat := 2

/-- 独立定式: 2*p < T なら T/2、そうでなければ p。 -/
def specFloor (apportioned totalWeight : Nat) : Nat :=
  if specDen * apportioned < totalWeight then totalWeight / specDen
  else apportioned

theorem agreeDen : halfDenominator = specDen := by
  unfold halfDenominator specDen
  rfl

theorem agreeAllocation (apportioned totalWeight : Nat) :
    allocation apportioned totalWeight = specFloor apportioned totalWeight := by
  unfold allocation specFloor
  rw [agreeDen]

example : specFloor 4 10 = 5 := by decide
example : specFloor 6 10 = 6 := by decide

end JapanTaxLaw.AviationFuelGrantHalfFloor
