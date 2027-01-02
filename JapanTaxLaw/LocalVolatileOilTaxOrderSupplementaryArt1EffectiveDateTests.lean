import JapanTaxLaw.LocalVolatileOilTaxOrderSupplementaryArt1EffectiveDateSpec

namespace JapanTaxLaw.LocalVolatileOilTaxOrderSupplementaryArt1EffectiveDate

theorem implementation_agrees_with_spec
    (referencedActDate : ReferencedActEffectiveDate) :
    orderCommencementDate referencedActDate =
      specOrderCommencementDate referencedActDate := by
  rfl

example : orderCommencementDate "1959-04-01" = "1959-04-01" := rfl
example : orderCommencementDate "1962-04-02" = "1962-04-02" := rfl
example : orderCommencementDate "act-date-alpha" = "act-date-alpha" := rfl
example : orderCommencementDate "act-date-omega" = "act-date-omega" := rfl
example : orderCommencementDate "" = "" := rfl
example (day : ReferencedActEffectiveDate) : orderCommencementDate day = day := rfl
example (day : ReferencedActEffectiveDate) :
    orderCommencementDate day = specOrderCommencementDate day := rfl

end JapanTaxLaw.LocalVolatileOilTaxOrderSupplementaryArt1EffectiveDate
