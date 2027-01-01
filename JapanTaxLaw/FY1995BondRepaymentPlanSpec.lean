/-!
# Independent spec — FY1995BondRepaymentPlan

Pinned normative unit: NORM|84c3f772f5456d45c183a655f8f67d00127548877f0f12959491910048d85efa.
Law 408AC0000000002, revision 408AC0000000002_19960223_000000000000000.
Raw SHA-256: 3ff89a7a62e99caa577bf83a447ae1836cdbbcfc778caf6686316921fef52a5f.
-/

namespace JapanTaxLaw.FY1995BondRepaymentPlanSpec

/-- The source duty applies exactly in the stated resolution-seeking circumstance. -/
def specRequiresSubmission (seekingArticleOneResolution : Bool) : Bool :=
  match seekingArticleOneResolution with
  | true => true
  | false => false

theorem false_condition_has_no_duty :
    specRequiresSubmission false = false := rfl

theorem true_condition_has_duty :
    specRequiresSubmission true = true := rfl

end JapanTaxLaw.FY1995BondRepaymentPlanSpec
