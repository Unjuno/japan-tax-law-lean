import JapanTaxLaw.CustomsLawTemporarySpecialActSupplementaryArt1PurposeDate

/-!
Independent propositional specification of Supplementary Article 1(1)'s
designated-date exception. The enumerated-provision membership and the date
token are supplied facts; neither is inferred here.
-/

namespace JapanTaxLaw.CustomsLawTemporarySpecialActSupplementaryArt1PurposeDate

def specAssignedCommencementDate
    (isEnumerated : Bool) (dateNamedByExternalOrder : DesignatedDateToken) :
      Option DesignatedDateToken :=
  match isEnumerated with
  | true => some dateNamedByExternalOrder
  | false => none

def specClauseAssignsDate
    (isEnumerated : Bool) (dateNamedByExternalOrder : DesignatedDateToken)
    (candidate : DesignatedDateToken) : Prop :=
  isEnumerated = true → candidate = dateNamedByExternalOrder

end JapanTaxLaw.CustomsLawTemporarySpecialActSupplementaryArt1PurposeDate
