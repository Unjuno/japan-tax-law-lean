import JapanTaxLaw.GiftLand3000sqm

/-! Independent square-metre spec: the complementary `¬ areaSqM < 3000` form. -/

namespace JapanTaxLaw.GiftLand3000sqmSpec

def specWithin (areaSqM : Rat) : Bool :=
  decide (¬ areaSqM < 3000)

def agree (areaSqM : Rat) : Prop :=
  specWithin areaSqM = JapanTaxLaw.GiftLand3000sqm.hasGiftLandAtLeast3000SqM areaSqM

theorem agree_thm (areaSqM : Rat) : agree areaSqM := by
  unfold agree specWithin JapanTaxLaw.GiftLand3000sqm.hasGiftLandAtLeast3000SqM
  unfold JapanTaxLaw.GiftLand3000sqm.giftLandFloorSqM
  simp [Rat.not_lt]

end JapanTaxLaw.GiftLand3000sqmSpec
