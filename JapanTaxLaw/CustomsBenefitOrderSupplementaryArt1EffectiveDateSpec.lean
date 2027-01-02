import JapanTaxLaw.CustomsBenefitOrderSupplementaryArt1EffectiveDate

/-!
Independent exact-date correspondence specification for the historical
Supplementary Article 1 sentence in the current enforced order snapshot.

Pinned source:
  Law id: 330CO0000000237
  Revision: 330CO0000000237_20250401_507CO0000000141
  Article 1, sentence 1:
  「この政令は、関税定率法等の一部を改正する法律（平成六年法律第百十八号。以下「改正法」という。）の施行の日（次条において「施行日」という。）から施行する。」

The effective date itself is supplied externally and remains opaque.
-/

namespace JapanTaxLaw.CustomsBenefitOrderSupplementaryArt1EffectiveDate

def specBenefitOrderCommencementDate
    (amendingActDate : AmendmentActEffectiveDate) : AmendmentActEffectiveDate :=
  match amendingActDate with
  | day => day

end JapanTaxLaw.CustomsBenefitOrderSupplementaryArt1EffectiveDate
