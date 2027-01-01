import JapanTaxLaw.VehicleWeightSelection

namespace JapanTaxLaw.VehicleWeightSelectionSpec

/-- 独立定義: 最大値選択（impl を参照しない） -/
def specSelectHeaviest (weights : List Nat) : Nat :=
  match weights with
  | [] => 0
  | x :: xs => xs.foldl Nat.max x

def specHasMultiple (weights : List Nat) : Bool :=
  weights.length >= 2

def specCountWeights (weights : List Nat) : Nat := weights.length

-- agreement theorems (bodies may reference impl)
theorem specSelectHeaviest_agrees (weights : List Nat) :
    specSelectHeaviest weights = JapanTaxLaw.VehicleWeightSelection.selectHeaviest weights := by
  cases weights <;> simp [specSelectHeaviest, JapanTaxLaw.VehicleWeightSelection.selectHeaviest]

theorem specHasMultiple_agrees (weights : List Nat) :
    specHasMultiple weights = JapanTaxLaw.VehicleWeightSelection.hasMultiple weights := by
  simp [specHasMultiple, JapanTaxLaw.VehicleWeightSelection.hasMultiple]

theorem specCountWeights_agrees (weights : List Nat) :
    specCountWeights weights = JapanTaxLaw.VehicleWeightSelection.countWeights weights := by
  simp [specCountWeights, JapanTaxLaw.VehicleWeightSelection.countWeights]

end JapanTaxLaw.VehicleWeightSelectionSpec
