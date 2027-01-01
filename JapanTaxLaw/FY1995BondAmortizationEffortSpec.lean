/-!
# Independent spec — FY1995BondAmortizationEffort

Normative unit: NORM|d448cdd4cfde55f3f6b9d473d9b4a0cf09e34e51ad0a774cfcfc6f45ac96c1ee.
Law 408AC0000000002, revision 408AC0000000002_19960223_000000000000000.
Raw SHA-256: 3ff89a7a62e99caa577bf83a447ae1836cdbbcfc778caf6686316921fef52a5f.
-/

namespace JapanTaxLaw.FY1995BondAmortizationEffortSpec

/-- Scope predicate for the endeavor duty, distinct from performance or outcome. -/
def specEndeavorDutyApplies (issuedUnderArticleOne : Bool) : Bool :=
  match issuedUnderArticleOne with
  | true => true
  | false => false

theorem eligible_bond : specEndeavorDutyApplies true = true := rfl
theorem unrelated_bond : specEndeavorDutyApplies false = false := rfl

end JapanTaxLaw.FY1995BondAmortizationEffortSpec
