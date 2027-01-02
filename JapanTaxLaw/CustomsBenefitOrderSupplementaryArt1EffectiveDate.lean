import JapanTaxLaw.TaxFinance

/-!
# CustomsBenefitOrderSupplementaryArt1EffectiveDate

Pinned source:
  Law id: 330CO0000000237
  Revision: 330CO0000000237_20250401_507CO0000000141
  Raw snapshot: data/raw/330CO0000000237_20250401_507CO0000000141.law.json
  sha256: b582b596fad9182c060271fc8119325b3828bf6cdd9435141b07a5fcbd163ed3
  Normative unit id: NORM|b804138c07d771c36e12c04849408d5fc0d3d436d02b215a07fe0427eecfbc41
  Source path: LawBody[66]/SupplProvision/SupplProvision[1]/Article:1/Article#1/
               Paragraph#1/ParagraphSentence/Sentence#1

Exact sentence:
  「この政令は、関税定率法等の一部を改正する法律（平成六年法律第百十八号。以下「改正法」という。）の施行の日（次条において「施行日」という。）から施行する。」

This clause equates the commencement day of this Cabinet Order with the
commencement day supplied for the referenced amending Act. The referenced
day is an opaque caller input; the model does not determine that Act's date.
Human legal review remains pending.
-/

namespace JapanTaxLaw.CustomsBenefitOrderSupplementaryArt1EffectiveDate

abbrev AmendmentActEffectiveDate := String

/-- The supplementary provision assigns the referenced Act's day to this Order. -/
def benefitOrderCommencementDate
    (amendmentActDate : AmendmentActEffectiveDate) : AmendmentActEffectiveDate :=
  amendmentActDate

end JapanTaxLaw.CustomsBenefitOrderSupplementaryArt1EffectiveDate
