import JapanTaxLaw.InheritanceTreatyPurposeAnchorsSpec

/-! Kernel-checked tests for the textual purpose anchors in 相続税法特例等法 第一条. -/

namespace JapanTaxLaw.InheritanceTreatyPurposeAnchors

example : statedPurposeAnchors.length = 3 := by decide
example : isStatedPurposeAnchor .treatyImplementation = true := rfl
example : isStatedPurposeAnchor .inheritanceTaxActSpecialProvisions = true := rfl
example : isStatedPurposeAnchor .otherNecessaryMatters = true := rfl
example : .treatyImplementation ∈ statedPurposeAnchors := by decide
example (anchor : PurposeAnchor) :
    isStatedPurposeAnchor anchor = true ↔ specIsStatedPurposeAnchor anchor :=
  classifier_agrees_with_spec anchor
example (anchor : PurposeAnchor) :
    anchor ∈ statedPurposeAnchors ↔ specIsStatedPurposeAnchor anchor :=
  inventory_agrees_with_spec anchor

end JapanTaxLaw.InheritanceTreatyPurposeAnchors
