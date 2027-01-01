import JapanTaxLaw.TaxFinance

/-!
# FY1995BondAmortizationEffort — Article 4 endeavor duty

Pinned source: Law 408AC0000000002.
Revision: 408AC0000000002_19960223_000000000000000
Raw SHA-256: 3ff89a7a62e99caa577bf83a447ae1836cdbbcfc778caf6686316921fef52a5f
Normative unit: NORM|d448cdd4cfde55f3f6b9d473d9b4a0cf09e34e51ad0a774cfcfc6f45ac96c1ee
Source path: LawBody[1]/MainProvision/MainProvision[3]/Article:4/Article#4/Paragraph#1/ParagraphSentence/Sentence
Exact text: 「政府は、第一条の規定により発行した公債については、その速やかな減債に努めるものとする。」

Scope: represent only that the statutory endeavor duty applies to bonds issued under
Article 1. The actual effort, outcome, timing, and legal consequences are not modelled.
Human legal review remains pending.
-/

namespace JapanTaxLaw.FY1995BondAmortizationEffort

/-- The Article 4 endeavor duty attaches to bonds issued under Article 1. -/
def endeavorDutyApplies (issuedUnderArticleOne : Bool) : Bool :=
  issuedUnderArticleOne

theorem eligible_bond_carries_endeavor_duty :
    endeavorDutyApplies true = true := rfl

theorem other_bond_outside_this_scope :
    endeavorDutyApplies false = false := rfl

end JapanTaxLaw.FY1995BondAmortizationEffort
