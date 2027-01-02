import JapanTaxLaw.CustomsBenefitOrderSupplementaryArt1EffectiveDateSpec

namespace JapanTaxLaw.CustomsBenefitOrderSupplementaryArt1EffectiveDate

theorem implementation_agrees_with_spec
    (amendingActDate : AmendmentActEffectiveDate) :
    benefitOrderCommencementDate amendingActDate =
      specBenefitOrderCommencementDate amendingActDate := by
  rfl

example : benefitOrderCommencementDate "amendment-date-alpha" = "amendment-date-alpha" := rfl
example : benefitOrderCommencementDate "amendment-date-omega" = "amendment-date-omega" := rfl
example : benefitOrderCommencementDate "act-date-alpha" = "act-date-alpha" := rfl
example : benefitOrderCommencementDate "act-date-omega" = "act-date-omega" := rfl
example : benefitOrderCommencementDate "" = "" := rfl
example (day : AmendmentActEffectiveDate) : benefitOrderCommencementDate day = day := rfl
example (day : AmendmentActEffectiveDate) :
    benefitOrderCommencementDate day = specBenefitOrderCommencementDate day := rfl

end JapanTaxLaw.CustomsBenefitOrderSupplementaryArt1EffectiveDate
