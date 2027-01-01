import JapanTaxLaw.InheritanceTreatyPurposeAnchors

/-!
# InheritanceTreatyPurposeAnchorsSpec — independent spec for 相続税法特例等法 第一条

The implementation is a Boolean classifier over three literal vocabulary
labels. This specification independently states membership as a proposition;
it does not encode treaty or tax consequences.
-/

namespace JapanTaxLaw.InheritanceTreatyPurposeAnchors

/-- Independent proposition for the three textual purpose anchors. -/
def specIsStatedPurposeAnchor (anchor : PurposeAnchor) : Prop :=
  anchor = .treatyImplementation ∨ anchor = .inheritanceTaxActSpecialProvisions ∨
    anchor = .otherNecessaryMatters

theorem classifier_agrees_with_spec (anchor : PurposeAnchor) :
    isStatedPurposeAnchor anchor = true ↔ specIsStatedPurposeAnchor anchor := by
  cases anchor <;> simp [isStatedPurposeAnchor, specIsStatedPurposeAnchor]

theorem inventory_agrees_with_spec (anchor : PurposeAnchor) :
    anchor ∈ statedPurposeAnchors ↔ specIsStatedPurposeAnchor anchor := by
  cases anchor <;> simp [statedPurposeAnchors, specIsStatedPurposeAnchor]

end JapanTaxLaw.InheritanceTreatyPurposeAnchors
