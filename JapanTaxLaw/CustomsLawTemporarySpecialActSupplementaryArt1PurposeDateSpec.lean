import JapanTaxLaw.CustomsLawTemporarySpecialActSupplementaryArt1PurposeDate

/-!
Independent propositional specification of Supplementary Article 1(1)'s
designated-date exception. The enumerated-provision membership and the date
token are supplied facts; neither is inferred here.

Pinned source:
  Law id: 329AC0000000112
  Revision: 329AC0000000112_20250601_504AC0000000068
  Article 1, paragraph 1, sentence 2:
  「ただし、次に掲げる改正規定は、関税法等の一部を改正する法律（昭和四十一年法律第三十六号）附則第一項に規定する政令で定める日（以下「指定日」という。）から施行する。」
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
