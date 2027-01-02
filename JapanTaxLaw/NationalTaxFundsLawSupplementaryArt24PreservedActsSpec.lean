import JapanTaxLaw.TaxFinance

/-!
Independent finite-domain specification of the Supplementary Article 24(1)
transitional preservation rule. It uses a conditional form rather than the
implementation's Boolean conjunction.
-/
namespace JapanTaxLaw.NationalTaxFundsLawSupplementaryArt24PreservedActsSpec

def specSourceText : String := "第百十三条の規定による改正前の国税収納金整理資金に関する法律（以下この条において「旧法」という。）第十七条第二号に規定する国税資金支払委託官の施行日前にした行為については、旧法の規定は、なおその効力を有する。"

def specOldLawContinues (officer : Bool) (beforeCommencement : Bool) : Bool :=
  if officer then beforeCommencement else false

end JapanTaxLaw.NationalTaxFundsLawSupplementaryArt24PreservedActsSpec
