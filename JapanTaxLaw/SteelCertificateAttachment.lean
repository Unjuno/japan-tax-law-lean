import JapanTaxLaw.TaxFinance

/-!
# SteelCertificateAttachment — 特定国等証明書発給省令 第一条第二項

Pinned current source:
  Law id: 508M60000400060
  Revision: 508M60000400060_20261031_508M60000400078
  Status: CurrentEnforced (施行日 2026-10-31)
  Raw snapshot: data/raw/508M60000400060_20261031_508M60000400078.law.json
  SHA-256: b6e8cafa58a7ad7abefdaae2ae12dfb072104c3e69a18956fcf8759e35e9a901
  Exact source path:
    LawBody[2]/MainProvision/MainProvision[0]/Article:1/Article#1/
    Paragraph#2/ParagraphSentence/Sentence#1
  Normative unit: NORM|309d8bbee5f9ed5d2d0b0e3c237cd377e4f34f76bab7996d12d6de1385b0b9b4

Literal scope: ONLY the duty in paragraph 2 to attach a written proof to the
paragraph 1 application. Filing, eligibility, the import and product facts,
the designated-country definition, and the truth or sufficiency of the proof
are caller-established and NOT MODELLED. Human legal review remains pending.
-/

namespace JapanTaxLaw.SteelCertificateAttachment

/-- An application satisfies only paragraph 2's attachment-presence duty. -/
def applicationComplies (applicationFiled proofDocumentAttached : Bool) : Bool :=
  !applicationFiled || proofDocumentAttached

/-- Once the paragraph 1 application is filed, a proof document must be attached. -/
theorem filed_application_requires_proof (proofDocumentAttached : Bool) :
    applicationComplies true proofDocumentAttached = proofDocumentAttached := by
  cases proofDocumentAttached <;> rfl

/-- Without a filed application, this paragraph imposes no attachment duty. -/
theorem no_application_no_attachment_duty (proofDocumentAttached : Bool) :
    applicationComplies false proofDocumentAttached = true := by
  cases proofDocumentAttached <;> rfl

end JapanTaxLaw.SteelCertificateAttachment
