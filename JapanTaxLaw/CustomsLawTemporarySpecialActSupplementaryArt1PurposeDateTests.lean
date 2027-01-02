import JapanTaxLaw.CustomsLawTemporarySpecialActSupplementaryArt1PurposeDateSpec

/-! Kernel-checked boundary and correspondence examples for the exact clause slice. -/

namespace JapanTaxLaw.CustomsLawTemporarySpecialActSupplementaryArt1PurposeDate

theorem implementation_agrees_with_spec
    (listedAmendment : Bool) (dateToken : DesignatedDateToken) :
    clauseAssignedCommencementDate listedAmendment dateToken =
      specAssignedCommencementDate listedAmendment dateToken := by
  cases listedAmendment <;> rfl

example : clauseAssignedCommencementDate true "delegated-date-A" = some "delegated-date-A" := rfl
example : clauseAssignedCommencementDate false "delegated-date-A" = none := rfl
example : clauseAssignedCommencementDate true "delegated-date-B" = some "delegated-date-B" := rfl
example : clauseAssignedCommencementDate false "delegated-date-B" = none := rfl
example : clauseAssignedCommencementDate true "" = some "" := rfl
example (dateToken : DesignatedDateToken) :
    clauseAssignedCommencementDate true dateToken = some dateToken := rfl
example (listedAmendment : Bool) (dateToken : DesignatedDateToken) :
    clauseAssignedCommencementDate listedAmendment dateToken =
      specAssignedCommencementDate listedAmendment dateToken :=
  implementation_agrees_with_spec listedAmendment dateToken

end JapanTaxLaw.CustomsLawTemporarySpecialActSupplementaryArt1PurposeDate
