import JapanTaxLaw.CustomsTariffArt1SubjectMatterSpec

/-! Kernel-checked tests for the literal topic anchors in 関税定率法 第一条. -/

namespace JapanTaxLaw.CustomsTariffArt1SubjectMatter

example : statedAnchors.length = 4 := by decide
example : isStatedAnchor .tariffRate = true := rfl
example : isStatedAnchor .taxBase = true := rfl
example : isStatedAnchor .reliefOrReduction = true := rfl
example : isStatedAnchor .otherCustomsSystem = true := rfl
example (subject : SubjectAnchor) :
    isStatedAnchor subject = true ↔ SpecIsStatedAnchor subject :=
  classifier_agrees_with_spec subject
example (subject : SubjectAnchor) :
    subject ∈ statedAnchors ↔ SpecIsStatedAnchor subject :=
  inventory_agrees_with_spec subject

end JapanTaxLaw.CustomsTariffArt1SubjectMatter
