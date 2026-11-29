import JapanTaxLaw.UNForcesFacilityDefinition

/-! # UNForcesFacilityDefinition spec — 独立定式 (law 329AC0000000188 / art.2)

五要素を独立の補助関数に分けて再記述する。実装の識別子は使わない。
数字は構造的な 0/1 のみで、原文にない statutory-looking な数値は導入しない。 -/

namespace JapanTaxLaw.UNForcesFacilityDefinition

def allFive (a b c d e : Bool) : Bool :=
  if a then (if b then (if c then (if d then e else false) else false) else false) else false

def specQualifies (fundedBySending : Bool) (withinUNFacility : Bool)
                   (approved : Bool) (regulated : Bool) (forMembers : Bool) : Bool :=
  allFive fundedBySending withinUNFacility approved regulated forMembers

def specCount (a b c d e : Bool) : Nat :=
  (if e then 1 else 0) + (if d then 1 else 0) + (if c then 1 else 0) +
  (if b then 1 else 0) + (if a then 1 else 0)

theorem spec_agrees (fundedBySending : Bool) (withinUNFacility : Bool)
                    (approved : Bool) (regulated : Bool) (forMembers : Bool) :
    qualifies fundedBySending withinUNFacility approved regulated forMembers =
      specQualifies fundedBySending withinUNFacility approved regulated forMembers := by
  unfold qualifies specQualifies allFive
  cases fundedBySending <;> cases withinUNFacility <;> cases approved <;>
  cases regulated <;> cases forMembers <;> rfl

theorem count_agrees (fundedBySending : Bool) (withinUNFacility : Bool)
                     (approved : Bool) (regulated : Bool) (forMembers : Bool) :
    satisfiedCount fundedBySending withinUNFacility approved regulated forMembers =
      specCount fundedBySending withinUNFacility approved regulated forMembers := by
  unfold satisfiedCount specCount
  cases fundedBySending <;> cases withinUNFacility <;> cases approved <;>
  cases regulated <;> cases forMembers <;> rfl

end JapanTaxLaw.UNForcesFacilityDefinition
