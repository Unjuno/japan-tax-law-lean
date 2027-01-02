import JapanTaxLaw.LocalVolatileOilTaxOrderSupplementaryArt1EffectiveDate

/-!
Independent exact-date correspondence specification for the historical
Supplementary Article 1 sentence in the current enforced order snapshot.

Pinned source:
  Law id: 330CO0000000151
  Revision: 330CO0000000151_20241001_506CO0000000148
  Article 1, sentence 1:
  「この政令は、国税通則法の施行等に伴う関係法令の整備等に関する法律（以下「整備法」という。）の施行の日から施行する。」

The effective date itself is supplied externally and remains opaque.
-/

namespace JapanTaxLaw.LocalVolatileOilTaxOrderSupplementaryArt1EffectiveDate

def specOrderCommencementDate
    (referencedActDate : ReferencedActEffectiveDate) : ReferencedActEffectiveDate :=
  match referencedActDate with
  | day => day

end JapanTaxLaw.LocalVolatileOilTaxOrderSupplementaryArt1EffectiveDate
