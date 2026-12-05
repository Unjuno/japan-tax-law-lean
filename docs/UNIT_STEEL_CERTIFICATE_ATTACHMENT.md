# Steel certificate attachment duty — scoped unit record

- Normative unit: `NORM|309d8bbee5f9ed5d2d0b0e3c237cd377e4f34f76bab7996d12d6de1385b0b9b4`
- Source: law `508M60000400060`, current enforced revision `508M60000400060_20261031_508M60000400078`, art. 1(2).
- Source file SHA-256: `b6e8cafa58a7ad7abefdaae2ae12dfb072104c3e69a18956fcf8759e35e9a901`.
- Exact path: `LawBody[2]/MainProvision/MainProvision[0]/Article:1/Article#1/Paragraph#2/ParagraphSentence/Sentence#1`.
- Scope: when the paragraph 1 application is filed, require its written proof document to be attached.
- Caller facts: filing status, covered goods, designated-country/manufacturing-process facts, and proof authenticity or sufficiency.
- Outside scope: issuance eligibility, evidence contents beyond attachment presence, the related decree's country/product classification, customs determination, penalties, and other paragraphs.
- Verification: source audit `scripts/ci/source_audit_steel_certificate_attachment.py`; Lean model/spec/tests `JapanTaxLaw/SteelCertificateAttachment{,Spec,Tests}.lean`.
- Self-audit (not independent review): H — paragraph 2 imposes an attachment duty on the preceding paragraph's application; T — exact current source and SHA are pinned and article-located; D — the model matches the independent Boolean spec in all four cases; C — eligibility and the linked decree's product/country definitions stay caller inputs; U — authenticity and legal sufficiency of the document remain unresolved.
- Legal review: `LEGAL_REVIEW_PENDING`. This self-authored unit record is not independent legal review.
