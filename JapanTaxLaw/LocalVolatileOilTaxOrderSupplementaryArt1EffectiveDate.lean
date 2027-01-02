import JapanTaxLaw.TaxFinance

/-!
# LocalVolatileOilTaxOrderSupplementaryArt1EffectiveDate

Pinned source:
  Law id: 330CO0000000151
  Revision: 330CO0000000151_20241001_506CO0000000148
  Raw snapshot: data/raw/330CO0000000151_20241001_506CO0000000148.law.json
  sha256: 049901e88a84c4cc8340ebaa5a3f4b2e834e22df8fd5ca69fbb53a26d2acaca0
  Normative unit id: NORM|7942c08d62c556f192f744b38307495b496fd52e26576d0012482fbf358c16f3
  Source path: LawBody[7]/SupplProvision/SupplProvision[1]/Article:1/Article#1/
               Paragraph#1/ParagraphSentence/Sentence#1

Exact sentence:
  「この政令は、国税通則法の施行等に伴う関係法令の整備等に関する法律（以下「整備法」という。）の施行の日から施行する。」

This clause equates the commencement day of this Cabinet Order with the
commencement day supplied for the referenced Adjustment Act. The referenced
day is an opaque caller input; the model does not determine that Act's date.
Human legal review remains pending.
-/

namespace JapanTaxLaw.LocalVolatileOilTaxOrderSupplementaryArt1EffectiveDate

abbrev ReferencedActEffectiveDate := String

/-- The supplementary provision assigns the referenced Act's day to this Order. -/
def orderCommencementDate
    (adjustmentActDate : ReferencedActEffectiveDate) : ReferencedActEffectiveDate :=
  adjustmentActDate

end JapanTaxLaw.LocalVolatileOilTaxOrderSupplementaryArt1EffectiveDate
