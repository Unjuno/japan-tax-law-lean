import JapanTaxLaw.CustomsTariffArt1SubjectMatter

/-!
# CustomsTariffArt1SubjectMatterSpec — independent spec for 関税定率法 第一条

The implementation uses a Boolean equality classifier. The specification is a
propositional disjunction over the four literal subject labels. It only
expresses membership in the declared anchor type; it does not assert that the
law's full scope consists of these four values.
-/

namespace JapanTaxLaw.CustomsTariffArt1SubjectMatter

/-- Independent proposition for the four textual anchor labels. -/
def specIsStatedAnchor (subject : SubjectAnchor) : Prop :=
  subject = .tariffRate ∨ subject = .taxBase ∨
    subject = .reliefOrReduction ∨ subject = .otherCustomsSystem

theorem classifier_agrees_with_spec (subject : SubjectAnchor) :
    isStatedAnchor subject = true ↔ specIsStatedAnchor subject := by
  cases subject <;> simp [isStatedAnchor, specIsStatedAnchor]

/-- Every member of the literal inventory satisfies the independent proposition. -/
theorem inventory_agrees_with_spec (subject : SubjectAnchor) :
    subject ∈ statedAnchors ↔ specIsStatedAnchor subject := by
  cases subject <;> simp [statedAnchors, specIsStatedAnchor]

end JapanTaxLaw.CustomsTariffArt1SubjectMatter
